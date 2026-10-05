# **Hemisphere data set**

## **General Information**

**Authors:**:

- Guillermo Busto-Pérez $`^{1,2,3}`$  
- Shannon Patrick McPherron $`^{1}`$

$`^1`$ Departament of Human Origins, Max Planck Institute for
Evolutionary Anthropology, Leipzig, Germany. Email:
<guillermo.willbustos@gmail.com>;  
$`^2`$ Institut Català de Paleoecologia Humana i Evolució Social
(IPHES-CERCA), Zona Educacional 4, Campus Sescelades URV (Edifici W3),
43007 Tarragona, Spain.  
$`^3`$ Universitat Rovira i Virgili, Departament d’Història i Història
de l’Art, Avinguda de Catalunya 35, 43002 Tarragona, Spain

**Corresponding Author**:

- Guillermo Bustos-Pérez  
- <guillermo.willbustos@gmail.com>  
- ORCID: 0000-0002-1089-818X

## **Description**

<div align="justify">

**Dataset language:** english

**Abstract**

The Hemisphere repository is introduced as a comprehensive collection of
data generated through mechanical flaking experiments. It compiles
multiple data formats, including 3D meshes obtained through scanning,
coordinate files produced by landmarking each flake, and three
accompanying data tables that contain basic experimental information,
manually recorded measurements, and digitally extracted variables
derived from the landmarks. The repository also provides the code and
functions used to compute these digital variables. Many of these
digitally calculated variables correspond to standard metrics in lithic
analysis, while others have been difficult to implement in practice due
to the challenges of manual recording. Beyond its relevance for studies
of flake formation and the relationships among flake features, the
repository offers a framework in which landmarks and extraction code
produce high‑precision measurements. This contributes directly to
expanding and scaling the extraction of lithic attributes and improving
the reproducibility of lithic analysis.

## **Access information**

**License:**  
The following data and code is publish under a Non Commercial 4.0
International (CC BY-NC 4.0) license. For more details, see the
[**License**](License.md) file.

 

## **Structure of the repository**

The repository is organized into [five main folders](Repository-Data),
each grouping related components of the workflow in a clear and
functional layout. Together, these folders separate landmark data,
surface‑mesh routines, processing scripts, and output files, creating an
orderly framework for managing the repository contents and supporting
reproducible analysis.

1)  The [Tables](Repository-Data/Tables) folder contains three tabular
    datasets. “Hemi_manual_data.csv” stores only manually recorded
    measurements, while Hemi_digital_data.csv contains exclusively
    digitally extracted variables. “Hemi_unified_data.csv” integrates
    both sources into a single table, providing a consolidated dataset
    for downstream data processing. The scanns_metadata contains all
    information relative to scan quality.

2)  The [Landmarks](Repository-Data/Landmarks) folder includes the
    Hemisphere-flakes-landmarks.csv file, which stores all landmark
    coordinates for the mechanically produced flakes. Each entry
    specifies the flake identifier, landmark index, landmark group, and
    its x, y, and z coordinates. A subfolder named one-csv-per-flake
    contains individual files for each flake, allowing direct access to
    their corresponding landmark configurations.

 

![](images/repository_structure.png)

 

3)  The folder [flakes_3D_plys](Repository-Data/flakes_3D_plys) contains
    all decimated flake scans in binary‑encoded .ply format. Each file
    is named according to the flake ID, providing a consistent link
    between the 3D geometry and the associated landmark data.

4)  The [r-python](Repository-Data/r-python%20functions) functions
    folder stores all R and Python (in their respective language format
    files) routines used to compute the digital variables derived from
    the 3D landmarks.

5)  Folder [r-visualizations](Repository-Data/r-visualizations) contains
    R code used to generate Rvcg visualizations of the digitized
    landmarks and the computed variables. These scripts support
    graphical inspection of landmark placement, surface geometry, and
    derived morphometric outputs.

 

## **Manually recorded data variables.**

- **Platform depth (PD).** Measured with a digital caliper (precision of
  0.01 mm) from the point of percussion to the exterior surface of the
  platform immediate opposite.

- **Platform width (PW).** Measured with a digital caliper (precision of
  0.01 mm) from one lateral extremity of the platform edge to the other.

- **Flake length.** Measured with a digital caliper (precision of
  0.01 mm) from the point of percussion to the most distal point on the
  flake edge.

- **Flake width.** Measured with a digital caliper (precision of
  0.01 mm) at the midpoint of the length axis of the flake and
  perpendicular to it.

- **Flake thickness.** Measured with a digital caliper (precision of
  0.01 mm) at the midpoint of the length axis of the flake.

- **Maximum flake thickness.** Measured with a digital caliper
  (precision of 0.01 mm) at any point of the flake.

- **Flake mass.** Measured with a digital scale (precision of 0.01 g).

 

