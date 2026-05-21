# DSP Audio Signal Analysis Pipeline (MATLAB)

## Author
Abderrahmane

## Version
v1.0 – Initial implementation of DSP feature extraction pipeline

## Date
2026-05-21

---

## Project Description

This project implements a complete Digital Signal Processing (DSP) workflow in MATLAB for analyzing synthetic audio signals.

The goal is to understand how a signal behaves in different representations and how time-domain information transforms into frequency-domain and feature-based representations.

The project focuses on clear sine wave signals in order to observe frequency behavior without noise or external distortions.

---

## Signal Definition

Three synthetic signals were generated using a fixed sampling frequency:

```matlab
Fs = 44100;
t = 0:1/Fs:3;
```

Generated signals:

```matlab
xA = sin(2*pi*2000*t);   % Class A (2 kHz)
xB = sin(2*pi*8000*t);   % Class B (8 kHz)
xC = sin(2*pi*15000*t);  % Class C (15 kHz)
```

### Audio Samples

| Class A – 2 kHz | Class B – 8 kHz | Class C – 15 kHz |
|:-:|:-:|:-:|
| [▶ Play classA.wav](signals/classA.wav) | [▶ Play classB.wav](signals/classB.wav) | [▶ Play classC.wav](signals/classC.wav) |

The classification is based on frequency ranges:

- Class A: F < 5 kHz
- Class B: 5 kHz < F < 12 kHz
- Class C: F > 12 kHz

Each signal is stored as a WAV file using MATLAB:

```matlab
audiowrite('classA.wav', xA, Fs);
audiowrite('classB.wav', xB, Fs);
audiowrite('classC.wav', xC, Fs);
```

---

## Project Structure

```
DSP-Audio-Pipeline/
│   main.m
│   README.md
│
├───results/
│   │   features.mat
│   ├───fft/
│   │       classA.wav_fft.png
│   │       classB.wav_fft.png
│   │       classC.wav_fft.png
│   ├───spectrograms/
│   │       classA.wav_spec.png
│   │       classB.wav_spec.png
│   │       classC.wav_spec.png
│   ├───summary/
│   │       feature_space.png
│   └───waveforms/
│           classA.wav_wave.png
│           classB.wav_wave.png
│           classC.wav_wave.png
│
├───signals/
│       classA.wav
│       classB.wav
│       classC.wav
│
└───src/
    ├───dsp/
    │       compute_fft.m
    │       compute_spectrogram.m
    └───features/
            compute_rms.m
            extract_features.m
            spectral_centroid.m
```

---

## Processing Pipeline

Each signal is processed through the following stages.

---

### 1. Loading

Audio signals are loaded using:

```matlab
[x, Fs] = audioread(file_path);
```

`x` represents the amplitude values of the signal, and `Fs` is the sampling frequency.

---

### 2. Time-Domain Analysis

The signal is analyzed in the time domain by plotting amplitude over time.

Time axis is defined as `t = 0` to `N/Fs`.

| Class A – 2 kHz | Class B – 8 kHz | Class C – 15 kHz |
|:-:|:-:|:-:|
| ![Waveform A](results/waveforms/classA.wav_wave.png) | ![Waveform B](results/waveforms/classB.wav_wave.png) | ![Waveform C](results/waveforms/classC.wav_wave.png) |

---

### 3. Frequency-Domain Analysis (FFT)

The Fast Fourier Transform is applied to extract frequency content:

```matlab
X = abs(fft(x));
f = (0:length(x)-1) * (Fs / length(x));
```

Only the first half of the spectrum is used for analysis since the signal is real-valued.

| Class A – 2 kHz | Class B – 8 kHz | Class C – 15 kHz |
|:-:|:-:|:-:|
| ![FFT A](results/fft/classA.wav_fft.png) | ![FFT B](results/fft/classB.wav_fft.png) | ![FFT C](results/fft/classC.wav_fft.png) |

---

### 4. Time-Frequency Analysis (Spectrogram)

The spectrogram is used to observe how frequency content evolves over time:

```matlab
spectrogram(x, 256, 200, 512, Fs, 'yaxis');
```

This representation combines both time and frequency information.

