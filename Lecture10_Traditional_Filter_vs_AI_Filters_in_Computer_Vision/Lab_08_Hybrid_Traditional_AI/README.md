# Lab 8 – Hybrid Project Traditional + AI

## 1. Objective

The objective of this laboratory assignment is to implement a hybrid computer vision pipeline that combines traditional image processing with artificial intelligence.

K-Means colour segmentation is used as the traditional method to isolate objects, while a pretrained SqueezeNet Convolutional Neural Network (CNN) is used for image classification.

The experiment compares the classification of the original image with the classification of a segmented image to investigate whether traditional preprocessing improves AI classification performance.

## 2. Image Preparation and AI Network

The MATLAB sample image `peppers.png` was used as the original RGB image. The image contains several peppers with different colours, shapes and sizes.

![Original image](original_image.png)

A pretrained SqueezeNet network was loaded for image classification. SqueezeNet is a lightweight convolutional neural network designed for image recognition with relatively low computational requirements.

The network requires an input image size of 227 × 227 × 3 pixels. Therefore, the images were resized before classification.

A fixed random seed of 42 was used to improve the reproducibility of the K-Means segmentation.

## 3. Traditional Method – K-Means Colour Segmentation

K-Means clustering was used to segment the original image according to colour information.

The RGB image was converted into the L*a*b* colour space. The a* and b* channels were extracted for clustering, allowing the segmentation to focus on colour information rather than directly using the lightness channel.

The image was divided into two colour clusters.

### Colour Segmentation

![Colour clusters](colour_clusters.png)

### Cluster Masks

| Cluster 1 | Cluster 2 |
|---|---|
| ![Cluster 1 mask](cluster_1_mask.png) | ![Cluster 2 mask](cluster_2_mask.png) |

### Segmentation Results

| Cluster | Image Coverage |
|---|---:|
| Cluster 1 | 72.88% |
| Cluster 2 | 27.12% |
| Total | 100.00% |

Cluster 2 was selected as the primary input for the hybrid pipeline, following the original assignment implementation.

However, K-Means groups pixels according to colour similarity and does not automatically recognise complete objects or distinguish foreground from background.

## 4. Object Isolation

Binary masks were applied to the original image to isolate the pixels belonging to each cluster. Pixels outside the selected cluster were replaced with black pixels.

| Isolated Cluster 1 | Isolated Cluster 2 |
|---|---|
| ![Isolated cluster 1](isolated_cluster_1.png) | ![Isolated cluster 2](isolated_cluster_2.png) |

### Complete Segmentation Comparison

![Segmentation comparison](segmentation_comparison.png)

The segmentation separated the image into two colour-based regions. However, the resulting regions did not necessarily represent complete individual peppers.

This is an important limitation because removing parts of an object may also remove features required for successful AI classification.

## 5. AI Method – SqueezeNet Classification

The pretrained SqueezeNet network was used to classify the original and segmented images.

No additional network training was required because the model had already been trained for image classification.

### 5.1 AI-Only Approach

The original image was resized to 227 × 227 pixels and passed directly to the pretrained network without traditional segmentation.

![Resized original image](resized_original.png)

The classification results were:

- **Predicted class:** Bell pepper
- **Confidence:** 41.72%
- **Expected class:** Bell pepper
- **Classification result:** Correct

### 5.2 Hybrid Traditional + AI Approach

The isolated image from Cluster 2 was resized to the required network input dimensions and passed to the same SqueezeNet network.

![Resized isolated object](resized_object.png)

The classification results were:

- **Predicted class:** Sea slug
- **Confidence:** 32.84%
- **Expected class:** Bell pepper
- **Classification result:** Incorrect

### Complete Hybrid Pipeline

![Hybrid pipeline](hybrid_pipeline.png)

The hybrid pipeline consists of four main stages:

1. Original image preparation.
2. Traditional K-Means colour segmentation.
3. Object isolation using a binary mask.
4. Image resizing and AI classification using SqueezeNet.

## 6. Experimental Results

