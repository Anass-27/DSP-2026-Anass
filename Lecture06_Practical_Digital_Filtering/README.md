# Lecture 6 – Practical Digital Filtering

## 1. Introduction

The purpose of this assignment is to investigate practical digital filtering techniques using MATLAB. The assignment consists of two experiments:

- **Part A:** Sensor signal filtering using FIR and IIR low-pass filters.
- **Part B:** Audio hum reduction using narrow and wide Butterworth band-stop filters.

The performance of the filters is evaluated using time-domain comparisons, frequency responses, amplitude spectra and numerical measurements.

## 2. Part A – Sensor Signal Filtering

### Signal Generation

A synthetic sensor signal was generated using a sampling frequency of 1000 Hz and a duration of two seconds.

The signal contains the following components:

| Component | Frequency | Amplitude |
|---|---:|---:|
| Useful signal | 5 Hz | 1.00 |
| Useful signal | 12 Hz | 0.35 |
| Interference | 50 Hz | 0.35 |
| Interference | 137 Hz | 0.20 |
| Gaussian noise | Broadband | 0.25 standard deviation |

A fixed random seed was used to ensure reproducibility.

### Filter Design

Two low-pass filters were implemented to remove unwanted interference while preserving the useful signal components.

| Parameter | FIR | Butterworth IIR |
|---|---|---|
| Filter order | 60 | 4 |
| Cutoff frequency | 20 Hz | 20 Hz |
| Sampling frequency | 1000 Hz | 1000 Hz |
| Filtering function | `filtfilt` | `filtfilt` |

The cutoff frequency of 20 Hz was selected because the useful signal components are below this frequency, while the periodic interference is located at 50 Hz and 137 Hz.

The `filtfilt` function was used to perform zero-phase filtering and avoid phase distortion.

### Time-Domain Comparison

![Sensor Time Comparison](sensor-time-comparison.png)

The figure compares the original clean signal, noisy signal, FIR filtered signal and IIR filtered signal.

The comparison illustrates how the filters reduce unwanted oscillations and reconstruct the original sensor signal.

### Frequency Response

![Sensor Frequency Response](sensor-frequency-response.png)

The frequency responses show the attenuation characteristics of the two filters.

The selected Butterworth IIR filter provides a sharper transition between the passband and stopband with a significantly lower filter order.

The plotted frequency responses represent single-pass filtering. Forward-backward filtering with `filtfilt` squares the magnitude response.

### Amplitude Spectra

![Sensor Spectra](sensor-spectra.png)

The Fast Fourier Transform (FFT) was used to analyse the frequency components of the signals.

The main objective was to preserve the useful 5 Hz and 12 Hz components while reducing interference at 50 Hz and 137 Hz.

### RMSE Results

The Root Mean Square Error (RMSE) was calculated against the original clean signal.

| Signal | RMSE |
|---|---:|
| Noisy signal | 0.3801 |
| FIR filtered signal | 0.1056 |
| IIR filtered signal | 0.0548 |

The recorded results indicate that both filters reduced the reconstruction error. The IIR filter achieved the lowest RMSE and provided better reconstruction of the clean signal in this experiment.

### FIR and IIR Comparison

| Characteristic | FIR | IIR |
|---|---|---|
| Filter order | Higher | Lower |
| Computational requirements | Higher | Lower |
| Phase response | Linear phase with symmetric coefficients | Generally nonlinear |
| Stability | Inherently stable | Depends on filter design |
| Transition width in this experiment | Wider | Narrower |
| RMSE | 0.1056 | 0.0548 |

The IIR filter was more effective for the selected sensor signal. However, FIR filters can be preferable in applications where predictable linear phase is important.

## 3. Part B – Audio Hum Reduction

### Audio Signal Preparation

The built-in MATLAB Handel audio recording was used as the original audio signal.

A sinusoidal interference signal with a frequency of 50 Hz and an amplitude of 0.15 was added to simulate electrical hum.

### Band-Stop Filter Design

Two Butterworth band-stop filters were implemented.

| Parameter | Narrow Filter | Wide Filter |
|---|---|---|
| Filter type | Butterworth band-stop | Butterworth band-stop |
| Design order | 2 | 2 |
| Resulting filter order | 4 | 4 |
| Frequency range | 49–51 Hz | 45–55 Hz |
| Bandwidth | 2 Hz | 10 Hz |
| Target interference | 50 Hz | 50 Hz |
| Filtering function | `filtfilt` | `filtfilt` |

The narrow filter was designed to remove the 50 Hz interference while preserving nearby audio frequencies. The wider filter was implemented to investigate the effect of increasing the stop-band width.

### Audio Waveform Comparison

![Audio Waveform Comparison](audio-waveform-comparison.png)

The figure compares the original audio, audio containing electrical hum, narrow-filtered audio and wide-filtered audio.

### Audio Spectrum Comparison

![Audio Spectrum Comparison](audio-spectrum-comparison.png)

