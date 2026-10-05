compute_flake_surface <- function(landmarks_df,
                                  landmark_idx = c(14:33, 44:143)) {
  
  # Shoelace area for 2D polygon
  polygon_area <- function(x, y) {
    sum(x * c(y[-1], y[1]) - y * c(x[-1], x[1])) / 2
  }
  
  # Extract flake surface landmarks
  pts <- as.matrix(landmarks_df[landmark_idx, 1:3])
  
  # --- STEP 1: CENTER POINTS ---
  center <- colMeans(pts)
  pts_centered <- sweep(pts, 2, center)
  
  # --- STEP 2: BEST-FIT PLANE NORMAL USING SVD ---
  sv <- svd(pts_centered)
  normal <- sv$v[, 3]
  
  # --- STEP 3: BUILD 2D COORDINATE FRAME ---
  t <- c(1, 0, 0)
  if (abs(sum(t * normal)) > 0.9) t <- c(0, 1, 0)
  
  u <- t - sum(t * normal) * normal
  u <- u / sqrt(sum(u^2))
  
  v <- c(
    normal[2]*u[3] - normal[3]*u[2],
    normal[3]*u[1] - normal[1]*u[3],
    normal[1]*u[2] - normal[2]*u[1]
  )
  
  # --- STEP 4: PROJECT TO 2D ---
  x2d <- pts_centered %*% u
  y2d <- pts_centered %*% v
  
  # --- STEP 5: AREA ---
  Surface_area <- abs(polygon_area(x2d, y2d))
  
  return(Surface_area)
}

Surface_area_results <- data.frame(
  squid = character(),
  Surface_area = numeric()
)

for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  tem_data <- data.frame(
    squid = i,
    Surface_area = compute_flake_surface(landmarks2)
  )
  
  Surface_area_results <- rbind(Surface_area_results, tem_data)
}

Digital_data <- left_join(Digital_data, Surface_area_results)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))