# CS21007 — Introduction to Data Communication

MATLAB laboratory assignments and practice programs for CS21007.

## Repository structure

~~~text
CS21007/
├── LAB 1/
│   ├── 1.m ... 6.m
│   ├── all.m
│   └── README.md
├── LAB 2/
│   ├── Assignment 1.m
│   ├── Assignment 2.m
│   ├── all.m
│   └── README.md
├── LAB 3/
│   ├── Assignment 3.m
│   ├── Assignment 4.m
│   ├── all.m
│   └── README.md
├── LAB 4/
│   ├── Assignment 1.m
│   ├── Assignment 2.m
│   ├── all.m
│   └── README.md
├── LAB 5/
│   ├── Problem 1 - Text to Signals.m
│   ├── Problem 2 - Analog Modulation.m
│   ├── Problem 3 - Line Coding.m
│   ├── all.m
│   └── README.md
├── .gitignore
└── README.md
~~~

## Labs

| Lab | Topic | Assignments |
|---|---|---|
| [Lab 1](LAB%201/README.md) | Operations on Signals | Signal addition, amplitude scaling, time scaling, reversal and shifting |
| [Lab 2](LAB%202/README.md) | Simulation of LTI Systems | Assignment 1: continuous-time LTI property checks; Assignment 2: discrete-time convolution |
| [Lab 3](LAB%203/README.md) | LTI Convolution and Digital Filters | Assignment 3: impulse-based continuous convolution; Assignment 4: discrete-time filter difference equations |
| [Lab 4](LAB%204/README.md) | Fourier Series and Fourier Transform | Assignment 1: rectangular-pulse Fourier series; Assignment 2: exponential Fourier transform |
| [Lab 5](LAB%205/README.md) | Text Signals, Analog Modulation and Line Coding | Text-to-signal conversion; AM/FM/PM; seven digital line-coding schemes |

Each lab folder includes separate MATLAB scripts and a README with theory, equations, visual diagrams, code explanations, expected observations, common mistakes and viva questions.

## Running programs

Run scripts from the repository root:

~~~matlab
run('LAB 2/Assignment 1.m')
run('LAB 2/all.m')
run('LAB 3/all.m')
run('LAB 4/all.m')
run('LAB 5/all.m')
~~~

## Tools

- Language: MATLAB
- Recommended environment: MATLAB
- GNU Octave may run many scripts, but compatibility is not guaranteed for every future lab.

## Repository conventions

- Preserve numbering and framing of the original assignment sheets.
- Keep each assignment in a separate MATLAB file.
- Include a combined all.m runner for each lab.
- Document assumptions whenever the supplied sheet omits required numerical/system details.
- Include diagrams, plots, code explanations and viva preparation in each lab README.
- Avoid committing autosaves, temporary files and generated figures unless required.
