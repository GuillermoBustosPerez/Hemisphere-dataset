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

 

## **Overview of the experiments.**

 

## **Structure of the repository**

The repository is organized into [six main folders](Repository-Data),
each grouping related components of the workflow in a clear and
functional layout. Together, these folders separate extensive
documentation, landmark data, surface‑mesh routines, processing scripts,
and output files, creating an orderly framework for managing the
repository contents and supporting reproducible analysis.

1)  The [docs](Repository-Data/docs) folder contains the documentation
    required to understand the repository structure, the landmarking
    protocol, and the variables included in the datasets. It also
    includes the ViewBox template used for landmark placement
    (Glass-flakes-surfaces.vbrx).  
    The file
    [naming_and_common_variables](Repository-Data/docs/naming_and_common_variables.md)
    documents the naming conventions used throughout the repository,
    including flake and core identifiers, detachment numbering,
    flake-type classifications, and the variables shared by the manual
    and digital datasets.  
    The file
    [manual_variables](Repository-Data/docs/manual_variables.md)
    provides a description of each manually recorded variable, including
    recording protocols, measurement units, and variable definitions.  
    The file
    [digital_variables](Repository-Data/docs/digital_variables.md)
    detailed documentation for all digitally extracted variables. For
    each variable, the documentation includes its description, unit of
    measurement, the landmarks and landmark indices used in the
    calculation, and direct links to the corresponding R or Python
    functions that implement the computation. This file serves as the
    primary reference for understanding and reproducing the
    landmark-based digital measurements included in the repository.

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

 

## **Versioning.**

The use of 3D meshes and landmark data creates opportunities to
continuously develop, test, and refine new variables and analytical
routines for lithic studies, while also facilitating the incorporation
of additional mechanically produced flakes as they become available. For
this reason, the repository has been designed as a dynamic resource that
follows the FAIR principles and employs a three‑level versioning system.

**Minor updates** correspond to small modifications that do not affect
the structure of the dataset, such as correcting typographical errors,
reorganizing tables, or optimizing scripts and functions.

**Intermediate updates** involve the expansion or reorganization of
existing experimental collections and may include the addition of new
variables derived from landmarks or 3D meshes.

**Major updates** correspond to substantial changes in repository
structure and the integration of datasets generated through new
experimental programs. This versioning strategy ensures both long‑term
stability and the continued growth of the repository as new data and
analytical tools become available.

 

## **Citation.**

The repository is currently maintained as a private GitHub repository.
Upon acceptance of the manuscript, it will be deposited in Zenodo and
assigned a persistent DOI, ensuring long‑term accessibility and citation
of the dataset.

</div>
