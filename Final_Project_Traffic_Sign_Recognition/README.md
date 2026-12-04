# Traffic Sign Detection and Recognition Using Digital Image Processing

**Digital Signal Processing – Mini Project**

Savonia University of Applied Sciences

## 1. Project Description

This project implements a traffic sign detection and recognition
system using traditional digital signal processing and image
processing techniques in Python.

The system detects traffic signs, identifies their geometric
shapes, determines their categories and recognises their meanings.

The final implementation (V4) uses rule-based classification,
optical character recognition (OCR) and template matching
without training a deep learning model.

## 2. Objectives

- Apply digital signal processing techniques to digital images.
- Analyse images in spatial and frequency domains.
- Compare Gaussian and median filtering techniques.
- Detect traffic signs using colour and geometric features.
- Recognise traffic sign categories and meanings.
- Evaluate recognition performance and processing time.

## 3. Methodology

The recognition pipeline consists of the following stages:

1. Image acquisition and signal analysis.
2. Gaussian filtering and image preprocessing.
3. HSV colour segmentation.
4. Morphological opening and closing.
5. Canny edge detection.
6. Contour extraction and geometric shape analysis.
7. Rule-based traffic sign classification.
8. OCR and pictogram template matching.
9. Candidate validation and duplicate removal.
10. Performance evaluation.

## 4. Supported Traffic Signs

| Category | Recognised signs |
|---|---|
| Priority | STOP, Give way, Priority road |
| Prohibition | No entry |
| Restriction | Speed limits |
| Mandatory | Turn right, Turn left |
| Information | Pedestrian crossing |
| Warning | Roadworks, Double bend |

## 5. Dataset

The project uses 24 images divided into two datasets.

| Dataset | Images | Purpose |
|---|---:|---|
| Development | 13 | Algorithm development and evaluation |
| Additional testing | 11 | Evaluation under challenging conditions |
| Total | 24 | Complete project dataset |

The development dataset includes one negative test image.

Reference warning pictograms are automatically extracted from
the development images. No separate trained model is required.

## 6. Results

### Development Dataset

The previous V4 evaluation achieved the following results:

| Metric | Result |
|---|---:|
| Detection rate | 100% |
| Shape accuracy | 100% |
| Category accuracy | 100% |
| Meaning accuracy | 100% |
| False detections in negative image | 0 |

![Recognition Performance](results/recognition_performance.png)

### Additional Testing

| Metric | V3 | V4 |
|---|---:|---:|
| Total predictions | 25 | 11 |
| True positives | 8 | 9 |
| False positives | 17 | 2 |
| False negatives | 3 | 2 |
| Precision | 32.00% | 81.82% |
| Recall | 72.73% | 81.82% |
| F1-score | 44.44% | 81.82% |

The additional testing metrics are based on manual evaluation
of selected target signs.

### Recognition Examples

![Traffic Sign Recognition Results](results/traffic_sign_results.png)

The detailed development evaluation is available in
[traffic_sign_evaluation.csv](results/traffic_sign_evaluation.csv).

## 7. Project Structure

```text
Final_Project_Traffic_Sign_Recognition/
├── Traffic_Sign_Recognition.ipynb
├── README.md
├── requirements.txt
├── .gitignore
├── dataset/
│   ├── development/
│   └── testing/
└── results/
    ├── recognition_performance.png
    ├── traffic_sign_evaluation.csv
    └── traffic_sign_results.png
```

## 8. Technologies and Libraries

- Python
- Google Colab
- OpenCV
- NumPy
- Matplotlib
- Pandas
- Tesseract OCR
- Pytesseract

## 9. Running the Project

1. Open Traffic_Sign_Recognition.ipynb in Google Colab.
2. Run the environment setup cell.
3. Load the development and testing datasets.
4. Run the notebook cells sequentially.
5. Review the recognition results and evaluation graphs.

## 10. Limitations

- Recognition depends on predefined colour thresholds.
- Small or poorly illuminated signs may be missed.
- Complex backgrounds may produce false detections.
- Warning recognition is limited to available pictogram templates.
- OCR increases processing time.
- Speed limits are assumed to be expressed in km/h.
- Both datasets contributed to algorithm development and therefore
  do not provide a fully independent evaluation.

## 11. Future Improvements

- Larger independent testing dataset.
- Adaptive colour segmentation.
- Additional traffic sign templates.
- Improved OCR performance.
- Real-time video processing.

## 12. Academic Context

This project was developed as part of the Digital Signal
Processing course at Savonia University of Applied Sciences.
