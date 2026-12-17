# Lab 1 — Operations on Signals

**Course:** CS21007 — Introduction to Data Communication  
**Assignment date:** 18-08-2026  
**Language:** MATLAB

## Actual waveform results

These vector waveform plots are embedded directly in this README, so visitors can inspect the experiment results on GitHub without running MATLAB. The plots follow the equations and parameter choices documented in the corresponding scripts.

![Lab 1 waveform results](images/lab-1-waveforms.svg)


This guide follows the six exercises in the supplied assignment sheet.

## Exercise index

| File | Exercise |
|---|---|
| [1.m](1.m) | Addition of signal components |
| [2.m](2.m) | Amplification by a gain of 3 |
| [3.m](3.m) | Attenuation using a factor of 0.5 |
| [4.m](4.m) | Compression and expansion of a rectangular pulse |
| [5.m](5.m) | Time reversal of x(t) = t^2 |
| [6.m](6.m) | Advance and delay of a unit ramp |
| [all.m](all.m) | Combined program |

## Visual diagrams

These diagrams show what each operation does to a signal before looking at the MATLAB code.

### 1. Signal addition — combining components

Each component is evaluated at the same time instants. Their amplitudes are added to produce the resultant signal.

~~~mermaid
flowchart TD
    A["Constant component x₁(t) = 1"]
    B["Cosine component x₂(t)"]
    C["Cosine component x₃(t)"]
    D["Cosine component x₄(t)"]
    A --> S["Point-by-point addition"]
    B --> S
    C --> S
    D --> S
    S --> Y["Resultant signal x(t)"]
~~~

### 2. Amplitude scaling — same time axis, different height

~~~mermaid
flowchart LR
    X["Original x(t)"] --> M["Multiply every amplitude by A"]
    M --> Y["Output y(t) = A x(t)"]
    Y --> G{"Value of A?"}
    G -->|"A > 1"| P["Amplification — taller signal"]
    G -->|"0 < A < 1"| Q["Attenuation — shorter signal"]
~~~

For this lab, amplification uses A = 3 and attenuation uses A = 0.5. The waveform's horizontal time scale is unchanged.

### 3. Time scaling — change the width along the time axis

For the rectangular pulse, the original is nonzero from -1 to 1. Compression makes it narrower; expansion makes it wider.

~~~mermaid
flowchart TD
    X["Original pulse x(t), width = 2"]
    X --> C["x(2t)"]
    X --> E["x(0.5t)"]
    C --> CN["Compression: width = 1"]
    E --> EN["Expansion: width = 4"]
~~~

The pulse widths can also be compared numerically:

~~~mermaid
xychart-beta
    title "Rectangular pulse: original x(t)"
    x-axis "Time" [-2, -1, 0, 1, 2]
    y-axis "Amplitude" 0 --> 1
    line [0, 1, 1, 1, 0]
~~~

~~~mermaid
xychart-beta
    title "Compressed pulse: x(2t)"
    x-axis "Time" [-1, -0.5, 0, 0.5, 1]
    y-axis "Amplitude" 0 --> 1
    line [0, 1, 1, 1, 0]
~~~

~~~mermaid
xychart-beta
    title "Expanded pulse: x(0.5t)"
    x-axis "Time" [-2, -1, 0, 1, 2]
    y-axis "Amplitude" 0 --> 1
    line [1, 1, 1, 1, 1]
~~~

*The charts are schematic samples of the ideal rectangular pulse; the MATLAB plots use a finer time step.*

### 4. Time reversal — mirror around the vertical axis

~~~mermaid
flowchart LR
    A["Original x(t)"] --> R["Replace t with -t"]
    R --> B["Reversed signal x(-t)"]
    B --> C["Reflect the graph across the vertical axis"]
~~~

For the assigned signal x(t) = t², the function is even, so reflecting it produces the same curve:

~~~mermaid
xychart-beta
    title "x(t) = t² and x(-t) = t²"
    x-axis "Time" [-3, -2, -1, 0, 1, 2, 3]
    y-axis "Amplitude" 0 --> 9
    line [9, 4, 1, 0, 1, 4, 9]
~~~

### 5. Time shifting — move the signal left or right

~~~mermaid
flowchart TD
    X["Original unit ramp r(t), starts at t = 0"]
    X --> D["r(t - 2)"]
    X --> A["r(t + 2)"]
    D --> DR["Delay by 2: shift right, starts at t = 2"]
    A --> AR["Advance by 2: shift left, starts at t = -2"]
~~~

