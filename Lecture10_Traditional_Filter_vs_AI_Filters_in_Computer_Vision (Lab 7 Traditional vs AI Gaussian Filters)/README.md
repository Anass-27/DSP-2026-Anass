# Lab 7 – Traditional vs AI Gaussian Filters

## 1. Objective

The objective of this laboratory assignment is to compare traditional image filtering methods with an AI-based denoising method for removing Gaussian noise. The experiment evaluates five different filters using Mean Square Error (MSE), Peak Signal-to-Noise Ratio (PSNR) and Structural Similarity Index (SSIM).

## 2. Image Preparation and Gaussian Noise

The MATLAB sample image `cameraman.tif` was used as the original reference image. The image was converted to double precision, and Gaussian noise was added with a mean of zero and a standard deviation of 0.04.

A fixed random seed of 42 was used to ensure reproducible results.

| Original image | Noisy image |
|---|---|
| ![Original image](original_image.png) | ![Noisy image](noisy_image.png) |

The added Gaussian noise reduced the image quality and made fine details more difficult to distinguish.

## 3. Traditional Wiener Filter

The adaptive Wiener filter was applied using a 5 × 5 neighbourhood and a known noise variance of 0.0016.

The Wiener filter adjusts the amount of smoothing according to the local image variance. It reduces noise in smooth areas while preserving important edges and details.

![Wiener filter](wiener_filtered.png)

## 4. AI-Based DnCNN Filter

The pretrained DnCNN (Denoising Convolutional Neural Network) was used to remove Gaussian noise from the image.

Unlike traditional filtering methods, DnCNN uses features learned during training to distinguish noise from useful image information. No additional network training was required.

![DnCNN filter](dncnn_filtered.png)

### Wiener vs DnCNN Comparison

![Wiener and DnCNN comparison](wiener_vs_dncnn.png)

Both methods reduced Gaussian noise effectively. However, DnCNN produced a slightly clearer image and achieved better numerical results.

## 5. Additional Traditional Filters

Three additional traditional filters were implemented to cover the learning outcomes of the assignment.

| Filter | Parameters | Description |
|---|---|---|
| Mean | 5 × 5 window | Replaces each pixel with the average of neighbouring pixels. |
| Median | 5 × 5 window | Replaces each pixel with the median of neighbouring pixels. |
| Gaussian | 5 × 5 window, σ = 1 | Applies weighted averaging to reduce noise. |
| Wiener | 5 × 5 window | Adapts filtering according to local image variance. |
| DnCNN | Pretrained network | Uses deep learning to remove Gaussian noise. |

### Complete Visual Comparison

![Complete filter comparison](complete_filter_comparison.png)

The Mean, Median and Gaussian filters reduced visible noise but also introduced blurring. The Wiener and DnCNN filters preserved the edges and fine details more effectively.

## 6. Quantitative Evaluation

Three image quality metrics were used to compare the filtered images with the original reference image.

- **MSE:** Measures the average squared difference between the original and processed images. Lower values indicate better pixel-level accuracy.
- **PSNR:** Measures reconstruction quality in decibels. Higher values indicate better reconstruction quality.
- **SSIM:** Measures structural similarity between images. Values closer to 1 indicate greater similarity.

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

## 7. Results and Discussion

The DnCNN filter achieved the best results across all three evaluation metrics, followed closely by the Wiener filter.

Compared with the Wiener filter, DnCNN achieved approximately:

- 8.1% lower MSE.
- 0.37 dB higher PSNR.
- 0.0128 higher SSIM.

The Mean, Median and Gaussian filters improved SSIM compared with the noisy image. However, their MSE increased and PSNR decreased because the smoothing process removed useful image details along with the noise.

The Wiener filter was the most effective traditional method in this experiment, while DnCNN provided the best overall balance between noise reduction and detail preservation.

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
| `quality_metrics_comparison.png` | MSE, PSNR and SSIM graphs |
| `filter_results.csv` | Numerical experimental results |
| `README.md` | Assignment documentation |

## 9. How to Run

1. Open MATLAB or MATLAB Online.
2. Download and open `Gaussian_Filter_Comparison.m`.
3. Ensure the required toolboxes and pretrained DnCNN network are available.
4. Run the complete script.
5. View the comparison figures and numerical results in the Command Window.

All processed images, comparison figures and numerical results are automatically saved in the working folder.

### Requirements

- MATLAB
- Image Processing Toolbox
- Deep Learning Toolbox
- Pretrained DnCNN network

## 10. Conclusion

This experiment demonstrated the differences between traditional and AI-based image denoising methods. Although all five filters reduced visible Gaussian noise, their ability to preserve image details varied.

DnCNN achieved the best overall performance, with the lowest MSE and highest PSNR and SSIM values. The Wiener filter also performed well and was the best traditional filtering method.

However, the experiment was limited to one reference image, one Gaussian noise level and selected filtering parameters. Further experiments with different images and noise levels would be needed to determine whether DnCNN consistently outperforms traditional methods.

---


**Institution:** Savonia University of Applied Sciences

**Assignment:** Lab 7 – Traditional vs AI Gaussian Filters
