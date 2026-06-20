<div align="center">

# 📡 Analog Modulation Techniques in MATLAB

### AM • DSB-SC • SSB • FM • PM

[![MATLAB](https://img.shields.io/badge/MATLAB-R2021a%2B-blue?logo=mathworks&logoColor=white)](https://www.mathworks.com/products/matlab.html)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![GitHub Stars](https://img.shields.io/github/stars/MohamedAlaaCommAI/Analog-Modulation-MATLAB?style=social)](https://github.com/MohamedAlaaCommAI/Analog-Modulation-MATLAB)

**A comprehensive MATLAB project demonstrating five fundamental analog modulation techniques**  
**with time-domain waveforms, frequency-domain spectra, and detailed parameter analysis.**

</div>

---

## 📖 Table of Contents

- [Overview](#-overview)
- [Modulation Techniques](#-modulation-techniques)
  - [AM — Amplitude Modulation](#1-am--amplitude-modulation)
  - [DSB-SC — Double Sideband Suppressed Carrier](#2-dsb-sc--double-sideband-suppressed-carrier)
  - [SSB — Single Sideband](#3-ssb--single-sideband)
  - [FM — Frequency Modulation](#4-fm--frequency-modulation)
  - [PM — Phase Modulation](#5-pm--phase-modulation)
  - [All Modulations Comparison](#6-all-modulations-comparison)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Key Equations](#-key-equations)
- [Comparison Table](#-comparison-table)
- [Author](#-author)
- [License](#-license)

---

## 🔭 Overview

This project provides a complete, well-documented implementation of the five core analog modulation schemes taught in communication systems courses. Each modulation technique is implemented in a standalone MATLAB script with:

- **Time-domain visualization** — Message, carrier, and modulated signals
- **Frequency-domain analysis** — FFT-based spectrum plots showing sidebands and carrier components
- **Parameter displays** — Key modulation indices, bandwidths, and constants
- **Comparison plots** — Side-by-side visualization of all techniques

> Whether you're studying for exams, building a reference library, or preparing lab demonstrations, this repository has you covered.

---

## 🎯 Modulation Techniques

### 1. AM — Amplitude Modulation

**File:** `matlab/am_modulation.m`

Amplitude Modulation encodes information in the amplitude of a high-frequency carrier. The carrier component is preserved in the spectrum, making demodulation simple with an envelope detector.

**Equation:**
```
s(t) = Ac [1 + ka · m(t)] · cos(2π fc t)
```

| Parameter | Value |
|-----------|-------|
| Message Freq (fm) | 5 Hz |
| Carrier Freq (fc) | 50 Hz |
| Modulation Index (ka) | 0.8 |
| Bandwidth | 2 × fm = 10 Hz |

**Output:**

![AM Modulation Output](output/am_modulation_output.png)

---

### 2. DSB-SC — Double Sideband Suppressed Carrier

**File:** `matlab/dsb_sc_modulation.m`

DSB-SC eliminates the carrier component, transmitting only the two sidebands. This is more power-efficient than AM but requires coherent demodulation (a local oscillator synchronized with the carrier).

**Equation:**
```
s(t) = m(t) · cos(2π fc t)
```

| Parameter | Value |
|-----------|-------|
| Message Freq (fm) | 5 Hz |
| Carrier Freq (fc) | 50 Hz |
| Bandwidth | 2 × fm = 10 Hz |
| Demodulation | Coherent (synchronous) |

**Output:**

![DSB-SC Modulation Output](output/dsb_sc_modulation_output.png)

---

### 3. SSB — Single Sideband

**File:** `matlab/ssb_modulation.m`

SSB further improves spectral efficiency by transmitting only one sideband (USB or LSB). It uses the Hilbert transform (phasing method) to eliminate the unwanted sideband, halving the bandwidth compared to DSB-SC.

**Equations:**
```
s_USB(t) = m(t)·cos(2π fc t) − m̂(t)·sin(2π fc t)    (Upper Sideband)
s_LSB(t) = m(t)·cos(2π fc t) + m̂(t)·sin(2π fc t)    (Lower Sideband)
```
where `m̂(t)` is the Hilbert transform of `m(t)`.

| Parameter | Value |
|-----------|-------|
| Message Freq (fm) | 5 Hz |
| Carrier Freq (fc) | 50 Hz |
| Bandwidth | fm = 5 Hz |
| Method | Phasing (Hilbert Transform) |

**Output:**

![SSB Modulation Output](output/ssb_modulation_output.png)

---

### 4. FM — Frequency Modulation

**File:** `matlab/fm_modulation.m`

Frequency Modulation encodes information in the instantaneous frequency of the carrier. The modulation index `β` determines the bandwidth and the number of significant sidebands. FM provides excellent noise immunity at the cost of wider bandwidth.

**Equation:**
```
s(t) = Ac · cos(2π fc t + 2π kf ∫ m(τ) dτ)
```

| Parameter | Value |
|-----------|-------|
| Message Freq (fm) | 5 Hz |
| Carrier Freq (fc) | 50 Hz |
| Freq Deviation (kf) | 30 Hz/V |
| Modulation Index (β) | 6.0 |
| Carson BW | 2(Δf + fm) = 70 Hz |

**Output:**

![FM Modulation Output](output/fm_modulation_output.png)

---

### 5. PM — Phase Modulation

**File:** `matlab/pm_modulation.m`

Phase Modulation encodes information directly in the phase of the carrier. PM is closely related to FM — in fact, PM with an integrator on the input is equivalent to FM. The modulation index equals the peak phase deviation.

**Equation:**
```
s(t) = Ac · cos(2π fc t + kp · m(t))
```

| Parameter | Value |
|-----------|-------|
| Message Freq (fm) | 5 Hz |
| Carrier Freq (fc) | 50 Hz |
| Phase Deviation (kp) | π/2 rad/V |
| Peak Phase Dev (β) | 1.57 rad |

**Output:**

![PM Modulation Output](output/pm_modulation_output.png)

---

### 6. All Modulations Comparison

**File:** `matlab/all_modulations_comparison.m`

A single comprehensive figure comparing all five modulation techniques side by side — both in the time domain and frequency domain.

**Output:**

![All Modulations Comparison](output/all_modulations_comparison.png)

---

## 📂 Project Structure

```
Analog-Modulation-MATLAB/
│
├── 📄 README.md                          # This file
├── 📄 LICENSE                            # MIT License
│
├── 📁 matlab/                            # MATLAB source files
│   ├── am_modulation.m                   # AM modulation script
│   ├── dsb_sc_modulation.m               # DSB-SC modulation script
│   ├── ssb_modulation.m                  # SSB modulation script (USB + LSB)
│   ├── fm_modulation.m                   # FM modulation script
│   ├── pm_modulation.m                   # PM modulation script
│   └── all_modulations_comparison.m      # Comparison of all techniques
│
└── 📁 output/                            # Generated output images
    ├── am_modulation_output.png          # AM output figure
    ├── dsb_sc_modulation_output.png      # DSB-SC output figure
    ├── ssb_modulation_output.png         # SSB output figure
    ├── fm_modulation_output.png          # FM output figure
    ├── pm_modulation_output.png          # PM output figure
    └── all_modulations_comparison.png    # All modulations comparison
```

---

## 🚀 Getting Started

### Prerequisites

- MATLAB R2021a or later (earlier versions may work but are untested)
- Signal Processing Toolbox (for `hilbert`, `butter`, `filter` functions)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/MohamedAlaaCommAI/Analog-Modulation-MATLAB.git
   cd Analog-Modulation-MATLAB
   ```

2. **Run any modulation script in MATLAB:**
   ```matlab
   % Navigate to the matlab/ folder in MATLAB
   cd matlab
   
   % Run individual modulation scripts
   am_modulation          % AM only
   dsb_sc_modulation      % DSB-SC only
   ssb_modulation         % SSB only
   fm_modulation          % FM only
   pm_modulation          % PM only
   
   % Or run the comparison
   all_modulations_comparison
   ```

3. **Output images are saved to** `output/` folder automatically.

### Customization

Each script has a clearly marked **Parameters** section at the top. Modify these values to experiment:

```matlab
%% --- Parameters ---
fm  = 5;            % Message signal frequency (Hz)
fc  = 50;           % Carrier frequency (Hz)
Am  = 1;            % Message amplitude
Ac  = 1;            % Carrier amplitude
ka  = 0.8;          % Modulation index (AM)
kf  = 30;           % Frequency deviation (FM)
kp  = pi/2;         % Phase deviation (PM)
```

---

## 📐 Key Equations

| Modulation | Time Domain | Bandwidth | Demodulation |
|:---:|:---:|:---:|:---:|
| **AM** | `Ac[1 + ka·m(t)]·cos(2πfc t)` | `2fm` | Envelope detector |
| **DSB-SC** | `m(t)·cos(2πfc t)` | `2fm` | Coherent detection |
| **SSB-USB** | `m(t)·cos(2πfc t) − m̂(t)·sin(2πfc t)` | `fm` | Coherent detection |
| **SSB-LSB** | `m(t)·cos(2πfc t) + m̂(t)·sin(2πfc t)` | `fm` | Coherent detection |
| **FM** | `Ac·cos(2πfc t + 2πkf∫m(τ)dτ)` | `2(Δf + fm)` | Discriminator / PLL |
| **PM** | `Ac·cos(2πfc t + kp·m(t))` | `2(kp·|dm/dt|max + fm)` | Coherent / PLL |

> **Carson's Rule** for FM bandwidth: `BW ≈ 2(Δf + fm)` where `Δf = kf · Am`

---

## 📊 Comparison Table

| Feature | AM | DSB-SC | SSB | FM | PM |
|---------|:--:|:------:|:---:|:--:|:--:|
| Carrier in Spectrum | ✅ Yes | ❌ No | ❌ No | ❌ No | ❌ No |
| Bandwidth | 2fm | 2fm | fm | 2(Δf+fm) | ~2(Δf+fm) |
| Power Efficiency | Low | Medium | High | High | High |
| Demodulation Complexity | Simple | Moderate | Moderate | Moderate | Moderate |
| Noise Immunity | Poor | Fair | Fair | Excellent | Excellent |
| Modulation Index | ka | — | — | β = Δf/fm | β = kp·Am |
| Constant Envelope | ❌ No | ❌ No | ❌ No | ✅ Yes | ✅ Yes |

---

## 👨‍💻 Author

**Mohamed Alaa**

- 🌐 GitHub: [MohamedAlaaCommAI](https://github.com/MohamedAlaaCommAI)
- 📧 Reach out via GitHub for questions, suggestions, or collaborations!

---

## 📜 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**⭐ If this project helped you, please give it a star! ⭐**

[![Star History Chart](https://api.star-history.com/svg?repos=MohamedAlaaCommAI/Analog-Modulation-MATLAB&type=Date)](https://star-history.com/#MohamedAlaaCommAI/Analog-Modulation-MATLAB&Date)

</div>