## **Extended description of the extracted digital variables**

- **Platform width.** Linear distance in mm from landmark 2 (left
  lateral of the platform) to landmark 3 (right lateral of the
  platform).

  - Index of landmarks used: 2 and 3.  
  - Function:
    [pw_digital](Repository-Data/r-python%20functions/pw_digital.R)

- **Platform depth.** Linear distance originating at the point of
  percussion (landmark 1) and extending perpendicular to the vector
  formed by platform width (from landmark 2 to landmark 3). This
  perpendicular line intersects the closest point on the exterior
  platform curve, which has been resampled to 300 equidistant landmarks.

  - Index of landmarks used: 1, 2, 3 and 14 to 33.  
  - Function:
    [pd-digital](Repository-Data/r-python%20functions/pd-digital.R)

- **Maximum platform depth.** Greatest perpendicular distance (relative
  to platform width) between the interior platform curves and the
  exterior platform curve. Both the interior curves and the exterior
  platform curve are resampled to 300 equidistant points.

  - Index of landmarks used: 1, 2, 3 and 14 to 33.  
  - Function:
    [pd-digital](Repository-Data/r-python%20functions/pd-digital.R)

- **Box platform depth.** Identifies the most distant point on the
  exterior platform curve and extends the platform‑depth vector
  accordingly. The platform‑depth vector, which is perpendicular to
  platform width, is then extended until it forms a 90º angle with this
  selected exterior‑curve point. The new length of platform depth,
  measured from the point of percussion to the extended point is
  calculated.

  - Index of landmarks used: 1, 2, 3 and 14 to 33.  
  - Function:
    [pd-digital](Repository-Data/r-python%20functions/pd-digital.R)

- **Platform Surface Interior Angle (PSIA)(McPherron et al. 2020)**.
  Calculated as the angle formed by the point of percussion (landmark 1)
  and the two platform lateral landmarks (landmarks 2 and 3).

  - Index of landmarks used: 1, 2 and 3.  
  - Function: [psia](Repository-Data/r-python%20functions/psia.R)

- **Platform perimeter.** Calculated as the area enclosed by the convex
  hull defined by the three platform curve segments, which include the
  left interior curve, the right interior curve, and the exterior
  platform curve. This approach uses the full perimeter geometry to
  provide a measurement of platform size that is independent of platform
  topography and captures the overall extent of the platform surface.

  - Index of landmarks used: 4 to 43.  
  - Function:
    [platform-perimeter](Repository-Data/r-python%20functions/platform-perimeter.R)

- **Fracture angle.** calculated by deriving two vectors from the
  landmark configuration, each obtained through a PCA regression on its
  respective set of landmarks. One vector is computed from the
  platform‑perimeter landmarks, and the second from the edge landmarks.
  The angle formed at the intersection of these PCA‑derived vectors
  provides the fracture angle.

  - Index of landmarks used: 4 to 43, and 44 to 143.  
  - Function:
    [fracture-angle](Repository-Data/r-python%20functions/fracture-angle.R)

- **Bilateral Platform Angle (BPA).** A modified version of the original
  proposal(Pop et al. 2017), it is calculated using three vectors
  derived from the landmark configuration. The first corresponds to
  platform depth and originates at the point of percussion. The second
  vector extends from the left platform landmark to the tenth landmark
  along the left side of the edge, and the third extends from the right
  platform landmark to the tenth landmark along the right side of the
  edge. BPA is defined as the average of the angles formed between the
  platform‑depth vector and each of the two edge vectors.

  - Index of landmarks used: 1, 2, 3; 14 to 33; and 53 and 134.  
  - Function: [bpa](Repository-Data/r-python%20functions/bpa.R)

- **Edge length.** Calculated as the sum of the linear distances between
  each pair of consecutive landmarks that define the edge curve. This
  produces a continuous measurement of edge extent based directly on the
  ordered 3D landmark sequence.

  - Index of landmarks used: 44 to 143.  
  - Function:
    [edge_length](Repository-Data/r-python%20functions/edge_length.R)

- **Mean absolute curvature (MAC) of the edge.** Calculated by first
  fitting a best‑fit PCA 3D regression line to the edge landmarks. For
  each landmark, its perpendicular distance to this PCA line is
  computed, producing a one‑dimensional deviation profile along the
  edge. The second difference of this profile is then calculated,
  capturing how much each landmark deviates from the local linear trend
  defined by its immediate neighbors. The mean of the absolute second
  differences provides a global measure of how non‑linear or sinuous the
  edge is, offering a rotation‑invariant descriptor of overall edge
  curvature.

  - Index of landmarks used: 44 to 143.  
  - Function:
    [edge-mean-absolute-curvature](Repository-Data/r-python%20functions/edge-mean-absolute-curvature.R)

