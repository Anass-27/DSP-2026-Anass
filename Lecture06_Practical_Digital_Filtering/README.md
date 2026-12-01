# Lecture 6 – Practical Digital Filtering Assignment

## 1. Objective

The objective of this assignment is to design, apply and evaluate digital filters using MATLAB. Two different applications are investigated:

- Filtering a synthetic sensor signal containing interference and random noise.
- Removing unwanted 50 Hz electrical hum from an audio recording.

The assignment compares FIR and IIR filters using time-domain analysis, frequency-domain analysis and numerical measurements.

## 2. Part A – Sensor Signal Filtering

### 2.1 Signal Generation

A synthetic sensor signal was generated with a sampling frequency of 1000 Hz and a duration of two seconds.

The clean signal consists of two frequency components:

- 5 Hz with an amplitude of 1.
- 12 Hz with an amplitude of 0.35.

To simulate a noisy measurement, interference at 50 Hz and 137 Hz was added together with random Gaussian noise.

A fixed random seed was used to ensure reproducible results.

### 2.2 Digital Filter Design

Two low-pass filters were designed with a cutoff frequency of 20 Hz.

| Parameter | FIR Filter | IIR Filter |
|---|---|---|
| Filter type | Low-pass FIR | Butterworth low-pass |
| Filter order | 60 | 4 |
| Cutoff frequency | 20 Hz | 20 Hz |
| Sampling frequency | 1000 Hz | 1000 Hz |
| Numerator coefficients | 61 | 5 |
| Denominator coefficients | 1 | 5 |
| Filtering method | `filtfilt` | `filtfilt` |

The 20 Hz cutoff was selected because the useful signal components are located at 5 Hz and 12 Hz, while the unwanted periodic interference is located at higher frequencies.

Both filters were applied using `filtfilt` to perform zero-phase offline filtering.

### 2.3 Time-Domain Comparison

![Sensor Time-Domain Comparison](sensor-time-comparison.png)

The figure compares the clean signal, noisy input, FIR output and IIR output over a 0.2-second interval.

The purpose of this comparison is to evaluate how closely the filtered signals follow the original clean sensor signal and whether the unwanted oscillations are reduced.

### 2.4 Frequency Response

![Sensor Frequency Response](sensor-frequency-response.png)

The frequency responses show how the FIR and IIR filters attenuate different frequency components.

The Butterworth IIR filter provides a sharper transition between the passband and stopband than the selected FIR filter, despite having a significantly lower filter order.

The plotted responses represent single-pass filtering. Since `filtfilt` applies the filter in both forward and reverse directions, the effective magnitude response is squared.

### 2.5 Frequency-Domain Analysis

![Sensor Amplitude Spectra](sensor-spectra.png)

The Fast Fourier Transform (FFT) was used to calculate the single-sided amplitude spectra of the noisy and filtered signals.

The main frequency components investigated were:

| Frequency | Description | Desired Filtering Behaviour |
|---|---|---|
| 5 Hz | Main sensor component | Preserve |
| 12 Hz | Secondary sensor component | Preserve |
| 50 Hz | Electrical interference | Attenuate |
| 137 Hz | Additional interference | Attenuate |

The frequency-domain comparison helps identify which components are preserved and which are reduced by the filters.

### 2.6 RMSE Evaluation

Root Mean Square Error (RMSE) was calculated against the known clean signal.

The previously recorded experimental results were:

| Signal | RMSE |
|---|---:|
| Noisy input | 0.3801 |
| FIR filtered signal | 0.1056 |
| IIR filtered signal | 0.0548 |

The IIR filter produced the lowest RMSE, indicating that its output was closer to the clean reference signal in this experiment.

RMSE provides a numerical measure of reconstruction error. However, it does not independently explain which frequency components were affected, whether useful information was removed or whether phase distortion occurred.

### 2.7 FIR and IIR Comparison

| Characteristic | FIR | IIR |
|---|---|---|
| Filter order | Higher | Lower |
| Computational requirements per pass | Higher | Lower |
| Phase response | Linear phase with symmetric coefficients | Generally nonlinear phase |
| Stability | Inherently stable for finite coefficients | Depends on filter design |
| Transition behaviour in this experiment | Wider | Sharper |
| Recorded RMSE | 0.1056 | 0.0548 |

