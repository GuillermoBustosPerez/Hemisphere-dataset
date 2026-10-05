compute_BPA <- function(landmarks_df) {
  
  # Extract required landmarks
  Point_perc <- landmarks_df[1, 1:3]
  Left_P     <- landmarks_df[2, 1:3]
  Right_P    <- landmarks_df[3, 1:3]
  
  # EPC curve (landmarks 14–33)
  EPC <- as.matrix(landmarks_df[14:33, 1:3])
  EPC <- Morpho::resampleCurve(EPC, n = 300, open = TRUE)
  
  ## --- STEP 1: platform line direction ------------------------------------
  u <- Right_P - Left_P
  u <- u / sqrt(sum(u^2))
  
  ## --- STEP 2: intersection of EPC polyline with perpendicular plane ------
  intersect_segment_plane <- function(A, B, P, n) {
    v <- B - A
    denom <- sum(n * v)
    if (abs(denom) < 1e-9) return(NULL)
    t <- sum(n * (P - A)) / denom
    if (t < 0 || t > 1) return(NULL)
    A + t * v
  }
  
  ints <- list()
  k <- 1
  
  for (i in 1:(nrow(EPC) - 1)) {
    X <- intersect_segment_plane(EPC[i, ], EPC[i + 1, ], Point_perc, u)
    if (!is.null(X)) {
      ints[[k]] <- X
      k <- k + 1
    }
  }
  
  if (length(ints) == 0) stop("No intersection found.")
  
  ints_mat <- do.call(rbind, ints)
  dists <- sqrt(rowSums((ints_mat - matrix(Point_perc, nrow(ints_mat), 3, byrow = TRUE))^2))
  idx <- which.min(dists)
  
  PD_point <- ints_mat[idx, ]
  
  ## --- PD vector -----------------------------------------------------------
  PD_vec <- PD_point - Point_perc
  
  ## --- PLATFORM EDGE VECTORS ----------------------------------------------
  P_left_start <- landmarks_df[2, 1:3]
  P_left_end   <- landmarks_df[53, 1:3]
  left_vec     <- P_left_end - P_left_start
  
  P_right_start <- landmarks_df[3, 1:3]
  P_right_end   <- landmarks_df[134, 1:3]
  right_vec     <- P_right_end - P_right_start
  
  ## --- MIDLINE VECTOR ------------------------------------------------------
  midline_vec <- P_right_start - P_left_start
  
  ## --- PROFILE NORMAL ------------------------------------------------------
  profile_normal <- pracma::cross(PD_vec, midline_vec)
  profile_normal <- profile_normal / sqrt(sum(profile_normal^2))
  
  ## --- PROJECT VECTORS TO PROFILE PLANE -----------------------------------
  project_to_plane <- function(v, n) {
    v - sum(v * n) * n
  }
  
  PD_proj    <- project_to_plane(PD_vec, profile_normal)
  left_proj  <- project_to_plane(left_vec, profile_normal)
  right_proj <- project_to_plane(right_vec, profile_normal)
  
  ## --- ANGLES --------------------------------------------------------------
  angle_between <- function(a, b) {
    acos(sum(a * b) / (sqrt(sum(a^2)) * sqrt(sum(b^2)))) * 180 / pi
  }
  
  angle_left  <- angle_between(PD_proj, left_proj)
  angle_right <- angle_between(PD_proj, right_proj)
  
  BPA <- (angle_left + angle_right) / 2
  
  return(BPA)
}

#### Start empty data frame to store data 
BPA_results <- data.frame(
  squid = character(),
  bpa = numeric()
)

for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  landmarks2 <- as.matrix(landmarks2)
  
  tem_data <- data.frame(
    squid = i,
    bpa = compute_BPA(landmarks2)
  )
  
  BPA_results <- rbind(BPA_results, tem_data)
}

BPA_results <- BPA_results %>%
  mutate(
    bpa = ifelse(bpa > 90, 180 - bpa, bpa)
  )

#### join with digital data ####
Digital_data <- Digital_data %>%
  left_join(BPA_results, by = "squid")

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "Glass.Flakes",
                          "landmarks")))
