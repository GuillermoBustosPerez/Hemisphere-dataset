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

1)  The Tables folder contains three tabular datasets.
    “Hemi_manual_data.csv” stores only manually recorded measurements,
    while Hemi_digital_data.csv contains exclusively digitally extracted
    variables. “Hemi_unified_data.csv” integrates both sources into a
    single table, providing a consolidated dataset for downstream data
    processing. The scanns_metadata contains all information relative to
    scan quality.

 

![](images/repository_structure.png)

 

## **Extended description of the extracted digital variables**

- **Platform width.** Linear distance in mm from landmark 2 (left
  lateral of the platform) to landmark 3 (right lateral of the
  platform). Landmarks 2 and 3 are used.

- **Platform depth.** Linear distance originating at the point of
  percussion (landmark 1) and extending perpendicular to the vector
  formed by platform width (from landmark 2 to landmark 3). This
  perpendicular line intersects the closest point on the exterior
  platform curve, which has been resampled to 300 equidistant landmarks.

- **Maximum platform depth.** Greatest perpendicular distance (relative
  to platform width) between the interior platform curves and the
  exterior platform curve. Both the interior curves and the exterior
  platform curve are resampled to 300 equidistant points.

- **Box platform depth.** Identifies the most distant point on the
  exterior platform curve and extends the platform‑depth vector
  accordingly. The platform‑depth vector, which is perpendicular to
  platform width, is then extended until it forms a 90º angle with this
  selected exterior‑curve point. The new length of platform depth,
  measured from the point of percussion to the extended point is
  calculated.

</div>