| Class A – 2 kHz | Class B – 8 kHz | Class C – 15 kHz |
|:-:|:-:|:-:|
| ![Spectrogram A](results/spectrograms/classA.wav_spec.png) | ![Spectrogram B](results/spectrograms/classB.wav_spec.png) | ![Spectrogram C](results/spectrograms/classC.wav_spec.png) |

---

### 5. Feature Extraction

For each signal, two main features are extracted:

- **RMS (Root Mean Square)** — signal energy
- **Spectral Centroid** — frequency distribution center

Each signal is represented as a feature vector:

```matlab
X = [RMS, Spectral_Centroid]
```

---

## Feature Space

The 2D feature space plot shows clear separation between all three signal classes:

![Feature Space](results/summary/feature_space.png)

The dataset contains the following feature matrix:

```
all_features = [
    RMS_A, Centroid_A;
    RMS_B, Centroid_B;
    RMS_C, Centroid_C
];
```

---

## Interpretation

Although the signals are simple sine waves, the system clearly demonstrates:

- Frequency separation in FFT analysis
- Stable spectral centroid per class
- Constant RMS behavior per signal
- Clear separation in feature space

This confirms that the DSP pipeline is correctly implemented.

---

## Key Concepts

### Signal Acquisition — From Physical World to Digital Data

**Analog Sensors**
Physical phenomena (sound, pressure, temperature, electromagnetic fields) are first captured by analog sensors. These produce continuous voltage signals that represent the real-world quantity.

**ADC — Analog-to-Digital Conversion**
The analog sensor output is fed into an ADC (Analog-to-Digital Converter), which converts the continuous signal into a discrete sequence of numbers that a computer or DSP processor can process.

The ADC performs two operations:
- **Sampling** — measuring the signal at fixed time intervals defined by the sampling frequency `Fs`
- **Quantization** — mapping each measured amplitude to the nearest value in a finite set of digital levels

**Quantization**
Quantization introduces a small error called quantization noise. The number of bits in the ADC determines the resolution:

```
Number of levels = 2^N      (N = bit depth)

Example:
  8-bit  ADC  →   256 levels
  16-bit ADC  →  65536 levels  (used in this project: WAV 16-bit)
  24-bit ADC  →  16.7M levels  (professional audio / measurement)
```

Higher bit depth reduces quantization error and increases dynamic range.

**Nyquist Theorem**
To reconstruct a signal without aliasing, the sampling frequency must be at least twice the highest frequency present in the signal:

```
Fs >= 2 * F_max      (Nyquist-Shannon Sampling Theorem)
```

In this project:
- Signal C has `F_max = 15 kHz`
- Sampling frequency used: `Fs = 44100 Hz`
- Nyquist limit: `22050 Hz` — safely above 15 kHz

Violation of this condition causes aliasing: high-frequency content folds back into lower frequencies and corrupts the signal irreversibly.

---

### Windowing and Overlapping — Preparing Signals for STFT

**The problem with raw FFT on long signals**
A standard FFT assumes the signal is periodic and stationary over the entire analysis window. In practice, signals change over time. Applying FFT directly to a long segment causes **spectral leakage**: energy from one frequency bin bleeds into neighboring bins, distorting the spectrum.

**Windowing**
A window function is multiplied element-wise with the signal segment before computing the FFT. This tapers the signal smoothly to zero at both ends, preventing the abrupt discontinuity that causes leakage.

```
x_windowed[n] = x[n] * w[n]
```

Common window functions and their trade-offs:

| Window | Main Lobe Width | Side Lobe Level | Use Case |
|---|---|---|---|
| Rectangular | Narrow | High (leakage) | Ideal stationary signals only |
| Hann | Medium | Low | General audio, spectrogram |
| Hamming | Medium | Medium-low | Speech processing |
| Blackman | Wide | Very low | High dynamic range analysis |
| Flat Top | Wide | Very low | Amplitude-accurate measurements |

In this project, MATLAB's `spectrogram()` function applies a Hamming window by default.

**Short-Time Fourier Transform (STFT)**
The STFT applies FFT repeatedly on short overlapping segments of the signal, producing a 2D time-frequency representation:

```
STFT(τ, f) = FFT( x[n] * w[n - τ] )
```

