
### Helper functions
plane_normal <- function(pts) {
  pca <- prcomp(pts, center = TRUE)
  n <- pca$rotation[, 3]
  n / sqrt(sum(n^2))
}

angle_between_planes <- function(pts1, pts2) {
  n1 <- plane_normal(pts1)
  n2 <- plane_normal(pts2)
  
  dp <- sum(n1 * n2)
  dp <- max(min(dp, 1), -1)
  
  acos(abs(dp)) * 180 / pi
}

#### function to calculate angles
compute_plane_angle <- function(landmarks_df, group1_idx, group2_idx) {
  
  pts1 <- as.matrix(landmarks_df[group1_idx, 1:3])
  pts2 <- as.matrix(landmarks_df[group2_idx, 1:3])
  
  angle_between_planes(pts1, pts2)
}

#### Start empty data frame to store data 
Plane_angles <- data.frame(
  squid = character(),
  frac_angle = numeric()
)

#### Loop over loaded landmarks ####
for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  tem_data <- data.frame(
    squid = i,
    angle_deg = compute_plane_angle(
      landmarks_df = landmarks2,
      group1_idx = 1:43,     # platform
      group2_idx = 44:143    # edge
    )
  )
  
  Plane_angles <- rbind(Plane_angles, tem_data)
}

#### Join with the rest of the data
Digital_data <- left_join(Digital_data, Plane_angles)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))