The frequency-domain comparison focuses on the frequency range from 0 to 150 Hz.

The added electrical hum introduces an unwanted component around 50 Hz. The band-stop filters are designed to attenuate this component while preserving frequencies outside their stop bands.

### Filter Frequency Responses

![Audio Filter Responses](audio-filter-responses.png)

The frequency responses illustrate the difference between the narrow and wide band-stop filters.

The narrow filter affects a smaller frequency range, while the wider filter provides attenuation over a broader range around 50 Hz.

### Attenuation Results

The effective filter response at 50 Hz was calculated using the `freqz` function and accounting for forward-backward filtering.

| Filter | Calculated Response at 50 Hz |
|---|---:|
| Narrow band-stop filter | −160.01 dB |
| Wide band-stop filter | −104.10 dB |

These recorded values represent the theoretical effective filter response at exactly 50 Hz, rather than the measured attenuation of the complete audio recording.

The narrow filter provides a deeper calculated attenuation at exactly 50 Hz, while the wider filter is less sensitive to small variations in the interference frequency.

### Audio Playback

The MATLAB script allows the user to listen to three audio versions:

- Audio containing 50 Hz electrical hum.
- Audio processed using the narrow band-stop filter.
- Audio processed using the wide band-stop filter.

The same playback gain is used for all three versions to provide a fair listening comparison.

## 4. Engineering Discussion

### Cutoff Frequency Selection

The 20 Hz cutoff frequency was selected to preserve the useful sensor components at 5 Hz and 12 Hz while reducing higher-frequency interference.

This assumes that the sensor does not contain useful information above 20 Hz.

### Filter Performance

The Butterworth IIR filter achieved better results in the sensor experiment based on the recorded RMSE values and the transition characteristics of its frequency response.

However, the most suitable filter depends on the application requirements, including computational efficiency, stability, phase response and acceptable delay.

### Real-Time Implementation

The `filtfilt` function requires access to future samples and is therefore unsuitable for continuous low-latency processing.

For real-time applications, causal filtering could be implemented using the MATLAB `filter` function while maintaining the filter state between incoming data blocks.

The selected FIR filter introduces a group delay of 30 samples, corresponding to 30 milliseconds at a sampling frequency of 1000 Hz.

An IIR filter can provide lower computational requirements, although its nonlinear phase response must be considered.

### Narrow and Wide Band-Stop Filters

A narrow band-stop filter is suitable when the interference frequency remains stable at 50 Hz.

If the interference frequency changes, a wider band-stop filter may provide more reliable interference reduction. However, it may also remove useful audio components close to 50 Hz.

An adaptive notch filter could be considered when the interference frequency changes continuously.

### Limitations and Improvements

The sensor signal and electrical hum used in this assignment were artificially generated. Real-world signals may contain more complex and variable interference.

Forward-backward filtering can also introduce transient effects near the beginning and end of the signal.

Possible improvements include:

- Testing the filters using real sensor measurements.
- Comparing different filter orders and cutoff frequencies.
- Testing electrical hum with varying frequencies.
- Measuring actual audio interference reduction.
- Investigating filtering effects near signal boundaries.
- Implementing and evaluating real-time filtering.

## 5. Software and Requirements

- MATLAB or MATLAB Online.
- Signal Processing Toolbox.
- MATLAB built-in Handel audio recording.

The MATLAB version and Signal Processing Toolbox information are displayed in the Command Window when the scripts are executed.

### MATLAB Functions Used

| Function | Purpose |
|---|---|
| `fir1` | FIR filter design |
| `butter` | Butterworth filter design |
| `filtfilt` | Zero-phase filtering |
| `freqz` | Frequency response analysis |
| `fft` | Frequency-domain analysis |
| `sound` | Audio playback |
| `plot` | Signal visualisation |
| `saveas` | Figure export |


## 6. How to Run

1. Download the MATLAB scripts.
2. Open MATLAB or MATLAB Online.
3. Ensure that the Signal Processing Toolbox is installed.
4. Run `Part_A_Sensor_Filter.m` to perform the sensor filtering experiment.
5. Review the generated figures and RMSE results.
6. Run `Part_B_Audio_Filter.m` to perform the audio filtering experiment.
7. Review the frequency responses, attenuation results and audio playback.

Both scripts automatically generate their corresponding figures. If the exported PNG files cannot be opened, the results can still be viewed directly in MATLAB by running the scripts.

## 7. Conclusion

This assignment demonstrated the practical application of digital filtering in sensor and audio signal processing.

The sensor experiment showed that both FIR and IIR filters can reduce unwanted interference and random noise. The selected Butterworth IIR filter achieved the lowest recorded RMSE.

The audio experiment demonstrated how narrow and wide band-stop filters can be used to reduce electrical hum and highlighted the trade-off between interference attenuation and preservation of useful audio frequencies.

The assignment improved understanding of filter design, frequency-domain analysis, signal reconstruction and practical engineering considerations.
---
