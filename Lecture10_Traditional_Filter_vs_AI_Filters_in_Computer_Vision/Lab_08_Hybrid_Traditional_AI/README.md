# Lab 8 – Hybrid Traditional + AI Pipeline

## 1. Objective

The objective of this laboratory assignment is to combine traditional image processing methods with artificial intelligence in a hybrid computer vision pipeline.

K-Means colour segmentation and morphological operations are used for image preprocessing, while a pretrained SqueezeNet convolutional neural network (CNN) is used for image classification.

The original and preprocessed images are classified separately to investigate how traditional image processing affects AI classification.

## 2. Image Preparation

The MATLAB sample image `peppers.png` was selected for the experiment.

The image contains peppers of different colours and shapes, making it suitable for testing colour-based segmentation.

The pretrained SqueezeNet network was loaded, and its required input image size was identified as 227 × 227 × 3 pixels.

## 3. Traditional Image Processing

### 3.1 K-Means Colour Segmentation

The original RGB image was converted into the L*a*b* colour space. The a* and b* channels were used to divide the image into two colour clusters using K-Means clustering.

A fixed random seed was used to make the segmentation reproducible.

The cluster with the higher average colour saturation was automatically selected as the object cluster.

### 3.2 Morphological Preprocessing

Several morphological operations were applied to improve the segmentation mask.

| Operation | Purpose |
|---|---|
| Morphological opening | Remove small unwanted regions |
| Morphological closing | Close small gaps in the mask |
| Hole filling | Fill holes inside segmented regions |
| Area filtering | Remove regions smaller than 500 pixels |

The resulting binary mask was applied to the original image. Pixels outside the selected region were replaced with black pixels, producing an isolated image for AI classification.

## 4. AI Image Classification

SqueezeNet was used to classify two versions of the image:

- **AI-only approach:** The original image was resized and classified directly.
- **Hybrid approach:** The image was first processed using K-Means segmentation and morphological operations, then resized and classified.

Both approaches used the same pretrained network, allowing the effect of traditional preprocessing to be investigated.

The three highest-scoring predictions and their confidence values were also calculated for each approach.

## 5. Hybrid Pipeline Results

![Hybrid Traditional and AI Pipeline](lab8_results.png)

The results figure contains six images:

1. Original RGB image.
2. Traditional segmentation mask.
3. Isolated object after preprocessing.
4. AI-only classification result.
5. Hybrid classification result.
6. Segmentation mask overlay on the original image.

The mask overlay helps visualise which regions of the original image were selected during segmentation.

The MATLAB Command Window also displays the predicted classes, confidence scores, top-three predictions, mask coverage and classification correctness.

## 6. Results and Discussion

The experiment compares traditional preprocessing followed by AI classification with direct AI classification.

Traditional segmentation can help reduce irrelevant image information before classification. Morphological operations can also improve the segmentation mask by removing small unwanted regions and filling gaps.

However, K-Means segmentation is based on colour similarity rather than object recognition. Selecting the cluster with higher colour saturation does not guarantee that the complete object will be preserved.

If important object features are removed during preprocessing, the AI network may produce an incorrect classification.

Classification confidence must also be interpreted carefully. A higher confidence score does not necessarily mean that the prediction is correct, particularly when the two approaches predict different classes.

The effectiveness of the hybrid approach therefore depends on the quality of the segmentation and the preservation of relevant object features.

## 7. Technical Challenges

During the implementation, problems occurred when exporting multiple PNG images in MATLAB Online. Some generated files became unreadable despite being saved with the correct file extension.

To simplify the implementation, the final version combines all visual results into a single figure containing six subplots.

The figure is exported using `exportgraphics`, and the saved image is checked using `imread`.

This approach reduces the number of output files and makes the results easier to document and compare.

## 8. Requirements

- MATLAB or MATLAB Online
- Image Processing Toolbox
- Deep Learning Toolbox
- Deep Learning Toolbox Model for SqueezeNet Network

## 9. Repository Files

| File | Description |
|---|---|
| `Hybrid_Traditional_AI.m` | Complete MATLAB implementation |
| `lab8_results.png` | Visual results of the hybrid pipeline |
| `README.md` | Laboratory documentation |

## 10. How to Run

1. Open MATLAB or MATLAB Online.
2. Open `Hybrid_Traditional_AI.m`.
3. Make sure the required toolboxes and SqueezeNet network are installed.
4. Run the script.
5. Observe the generated figure and classification results in the Command Window.

## 11. Conclusion

This laboratory assignment demonstrated how traditional image processing and artificial intelligence can be combined into a hybrid computer vision pipeline.

K-Means colour segmentation and morphological operations were used to preprocess the image before classification with SqueezeNet.

Comparing the original and preprocessed images provides a practical way to investigate the influence of traditional image processing on AI classification.

The assignment provided practical experience in colour segmentation, morphological processing, object isolation, pretrained neural networks and classification analysis.

The experiment is limited to one image and one pretrained network. Further testing with different images and segmentation parameters would be necessary to evaluate the overall effectiveness of the hybrid approach.

---



**Institution:** Savonia University of Applied Sciences

**Assignment:** Lab 8 – Hybrid Traditional + AI Pipeline