### 6.1 AI-Only vs Hybrid Classification

| Method | Predicted Class | Confidence | Classification |
|---|---|---:|---|
| AI Only | Bell pepper | 41.72% | Correct |
| Hybrid – Cluster 2 | Sea slug | 32.84% | Incorrect |

![Classification comparison](classification_comparison.png)

The AI-only approach correctly classified the original image as a bell pepper, while the hybrid approach incorrectly classified the segmented image as a sea slug.

### 6.2 Classification Confidence Comparison

![Confidence comparison](confidence_comparison.png)

The hybrid approach produced a maximum classification confidence that was 8.88 percentage points lower than the AI-only approach.

However, these confidence scores correspond to different predicted classes. Therefore, the confidence difference alone cannot be used as a direct measurement of classification accuracy.

The AI-only approach performed better in this experiment because its predicted class matched the expected object.

### 6.3 Individual Cluster Classification

Both segmented clusters were classified separately to investigate whether either colour cluster retained sufficient information for correct classification.

| Cluster | Image Coverage | Predicted Class | Confidence |
|---|---:|---|---:|
| Cluster 1 | 72.88% | Ladybug | 18.90% |
| Cluster 2 | 27.12% | Sea slug | 32.84% |

Neither segmented cluster was correctly classified as a bell pepper.

Although Cluster 2 achieved higher confidence than Cluster 1, both predictions were incorrect. This demonstrates that higher confidence does not necessarily indicate a correct classification.

### 6.4 Top Five Classification Predictions

| Rank | AI-Only Prediction | Confidence | Hybrid Prediction | Confidence |
|---:|---|---:|---|---:|
| 1 | Bell pepper | 41.72% | Sea slug | 32.84% |
| 2 | Cucumber | 39.55% | Piggy bank | 24.97% |
| 3 | Granny Smith | 5.66% | Jack-o'-lantern | 23.49% |
| 4 | Lemon | 2.86% | Flatworm | 11.55% |
| 5 | Maraca | 2.04% | Anemone fish | 2.85% |

![Top five predictions](top5_predictions.png)

The expected class, bell pepper, was ranked first when the original image was classified. However, it did not appear among the five highest-scoring predictions for the hybrid approach.

The segmentation therefore significantly changed the classification predictions.

### Numerical Results

The experimental results are available in the following CSV files:

- [Classification results](classification_results.csv)
- [Individual cluster results](cluster_results.csv)
- [Top five predictions](top5_predictions.csv)

## 7. Results and Discussion

The experiment demonstrated that combining traditional image processing with artificial intelligence does not automatically improve classification performance.

The AI-only approach correctly identified the bell pepper with a confidence of 41.72%. In comparison, the hybrid approach incorrectly identified the segmented image as a sea slug with a confidence of 32.84%.

Several factors may explain these results:

- K-Means segmentation groups pixels according to colour similarity rather than complete object boundaries.
- The selected cluster retained only 27.12% of the original image pixels.
- Important object features may have been removed during segmentation.
- Replacing excluded pixels with black created an artificial background and potentially unnatural object shapes.
- The pretrained SqueezeNet network may perform better on natural images than on incomplete, colour-segmented objects.

Traditional preprocessing can improve AI classification when it removes irrelevant information while preserving important object features. However, inappropriate segmentation can reduce classification performance by removing useful information.

In this experiment, the original image contained more useful information for classification than either of the segmented images.

### Comparison of Traditional, AI and Hybrid Approaches

| Approach | Advantages | Limitations |
|---|---|---|
| Traditional K-Means | Simple colour segmentation and interpretable masks | Does not recognise semantic object boundaries |
| AI Only | Uses learned features for object recognition | May be affected by complex backgrounds and irrelevant objects |
| Hybrid | Can reduce irrelevant image information before classification | Incorrect segmentation may remove important object features |

### Potential Improvements

The hybrid pipeline could potentially be improved by:

