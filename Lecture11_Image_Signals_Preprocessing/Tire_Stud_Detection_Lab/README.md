
# Tire Stud Detection Using MATLAB

**Course:** Mathematical Algorithms (DSP)  
**Lecture 11:** Image Signals and Preprocessing

## 1. Objective

The objective of this assignment is to develop a MATLAB
script that detects metal studs on tires and automatically
classifies them as studded or non-studded tires.

The method combines image preprocessing, intensity
thresholding, morphological operations and
connected-component analysis.

## 2. Input Images

Two tire images are used to evaluate the detection method.

| Studded tire | Summer tire |
|---|---|
| ![Studded tire](./studded_tire.jpeg) | ![Summer tire](./summer_tire.jpg) |

## 3. Image Processing Pipeline

The detection process consists of the following stages:

1. Read and resize the input images.
2. Convert the images to grayscale.
3. Create a binary tire mask.
4. Detect bright candidate regions.
5. Clean the candidate mask using morphological operations.
6. Perform connected-component analysis.
7. Filter and count potential metal studs.
8. Classify the tires.
9. Visualize and export the detection results.

### 3.1 Reading and Resizing

Both images are loaded using `imread` and resized to
50% of their original dimensions using `imresize`.

Resizing reduces the number of pixels and computational
requirements for subsequent image-processing operations.

### 3.2 Grayscale Conversion

The RGB images are converted to grayscale using `rgb2gray`.

The pixel intensities are converted to double precision
within the range of 0 to 1 using `im2double`.

This simplifies image analysis by allowing the detection
process to focus on intensity differences between dark
rubber and bright metal regions.

### 3.3 Tire Mask Creation

An intensity threshold of 0.5 is used to separate the
dark tire region from the brighter background.

Small unwanted regions are removed using `bwareaopen`.

Morphological closing is applied using `imclose` to
close small gaps in the tire region.

The largest connected component is retained using
`bwareafilt`, and enclosed holes are filled using `imfill`.

The resulting binary mask restricts the detection process
to the estimated tire region.

### 3.4 Candidate Stud Detection

Metal studs generally appear brighter than the surrounding
rubber.

Pixels with intensity values greater than 0.7 are selected
as potential metal studs.

The following logical operation restricts the detection
to the tire region:

```matlab
cand = (Igray > brightThreshold) & tireMask;
```

The resulting binary mask contains potential metal studs
and other bright regions that require further analysis.

### 3.5 Morphological Cleaning

Morphological operations are applied to improve the
candidate mask.

Connected regions containing fewer than three pixels
are removed using `bwareaopen`.

Morphological closing is performed using a disk-shaped
structuring element with a radius of one pixel.

Enclosed holes are filled, and the cleaned candidate mask
is restricted to the tire region.

These operations help reduce noise and improve the
structure of candidate objects.

### 3.6 Connected-Component Analysis

The `bwconncomp` function identifies individual connected
regions using eight-pixel connectivity.

The `regionprops` function measures the following
geometric properties:

- Area
- Perimeter
- Eccentricity
- Centroid

Circularity is calculated using the following equation:

$$
C = \frac{4\pi A}{P^2}
$$

Where:

- C represents circularity.
- A represents the area of the component.
- P represents the perimeter of the component.

A perfect continuous circle has a circularity of 1,
while elongated and irregular objects generally have
lower circularity values.

### 3.7 Filtering and Counting Metal Studs

Each connected component is evaluated according to its
size and shape.

The following geometric filtering limits are applied:

| Parameter | Value |
|---|---:|
| Minimum area | 4 pixels |
| Maximum area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |

Components satisfying all four conditions are added to
the final stud mask and counted as potential metal studs.

This filtering process helps reject large reflections,
small noise regions and elongated objects.

### 3.8 Tire Classification

The tire classification is based on the number of
accepted stud candidates.

The classification rule is:

```matlab
isStudded = studCount > studThreshold;
```

The decision threshold is set to 10.

| Detected stud candidates | Classification |
|---|---|
| More than 10 | STUDDED TIRE |
| 10 or fewer | NON-STUDDED TIRE |

Stud density is also calculated using:

$$
D = \frac{N}{A_{\text{tire}}}
$$

Where:

- D represents stud density.
- N represents the number of detected stud candidates.
- A represents the tire area in pixels.

If no tire region is detected, the program reports a
detection failure.

