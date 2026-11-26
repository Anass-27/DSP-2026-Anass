
# Tire Stud Detection Using MATLAB

## 1. Objective

The objective of this assignment is to develop a MATLAB
script that detects metal studs on tires and automatically
classifies them as studded or non-studded tires.

The project combines image preprocessing, intensity
thresholding, morphological operations and
connected-component analysis.

## 2. Input Images

Two tire images are used:

- studded_tire.jpeg
- summer_tire.jpg

| Studded tire | Summer tire |
|---|---|
| ![Studded tire](studded_tire.jpeg) | ![Summer tire](summer_tire.jpg) |

## 3. Image Processing Pipeline

### 3.1 Image Reading and Resizing

Both images are loaded using imread and resized to 50%
of their original dimensions using imresize.

Resizing reduces the number of pixels and computational
requirements.

### 3.2 Grayscale Conversion

The images are converted to grayscale using rgb2gray.
The pixel intensities are normalized between 0 and 1
using im2double.

This simplifies the analysis of dark rubber and bright
metal regions.

### 3.3 Tire Mask Creation

An intensity threshold of 0.5 is used to separate the
dark tire region from the brighter background.

Small unwanted regions are removed, the largest connected
component is retained, and enclosed holes are filled.

### 3.4 Candidate Stud Detection

Bright pixels with intensity values greater than 0.7
are selected inside the tire mask.

A logical AND operation restricts the detection to
the tire region.

### 3.5 Morphological Cleaning

Small connected regions are removed using bwareaopen.

Morphological closing and hole filling are applied to
improve the candidate regions before further analysis.

### 3.6 Connected-Component Analysis

The bwconncomp function identifies individual connected
regions in the binary candidate mask.

The regionprops function measures the area, perimeter
and eccentricity of each region.

Circularity is calculated using:

C = 4*pi*A/P^2

### 3.7 Filtering and Counting

The following geometric limits are used to identify
potential metal studs:

| Parameter | Value |
|---|---:|
| Minimum area | 4 pixels |
| Maximum area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |

Components satisfying all conditions are added to the
final detection mask and counted.

### 3.8 Tire Classification

The tire is classified according to the number of
accepted stud candidates:

- More than 10: STUDDED TIRE
- 10 or fewer: NON-STUDDED TIRE

Stud density is also calculated by dividing the detected
stud count by the tire area in pixels.

If no tire region is detected, the program reports
a detection failure.

## 4. Results

The program displays three images for each tire:

1. Resized input image
2. Binary candidate stud mask
3. Final detection result with highlighted stud boundaries

### Studded Tire

![Studded tire result](results/studded_result.png)

### Summer Tire

![Summer tire result](results/summer_result.png)

## 5. Discussion

The detection method combines pixel intensity and geometric
properties to identify potential metal studs.

Intensity thresholding identifies bright regions, while
morphological operations help remove unwanted noise.
Connected-component analysis allows individual regions
to be evaluated according to their size and shape.

The main limitation is that fixed thresholds are sensitive
to image resolution, lighting conditions, reflections
and tire orientation.

Adaptive thresholding and improved feature extraction
could make the detection method more reliable for
different tire images.

## 6. Conclusion

This assignment demonstrates how image processing and DSP
techniques can be combined to develop a simple
image-based classification system.

The program uses thresholding, morphological processing
and connected-component analysis to detect potential
metal studs and classify tire images.

## 7. Project Files

- tire_stud_detector.m
- studded_tire.jpeg
- summer_tire.jpg
- README.md
- results/

## 8. Software

- MATLAB Online
- Image Processing Toolbox

## 9. How to Run

1. Download the MATLAB script and both tire images.
2. Place all three files in the same MATLAB folder.
3. Open tire_stud_detector.m.
4. Run the script.
5. Review the figures and Command Window results.
