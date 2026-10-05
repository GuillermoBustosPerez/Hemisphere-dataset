### Function to extract mean thickness and maximum thickness 
compute_thickness <- function(lm_df, ventral_idx, dorsal_idx) {
  
  # 1. Extract subsets
  ventral_lmks <- lm_df[ventral_idx, ]
  dorsal_lmks  <- lm_df[dorsal_idx, ]
  
  # 2. Keep only numeric XYZ columns
  ventral_lmks <- as.data.frame(ventral_lmks)
  dorsal_lmks  <- as.data.frame(dorsal_lmks)
  
  ventral_lmks <- ventral_lmks[, sapply(ventral_lmks, is.numeric)][, 1:3]
  dorsal_lmks  <- dorsal_lmks[,  sapply(dorsal_lmks,  is.numeric)][, 1:3]
  
  ventral_lmks <- as.matrix(ventral_lmks)
  dorsal_lmks  <- as.matrix(dorsal_lmks)
  
  # 3. Compute nearest dorsal point for each ventral point
  thickness <- sapply(1:nrow(ventral_lmks), function(i) {
    
    v <- ventral_lmks[i, ]
    
    dists <- apply(dorsal_lmks, 1, function(d) {
      as.numeric(dist(rbind(v, d)))
    })
    
    min(dists)
  })
  
  # 4. Return mean and max thickness
  list(
    thck_meas = list(
      mean_thick = mean(thickness),
      max_thick  = max(thickness)
    )
  )
}

##### Load the landmarks ####
landmarks <- read.csv("E:/00 Current Research/Hemisphere-EPAPD scans/Flake Scans/Flake Landmarks/csv-surface-landmarks/Hemisphere-flakes-surface-landmarks.csv",
                      sep = " ")

#### Start empty df to store results 
thick_measurements = data.frame(
  "squid" = character(),
  "mean_thick" = numeric(),
  "max_thick" = numeric()
)

#### loop over each of the landmarks to get the measurements ###
for (i in unique(landmarks$squid__squid)) {
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  results_thick <- compute_thickness(landmarks2, 244:393, 394:543)
  
  tem_data <- data.frame(
    squid  = i,
    mean_thick_digital   = results_thick$thck_meas$mean_thick,
    max_thick_digital = results_thick$thck_meas$max_thick
  )
  
  thick_measurements <- rbind(thick_measurements, tem_data)
}

#### Join to digital measurements data frame ####
Digital_data <- Digital_data %>%
  left_join(thick_measurements, by = "squid")

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))