### 3.9 Final Visualization

The final detection results are displayed using a
three-panel layout:

1. Input tire image.
2. Binary candidate stud mask.
3. Final detection result.

Unnecessary background is cropped for visualization
purposes without changing the detection process.

Accepted stud candidates are highlighted using green
boundaries and center markers.

The final classification and detected stud count are
displayed above the detection result.

## 4. Detection Parameters

| Parameter | Value |
|---|---:|
| Image resizing factor | 0.5 |
| Tire intensity threshold | 0.5 |
| Stud brightness threshold | 0.7 |
| Minimum tire component area | 100 pixels |
| Tire mask closing radius | 3 pixels |
| Minimum candidate region size | 3 pixels |
| Candidate closing radius | 1 pixel |
| Minimum stud area | 4 pixels |
| Maximum stud area | 120 pixels |
| Minimum circularity | 0.6 |
| Maximum eccentricity | 0.85 |
| Pixel connectivity | 8 |
| Classification threshold | 10 |

## 5. Results

### 5.1 Studded Tire

![Studded tire detection result](./studded_tire_result.png)

The figure presents the input tire image, candidate stud
mask and final detection result.

The accepted stud candidates are highlighted in green,
and the classification is displayed above the final image.

### 5.2 Summer Tire

![Summer tire detection result](./summer_tire_result.png)

The summer tire produced 18 connected candidate components,
of which two satisfied the geometric filtering conditions.

Since the number of accepted candidates was below the
classification threshold, the image was correctly
classified as a non-studded tire.

The two accepted candidates represent false-positive
detections caused by bright non-stud features.

### 5.3 Numerical Results

| Measurement | Summer tire |
|---|---:|
| Candidate components | 18 |
| Accepted stud candidates | 2 |
| Rejected candidates | 16 |
| Classification threshold | 10 |
| Final classification | NON-STUDDED TIRE |

The MATLAB Command Window also displays the tire area,
stud density and classification results for both images.

## 6. Relation to Digital Signal Processing

This assignment applies several DSP and digital
image-processing concepts.

| Operation | Relation to DSP |
|---|---|
| Image resizing | Spatial resampling |
| Grayscale conversion | Single-channel intensity representation |
| Thresholding | Intensity-based image segmentation |
| Morphological operations | Nonlinear spatial processing |
| Connected-component analysis | Object identification |
| Geometric filtering | Feature extraction |
| Tire classification | Decision-based signal analysis |

These operations demonstrate how a digital image can be
processed as a two-dimensional signal to extract useful
information and support automatic classification.

## 7. Limitations and Possible Improvements

The detection method uses fixed intensity and geometric
thresholds. Its performance may therefore depend on
lighting conditions, image resolution, reflections
and tire orientation.

Bright reflections, tire markings and other small
features may be incorrectly detected as metal studs.

Small or dark studs may also be missed, particularly
after image resizing.

Possible improvements include:

- Adaptive intensity thresholding.
- Local contrast enhancement.
- Improved separation of the tire tread from the wheel.
- Automatic adjustment of geometric filtering limits.
- Testing with a larger collection of tire images.

## 8. Conclusion

This assignment demonstrates how image preprocessing,
thresholding, morphological operations and
connected-component analysis can be combined to develop
a simple automatic tire classification system.

The method identifies potential metal studs based on
their brightness, size and shape.

The summer tire result demonstrates that geometric
filtering and a count-based decision rule can support
correct classification even when a small number of
false-positive detections remain.

Further testing would be necessary to evaluate the
reliability of the method under different imaging
conditions.

## 9. Software and Tools

- MATLAB Online
- MATLAB Image Processing Toolbox
- GitHub

## 10. Project Files

| File | Description |
|---|---|
| `tire_stud_detector.m` | Complete MATLAB detection script |
| `studded_tire.jpeg` | Original studded tire image |
| `summer_tire.jpg` | Original summer tire image |
| `studded_tire_result.png` | Studded tire detection result |
| `summer_tire_result.png` | Summer tire detection result |
| `README.md` | Project documentation |

## 11. How to Run

1. Download the MATLAB script and both input images.
2. Place the files in the same MATLAB folder.
3. Open `tire_stud_detector.m` in MATLAB.
4. Run the script.
5. Review the detection figures.
6. Check the numerical results in the Command Window.
7. Access the exported detection images in the results folder.
