# **Hemisphere data set**

## **General Information**

**Authors:**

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

The repository is organized into [six main folders](Repository-Data),
each grouping related components of the workflow in a clear and
functional layout. Together, these folders separate extensive
documentation, landmark data, surface‑mesh routines, processing scripts,
and output files, creating an orderly framework for managing the
repository contents and supporting reproducible analysis.

1)  The [docs](Repository-Data/docs) folder contains detail
    documentation on the landmarking protocol (including the View Box
    template for landmarking named Glass-flakes-surfaces.vbrx) and
    variables conforming the tables. The file
    [digital_variables](Repository-Data/docs/digital_variables.md)
    provides an extensive description of each of the digital variables
    calculated, including units of measurement, and landmarks names and
    indexing.

2)  The [Tables](Repository-Data/Tables) folder contains three tabular
    datasets. “Hemi_manual_data.csv” stores only manually recorded
    measurements, while Hemi_digital_data.csv contains exclusively
    digitally extracted variables. “Hemi_unified_data.csv” integrates
    both sources into a single table, providing a consolidated dataset
    for downstream data processing. The scanns_metadata contains all
    information relative to scan quality.

3)  The [Landmarks](Repository-Data/Landmarks) folder includes the
    Hemisphere-flakes-landmarks.csv file, which stores all landmark
    coordinates for the mechanically produced flakes. Each entry
    specifies the flake identifier, landmark index, landmark group, and
    its x, y, and z coordinates. A subfolder named one-csv-per-flake
    contains individual files for each flake, allowing direct access to
    their corresponding landmark configurations.

 

![](images/repository_structure.png)

 

4)  The folder [flakes_3D_plys](Repository-Data/flakes_3D_plys) contains
    all decimated flake scans in binary‑encoded .ply format. Each file
    is named according to the flake ID, providing a consistent link
    between the 3D geometry and the associated landmark data.

5)  The [r-python](Repository-Data/r-python%20functions) functions
    folder stores all R and Python (in their respective language format
    files) routines used to compute the digital variables derived from
    the 3D landmarks.

6)  Folder [r-visualizations](Repository-Data/r-visualizations) contains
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

 

</div>
