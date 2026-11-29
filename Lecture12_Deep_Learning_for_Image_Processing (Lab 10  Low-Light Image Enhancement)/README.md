# Lab 10 – Low-Light Image Enhancement with a Pretrained SID Model

## 1. Objective

The objective of this laboratory assignment is to enhance a low-light image using a pretrained deep learning model in MATLAB. The experiment uses the pretrained SID (Learning to See in the Dark) network without downloading the complete training dataset or retraining the model.

The assignment also investigates how changing the darkening factor affects the quality of the enhanced image.

## 2. Input Image

The provided `Example_03.png` image was used for this experiment. The image was already dark and contained visible noise, making it suitable for low-light image enhancement.

![Original input image](Example_03.png)

## 3. Methodology

The following processing steps were implemented in MATLAB:

1. Download and load the pretrained SID network.
2. Read the input image and resize it to 512 × 512 pixels.
3. Simulate low-light conditions and add Gaussian noise.
4. Convert the image to grayscale and create a simulated four-channel RAW input.
5. Process the image using the pretrained network.
6. Display and save the enhanced results.
7. Compare the baseline and improved experiments.

## 4. Baseline Experiment

The original parameters provided by the lecturer were used in the baseline experiment.

```matlab
darkFactor = 0.03;
I_dark = I * darkFactor;
I_dark_noisy = imnoise(I_dark, "gaussian", 0, 0.002);
```

Since the original image was already dark, reducing its brightness to 3% made most of the important details difficult to distinguish from noise.

The pretrained network increased the brightness slightly but failed to recover the text and structural details.

![Baseline experiment](baseline_comparison.png)

## 5. Implemented Improvement

The main modification was changing the darkening factor from `0.03` to `1.0`.

```matlab
darkFactor = 1.0;
```

This change prevents unnecessary darkening of the original low-light image and preserves more useful information for the pretrained network.

The noise variance, random seed, input image size and pretrained network remained unchanged to ensure a consistent comparison.

| Parameter | Baseline | Improved |
|---|---:|---:|
| Dark factor | 0.03 | 1.0 |
| Gaussian noise variance | 0.002 | 0.002 |
| Random seed | 42 | 42 |
| Input image size | 512 × 512 | 512 × 512 |
| Model | Pretrained SID | Pretrained SID |

![Improved experiment](improved_comparison.png)

## 6. Results and Discussion

The improved experiment produced a visibly better result than the baseline experiment. The text, edges and structural details became clearer, while the overall brightness increased.

![Final comparison](final_comparison.png)

| Image characteristic | Baseline | Improved |
|---|---|---|
| Brightness | Very low | Improved |
| Text visibility | Almost unreadable | Clearly visible |
| Structural details | Mostly lost | Preserved |
| Noise | Dominant | Still visible |
| Overall visual quality | Poor | Improved |

Although the enhanced image still contains noise and a brownish colour tint, the modification successfully improved the visibility of important image details.

One limitation is that the script uses simulated four-channel RAW data created from a grayscale image instead of actual RAW camera data. This may affect colour accuracy and restoration quality.

The results were evaluated through visual comparison.

## 7. Repository Files

| File | Description |
|---|---|
| `Low_Light_Enhancement.m` | Complete MATLAB script |
| `Example_03.png` | Original input image |
| `enhanced_baseline.png` | Baseline enhanced image |
| `enhanced_improved.png` | Improved enhanced image |
| `baseline_comparison.png` | Baseline experiment visualization |
| `improved_comparison.png` | Improved experiment visualization |
| `final_comparison.png` | Direct comparison of the results |
| `README.md` | Project documentation |

## 8. How to Run

1. Download the MATLAB script and input image.
2. Place both files in the same MATLAB working folder.
3. Open `Low_Light_Enhancement.m`.
4. Run the complete script.
5. The pretrained SID model will be downloaded automatically if it is not already available.
6. Both experiments will run automatically, and the resulting images and comparison figures will be saved in the working folder.

### Requirements

- MATLAB
- Image Processing Toolbox
- Deep Learning Toolbox
- Internet connection for the initial model download

## 9. Conclusion

This experiment demonstrated that selecting suitable preprocessing parameters is important for low-light image enhancement. Changing the darkening factor from 0.03 to 1.0 prevented excessive darkening and allowed the pretrained SID network to produce a clearer image.

The results also demonstrate that a pretrained deep learning model can be used for image enhancement without additional training.

---