The IIR filter was more suitable for the selected sensor filtering requirements because it achieved a lower reconstruction error with fewer coefficients.

An FIR filter may be preferred when predictable linear phase is important. An IIR filter may be preferred when computational efficiency and a sharp frequency transition are required.

## 3. Part B – Audio Hum Reduction

### 3.1 Audio Preparation

The built-in MATLAB Handel audio recording was used as the clean reference signal.

A sinusoidal interference signal at 50 Hz with an amplitude of 0.15 was added to simulate unwanted electrical hum.

The sampling frequency was checked before designing the filters to ensure that the required stop-band frequencies were below the Nyquist frequency.

### 3.2 Band-Stop Filter Design

Two Butterworth band-stop filters were designed to investigate the effect of different stop-band widths.

| Parameter | Narrow Filter | Wide Filter |
|---|---|---|
| Filter type | Butterworth band-stop | Butterworth band-stop |
| Butterworth design order | 2 | 2 |
| Resulting band-stop filter order | 4 | 4 |
| Lower stop-band edge | 49 Hz | 45 Hz |
| Upper stop-band edge | 51 Hz | 55 Hz |
| Stop-band width | 2 Hz | 10 Hz |
| Target interference | 50 Hz | 50 Hz |
| Filtering method | `filtfilt` | `filtfilt` |

The narrow filter was designed to reduce the 50 Hz interference while preserving nearby audio frequencies.

The wider filter was included to investigate the trade-off between interference reduction and preservation of useful audio content.

### 3.3 Audio Waveform Comparison

![Audio Waveform Comparison](audio-waveform-comparison.png)

The waveform comparison shows four versions of the audio signal:

- Original clean audio.
- Audio with added 50 Hz hum.
- Audio filtered using the narrow band-stop filter.
- Audio filtered using the wide band-stop filter.

All signals are displayed using the same axes to provide a fair comparison.

### 3.4 Audio Frequency Spectrum

![Audio Spectrum Comparison](audio-spectrum-comparison.png)

The FFT was used to compare the frequency components of the clean, hum-added and filtered audio signals.

The added interference introduces a component around 50 Hz. The band-stop filters are designed to attenuate this component while preserving frequencies outside their stop bands.

The spectrum is displayed between 0 and 150 Hz to provide a clearer view of the affected frequency range.

### 3.5 Filter Frequency Responses

![Audio Filter Frequency Responses](audio-filter-responses.png)

The figure compares the frequency responses of the narrow and wide band-stop filters.

The narrow filter affects a smaller frequency range, while the wider filter attenuates a larger range of frequencies around 50 Hz.

The wider filter may be more suitable when the interference frequency varies, but it can also remove more useful low-frequency audio content.

### 3.6 Attenuation at 50 Hz

The frequency response was evaluated at exactly 50 Hz using the MATLAB `freqz` function.

The effective attenuation for forward-backward filtering was calculated using:

`Attenuation = 40 × log10(|H(50 Hz)|)`

The previously recorded results were:

| Filter | Effective Response at 50 Hz |
|---|---:|
| Narrow band-stop filter | −160.01 dB |
| Wide band-stop filter | −104.10 dB |

These values represent the calculated filter response rather than the measured reduction of the complete audio recording.

Although the narrow filter produced a deeper calculated attenuation at exactly 50 Hz, this does not mean that it will always perform better when the interference frequency changes.

### 3.7 Audio Playback

The MATLAB script plays the following audio signals:

1. Audio with added 50 Hz hum.
2. Audio processed using the narrow band-stop filter.
3. Audio processed using the wide band-stop filter.

The same playback gain is applied to all three signals to allow a fair listening comparison.

Audio playback complements the numerical and graphical analysis by helping evaluate whether unwanted hum is reduced and whether useful audio content is affected.

## 4. Engineering Discussion

### 4.1 Cutoff Frequency Selection

The 20 Hz low-pass cutoff is appropriate because the known useful sensor components are located at 5 Hz and 12 Hz.

