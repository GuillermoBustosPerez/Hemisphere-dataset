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

All landmarks coordinates are stored in the [Landmarks](../Landmarks)
folder. This folder provides the coordinates in tow manners.

First, the
[Hemisphere-flakes-landmarks.csv](../Landmarks/Hemisphere-flakes-landmarks.csv)
file provides all landmarks of all flakes in a single csv file.

The Landmarks folder includes the Hemisphere-flakes-landmarks.csv file,
which stores all landmark coordinates for the mechanically produced
flakes. Each entry specifies the flake identifier, landmark index,
landmark group, and its x, y, and z coordinates. A subfolder named
one-csv-per-flake contains individual files for each flake, allowing
direct access to their corresponding landmark configurations.
