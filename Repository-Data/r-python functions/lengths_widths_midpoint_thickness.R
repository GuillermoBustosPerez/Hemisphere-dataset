library(Rvcg); library(rgl); library(tidyverse)
### --- Paths & IDs -----------------------------------------------------------
mesh_folder      <- "E:/00 Current Research/Hemisphere-EPAPD scans/Flake Scans/Decimated Scans/"
landmarks_folder <- "E:/00 Current Research/Hemisphere-EPAPD scans/Flake Scans/Flake Landmarks/csv-surface-landmarks/one-csv-per-flake/"
mesh_id          <- "E3101-10"
# Good flake for images "E3052-20"

### --- Load data -------------------------------------------------------------
lm_coords0 <- read.csv(paste0(landmarks_folder, mesh_id, ".csv"))
landmarks  <- as.matrix(lm_coords0[, 2:4])

compute_flake_measures <- function(landmarks) {
  
  landmarks <- as.matrix(landmarks)
  
  # Extract key points
  Point_perc <- as.numeric(landmarks[1, ])
  Left_P     <- as.numeric(landmarks[2, ])
  Right_P    <- as.numeric(landmarks[3, ])
  
  # Extract and resample edge only once
  edge_raw   <- as.matrix(landmarks[44:143, ])
  edge_rs    <- Morpho::resampleCurve(edge_raw, 600, open = TRUE)
  
  ### ---------------------------------------------------------
  ### 1. AXIAL LENGTH (perpendicular to platform width)
  ### ---------------------------------------------------------
  
  u <- (Right_P - Left_P)
  u <- u / sqrt(sum(u^2))
  
  intersect_segment_plane <- function(A, B, P, n) {
    v <- B - A
    denom <- sum(n * v)
    if (abs(denom) < 1e-9) return(NULL)
    t <- sum(n * (P - A)) / denom
    if (t < 0 || t > 1) return(NULL)
    A + t * v
  }
  
  ints <- lapply(seq_len(nrow(edge_rs) - 1), function(i)
    intersect_segment_plane(edge_rs[i, ], edge_rs[i + 1, ], Point_perc, u)
  )
  
  ints <- Filter(Negate(is.null), ints)
  
  if (!length(ints)) {
    axial_length <- NA_real_
    axial_point  <- c(NA, NA, NA)
  } else {
    ints_mat <- do.call(rbind, ints)
    d_axial  <- sqrt(rowSums((ints_mat - Point_perc)^2))
    idx_ax   <- which.min(d_axial)
    
    axial_length <- d_axial[idx_ax]
    axial_point  <- ints_mat[idx_ax, ]
  }
  
  ### ---------------------------------------------------------
  ### 2. LONG-AXIS LENGTH (maximum distance to edge)
  ### ---------------------------------------------------------
  
  d_longax <- sapply(1:nrow(edge_rs), function(i) {
    as.numeric(dist(rbind(Point_perc, edge_rs[i, ])))
  })
  
  idx_longax <- which.max(d_longax)
  
  longax_length <- d_longax[idx_longax]
  longax_point  <- edge_rs[idx_longax, ]
  
  ### ---------------------------------------------------------
  ### 3. BOX LENGTH (intermediate length)
  ### ---------------------------------------------------------
  
  axial_vec  <- axial_point - Point_perc
  axial_unit <- axial_vec / sqrt(sum(axial_vec^2))
  
  extended_point <- Point_perc + axial_unit * longax_length
  
  line_pts <- rbind(extended_point, axial_point)
  line_rs  <- Morpho::resampleCurve(line_pts, 200, open = TRUE)
  
  d_to_longax <- apply(line_rs, 1, function(p) {
    as.numeric(dist(rbind(p, longax_point)))
  })
  
  idx_box   <- which.min(d_to_longax)
  box_point <- line_rs[idx_box, ]
  
  box_length <- as.numeric(dist(rbind(Point_perc, box_point)))
  
  ### ---------------------------------------------------------
  ### 4. MIDPOINTS
  ### ---------------------------------------------------------
  
  axial_midpoint  <- (Point_perc + axial_point)  / 2
  longax_midpoint <- (Point_perc + longax_point) / 2
  box_midpoint    <- (Point_perc + box_point)    / 2
  
  ### ---------------------------------------------------------
  ### 5. AXIAL WIDTH (perpendicular to axial vector)
  ### ---------------------------------------------------------
  
  if (any(is.na(axial_point))) {
    axial_width <- NA_real_
    axial_width_points <- matrix(NA, 2, 3)
  } else {
    
    # Normal vector of the plane = axial direction
    n_axial <- axial_vec / sqrt(sum(axial_vec^2))
    
    # Plane point = axial MIDPOINT (corrected)
    P0 <- axial_midpoint
    
    # Intersection helper
    intersect_segment_plane <- function(A, B, P, n) {
      v <- B - A
      denom <- sum(n * v)
      if (abs(denom) < 1e-9) return(NULL)
      t <- sum(n * (P - A)) / denom
      if (t < 0 || t > 1) return(NULL)
      A + t * v
    }
    
    # Intersections with edge
    ints2 <- lapply(seq_len(nrow(edge_rs) - 1), function(i)
      intersect_segment_plane(edge_rs[i, ], edge_rs[i + 1, ], P0, n_axial)
    )
    
    ints2 <- Filter(Negate(is.null), ints2)
    
    if (length(ints2) < 2) {
      axial_width <- NA_real_
      axial_width_points <- matrix(NA, 2, 3)
    } else {
      ints2_mat <- do.call(rbind, ints2)
      
      # Find the two points farthest apart
      dmat <- dist(ints2_mat)
      idx <- which.max(dmat)
      
      combs <- t(combn(seq_len(nrow(ints2_mat)), 2))
      pair <- combs[idx, ]
      
      axial_width_points <- ints2_mat[pair, ]
      axial_width <- as.numeric(dist(axial_width_points))
    }
  }
  
  ### ---------------------------------------------------------
  ### 6. BOX WIDTH (perpendicular to box vector)
  ### ---------------------------------------------------------
  
  if (any(is.na(box_point))) {
    box_width <- NA_real_
    box_width_points <- matrix(NA, 2, 3)
  } else {
    
    # Normal vector of the plane = box direction
    box_vec  <- box_point - Point_perc
    n_box    <- box_vec / sqrt(sum(box_vec^2))
    
    # Plane point = box MIDPOINT
    P0_box <- box_midpoint
    
    # Intersection helper (same as before)
    intersect_segment_plane <- function(A, B, P, n) {
      v <- B - A
      denom <- sum(n * v)
      if (abs(denom) < 1e-9) return(NULL)
      t <- sum(n * (P - A)) / denom
      if (t < 0 || t > 1) return(NULL)
      A + t * v
    }
    
    # Intersections with edge
    ints_box <- lapply(seq_len(nrow(edge_rs) - 1), function(i)
      intersect_segment_plane(edge_rs[i, ], edge_rs[i + 1, ], P0_box, n_box)
    )
    
    ints_box <- Filter(Negate(is.null), ints_box)
    
    if (length(ints_box) < 2) {
      box_width <- NA_real_
      box_width_points <- matrix(NA, 2, 3)
    } else {
      ints_box_mat <- do.call(rbind, ints_box)
      
      # Find the two points farthest apart
      dmat_box <- dist(ints_box_mat)
      idx_boxw <- which.max(dmat_box)
      
      combs_box <- t(combn(seq_len(nrow(ints_box_mat)), 2))
      pair_box  <- combs_box[idx_boxw, ]
      
      box_width_points <- ints_box_mat[pair_box, ]
      box_width <- as.numeric(dist(box_width_points))
    }
  }
  
  ### ---------------------------------------------------------
  ### 7. LONGAX WIDTH (perpendicular to longax vector)
  ### ---------------------------------------------------------
  
  if (any(is.na(longax_point))) {
    longax_width <- NA_real_
    longax_width_points <- matrix(NA, 2, 3)
  } else {
    
    # Long-axis vector
    longax_vec <- longax_point - Point_perc
    n_longax   <- longax_vec / sqrt(sum(longax_vec^2))
    
    # Plane point = long-axis midpoint
    P0_longax <- longax_midpoint
    
    # Intersection helper (same as before)
    intersect_segment_plane <- function(A, B, P, n) {
      v <- B - A
      denom <- sum(n * v)
      if (abs(denom) < 1e-9) return(NULL)
      t <- sum(n * (P - A)) / denom
      if (t < 0 || t > 1) return(NULL)
      A + t * v
    }
    
    # Intersections with edge
    ints_longax <- lapply(seq_len(nrow(edge_rs) - 1), function(i)
      intersect_segment_plane(edge_rs[i, ], edge_rs[i + 1, ], P0_longax, n_longax)
    )
    
    ints_longax <- Filter(Negate(is.null), ints_longax)
    
    if (length(ints_longax) < 2) {
      longax_width <- NA_real_
      longax_width_points <- matrix(NA, 2, 3)
    } else {
      ints_longax_mat <- do.call(rbind, ints_longax)
      
      # Find the two points farthest apart
      dmat_longax <- dist(ints_longax_mat)
      idx_longaxw <- which.max(dmat_longax)
      
      combs_longax <- t(combn(seq_len(nrow(ints_longax_mat)), 2))
      pair_longax  <- combs_longax[idx_longaxw, ]
      
      longax_width_points <- ints_longax_mat[pair_longax, ]
      longax_width <- as.numeric(dist(longax_width_points))
    }
  }
  
  ### ---------------------------------------------------------
  ### 8. MIDPOINT THICKNESS PAIRS
  ###    (closest ventral landmark & closest dorsal landmark)
  ### ---------------------------------------------------------
  
  # Extract ventral and dorsal landmark matrices
  ventral_lmks <- landmarks[244:393, ]
  dorsal_lmks  <- landmarks[394:543, ]
  
  # Ensure numeric XYZ only
  ventral_lmks <- as.matrix(ventral_lmks[, 1:3])
  dorsal_lmks  <- as.matrix(dorsal_lmks[, 1:3])
  
  # Helper: find closest landmark to a midpoint
  closest_landmark <- function(midpoint, lmks) {
    dists <- apply(lmks, 1, function(p) as.numeric(dist(rbind(midpoint, p))))
    idx   <- which.min(dists)
    list(point = lmks[idx, ], dist = dists[idx], index = idx)
  }
  
  # ---- Axial midpoint ----
  axial_closest_ventral <- closest_landmark(axial_midpoint, ventral_lmks)
  axial_closest_dorsal  <- closest_landmark(axial_midpoint, dorsal_lmks)
  
  axial_mid_thickness <- as.numeric(
    dist(rbind(axial_closest_ventral$point, axial_closest_dorsal$point))
  )
  
  # ---- Long-axis midpoint ----
  longax_closest_ventral <- closest_landmark(longax_midpoint, ventral_lmks)
  longax_closest_dorsal  <- closest_landmark(longax_midpoint, dorsal_lmks)
  
  longax_mid_thickness <- as.numeric(
    dist(rbind(longax_closest_ventral$point, longax_closest_dorsal$point))
  )
  
  # ---- Box midpoint ----
  box_closest_ventral <- closest_landmark(box_midpoint, ventral_lmks)
  box_closest_dorsal  <- closest_landmark(box_midpoint, dorsal_lmks)
  
  box_mid_thickness <- as.numeric(
    dist(rbind(box_closest_ventral$point, box_closest_dorsal$point))
  )
  
  ### ---------------------------------------------------------
  ### RETURN EVERYTHING
  ### ---------------------------------------------------------
  
  list(
    axial = list(
      length    = axial_length,
      point     = axial_point,
      midpoint  = axial_midpoint,
      width_axial     = axial_width,
      width_axial_points = axial_width_points
    ),
    longax = list(
      length    = longax_length,
      point     = longax_point,
      midpoint  = longax_midpoint,
      width_longax      = longax_width,
      width_longax_points = longax_width_points
    ),
    box = list(
      length    = box_length,
      point     = box_point,
      midpoint  = box_midpoint,
      width_box = box_width,
      width_box_points = box_width_points 
    ),
    midpoint_thickness = list(
      axial = list(
        ventral_point = axial_closest_ventral$point,
        dorsal_point  = axial_closest_dorsal$point,
        thickness     = axial_mid_thickness
      ),
      longax = list(
        ventral_point = longax_closest_ventral$point,
        dorsal_point  = longax_closest_dorsal$point,
        thickness     = longax_mid_thickness
      ),
      box = list(
        ventral_point = box_closest_ventral$point,
        dorsal_point  = box_closest_dorsal$point,
        thickness     = box_mid_thickness
      )
    )
  )
}

