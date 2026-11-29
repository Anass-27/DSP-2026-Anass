# Lab 7 – Traditional vs AI Gaussian Filters

## 1. Objective

The objective of this laboratory assignment is to compare traditional image filtering methods with an AI-based denoising method for removing Gaussian noise. The experiment evaluates five different filters using Mean Square Error (MSE), Peak Signal-to-Noise Ratio (PSNR) and Structural Similarity Index (SSIM).

## 2. Image Preparation and Gaussian Noise

The MATLAB sample image `cameraman.tif` was used as the original reference image. The image was converted to double precision, and Gaussian noise was added with a mean of zero and a standard deviation of 0.04.

A fixed random seed of 42 was used to ensure reproducible results.

| Original Image | Noisy Image |
|---|---|
| ![Original image](original_image.png) | ![Noisy image](noisy_image.png) |

The added Gaussian noise reduced the image quality and made fine details more difficult to distinguish.

## 3. Traditional Wiener Filter

The adaptive Wiener filter was applied using a 5 × 5 neighbourhood and a known noise variance of 0.0016.

The Wiener filter adjusts the amount of smoothing according to the local image variance. It reduces noise in smooth areas while attempting to preserve important edges and details.

![Wiener filter](wiener_filtered.png)

The resulting image contains less visible noise while maintaining most of the important structural details of the original image.

## 4. AI-Based DnCNN Filter

The pretrained DnCNN (Denoising Convolutional Neural Network) was used to remove Gaussian noise from the image.

Unlike traditional filtering methods, DnCNN uses features learned during training to distinguish noise from useful image information. No additional network training was required.

![DnCNN filter](dncnn_filtered.png)

### Wiener vs DnCNN Comparison

![Wiener and DnCNN comparison](wiener_vs_dncnn.png)

Both methods reduced Gaussian noise effectively. However, DnCNN produced a slightly clearer image and achieved better numerical results in this experiment.

## 5. Additional Traditional Filters

Three additional traditional filters were implemented to cover the learning outcomes of the assignment: Mean, Median and Gaussian filters.

### Mean Filter

The Mean filter replaces each pixel with the average value of its neighbouring pixels. A 5 × 5 averaging window was used.

![Mean filter](mean_filtered.png)

The filter reduced visible noise but introduced significant blurring, particularly around edges and fine details.

### Median Filter

The Median filter replaces each pixel with the median value of its neighbouring pixels. A 5 × 5 window was used.

![Median filter](median_filtered.png)

The filter reduced visible noise but removed some important image details. Median filtering is generally more suitable for impulse noise than Gaussian noise.

### Gaussian Filter

The Gaussian filter applies weighted averaging, giving greater importance to pixels closer to the centre of the filtering window. A 5 × 5 window and a standard deviation of 1 were used.

![Gaussian filter](gaussian_filtered.png)

The Gaussian filter produced a smoother image and performed better than the Mean and Median filters according to all three evaluation metrics.

### Filtering Parameters

| Filter | Parameters | Description |
|---|---|---|
| Mean | 5 × 5 window | Averages neighbouring pixel values. |
| Median | 5 × 5 window | Selects the median neighbouring pixel value. |
| Gaussian | 5 × 5 window, σ = 1 | Applies weighted averaging to reduce noise. |
| Wiener | 5 × 5 window, noise variance = 0.0016 | Adapts filtering according to local image variance. |
| DnCNN | Pretrained network | Uses deep learning to remove Gaussian noise. |

### Complete Visual Comparison

![Complete filter comparison](complete_filter_comparison.png)

The Mean, Median and Gaussian filters reduced visible noise but also introduced blurring. The Wiener and DnCNN filters preserved edges and fine details more effectively under the tested conditions.

## 6. Quantitative Evaluation

Three image quality metrics were used to compare the filtered images with the original reference image.

- **MSE (Mean Square Error):** Measures the average squared difference between the original and processed images. Lower values indicate better pixel-level accuracy.
- **PSNR (Peak Signal-to-Noise Ratio):** Measures reconstruction quality in decibels. Higher values indicate better reconstruction quality.
- **SSIM (Structural Similarity Index):** Measures structural similarity between images by considering luminance, contrast and structure. Values closer to 1 indicate greater similarity.

### Experimental Results

| Method | MSE ↓ | PSNR (dB) ↑ | SSIM ↑ |
|---|---:|---:|---:|
| Noisy Image | 0.0015524 | 28.090 | 0.63052 |
| Mean Filter | 0.0050179 | 22.995 | 0.71792 |
| Median Filter | 0.0041247 | 23.846 | 0.74151 |
| Gaussian Filter | 0.0025438 | 25.945 | 0.81193 |
| Wiener Filter | 0.00062239 | 32.059 | 0.88198 |
| **AI (DnCNN)** | **0.00057204** | **32.426** | **0.89481** |