- **Flake perimeter.** Computed by projecting all perimeter landmarks
  (edge curve and exterior platform curve) onto a best‑fit 2D plane
  derived from an SVD regression of the 3D coordinates. The projected
  points form a closed polygon whose area is calculated using the
  shoelace algorithm.

  - Index of landmarks used:14 to 33, and 44 to 143.  
  - Function:
    [flake-perimeter](Repository-Data/r-python%20functions/flake-perimeter.R)

- **Long-axis length.** Linear distance from the point of percussion to
  the furthest landmark along the edge curve. The edge is first
  resampled to 600 evenly spaced landmarks, and the maximum distance
  between landmark 1 and any of these resampled edge points is taken as
  the long‑axis length.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Axial length.** Defined as the linear distance from the point of
  percussion to the edge landmark that lies perpendicular to the
  platform width vector. The perpendicular direction is computed from
  the vector connecting the two platform‑width landmarks, and the axial
  length corresponds to the intersection between this perpendicular line
  and the closest point on the resampled edge curve.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Box length.** Defined by extending the axial‑length vector
  (perpendicular to the platform width vector) until it reaches a point
  that forms a 90º angle with the distal long‑axis point. The resulting
  measurement corresponds to the linear distance between the point of
  percussion and this extended intersection point.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Long-axis width**. A perpendicular line is defined at the midpoint
  of the long-axis vector, and the two edge landmarks it intersects
  (taken from the previously resampled 600‑point edge curve) are
  identified. Long‑axis width is the linear distance between these two
  intersection points.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Axial width.** Uses the same procedure than the long-axis width, but
  taking as a reference the axial length to generate the midpoint and
  corresponding perpendicular line.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Box width.** Uses the same procedure than the long-axis width, but
  taking as a reference the box length to generate the midpoint and
  corresponding perpendicular line.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Mean thickness.** Derived from the landmarks, it is calculated by
  pairing each dorsal‑surface landmark with its closest ventral‑surface
  counterpart, and the linear distance between the two is computed. This
  procedure yields 150 thickness values, and mean thickness corresponds
  to the average of these paired distances.

  - Index of landmarks used: 244 to 393; and 394 and 543.  
  - Function:
    [mean_and_max_thickness](Repository-Data/r-python%20functions/mean_and_max_thickness.R)

- **Maximum thickness.** Among the previously calculated 150 paired
  distances, maximum thickness corresponds to the largest value,
  representing the point of greatest dorsal–ventral separation across
  the flake.

- Index of landmarks used: 244 to 393; and 394 and 543.  

- Function:
  [mean_and_max_thickness](Repository-Data/r-python%20functions/mean_and_max_thickness.R)

- **Long-axis thickness.** Selects the closest dorsal ventral landmarks
  at the midpoint of the long-axis length, and calculates the distance
  between both of them.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Axial thickness**. Selects the closest dorsal ventral landmarks at
  the midpoint of the axial length, and calculates the distance between
  both of them.

- Index of landmarks used: 1, 2, 3; and 53 and 134.  

- Function:
  [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Box thickness.** Selects the closest dorsal ventral landmarks at the
  midpoint of the box length, and calculates the distance between both
  of them.

  - Index of landmarks used: 1, 2, 3; and 53 and 134.  
  - Function:
    [flake_measurements](Repository-Data/r-python%20functions/flake_measurements.R)

- **Platform surface area.** Uses the platform‑surface landmarks to
  reconstruct topography and calculate the surface area enclosed by the
  platform‑curve landmarks. The landmarks are first aligned using a
  PCA‑based rotation that centres the configuration and orients its
  principal axes to the XY plane. A triangulated mesh is then generated
  from the rotated points, and only triangles whose normals fall within
  a specified angular threshold toward +Z are retained. The area of this
  filtered mesh represents the platform surface area, incorporating the
  local topography captured by the platform surface landmarks.

  - Index of landmarks used: 4 to 43; and 144 to 243  
  - Function: [surface area platform dorsal
    ventral](Repository-Data/r-python%20functions/surface%20area%20platform%20dorsal%20ventral.py)

- **Surface area of the dorsal side**. Uses the same procedure as for
  platform surface area, but using the landmarks corresponding to the
  dorsal surface and flake edge.

- Index of landmarks used: 14 to 33; and 394 to 543  

- Function: [surface area platform dorsal
  ventral](Repository-Data/r-python%20functions/surface%20area%20platform%20dorsal%20ventral.py)

- **Surface area of the ventral side.** Uses the same procedure as for
  platform surface area, but using the landmarks corresponding to the
  ventral surface and flake edge.

- Index of landmarks used: 4 to 14, 34 to 43; and 244 to 393.  

- Function: [surface area platform dorsal
  ventral](Repository-Data/r-python%20functions/surface%20area%20platform%20dorsal%20ventral.py)

</div>
