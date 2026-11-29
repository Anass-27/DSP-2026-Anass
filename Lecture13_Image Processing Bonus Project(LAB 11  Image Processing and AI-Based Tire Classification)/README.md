# Lab 11 – Studded Tire Checkpoint

## 1. Objective

The objective of this laboratory assignment is to develop and evaluate an image classification system for detecting studded and non-studded tires using roadside camera images.

Two classification approaches are compared:

- Classical image processing and machine learning using HOG, blob features and SVM.
- Deep learning using a pretrained YOLO11n-cls model.

The project also investigates how motion blur, low-light conditions and noise affect classification performance and whether image restoration can improve the results.

## 2. Dataset

The dataset contains 500 images divided equally between studded and non-studded tires.

| Dataset | Studded | Non-studded | Total |
|---|---:|---:|---:|
| Training | 175 | 175 | 350 |
| Validation | 38 | 38 | 76 |
| Testing | 37 | 37 | 74 |
| Total | 250 | 250 | 500 |

The original dataset splits were preserved throughout the experiments. A fixed random seed of 42 was used to ensure reproducibility.

The near-duplicate analysis identified:

- 26 near-duplicate image pairs.
- 11 pairs across different dataset splits.
- One pair with conflicting labels.

These findings indicate possible data leakage and should be considered when interpreting classification performance.

## 3. Classical Image Processing

Several image processing techniques were investigated:

- Grayscale conversion
- CLAHE contrast enhancement
- Gaussian filtering
- Thresholding
- Canny edge detection
- Morphological opening and closing
- Top-hat transformation
- Connected component analysis

The classical stud candidate detector was developed using CLAHE, top-hat transformation, thresholding and connected component filtering.

The selected parameters were:

| Parameter | Value |
|---|---:|
| Top-hat kernel size | 9 |
| Minimum component area | 6 |
| Maximum component area | 100 |

The validation ROC AUC was approximately 0.471. The candidate counts showed considerable overlap between the two classes, indicating that blob counting alone was insufficient for reliable classification.

## 4. Classification Methods

### 4.1 Classical classifier

The classical classifier combines four blob-based features with Histogram of Oriented Gradients (HOG) features.

The resulting feature vector contains 1,768 features. A Support Vector Machine (SVM) was trained using the training dataset, with hyperparameter selection performed using the validation dataset.

### 4.2 YOLO classifier

The provided pretrained YOLO11n-cls model (`best.pt`) was evaluated without retraining or modifying its weights.

### 4.3 Original test results

| Metric | Classical HOG + SVM | YOLO11n-cls |
|---|---:|---:|
| Accuracy | 64.9% | 90.5% |
| Precision | 64.1% | 84.1% |
| Recall | 67.6% | 100.0% |
| F1-score | 65.8% | 91.4% |
| CPU processing time | 8.85 ms/image | 18.56 ms/image |

YOLO achieved substantially better classification performance, although its processing time was approximately twice that of the classical classifier.

### Confusion matrix results

| Classification outcome | Classical | YOLO |
|---|---:|---:|
| True negatives | 23 | 30 |
| False positives | 14 | 7 |
| False negatives | 12 | 0 |
| True positives | 25 | 37 |

## 5. Image Degradation

Artificial degradation was applied to the validation and test images without modifying the original dataset.

| Condition | Parameters |
|---|---|
| Motion blur | L = 5, 15, 25 and 35 |
| Moderate low light | Gamma = 1.5, noise sigma = 5 |
| Severe low light | Gamma = 2.5, noise sigma = 15 |
| Combined | L = 15, gamma = 2.0, noise sigma = 10 |

PSNR and SSIM were used to measure image quality relative to the original images.

## 6. Image Restoration

Wiener deconvolution was used to restore motion-blurred images. Gamma correction, denoising and CLAHE were used for low-light restoration.

The Wiener regularization parameter was selected using the validation dataset.

| K value | Mean validation PSNR (dB) |
|---|---:|
| 0.0001 | 17.871 |
| 0.001 | 21.192 |
| 0.01 | 22.520 |
| 0.1 | 19.887 |

The selected value was **K = 0.01**.

### Restoration results

| Condition | PSNR before | PSNR after | SSIM before | SSIM after |
|---|---:|---:|---:|---:|
| Blur L5 | 23.896 | 27.798 | 0.759 | 0.922 |
| Blur L15 | 19.726 | 22.324 | 0.461 | 0.740 |
| Blur L25 | 18.492 | 20.060 | 0.376 | 0.624 |
| Blur L35 | 17.784 | 18.809 | 0.335 | 0.548 |
| Moderate low light | 18.579 | 19.397 | 0.836 | 0.830 |
| Severe low light | 12.187 | 15.340 | 0.420 | 0.580 |
| Combined | 12.630 | 12.347 | 0.250 | 0.302 |

Wiener deconvolution improved both PSNR and SSIM under all tested motion blur conditions. However, using an incorrect blur kernel introduced visual artifacts.

Higher PSNR does not necessarily indicate better classification performance. Contrast enhancement can make important features easier to identify while reducing pixel-level similarity to the original image.

## 7. Robustness Evaluation

Both classifiers were evaluated under different degradation and preprocessing conditions. The following table presents selected YOLO results.