**Quick visual memory rule:** amplitude scaling changes vertical height; time scaling changes horizontal width; time reversal mirrors left and right; delay moves right; advance moves left.

## 1. Addition

Given:
\[
x(t)=1+\frac12\cos(2\pi t)+\cos(4\pi t)+\frac23\cos(6\pi t)
\]
The four components are evaluated separately and added point-by-point. The program plots all four components and the resultant signal.

## 2. Amplification

Given:
\[
x(t)=0.5\cos(2\pi 300t)+0.3\cos(2\pi 600t)
\]
For gain 3, the output is \(y(t)=3x(t)\). Every amplitude is tripled; the time axis and frequency components remain unchanged.

## 3. Attenuation

Using the same signal as Question 2 and attenuation factor 0.5:
\[
y(t)=0.5x(t)
\]
Every amplitude is halved, while the time axis and shape remain unchanged.

## 4. Time compression and expansion

The rectangular pulse is 1 for \(|t|\leq1\), and 0 otherwise.

- Compression: \(x(2t)\) is nonzero when \(|2t|\leq1\), or \(|t|\leq0.5\). Its width is half the original.
- Expansion: \(x(0.5t)\) is nonzero when \(|0.5t|\leq1\), or \(|t|\leq2\). Its width is twice the original.

**Rule:** For \(x(at)\), \(|a|>1\) compresses the signal and \(0<|a|<1\) expands it. A negative value also causes time reversal.

The MATLAB condition abs(t) <= 1 creates a logical array. double(...) converts true/false to numeric 1/0 for the pulse.

## 5. Time reversal

Given \(x(t)=t^2\):
\[
x(-t)=(-t)^2=t^2=x(t)
\]
**Important:** \(t^2\) is an even function. Thus, the original and reversed plots are identical. This is the mathematically correct result for the exact function in the assignment, not a coding error.

The expression t.^2 uses element-wise exponentiation; the dot is needed because t is a vector.

## 6. Time shifting of a unit ramp

The unit ramp is \(r(t)=t\) for \(t\geq0\), and zero otherwise.

- Delay: \(r(t-2)\) shifts right and starts at \(t=2\).
- Advance: \(r(t+2)\) shifts left and starts at \(t=-2\).

Remember: \(x(t-a)\) delays by a, while \(x(t+a)\) advances by a. The MATLAB condition t >= 0 creates a logical mask; multiplying by it sets negative-time ramp samples to zero.

## MATLAB commands used

| Syntax | Purpose |
|---|---|
| clc / clear / close all | Clear Command Window, workspace and figures |
| 0:step:end | Create a regularly spaced vector |
| ones(size(t)) | Create ones matching t dimensions |
| cos(...) / abs(...) | Cosine / absolute value |
| double(...) | Convert logical values to numeric 1/0 |
| .* / .^ | Element-wise multiplication / power |
| plot(t,x) | Plot x against time t |
| subplot(m,n,p) | Select a plot position |
| title / xlabel / ylabel | Add plot labels |
| grid on | Display grid lines |

## Common mistakes

1. Use .* and .^ for element-wise vector operations.
2. Ensure time and signal vectors have matching dimensions.
3. Do not confuse amplitude scaling Ax(t) with time scaling x(at).
4. x(2t) is compressed; x(0.5t) is expanded.
5. x(t-2) shifts right; x(t+2) shifts left.
6. Identical plots in Question 5 are expected because t^2 is even.

## Viva questions

1. **What is amplitude scaling?** Multiplying a signal by a constant, changing amplitude but not the time axis.
2. **Amplification vs attenuation?** Amplification increases amplitude (factor > 1); attenuation decreases it (factor between 0 and 1).
3. **Does amplitude scaling change frequency?** No, it changes amplitude only.
4. **What is time scaling?** Replacing t by at, changing the duration along the time axis.
5. **What happens in x(2t)?** Compression by a factor of 2.
6. **What happens in x(0.5t)?** Expansion by a factor of 2.
7. **What is time reversal?** Replacing t by -t, reflecting the signal about the vertical axis.
8. **Why are Question 5 plots identical?** Because x(-t) = (-t)^2 = t^2 = x(t).
9. **What is the difference between delay and advance?** Delay shifts right; advance shifts left.
10. **What does subplot(3,1,2) mean?** Second plot in a three-row, one-column layout.
11. **Why use double for the pulse?** It converts logical true/false to numeric 1/0.

## Running the programs

~~~matlab
run('LAB 1/1.m')
run('LAB 1/all.m')
~~~

Run an individual question or the combined script from the repository root.
