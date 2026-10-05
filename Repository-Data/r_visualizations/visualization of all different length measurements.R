library(Rvcg); library(rgl); library(tidyverse)
### --- Paths & IDs -----------------------------------------------------------
mesh_path <- "Repository-Data/flakes_3D_plys"
mesh_id <- "E3086-24"
all_flakes <- read.csv("Repository-Data/Landmarks/Hemisphere-flakes-landmarks.csv")

"E3086-25"

#### Load mesh #####
tmesh <- Morpho::file2mesh(
  paste0(mesh_path, "/", mesh_id, ".ply"))
tmesh <- vcgUpdateNormals(tmesh)

#### Load points and add names ####
Points <- all_flakes %>% 
  filter(squid__squid == mesh_id)
lm_coords0 <- Points %>% select(Landmark:z)
### --- Load data -------------------------------------------------------------
landmarks  <- as.matrix(Points[, c("x", "y", "z")])

compute_flake_lengths <- function(landmarks) {
  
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
  
  # Platform direction
  u <- (Right_P - Left_P)
  u <- u / sqrt(sum(u^2))
  
  # Intersection helper
  intersect_segment_plane <- function(A, B, P, n) {
    v <- B - A
    denom <- sum(n * v)
    if (abs(denom) < 1e-9) return(NULL)
    t <- sum(n * (P - A)) / denom
    if (t < 0 || t > 1) return(NULL)
    A + t * v
  }
  
  # Intersections of edge with perpendicular plane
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
  
  # Extend axial line to long-axis length
  axial_vec  <- axial_point - Point_perc
  axial_unit <- axial_vec / sqrt(sum(axial_vec^2))
  
  extended_point <- Point_perc + axial_unit * longax_length
  
  # Resample line between axial_point and extended_point
  line_pts <- rbind(extended_point, axial_point)
  line_rs  <- Morpho::resampleCurve(line_pts, 200, open = TRUE)
  
  # Find resampled point closest to long-axis point
  d_to_longax <- apply(line_rs, 1, function(p) {
    as.numeric(dist(rbind(p, longax_point)))
  })
  
  idx_box <- which.min(d_to_longax)
  box_point <- line_rs[idx_box, ]
  
  box_length <- as.numeric(dist(rbind(Point_perc, box_point)))
  
  ### ---------------------------------------------------------
  ### RETURN EVERYTHING
  ### ---------------------------------------------------------
  
  list(
    axial = list(
      length = axial_length,
      point  = axial_point
    ),
    longax = list(
      length = longax_length,
      point  = longax_point
    ),
    box = list(
      length = box_length,
      point  = box_point
    )
  )
}

length_results <- compute_flake_lengths(landmarks)

length_results$longax$length
length_results$box$length
length_results$axial$length

length_results$longax$point
length_results$axial$point

#### Add coordinates to the new landmarks ####
Points <- rbind(lm_coords0, 
                c("Axial length point", length_results$axial$point),
                c("Long axis point", length_results$longax$point),
                c("Box length point", length_results$box$point)) %>% 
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
  "Long axis point"    = 545,
  "Box length point"   = 546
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
  "gray", "gray", "gray", "green", "purple",  "brown"
)
names(lm_colors) <- levels(Points$Landmarks)

lm_radius <- c(
  0.4, 0.4, 0, 0, 0, 0.1, 0, 0, 0, 0.4, 0.4, 0.4
)
names(lm_radius) <- levels(Points$Landmarks)


coords <- as.matrix(Points[, c("x", "y", "z")])

### --- Mesh ------------------------------------------------------------------
tmesh <- Morpho::file2mesh(paste0(mesh_path, "/", mesh_id, ".ply"))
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
  p1 = coords[544, ],
  type = "extrusion",
  col  = "green",
  width  = 0.75,
  barblen = 0.025
)

arrow3d(
  p0 = coords[1, ],
  p1 = coords[545, ],
  type = "extrusion",
  col  = "purple",
  width  = 0.75,
  barblen = 0.025
)

arrow3d(
  p0 = coords[1, ],
  p1 = coords[546, ],
  type = "extrusion",
  col  = "brown",
  width  = 0.75,
  barblen = 0.025
)