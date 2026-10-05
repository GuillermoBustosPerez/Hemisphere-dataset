
compute_dorsal_surface <- function(gpa_array,
                                   landmark_idx = c(44:143, 394:543),
                                   specimen_names = dimnames(gpa_array)[[3]]) {
  
  results <- lapply(seq_along(specimen_names), function(i) {
    
    name_i <- specimen_names[i]
    
    # Extract dorsal points
    pts <- gpa_array[landmark_idx, 1:3, i]
    
    # Compute convex hull (geometry::convhulln)
    h <- geometry::convhulln(pts, options = "FA")
    
    # Extract surface area
    surface_area <- h$area
    
    data.frame(
      squid = name_i,
      Dorsal_sa = surface_area
    )
  })
  
  do.call(rbind, results)
}

Dorsal_sa <- compute_dorsal_surface(
  Flakes_GPA$rotated,
  landmark_idx = c(44:143, 394:543)
)

Digital_data <- left_join(Digital_data, Dorsal_sa)

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data")))