res_measures <- compute_flake_measures(landmarks)

res_measures$box$width_box
res_measures$midpoint_thickness$longax

res_measures$midpoint_thickness$box$thickness
res_measures$midpoint_thickness$longax$thickness
res_measures$midpoint_thickness$axial$thickness

#### Add coordinates to the new landmarks ####
Points <- rbind(lm_coords0, 
                c("Axial length point", res_measures$axial$point),
                c("Long axis point", res_measures$longax$point)) %>% 
  mutate(x = as.numeric(x),
         y = as.numeric(y),
         z = as.numeric(z))

group_map <- list(
  "Fixed"              = 1,
  "Platform laterals"  = 2:3,
  "Left Interior Curve"= 4:13,
  "Exterior Curve"     = 14:33,
  "Right Interior Curve"=34:43,
  "Edge"               = 44:143,
  "Platform surface"   = 144:243,
  "Ventral surface"    = 244:393,
  "Dorsal surface"     = 394:543,
  "Axial length point" = 544,
  "Long axis point"    = 545
)

Points$Landmarks <- NA
for (grp in names(group_map)) {
  Points$Landmarks[group_map[[grp]]] <- grp
}

Points$Landmarks <- factor(
  Points$Landmarks,
  levels = names(group_map)
)

### --- Colors & radii ------------------
lm_colors <- c(
  "red", "black", "gray", "gray", "gray", "blue",
  "gray", "gray", "gray", "purple", "green"
)
names(lm_colors) <- levels(Points$Landmarks)

