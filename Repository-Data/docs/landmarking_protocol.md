# Landmarking protocol


## **Summary of landmarking protocol**

- Software for landmarking: ViewBox v4.1.5.2

- Total number of landmarks: 543

- Fixed landmarks: 3.

  - Point of percussion (1).

  - Left platform lateral (2).

  - Right platform lateral (3).

- Curve landmarks: 140.

  - Left Interior Platform Outline (4 to 13).

  - Exterior Platform Outline (14 to 33).

  - Right Interior Platform Outline (34 to 43).

  - Flake Edge Landmarks (44 to 143).

- Surface landmarks: 400.

  - Platform surface (144 to 243).

  - Ventral surface (244 to 393).

  - Dorsal surface (394 to 543).

 

## **Description of the landmarking protocol**

All flakes in the experimental collection were landmarked following a
standardized protocol (Figure 1). Landmark placement was performed in
ViewBox v4.1.5.2, ensuring consistent annotation across specimens.

Three fixed landmarks were used. Their order of placement is: the point
of percussion, left lateral point of the platform, and the right lateral
point of the platform.

A total of 140 landmarks where employed to digitize the perimeter of the
platform and the flake edge. All landmarks are placed equidistantly and
following a clockwise direction.  
The perimeter of the platform was captured through three curves. The
first curve placed is the *left interior platform curve*, consisting of
10 points starting at the point of percussion and ending at the left
platform lateral. The second curve placed is the *exterior platform
curve* consisting of 20 landmarks starting at the left platform lateral,
and ending at the right platform lateral. The last curve placed is the
*right interior platform curve*, consisting of 10 points starting at the
right platform lateral and ending at the point of percussion.

Flake edge morphology was recorded using 100 equidistant landmarks
distributed along the entire edge. The flake edge curve starts at the
left platform lateral and ends at the right platform lateral.

Additional surface detail was captured through 100 landmarks placed on
the platform surface and 300 landmarks distributed across the dorsal and
ventral surfaces (150 each). Together, this landmarking scheme provides
a high‑resolution geometric representation of each flake, enabling
detailed morphometric analyses and supporting reproducible digital
workflows.

![](../../images/E3050-8_landmarks.png)

 

## **Overview of csv files containing landmarks coordinates**

All landmark coordinates are stored in the [Landmarks](../Landmarks)
folder and are available in two complementary formats to facilitate both
large‑scale analyses and individual specimen inspection.

The file
[Hemisphere-flakes-landmarks.csv](../Landmarks/Hemisphere-flakes-landmarks.csv)
contains the complete landmark dataset for all mechanically produced
flakes in a single table. The column \*squid\_\_squid\* corresponds to
the unique flake identifier. The column *lm_no* stores the landmark
index, while *Landmark* specifies the landmark group or digitized
anatomical feature. The columns x, y, and z contain the
three‑dimensional coordinates of each landmark.

 

``` r
library(tidyverse)
all_landmarks <- read.csv("../Landmarks/Hemisphere-flakes-landmarks.csv")
head(all_landmarks) %>% kableExtra::kable()
```

<div id="tbl-head_all_lmks">

Table 1: Example of the table containing all landmarks of the
mechanically produced flakes

<div class="cell-output-display">

| squid\_\_squid | lm_no | Landmark | x | y | z |
|:---|---:|:---|---:|---:|---:|
| E3050-10 | 1 | Point of percussion | 2.981500 | -0.143200 | 10.30970 |
| E3050-10 | 2 | Left platform side | -3.386000 | 13.696200 | 8.51370 |
| E3050-10 | 3 | Right platform side | 4.577200 | -7.744200 | 9.94910 |
| E3050-10 | 4 | Left Interior Platform Outline | 2.981500 | -0.143200 | 10.30970 |
| E3050-10 | 5 | Left Interior Platform Outline | 2.439555 | 1.588315 | 10.27134 |
| E3050-10 | 6 | Left Interior Platform Outline | 2.132067 | 3.292187 | 10.42528 |

</div>

</div>

 

For users interested in individual specimens, the subfolder
[one-csv-per-flake](../Landmarks/one-csv-per-flake.) contains separate
csv files for each flake. These files store the complete landmark
configuration for a single specimen, allowing direct access without
filtering the full dataset.