This selection assumes that useful measurement information above 20 Hz is not required. In a real sensor system, the useful frequency range should be investigated before selecting the cutoff frequency.

### 4.2 Filter Performance

The Butterworth IIR filter achieved the lowest recorded RMSE in the sensor experiment.

Its frequency response also provides a sharper transition than the selected FIR design. However, filter selection should consider other requirements, including phase response, stability, computational efficiency and signal preservation.

### 4.3 Real-Time Filtering and Latency

The `filtfilt` function performs forward-backward filtering and requires access to future samples. Therefore, it is suitable for offline processing rather than continuous low-latency applications.

For real-time sensor processing, a causal filter could be implemented using the MATLAB `filter` function while maintaining the filter state between incoming data blocks.

A symmetric FIR filter of order 60 introduces a group delay of 30 samples, corresponding to 30 milliseconds at a sampling frequency of 1000 Hz.

An IIR filter may require fewer computations, but its phase response and frequency-dependent delay must also be considered.

### 4.4 Electrical Hum and Frequency Variation

A narrow band-stop filter is suitable for steady 50 Hz interference because it limits attenuation to a small frequency range.

If the interference frequency changes, a wider band-stop filter or an adaptive notch filter could be considered.

The main trade-off is between interference reduction and preservation of useful audio frequencies.

### 4.5 Limitations and Possible Improvements

The sensor experiment uses a synthetic signal with known frequency components. Real sensor measurements may contain more complex noise, changing operating conditions and unexpected interference.

The audio experiment also uses artificially generated interference at a fixed frequency.

Possible improvements include:

- Testing the filters with real sensor measurements.
- Investigating different cutoff frequencies and filter orders.
- Testing audio interference with changing frequencies.
- Measuring actual audio hum reduction before and after filtering.
- Comparing offline filtering with real-time implementations.
- Investigating filtering behaviour near the beginning and end of the signals.

## 5. MATLAB Requirements

- MATLAB or MATLAB Online.
- Signal Processing Toolbox.
- Built-in Handel audio recording.

The MATLAB version and installed Signal Processing Toolbox information are displayed when the script is executed.

### MATLAB Functions Used

| Function | Purpose |
|---|---|
| `fir1` | FIR filter design |
| `butter` | Butterworth IIR filter design |
| `filtfilt` | Zero-phase offline filtering |
| `freqz` | Frequency response analysis |
| `fft` | Frequency-domain analysis |
| `sound` | Audio playback |
| `plot` | Signal visualisation |
| `table` | Numerical results presentation |
| `saveas` | Figure export |

## 6. Repository Files

| File | Description |
|---|---|
| `Practical_Digital_Filtering.m` | Combined MATLAB implementation of Parts A and B |
| `sensor-time-comparison.png` | Sensor time-domain comparison |
| `sensor-frequency-response.png` | FIR and IIR frequency responses |
| `sensor-spectra.png` | Sensor amplitude spectra |
| `audio-waveform-comparison.png` | Audio waveform comparison |
| `audio-spectrum-comparison.png` | Audio frequency spectrum comparison |
| `audio-filter-responses.png` | Narrow and wide band-stop filter responses |
| `README.md` | Assignment documentation |

## 7. How to Run

1. Download the MATLAB script.
2. Open MATLAB or MATLAB Online.
3. Ensure that the Signal Processing Toolbox is available.
4. Open `Practical_Digital_Filtering.m`.
5. Run the complete script.
6. Review the generated figures and numerical results in the Command Window.
7. Listen to the audio comparisons.

The script automatically generates the six comparison figures.

## 8. Conclusion

This assignment demonstrated the practical application of digital filtering to sensor and audio signals.

FIR and Butterworth IIR low-pass filters were used to reduce unwanted interference in a synthetic sensor signal. The recorded RMSE results indicated that the selected IIR filter provided better reconstruction of the clean signal.

Narrow and wide Butterworth band-stop filters were also investigated for reducing 50 Hz electrical hum in audio.

The experiments demonstrated the importance of selecting suitable filter parameters, analysing signals in both the time and frequency domains, and considering engineering trade-offs related to computational efficiency, phase response, latency and preservation of useful signal components.

---