lm_radius <- c(
  0.4, 0.4, 0, 0, 0, 0.1, 0, 0, 0, 0.4, 0.4
)
names(lm_radius) <- levels(Points$Landmarks)


coords <- as.matrix(Points[, c("x", "y", "z")])

### --- Mesh ------------------------------------------------------------------
tmesh <- Morpho::file2mesh(paste0(mesh_folder, "/", mesh_id, ".ply"))
tmesh <- vcgUpdateNormals(tmesh)

### --- Visualization ----------------------------------------------------------
open3d()
bg3d("white")
clear3d(type = "lights")
light3d(ambient = "white", diffuse = "white", specular = "black")

shade3d(
  tmesh,
  color = "grey85",
  specular = "black",
  shininess = 0,
  alpha = 0.5
)

for (grp in levels(Points$Landmarks)) {
  idx <- which(Points$Landmarks == grp)
  spheres3d(
    coords[idx, ],
    radius = lm_radius[grp],
    color  = lm_colors[grp],
    alpha  = 1
  )
}

edge_lmks_resampled <- Morpho::resampleCurve(coords[44:143, ], 600, open = TRUE)
points3d(edge_lmks_resampled, col="yellow", size=3)
segments3d(
  rbind(coords[2,1:3], coords[3,1:3]),
  col = "black",
  lwd = 4
)

arrow3d(
  p0 = coords[1, ],
  p1 = res_measures$axial$point,
  type = "extrusion",
  col  = "green",
  width  = 0.75,
  barblen = 0.025
)

arrow3d(
  p0 = coords[1, ],
  p1 = res_measures$longax$point,
  type = "extrusion",
  col  = "purple",
  width  = 0.75,
  barblen = 0.025
)


arrow3d(
  p0 = coords[1, ],
  p1 = res_measures$box$point,
  type = "extrusion",
  col  = "brown",
  width  = 0.75,
  barblen = 0.025
)

segments3d(
  res_measures$axial$width_axial_points,
  col = "black",
  lwd = 4
)

segments3d(
  res_measures$box$width_box_points,
  col = "black",
  lwd = 4
)

segments3d(
  res_measures$longax$width_longax_points,
  col = "black",
  lwd = 4
)