| Condition | Preprocessing | Accuracy | Precision | Recall | F1-score |
|---|---|---:|---:|---:|---:|
| Original | None | 0.905 | 0.841 | 1.000 | 0.914 |
| Original | CLAHE | 0.878 | 0.938 | 0.811 | 0.870 |
| Blur L15 | None | 0.703 | 0.826 | 0.514 | 0.633 |
| Blur L15 | CLAHE | 0.676 | 0.842 | 0.432 | 0.571 |
| Blur L15 | Restoration | 0.865 | 0.966 | 0.757 | 0.848 |
| Combined | None | 0.662 | 0.714 | 0.541 | 0.615 |
| Combined | CLAHE | 0.581 | 0.636 | 0.378 | 0.475 |
| Combined | Restoration | 0.662 | 0.833 | 0.405 | 0.545 |

Wiener restoration increased accuracy by 16.2 percentage points under motion blur L15. CLAHE alone reduced accuracy in all three displayed conditions.

Under combined degradation, restoration increased precision but reduced recall, leaving overall accuracy unchanged.

### Bootstrap confidence intervals

Accuracy confidence intervals were calculated using 1,000 bootstrap resamples.

| Condition | Preprocessing | 95% accuracy CI |
|---|---|---|
| Original | None | 83.8–96.0% |
| Original | CLAHE | 79.7–94.6% |
| Blur L15 | None | 60.8–81.1% |
| Blur L15 | CLAHE | 56.8–78.4% |
| Blur L15 | Restoration | 78.4–93.2% |
| Combined | None | 55.4–77.0% |
| Combined | CLAHE | 47.3–69.0% |
| Combined | Restoration | 55.4–77.0% |

The confidence intervals are relatively wide because the test dataset contains only 74 images.

The small overlap between the intervals for motion blur L15 before and after restoration suggests a meaningful improvement. The other displayed preprocessing comparisons have substantial overlap. A paired bootstrap comparison would provide stronger statistical evidence.

The complete experimental outputs, image comparisons and plots are available in the Jupyter notebook.

## 8. Recommendation Memo to the City Council

**Subject: Roadside camera system for studded tire detection**

### Recommended classification method

Based on the experimental results, I recommend using the pretrained YOLO11n-cls model as the main classifier for detecting studded tires. On the original test dataset, YOLO achieved an accuracy of 90.5%, compared with 64.9% for the classical HOG and SVM classifier. YOLO correctly identified all 37 studded tire images, while the classical classifier missed 12. However, YOLO incorrectly classified seven non-studded tires as studded.

### Performance under real-world conditions

The experiments showed that image degradation significantly affects classification performance. Under motion blur with a kernel length of 15 pixels, YOLO accuracy decreased to 70.3%. Applying Wiener deconvolution increased accuracy to 86.5%, demonstrating that image restoration can be useful when the blur characteristics are known.

However, preprocessing did not always improve performance. Applying CLAHE alone reduced accuracy on the original images from 90.5% to 87.8%. Under combined motion blur, darkness and noise, restoration did not improve accuracy, which remained at 66.2%. Therefore, preprocessing should be selected according to image conditions rather than applied automatically to every image.

### Reliability and decision threshold

False positives are particularly important because an incorrect prediction could result in an innocent driver receiving a fine. False negatives are also undesirable because vehicles using prohibited studded tires could pass without being detected.

The confidence threshold selected using the validation dataset was 0.476, targeting a precision of at least 95%. However, precision on the original test images was only 84.1%. Under combined degradation, precision was 70.0% when applying the selected threshold. These results demonstrate that validation performance does not guarantee the same reliability on unseen images.

I recommend establishing a separate reliability cutoff using additional roadside validation data. Predictions below the reliability cutoff and severely degraded images should be referred for manual inspection. Automatic fines should not be issued based solely on the current classifier.

### Processing speed

The classical classifier required approximately 8.85 milliseconds per image, while YOLO required 18.56 milliseconds on the CPU. Although YOLO was approximately twice as slow, its considerably higher classification accuracy makes it the preferred option.

These processing times suggest that real-time classification may be possible. However, additional testing is necessary on the actual roadside computing hardware, including image acquisition and preprocessing time.

### Limitations and further development

The dataset contains only 500 images, including 74 test images. The near-duplicate audit also identified 11 similar image pairs across different dataset splits, which may lead to overly optimistic results.

Before deployment, additional images should be collected under realistic conditions, including snowfall, rain, darkness, different vehicle speeds, camera angles and tire types. Near-duplicate images should be grouped within the same dataset split, and conflicting labels should be reviewed.

In conclusion, I recommend YOLO11n-cls with selective image restoration and human verification. The current results demonstrate promising potential, but further validation is necessary before the system can be used for automatic traffic enforcement.

## 9. Bonus Challenge

The proposed preprocessing pipeline uses Wiener deconvolution with the following parameters:

- Horizontal motion blur kernel: L = 15
- Regularization parameter: K = 0.01

This approach was selected because Wiener restoration demonstrated promising performance under motion blur.

The main limitation is that the actual blur length of an unseen image may be unknown. Applying an incorrect kernel can introduce artifacts. Performance on the hidden degraded dataset remains to be evaluated.

## 10. Technologies Used

- Python
- Google Colab
- NumPy
- OpenCV
- Matplotlib
- Pandas
- Scikit-image
- Scikit-learn
- Ultralytics YOLO

## 11. How to Run

1. Open the Jupyter notebook in Google Colab.
2. Upload the provided dataset ZIP file and pretrained `best.pt` model.
3. Install the required dependencies using the notebook setup cells.
4. Verify the dataset and model paths.
5. Run the notebook cells sequentially.
6. Review the generated images, plots, classification metrics and restoration results.

The original dataset and pretrained model are preserved throughout the experiments.

---
