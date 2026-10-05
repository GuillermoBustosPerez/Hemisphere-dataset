
### function for single specimen 
compute_MAC_single <- function(edge_coords) {
  
  # 1. PCA line (best-fit 3D regression line)
  pca <- prcomp(edge_coords, center = TRUE, scale. = FALSE)
  direction <- pca$rotation[,1]   # first PC
  origin <- pca$center            # centroid
  
  # 2. Perpendicular distance from point to PCA line
  perp_dist <- function(P, O, D) {
    OP <- P - O
    proj <- sum(OP * D) * D
    sqrt(sum((OP - proj)^2))
  }
  
  dists <- apply(edge_coords, 1, perp_dist, O = origin, D = direction)
  
  # 3. Second differences (curvature proxy)
  second_diff <- diff(dists, differences = 2)
  
  # 4. Mean absolute curvature
  MAC <- mean(abs(second_diff))
  
  return(MAC)
}

compute_MAC <- function(landmarks_df, edge_idx = 44:143) {
  
  # Extract edge coordinates
  edge_coords <- as.matrix(landmarks_df[edge_idx, 1:3])
  
  # Compute curvature
  compute_MAC_single(edge_coords)
}

### empty df for storing results
MAC_results <- data.frame(
  squid = character(),
  mac = numeric()
)

for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  tem_data <- data.frame(
    squid = i,
    mac = compute_MAC(landmarks2)
  )
  
  MAC_results <- rbind(MAC_results, tem_data)
}

Digital_data <- dplyr::left_join(Digital_data, MAC_results)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))