### Graphical Comparison

![Image quality metrics comparison](quality_metrics_comparison.png)

The numerical results are also available in [filter_results.csv](filter_results.csv).

### Performance Ranking

Based on the three evaluation metrics, the five filters were ranked as follows:

| Rank | Filter |
|---:|---|
| 1 | AI (DnCNN) |
| 2 | Wiener Filter |
| 3 | Gaussian Filter |
| 4 | Median Filter |
| 5 | Mean Filter |

All three evaluation metrics produced the same ranking among the five tested filters.

## 7. Results and Discussion

The DnCNN filter achieved the best results across all three evaluation metrics, followed closely by the Wiener filter.

Compared with the Wiener filter, DnCNN achieved approximately:

- 8.1% lower MSE.
- 0.37 dB higher PSNR.
- 0.0128 higher SSIM.

Compared with the noisy image, DnCNN achieved approximately:

- 63.15% reduction in MSE.
- 4.34 dB improvement in PSNR.
- 0.2643 improvement in SSIM.

The Mean, Median and Gaussian filters improved SSIM compared with the noisy image. However, their MSE increased and PSNR decreased because the smoothing process removed useful image details along with the noise.

This demonstrates that reducing visible noise does not necessarily improve pixel-level accuracy. Therefore, using multiple evaluation metrics together with visual observations provides a more complete understanding of filtering performance.

The Wiener filter was the most effective traditional method in this experiment, while DnCNN provided the best overall balance between noise reduction and detail preservation.

### Technical Challenges and Solutions

During the experiment, several issues occurred when exporting comparison figures in MATLAB Online. The `saveas` and `exportgraphics` functions failed to save some figures correctly.

To solve these issues, the following changes were implemented:

- The image comparison files were created directly using image arrays, `insertText` and `imwrite`.
- A dedicated figure was created for the quality metrics graphs.
- Alternative export methods using `print`, `exportgraphics` and `getframe` were implemented.
- Error handling was added to prevent export failures from unnecessarily interrupting the experiment.
- A file verification function was implemented to check whether the generated PNG files were readable and the required output files existed.

The final implementation successfully generated and verified all 11 output files. These changes resolved the export issues without modifying the filtering parameters or numerical results.

## 8. Repository Files

| File | Description |
|---|---|
| `Gaussian_Filter_Comparison.m` | Complete MATLAB implementation |
| `original_image.png` | Original reference image |
| `noisy_image.png` | Image with Gaussian noise |
| `mean_filtered.png` | Mean filter result |
| `median_filtered.png` | Median filter result |
| `gaussian_filtered.png` | Gaussian filter result |
| `wiener_filtered.png` | Wiener filter result |
| `dncnn_filtered.png` | DnCNN filter result |
| `wiener_vs_dncnn.png` | Traditional and AI filter comparison |
| `complete_filter_comparison.png` | Visual comparison of all filters |
| `quality_metrics_comparison.png` | MSE, PSNR and SSIM comparison graphs |
| `filter_results.csv` | Numerical experimental results |
| `README.md` | Assignment documentation |

## 9. How to Run

1. Open MATLAB or MATLAB Online.
2. Download and open `Gaussian_Filter_Comparison.m`.
3. Ensure that the required toolboxes and pretrained DnCNN network are available.
4. Run the complete MATLAB script.
5. View the comparison figures and numerical results in the Command Window.
6. Check the final file verification messages.

All processed images, comparison figures and numerical results are automatically saved in the working folder when the export succeeds. The script also verifies the generated files and identifies the best-performing method for each evaluation metric.

### Requirements

- MATLAB or MATLAB Online
- Image Processing Toolbox
- Deep Learning Toolbox
- Computer Vision Toolbox
- Pretrained DnCNN network

## 10. Conclusion

This experiment demonstrated the differences between traditional and AI-based image denoising methods. Although all five filters reduced visible Gaussian noise, their ability to preserve image details varied.

DnCNN achieved the best overall performance, with the lowest MSE of 0.00057204, the highest PSNR of 32.4258 dB and the highest SSIM of 0.89481.

The Wiener filter also performed well and was the best traditional filtering method. The Mean, Median and Gaussian filters reduced visible noise but introduced more blurring and loss of detail.

The assignment also provided practical experience in MATLAB image processing, pretrained deep learning networks, quantitative image quality evaluation, automatic file generation and troubleshooting figure-export issues.

However, the experiment was limited to one reference image, one Gaussian noise level and selected filtering parameters. Further experiments with different images, noise levels and filtering parameters would be needed to determine whether DnCNN consistently outperforms traditional methods.

---

**Institution:** Savonia University of Applied Sciences

**Assignment:** Lab 7 – Traditional vs AI Gaussian Filters
