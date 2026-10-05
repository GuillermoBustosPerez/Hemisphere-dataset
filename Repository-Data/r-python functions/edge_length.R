compute_edge_length <- function(landmarks_df, edge_idx = 44:143) {
  
  # Extract edge landmarks
  pts_edge <- as.matrix(landmarks_df[edge_idx, 1:3])
  
  # Compute segment lengths between consecutive points
  segment_length <- sqrt(
    rowSums((pts_edge[-1, ] - pts_edge[-nrow(pts_edge), ])^2)
  )
  
  # Total edge length
  Edge_length <- sum(segment_length)
  
  return(Edge_length)
}

#### Start empty data frame
Edge_Length <- data.frame(
  squid = character(),
  edge_length = numeric()
)

#### Loop over each unique flake
for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  tem_data <- data.frame(
    squid = i,
    Edge_length = compute_edge_length(landmarks2)
  )
  
  Edge_Length <- rbind(Edge_Length, tem_data)
}

Digital_data <- left_join(Digital_data, Edge_Length)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))