Each column of the spectrogram is one windowed FFT. The result shows how the frequency content of the signal evolves over time.

**Overlapping**
To avoid missing transient events that fall on the boundary between two windows, consecutive windows are overlapped. A typical overlap is 50–75% of the window length.

```
Example (this project):
  Window length  = 256 samples
  Overlap        = 200 samples
  Hop size       = 56 samples   (window moves 56 samples forward each step)
```

```matlab
spectrogram(x, 256, 200, 512, Fs, 'yaxis');
%              ^    ^    ^
%              |    |    FFT points (zero-padded)
%              |    overlap (samples)
%              window length (samples)
```

Higher overlap produces a smoother, denser spectrogram but increases computation. Lower overlap is faster but may miss fast-changing events.

**Frequency Resolution**
The frequency resolution of each FFT frame is determined by:

```
Δf = Fs / N

Example:
  Fs = 44100 Hz,  N = 512  →  Δf = 86.1 Hz per bin
  Fs = 44100 Hz,  N = 4096 →  Δf = 10.8 Hz per bin
```

There is a fundamental trade-off: longer windows give better frequency resolution but worse time resolution. This is the time-frequency uncertainty principle in DSP.

---

### Summary Table — Concepts Covered

| Concept | Description |
|---|---|
| Analog Sensor | Converts physical quantity to continuous voltage signal |
| ADC | Converts analog signal to digital samples |
| Sampling | Measuring signal at rate Fs (samples per second) |
| Nyquist Theorem | Fs >= 2 * F_max — prevents aliasing |
| Quantization | Mapping amplitude to finite digital levels (bit depth) |
| MSB / LSB | Most/Least Significant Bit — defines ADC bit ordering |
| Aliasing | Distortion caused by undersampling (Fs < 2 * F_max) |
| Windowing | Tapering function applied before FFT to reduce spectral leakage |
| Spectral Leakage | Energy bleeding between frequency bins from sharp window edges |
| Overlapping | Consecutive STFT windows share samples to capture transients |
| Hop Size | Number of samples between successive STFT windows |
| STFT | Short-Time Fourier Transform — time-frequency analysis |
| Frequency Resolution | Δf = Fs / N — smallest distinguishable frequency step |
| Baseband | Raw signal frequency content before any modulation |
| FFT | Extracts frequency content from time-domain signal |
| Frequency Bin | Individual frequency slot in the FFT output |
| Spectrogram | 2D time-frequency representation using STFT |
| RMS | Root Mean Square — measures signal energy |
| Spectral Centroid | Frequency center of mass of the spectrum |

---

### Broader Context — Where These Concepts Apply

This project operates entirely in the **audio baseband** (0–22 kHz). The DSP methods implemented here — FFT, STFT, windowing, feature extraction — are not limited to audio. The same mathematical foundations are used in RF signal analysis, radar systems, wireless communications (Wi-Fi, FM broadcast), and medical signal processing.

Frequency allocation for transmission systems in Germany is regulated by the **Bundesnetzagentur** (Federal Network Agency), which manages the national *Frequenzplan* in alignment with European (ETSI) and international (ITU) standards. This context was studied alongside the project as background knowledge, but is not part of the implemented pipeline.

Reference: [bundesnetzagentur.de](https://www.bundesnetzagentur.de)

---

## How to Run

```matlab
cd src
main
```

---

## Notes

- The dataset is synthetically generated
- No noise is added to signals
- The objective is clarity of DSP concepts rather than classification accuracy

---

## Future Work

- Introduce noisy signals for robustness testing
- Extend feature set (MFCC, zero-crossing rate)
- Explore machine learning models (KNN, SVM) for signal classification
- Investigate anomaly detection techniques for audio signals
- Apply the pipeline to bioacoustic datasets (e.g., animal sound analysis)
---


Deutsche Zusammenfassung (German Summary)
Dieses Projekt implementiert eine DSP-Pipeline zur Analyse synthetischer Audiosignale in MATLAB.
Die Signale werden im Zeitbereich, Frequenzbereich und Zeit-Frequenz-Bereich analysiert und in Merkmalsvektoren überführt.
Ziel ist es, ein grundlegendes Verständnis der Signalverarbeitung und der Feature-Extraktion zu vermitteln.