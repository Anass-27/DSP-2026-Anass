
# Tire Stud Detection Using MATLAB

## 1. Objective

The objective of this assignment is to detect metal studs
on tires using MATLAB image-processing techniques and
classify the tires as studded or non-studded.

The project combines image preprocessing, thresholding,
morphological operations and connected-component analysis.

## 2. Input Images

Two tire images are used to test the detection method.

| Studded tire | Summer tire |
|---|---|
| ![Studded tire](studded_tire.jpeg) | ![Summer tire](summer_tire.jpg) |

## 3. Image Processing Stages

### 3.1 Read and Resize Images

Both images are loaded using `imread` and resized to 50%
of their original dimensions using `imresize`.

The original and resized images are displayed for
comparison. Image dimensions are printed in the
Command Window.

### 3.2 Grayscale Conversion

The RGB images are converted to grayscale using
`rgb2gray`. Pixel intensities are normalized between
0 and 1 using `im2double`.

The minimum, maximum and mean intensity values are
calculated to support intensity-based analysis.

### 3.3 Tire Mask Creation

A threshold of 0.5 is used to separate the dark tire
region from the brighter background.

Small objects are removed using `bwareaopen`, the
largest connected region is retained using `bwareafilt`,
and enclosed holes are filled using `imfill`.

The tire area is calculated by counting the foreground
pixels in the binary mask.

### 3.4 Candidate Stud Detection

Bright pixels with intensity values greater than 0.7
are selected inside the tire mask.

A logical AND operation restricts the detection to
the tire region and excludes pixels outside the mask.

### 3.5 Morphological Cleaning

Small connected regions containing fewer than three
pixels are removed.

Morphological closing is applied using a disk-shaped
structuring element with a radius of one pixel.

Enclosed holes are filled, and the cleaned candidate
mask is restricted to the tire region.

The candidate masks before and after cleaning are
displayed for comparison.

### 3.6 Connected-Component Analysis

The `bwconncomp` function identifies individual
connected regions using eight-pixel connectivity.

The `regionprops` function measures the following
properties:

- Area
- Perimeter
- Eccentricity
- Centroid

The connected components are visualized using
`labelmatrix` and `label2rgb`.

### 3.7 Filtering and Counting Metal Studs

Each candidate is evaluated based on its size and shape.

Circularity is calculated using:

C = 4*pi*A/P^2

The following filtering limits are applied:

| Parameter | Value |
|---|---:|
| Minimum area | 4 pixels |
| Maximum area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |

Candidates satisfying all conditions are added to
the final stud mask and counted.

### 3.8 Tire Classification

The classification is based on the number of accepted
stud candidates.

- More than 10 candidates: STUDDED TIRE
- 10 or fewer candidates: NON-STUDDED TIRE

Stud density is calculated by dividing the detected
stud count by the tire area in pixels.

If no tire region is detected, the program reports
a detection failure.

### 3.9 Final Visualization

The final figure contains three panels:

1. Resized input image
2. Binary candidate stud mask
3. Final detection result

Accepted stud candidates are highlighted with green
boundaries. The classification and detected stud
count are displayed in the figure title.

## 4. Results

### Studded Tire

![Studded tire detection](results/studded_tire_result.png)

### Summer Tire

![Summer tire detection](results/summer_tire_result.png)

The intermediate figures show how the images are
processed at each stage, from resizing and grayscale
conversion to candidate filtering and classification.

## 5. Relation to DSP

Image resizing is a spatial resampling operation.

Grayscale conversion simplifies the image into a
single intensity signal, while thresholding separates
pixels according to their intensity values.

Morphological operations are nonlinear spatial
operations that modify the structure of binary images.

Connected-component analysis extracts geometric
features that support image classification.

## 6. Limitations and Improvements

The detection method uses fixed intensity and
geometric thresholds. Its performance may therefore
depend on lighting conditions, image resolution,
tire orientation and reflections.

Bright reflections may be incorrectly detected as
studs, while small or dark studs may be missed.

Possible improvements include adaptive thresholding,
local contrast enhancement and testing with a larger
collection of tire images.

## 7. Conclusion

This assignment demonstrates how image-processing
techniques can be combined to develop a simple
automatic tire classification system.

The method uses intensity thresholding, morphological
processing and geometric feature analysis to identify
potential metal studs.

## 8. Software and Tools

- MATLAB Online
- Image Processing Toolbox

## 9. Project Files

- tire_stud_detector.m
- studded_tire.jpeg
- summer_tire.jpg
- README.md
- results/

## 10. How to Run

1. Download the script and both tire images.
2. Place the files in the same MATLAB folder.
3. Open tire_stud_detector.m.
4. Run the script.
5. Review the intermediate figures and final results.
6. Check the classification in the Command Window.
