
### --- PD computation --------------------------------------------------------
compute_PD <- function(landmarks) {
  
  landmarks <- as.matrix(landmarks)
  
  ## Extract landmarks
  Point_perc <- landmarks[1, ]
  Left_P     <- landmarks[2, ]
  Right_P    <- landmarks[3, ]
  EPC        <- landmarks[14:33, ]
  
  ## Fixed resampling to 300 points
  EPC <- Morpho::resampleCurve(EPC, 300, open = TRUE)
  
  ## Direction of platform line
  u <- Right_P - Left_P
  u <- u / sqrt(sum(u^2))
  
  ## ---------------------------------------------------------
  ## SAFE intersection helper (prevents NA crashes)
  ## ---------------------------------------------------------
  intersect_segment_plane <- function(A, B, P, n) {
    v <- B - A
    denom <- sum(n * v)
    if (is.na(denom) || abs(denom) < 1e-9) return(NULL)
    
    num <- sum(n * (P - A))
    if (is.na(num)) return(NULL)
    
    t <- num / denom
    if (is.na(t) || t < 0 || t > 1) return(NULL)
    
    A + t * v
  }
  
  ## ---------------------------------------------------------
  ## 1. PD (perpendicular distance from Point_perc to EPC)
  ## ---------------------------------------------------------
  
  ints <- lapply(seq_len(nrow(EPC) - 1), function(i)
    intersect_segment_plane(EPC[i, ], EPC[i + 1, ], Point_perc, u)
  )
  
  ints <- Filter(Negate(is.null), ints)
  if (!length(ints)) {
    return(list(
      pd_digital = NA_real_,
      pd_point   = c(NA, NA, NA),
      max_pd     = NA_real_,
      IPC_point  = c(NA, NA, NA),
      EPC_point  = c(NA, NA, NA)
    ))
  }
  
  ints_mat <- do.call(rbind, ints)
  dists <- sqrt(rowSums((ints_mat - Point_perc)^2))
  
  idx <- which.min(dists)
  PD  <- dists[idx]
  PD_point <- ints_mat[idx, ]   ## <-- PD endpoint
  
  
  ## ---------------------------------------------------------
  ## 2. MAX_PD (maximum perpendicular distance from interior curves to EPC)
  ## ---------------------------------------------------------
  
  Int_curves <- rbind(
    landmarks[34:43, ],
    landmarks[4:13, ]
  )
  
  Int_curves <- Morpho::resampleCurve(Int_curves, 300, open = TRUE)
  
  pd_values <- sapply(1:nrow(Int_curves), function(i) {
    
    P_int <- Int_curves[i, ]
    
    ints2 <- lapply(seq_len(nrow(EPC) - 1), function(j)
      intersect_segment_plane(EPC[j, ], EPC[j + 1, ], P_int, u)
    )
    
    ints2 <- Filter(Negate(is.null), ints2)
    if (!length(ints2)) return(NA_real_)
    
    ints2_mat <- do.call(rbind, ints2)
    dists2 <- sqrt(rowSums((ints2_mat - P_int)^2))
    
    min(dists2)
  })
  
  max_pd <- max(pd_values, na.rm = TRUE)
  
  ## Identify IPC_point (interior point producing max_pd)
  idx_max <- which.max(pd_values)
  IPC_point <- Int_curves[idx_max, ]
  
  ## Recompute intersections for this IPC point to get EPC_point
  P_int <- IPC_point
  
  ints2 <- lapply(seq_len(nrow(EPC) - 1), function(j)
    intersect_segment_plane(EPC[j, ], EPC[j + 1, ], P_int, u)
  )
  
  ints2 <- Filter(Negate(is.null), ints2)
  
  if (!length(ints2)) {
    EPC_point <- c(NA, NA, NA)
  } else {
    ints2_mat <- do.call(rbind, ints2)
    dists2 <- sqrt(rowSums((ints2_mat - P_int)^2))
    EPC_point <- ints2_mat[which.min(dists2), ]
  }
  
  ### ---------------------------------------------------------
  ### 9. BOX_PD (perpendicular extension distance)
  ### ---------------------------------------------------------
  
  ## Start by getting the longax data
  d_longax_pd <- sapply(1:nrow(EPC), function(i) {
    as.numeric(dist(rbind(Point_perc, EPC[i, ])))
  })
  
  idx_longax_pd <- which.max(d_longax_pd)
  
  longax_pd       <- d_longax_pd[idx_longax_pd]
  longax_pd_point <- EPC[idx_longax_pd, ]
  
  # Extend axial line to long-axis length
  axial_vec  <- PD_point - Point_perc
  axial_unit <- axial_vec / sqrt(sum(axial_vec^2))
  
  extended_point <- Point_perc + axial_unit * longax_pd
  
  # Resample line between axial_point and extended_point
  line_pts <- rbind(extended_point, PD_point)
  line_rs  <- Morpho::resampleCurve(line_pts, 200, open = TRUE)
  
  # Find resampled point closest to long-axis point
  d_to_longax <- apply(line_rs, 1, function(p) {
    as.numeric(dist(rbind(p, EPC_point)))
  })
  
  idx_box <- which.min(d_to_longax)
  box_pd_point <- line_rs[idx_box, ]
  
  box_pd <- as.numeric(dist(rbind(Point_perc, box_pd_point)))
  
  ## ---------------------------------------------------------
  ## RETURN
  ## ---------------------------------------------------------
  
  return(list(
    pd_digital = PD,
    pd_point   = PD_point,
    max_pd     = max_pd,
    IPC_point  = IPC_point,
    EPC_point  = EPC_point,
    box_pd     = box_pd,
    box_pd_point = box_pd_point
  ))
  
}



pd_measures <- data.frame(
  squid = character(),
  pd_digital = numeric(),
  pd_max = numeric(),
  pd_box = numeric()
)

##### Calculate for the complete set of landmarks ####
for (i in unique(landmarks$squid__squid)) {
  landmarks2 <- landmarks %>% 
    filter(squid__squid == i) %>%
    select(matches("x|y|z"))
  
  results_measures <- compute_PD(landmarks2)
  
  tem_data <- data.frame(
    squid        = i,
    pd_digital   = results_measures$pd_digital,
    pd_max = results_measures$max_pd,
    box_pd = results_measures$box_pd
  )
  
  pd_measures <- rbind(pd_measures, tem_data)
}


Digital_data <- merge(Digital_data, pd_measures, by = "squid")

rm(list = setdiff(ls(), c("Data", "Data0", 
                          "Flakes_GPA", 
                          "Digital_data", "landmarks")))
