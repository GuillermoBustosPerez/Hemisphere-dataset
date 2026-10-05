compute_platform_curve_length <- function(landmarks_df,
                                          curve1_idx = 4:13,
                                          curve2_idx = 34:43) {
  
  # Extract the two interior platform curves
  pts1 <- as.matrix(landmarks_df[curve1_idx, 1:3])
  pts2 <- as.matrix(landmarks_df[curve2_idx, 1:3])
  
  # Compute segment lengths for each curve
  seg1 <- sqrt(rowSums((pts1[-1, ] - pts1[-nrow(pts1), ])^2))
  seg2 <- sqrt(rowSums((pts2[-1, ] - pts2[-nrow(pts2), ])^2))
  
  # Total curve length
  PICurve_l <- sum(seg1, seg2)
  return(PICurve_l)
}

### empty df to store results 
PICurve_results <- data.frame(
  squid = character(),
  PICurve_l = numeric()
)

#### loop over each flake
for (i in unique(landmarks$squid__squid)) {
  
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  tem_data <- data.frame(
    squid = i,
    PICurve_l = compute_platform_curve_length(landmarks2)
  )
  
  PICurve_results <- rbind(PICurve_results, tem_data)
}

### Join with rest of the data
Digital_data <- left_join(Digital_data, PICurve_results)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))