# **Hemisphere data set**

## **General Information**

**Authors:**

- Guillermo Busto-Pérez $`^{1,2,3}`$  
- Shannon P. McPherron $`^{1}`$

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

 

## **Citation**

The current repository is under evaluation for publication at
*Scientific Data*. For review and transparency, the repository has been
published at Zenodo. Pending review and acceptance of the manuscript, we
ask that the Zenodo repository (with a persistent DOI) is cited:

`Bustos-Pérez, G., & McPherron, S. P. (2026). GuillermoBustosPerez/Hemisphere-dataset: Hemisphere v1.0.0 (Version v.1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.24828902`

 

## **Overview of the experiments**

All flakes were produced using the mechanical flaking machine known
“Igor” ([Dibble and Rezek
2009](#ref-dibbleIntroducingNewExperimental2009); [Li et al.
2023](#ref-liSynthesisDibbleControlled2023)). This machine is composed
of a pneumatic cylinder filled by compressed air. The pneumatic cylinder
is attached to a rod assembly with a steel hammer tip. On activation,
the rod assembly extends downwards, hitting the glass core located below
and mimicking the “follow through” action of a flint knapper. The hammer
is beveled to a flat tip as described in previous experimental set ups.
We used hemisphere, optically clear K9 glass cores commercially
available from Schreiber glass. These half hemisphere cores have two
surfaces: a flat surface roughly corresponding to the equator of the
sphere with a diameter of 6, 8 or 10 cm (this surface serves as the
percussion surface); and the curved exterior surface of the sphere, from
which the flakes were detached. Despite being industrially manufactured,
there is some variability in the initial size and weight of both types
of cores. On average, the 6 cm diameter cores weighed 125.18 ± 7.68 g
and had an average height of 2.6 ± 0.1 cm; the 8 cm diameter cores
weighed 277.64 ± 9.31 g and had an average height of 3.6 ± 0.1 cm; and
the 10 cm diameter cores weighed and average of 561.75 ± 17.37g and had
an average height of 4.65 ± 0.2 cm.

 

![](images/detachment_flake.png)

 

To standardize flake production, core holders were designed in FreeCAD
1.0 (<https://www.freecad.org/>) and 3D‑printed. For each core size, one
holder was designed to maintain a horizontal orientation, providing an
AOB of 0°, whereas a second holder was designed to provide an AOB of
20°. Three C‑clamps and a rectangular metal spacer were used to evenly
press and immobilize the core, with a piece of leather placed between
the metal spacer and the glass to cushion and improve pressure
distribution.

 

## **3D scanning**

Flakes detached from glass cores are transparent, resulting in a surface
not suited for structured light scanners. Because of this, prior to
scanning, each flake was coated with a thin layer of acrylic paint to
create an opaque and stable surface suitable for structured‑light
acquisition. This coating is of long‑term durability and preserves the
diagnostic features of the conchoidal fracture, including the point of
percussion, bulb, ripples, and erailleur scars. The resulting matte
finish allowed the scanner to capture fine‑scale surface morphology
without interference from transparency or reflectivity.

All flakes were scanned using an Artec Micro II structured‑light
scanner. This workflow produced high‑density 3D meshes that capture
fine‑scale surface morphology, including platform features, edge
irregularities, and dorsal scar patterns. The Artec Micro II provides
automated turntable rotation and fixed optical geometry, which ensured
consistent acquisition conditions across specimens and minimized
operator‑driven variability. Each scan was processed using the
manufacturer’s software to align frames, remove noise, and generate
watertight meshes suitable for geometric morphometric analysis. The
resulting models form the core digital record of the experimental
collection and serve as the basis for subsequent landmarking,
measurement extraction, and reproducible analytic workflows. The meshes
were subsequently decimated to 200,000 faces using the Rvcg ([Schlager
2017](#ref-schlagerMorphoRvcgShape2017)) package v.0.25. A small number
of meshes required Poisson surface reconstruction in CloudCompare due to
problems in normal estimation during scanning. These meshes were
subsequently decimated and subjected to the same quality-control
procedures as the remainder of the collection.

 

## **Structure of the repository**

The repository is organized into [six main folders](Repository-Data),
each grouping related components of the workflow in a clear and
functional layout. Together, these folders separate extensive
documentation, landmark data, surface‑mesh routines, processing scripts,
and output files, creating an orderly framework for managing the
repository contents and supporting reproducible analysis.

1)  The [docs](Repository-Data/docs) folder contains the documentation
    required to understand the repository structure.  
    The
    [landmarking_protocol](Repository-Data/docs/landmarking_protocol)
    provides detailed documentation of the landmarking workflow,
    including the number and organization of landmarks, their order of
    placement, and the structure used to store landmark coordinates
    within the CSV files. It also includes the ViewBox template used for
    landmark placement (Glass-flakes-surfaces.vbrx).  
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

 

## **Versioning**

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

 

## **References**

</div>

<div id="refs" class="references csl-bib-body hanging-indent"
entry-spacing="0" line-spacing="2">

<div id="ref-dibbleIntroducingNewExperimental2009" class="csl-entry">

Dibble, H. L., & Rezek, Z. (2009). Introducing a new experimental design
for controlled studies of flake formation: Results for exterior platform
angle, platform depth, angle of blow, velocity, and force. *Journal of
Archaeological Science*, *36*(9), 1945–1954.
<https://doi.org/10.1016/j.jas.2009.05.004>

</div>

<div id="ref-liSynthesisDibbleControlled2023" class="csl-entry">

Li, L., Lin, S., McPherron, S. P., Abdolahzadeh, A., Chan, A.,
Dogandžić, T., et al. (2023). A Synthesis of the Dibble et al.
Controlled Experiments into the Mechanics of Lithic Production. *Journal
of Archaeological Method and Theory*, *30*(4), 1284–1325.
<https://doi.org/10.1007/s10816-022-09586-2>

</div>

<div id="ref-schlagerMorphoRvcgShape2017" class="csl-entry">

Schlager, S. (2017). Morpho and Rvcg – Shape Analysis in R. In G. Zheng,
S. Li, & G. Székely (Eds.), *Statistical Shape and Deformation Analysis*
(pp. 217–256). Elsevier.
<https://doi.org/10.1016/B978-0-12-810493-4.00011-0>

</div>

</div>
