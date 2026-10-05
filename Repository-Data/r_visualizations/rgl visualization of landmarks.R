library(Rvcg); library(tidyverse)
library(rgl); library(Morpho)

# Primary flakes
"E3070-5"
"E3087-2"

# secondary flakes
"E3083-12"

# tertiary flakes
"E3050-8"
"E3086-22"
"E3086-25"

mesh_path <- "Repository-Data/flakes_3D_plys"
ID.Mesh <- "E3050-8"
all_flakes <- read.csv("Repository-Data/Landmarks/Hemisphere-flakes-landmarks.csv")

#### Load mesh #####
tmesh <- Morpho::file2mesh(
  paste0(mesh_path, "/", ID.Mesh, ".ply"))
tmesh <- vcgUpdateNormals(tmesh)

#### Load points and add names ####
Points <- all_flakes %>% 
  filter(squid__squid == ID.Mesh)

Points$Landmarks = "Fixed"
Points$Landmarks[4:13] = "Left Interior Curve"
Points$Landmarks[14:33] = "Exterior Curve"
Points$Landmarks[34:43] = "Right Interior Curve"
Points$Landmarks[44:143] = "Edge"
Points$Landmarks[144:243] = "Platform surface"
Points$Landmarks[244:393] = "Ventral surface"
Points$Landmarks[394:543] = "Dorsal surface"

Points <- Points %>% 
  mutate(Landmarks = factor(Landmarks, 
                            levels = c("Fixed", 
                                       "Left Interior Curve",
                                       "Exterior Curve", "Right Interior Curve",
                                       "Edge", "Platform surface", "Ventral surface",
                                       "Dorsal surface")))

lm_colors <- c(
  "red",
  "lightskyblue",
  "purple",
  "gold",
  "blue",
  "brown",
  "limegreen",
  "deeppink4"
)
names(lm_colors) <- levels(Points$Landmarks)
colnames(Points)
coords <- as.matrix(Points[, c("x", "y", "z")])

open3d()
bg3d("white")

# Remove all lights and add uniform ambient light
clear3d(type = "lights")
light3d(ambient = "white", diffuse = "white", specular = "black")

# Draw mesh with no specular reflection
shade3d(
  tmesh,
  color = "grey85",
  specular = "black",   # removes shiny highlights
  shininess = 0,        # disables specular exponent
  alpha = 1
)

# Sphere radius
lm_radius = 0.3

for (grp in levels(Points$Landmarks)) {
  
  idx <- which(Points$Landmarks == grp)
  
  spheres3d(
    coords[idx, ],
    radius = lm_radius,
    color  = lm_colors[grp],
    alpha  = 1,
    polygon_offset = c(1, 1)
  )
}
