# CS21007 — Introduction to Data Communication Laboratory

<p align="center">
  <strong>National Institute of Technology Silchar</strong><br>
  B.Tech. Computer Science and Engineering · Course repository
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Course-CS21007-blue?style=for-the-badge" alt="Course code">
  <img src="https://img.shields.io/badge/Repository-Laboratory%20Work-informational?style=for-the-badge" alt="Laboratory repository">
  <img src="https://img.shields.io/badge/Status-In%20Progress-orange?style=for-the-badge" alt="In progress">
</p>

## About

This repository contains laboratory assignments, practical implementations, explanations, and experiment results for **Introduction to Data Communication Laboratory (CS21007)**.

**Repository focus:** Signal operations, LTI systems, convolution, digital filters, Fourier analysis, text-to-signal conversion, analog modulation, and digital line coding.

**Primary tools/language:** MATLAB

**L–T–P–C:** Not stated in this README

## Topics covered

- Operations on signals: addition, amplitude scaling, time scaling, reversal and shifting
- LTI system properties and discrete-time convolution
- Continuous-time convolution and digital filter difference equations
- Fourier series and Fourier transform
- Text-to-signal conversion and digital signal representation
- Amplitude, frequency and phase modulation
- Digital line coding schemes

## Repository structure

The repository is organized according to its existing lab folders and practical groupings.

```text
CS21007/
├── LAB 1/ ... LAB 5/
│   ├── MATLAB assignment scripts (.m)
│   ├── all.m
│   ├── images/
│   └── README.md
├── .gitignore
└── README.md
```

## Lab index

| [Lab 1](LAB%201/README.md) | Operations on Signals | Signal addition, amplification, attenuation, time scaling, reversal and shifting |
| [Lab 2](LAB%202/README.md) | Simulation of LTI Systems | LTI property checks and discrete-time convolution |
| [Lab 3](LAB%203/README.md) | LTI Convolution and Digital Filters | Continuous-time convolution and digital filter difference equations |
| [Lab 4](LAB%204/README.md) | Fourier Series and Fourier Transform | Rectangular-pulse Fourier series and exponential Fourier transform |
| [Lab 5](LAB%205/README.md) | Text Signals, Analog Modulation and Line Coding | Text-to-signal conversion, AM/FM/PM and digital line coding |

## What each lab folder contains

Where relevant to the experiment, lab documentation includes:

- Original problem statement and question numbering.
- Complete, readable, and runnable source files.
- Step-by-step explanation of the approach and important concepts.
- Sample input/output, observations, or screenshots of results.
- Diagrams, plots, or visualizations where they improve understanding.
- Time and space complexity for algorithmic programs.
- Common mistakes, edge cases, and viva questions with answers.

## Setup and running programs

```matlab
run('LAB 1/all.m')
run('LAB 2/all.m')
run('LAB 3/all.m')
run('LAB 4/all.m')
run('LAB 5/all.m')
```

## Repository conventions

- MATLAB is the primary language used in this repository.
- Each lab keeps individual assignment scripts and a combined `all.m` runner where available.
- Waveform figures are embedded in the lab READMEs so results can be inspected on GitHub without running MATLAB.
- GNU Octave may execute many scripts, but compatibility is not guaranteed for every MATLAB feature.

- Preserve original assignment numbering and wording wherever possible.
- Keep each question or experiment in a separate file when practical.
- Document assumptions whenever an assignment sheet leaves implementation details unspecified.
- Do not mark an experiment complete until its source, explanation, and result have been checked.

## Author

**Ayush Verma**  
B.Tech. Computer Science and Engineering · NIT Silchar

---

<p align="center">
  <sub>CS21007 · Laboratory coursework · NIT Silchar</sub>
</p>
