
# Tire Stud Detection Using MATLAB

## 1. Objective

The objective of this assignment is to develop a MATLAB
script that detects metal studs on tires and classifies
them as studded or non-studded tires.

The method combines image preprocessing, intensity
thresholding, morphological operations and
connected-component analysis.

## 2. Input Images

Two tire images are used to evaluate the detection method.

| Studded tire | Summer tire |
|---|---|
| ![Studded tire](studded_tire.jpeg) | ![Summer tire](summer_tire.jpg) |

## 3. Image Processing Pipeline

### 3.1 Reading and Resizing

Both images are loaded using `imread` and resized to
50% of their original dimensions using `imresize`.

Resizing reduces the number of pixels and computational
requirements for subsequent processing.

### 3.2 Grayscale Conversion

The images are converted to grayscale using `rgb2gray`.
Pixel intensities are converted to double precision
within the range of 0 to 1 using `im2double`.

This simplifies the separation of dark rubber from
bright metal regions.

### 3.3 Tire Mask Creation

An intensity threshold of 0.5 is used to separate
the dark tire from the brighter background.

Small unwanted regions are removed using `bwareaopen`.
Morphological closing is applied to close small gaps,
and the largest connected region is retained using
`bwareafilt`.

Enclosed holes are filled using `imfill` to include
bright regions inside the tire mask.

### 3.4 Candidate Stud Detection

Pixels with intensity values greater than 0.7 are
selected as potential metal studs.

A logical AND operation restricts the bright-pixel
detection to the tire region.

### 3.5 Morphological Cleaning

Connected regions containing fewer than three pixels
are removed to reduce unwanted noise.

Morphological closing with a disk-shaped structuring
element and hole filling are applied to improve the
candidate mask.

### 3.6 Connected-Component Analysis

The `bwconncomp` function identifies individual
connected regions using eight-pixel connectivity.

The `regionprops` function measures the following
geometric properties:

- Area
- Perimeter
- Eccentricity
- Centroid

Circularity is calculated using:

C = 4*pi*A/P^2

where A represents the area and P represents the
perimeter of the connected component.

### 3.7 Filtering and Counting

The connected components are filtered according to
their size and shape.

| Parameter | Value |
|---|---:|
| Minimum area | 4 pixels |
| Maximum area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |

Components satisfying all four conditions are added
to the final detection mask and counted as potential
metal studs.

### 3.8 Tire Classification

The classification is based on the number of
accepted stud candidates.

- More than 10 candidates: STUDDED TIRE
- 10 or fewer candidates: NON-STUDDED TIRE

Stud density is also calculated by dividing the
detected stud count by the tire area in pixels.

If no tire region is detected, the program reports
a detection failure.

### 3.9 Final Visualization

The final results are displayed using a compact
three-panel layout:

1. Input tire image
2. Binary candidate stud mask
3. Final detection result

Unnecessary background is cropped for visualization
purposes without affecting the detection process.

Accepted stud candidates are highlighted using green
boundaries and center markers.

The final classification and detected stud count
are displayed above the detection result.

## 4. Detection Parameters

| Parameter | Value |
|---|---:|
| Image resizing factor | 0.5 |
| Tire intensity threshold | 0.5 |
| Stud brightness threshold | 0.7 |
| Tire mask closing radius | 3 pixels |
| Candidate closing radius | 1 pixel |
| Minimum candidate area | 4 pixels |
| Maximum candidate area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |
| Classification threshold | 10 |

## 5. Results

### 5.1 Studded Tire

![Studded tire result](results/studded_tire_result.png)

### 5.2 Summer Tire

![Summer tire result](results/summer_tire_result.png)

### 5.3 Numerical Results

The program calculates and displays:

- Tire area
- Number of candidate components
- Number of accepted stud candidates
- Stud density
- Final classification

The numerical results are automatically exported
to a CSV file.

[View detection summary](results/detection_summary.csv)

## 6. Relation to Digital Signal Processing

Image resizing is a spatial resampling operation
that reduces the number of image pixels.

Grayscale conversion simplifies the image into
a single intensity signal.

Thresholding separates pixels according to their
intensity values, while morphological operations
modify the structure of binary image regions.

Connected-component analysis extracts geometric
features that support automatic image classification.

## 7. Limitations and Possible Improvements

The detection method uses fixed intensity and
geometric thresholds. Its performance may depend
on image resolution, lighting conditions, reflections
and tire orientation.

Bright reflections may be incorrectly identified
as metal studs, while small or dark studs may be
missed.

Possible improvements include adaptive thresholding,
local contrast enhancement and testing with a larger
collection of tire images.

## 8. Conclusion

This assignment demonstrates how image preprocessing,
thresholding, morphological operations and geometric
feature extraction can be combined to develop an
automatic tire classification system.

The method provides a simple approach to detecting
potential metal studs and visualizing the classification
results using MATLAB.

## 9. Software and Tools

- MATLAB Online
- Image Processing Toolbox
- GitHub

## 10. Project Files

- tire_stud_detector.m
- studded_tire.jpeg
- summer_tire.jpg
- README.md
- results/studded_tire_result.png
- results/summer_tire_result.png
- results/detection_summary.csv

## 11. How to Run

1. Download the MATLAB script and both input images.
2. Place the files in the same MATLAB folder.
3. Open `tire_stud_detector.m`.
4. Run the script.
5. Review the detection figures and numerical results.
6. Open the results folder to access the exported files.
