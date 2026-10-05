
compute_pw <- function(landmarks){
  
  landmarks <- as.matrix(landmarks)
  
  # Extract platform width endpoints
  left_pw  <- landmarks[2, 1:3]
  right_pw <- landmarks[3, 1:3]
  
  # Digital platform width
  pw_digital <- as.numeric(dist(rbind(left_pw, right_pw)))
  
  # Return both the value and the points
  return(list(
    pw_digital = pw_digital,
    left_pw_point  = left_pw,
    right_pw_point = right_pw
  ))
}

pw_measures <- data.frame(
  squid = character(),
  pw_digital = numeric()
)

##### Calculate for the complete set of landmarks ####
for (i in unique(landmarks$squid__squid)) {
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  results_measures <- compute_pw(landmarks2)
  
  tem_data <- data.frame(
    squid        = i,
    pw_digital   = results_measures$pw_digital
  )
  
  pw_measures <- rbind(pw_measures, tem_data)
}

Digital_data <- merge(Digital_data, pw_measures, by = "squid")

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))