- Testing different numbers of K-Means clusters.
- Selecting clusters based on object characteristics rather than cluster numbers alone.
- Using morphological operations to improve segmentation masks.
- Applying connected-component analysis to identify individual objects.
- Cropping complete objects instead of replacing large image regions with black pixels.
- Testing multiple images to evaluate classification accuracy more reliably.

These improvements were not implemented in the current experiment.

## 8. Technical Challenges and Solutions

During the implementation, several problems occurred when saving comparison graphs as PNG files in MATLAB Online.

Although the classification process completed successfully, the confidence comparison image became unreadable after saving. MATLAB reported errors when attempting to reopen and verify the generated PNG file.

Several export and verification methods were tested before the final implementation was corrected.

The final solution included:

- Generating comparison images and graphs directly using RGB image arrays.
- Adding image labels using `insertText`.
- Saving images using `imwrite`.
- Using temporary files before replacing existing output files.
- Verifying saved images by reading their pixel data.
- Implementing automatic retry and verification mechanisms.
- Avoiding unnecessary reopening of exported figures for display.

The final MATLAB execution successfully generated and verified all 18 output files without requiring additional manual commands.

The corrections did not change the segmentation parameters or classification results.

## 9. Repository Files

| File | Description |
|---|---|
| `Hybrid_Traditional_AI.m` | Complete MATLAB implementation |
| `original_image.png` | Original RGB image |
| `colour_clusters.png` | K-Means colour segmentation |
| `cluster_1_mask.png` | Binary mask for Cluster 1 |
| `cluster_2_mask.png` | Binary mask for Cluster 2 |
| `segmentation_mask.png` | Selected segmentation mask |
| `isolated_cluster_1.png` | Isolated pixels from Cluster 1 |
| `isolated_cluster_2.png` | Isolated pixels from Cluster 2 |
| `isolated_object.png` | Selected input for the hybrid pipeline |
| `resized_original.png` | Resized input for AI-only classification |
| `resized_object.png` | Resized input for hybrid classification |
| `segmentation_comparison.png` | Complete segmentation comparison |
| `hybrid_pipeline.png` | Visual representation of the hybrid pipeline |
| `classification_comparison.png` | AI-only and hybrid classification comparison |
| `confidence_comparison.png` | Classification confidence graph |
| `top5_predictions.png` | Top five classification predictions graph |
| `classification_results.csv` | Main classification results |
| `cluster_results.csv` | Individual cluster classification results |
| `top5_predictions.csv` | Top five prediction results |
| `README.md` | Assignment documentation |

## 10. How to Run

1. Open MATLAB or MATLAB Online.
2. Download and open `Hybrid_Traditional_AI.m`.
3. Ensure that the required MATLAB toolboxes and pretrained SqueezeNet network are available.
4. Run the complete script.
5. View the generated images and classification results.
6. Check the final file verification summary.

All experimental images, comparison graphs and numerical results are generated automatically.

### Requirements

- MATLAB or MATLAB Online
- Image Processing Toolbox
- Deep Learning Toolbox
- Deep Learning Toolbox Model for SqueezeNet Network
- Computer Vision Toolbox

## 11. Conclusion

This laboratory assignment demonstrated how traditional image processing and artificial intelligence can be combined into a hybrid computer vision pipeline.

K-Means colour segmentation was successfully implemented to separate the original image into two clusters, while a pretrained SqueezeNet network was used to classify the original and segmented images.

The AI-only approach correctly classified the image as a bell pepper with a confidence of 41.72%. The hybrid approach incorrectly classified the segmented image as a sea slug with a confidence of 32.84%.

The results demonstrate that traditional preprocessing does not always improve AI classification. The effectiveness of a hybrid pipeline depends on the quality of the segmentation and its ability to preserve important object features.

The assignment also provided practical experience in colour segmentation, binary masking, pretrained neural networks, image classification, performance comparison and automatic result generation.

Since the experiment was limited to one image, one segmentation configuration and one pretrained network, the results cannot be generalised to all hybrid computer vision applications. Further experiments would be required to determine under which conditions traditional preprocessing improves AI classification.

---
