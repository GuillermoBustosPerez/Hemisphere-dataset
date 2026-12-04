library(tidyverse)
# helper functions
normals = function(xyz) {
  l = vector_length(xyz)
  return(cbind(ifelse(l != 0, (xyz[,1]) / l, 0),
               ifelse(l != 0, (xyz[,2]) / l, 0),
               ifelse(l != 0, (xyz[,3]) / l, 0)))  }

vector_length = function(xyz) return( sqrt(xyz[,1]^2 + xyz[,2]^2 + xyz[,3]^2) )

rad2deg = function(angles) return(angles / pi * 180)

dot_product = function(v1, v2) return(v1[,1] * v2[,1] + v1[,2] * v2[,2] + v1[,3] * v2[,3])

# Calculate the PSIA from the point of percussion and two platform width landmarks
psia_values = data.frame(
  squid = character(),
  psia = numeric()
)


for (i in unique(landmarks$squid)) {
  landmarks2 <- landmarks %>% 
    filter(squid == i) %>%
    select(matches("x|y|z"))
  
  point_of_percussion = t(landmarks2[1,])
  point_of_percussion = t(landmarks2[1,])
  
  edge_1 = matrix(t(landmarks2[2,]) - point_of_percussion, ncol = 3)
  edge_2 = matrix(t(landmarks2[3,]) - point_of_percussion, ncol = 3)
  
  psia = rad2deg(acos(dot_product(normals(edge_1), normals(edge_2))))
  
  
  temp_df <- data.frame(
    squid = i,
    psia = psia
  )
  
  psia_values <- rbind(psia_values, temp_df)
  rm(temp_df)
  }

Digital_data <- merge(Digital_data, psia_values, by = "squid")

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))