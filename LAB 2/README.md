# Lab 2 — Simulation of Linear Time-Invariant (LTI) Systems

**Course:** CS21007 — Introduction to Data Communication  
**Assignments:** 1 and 2  
**Language:** MATLAB

## Actual waveform results

These vector waveform plots are embedded directly in this README, so visitors can inspect the experiment results on GitHub without running MATLAB. The plots follow the equations and parameter choices documented in the corresponding scripts.

![Lab 2 waveform results](images/lab-2-waveforms.svg)


> **Documented assumption for Assignment 1:** The supplied sheet asks for low/high-frequency cosine inputs and LTI checks, but it does not specify the system equation or exact frequencies. To make the program executable, this solution chooses \(x_1(t)=\cos(2\pi t)\), \(x_2(t)=\cos(10\pi t)\), and \(h(t)=e^{-2t}u(t)\). These are illustrative values, not values stated in the sheet. Replace them if your instructor provides a particular system.

## Files

| File | Work |
|---|---|
| [Assignment 1.m](Assignment%201.m) | Continuous-time linearity, time invariance, impulse response and output |
| [Assignment 2.m](Assignment%202.m) | Discrete-time convolution |
| [all.m](all.m) | Runs both assignments |

## LTI system fundamentals

An LTI system satisfies two properties.

**Linearity (superposition):**
\[
T\{a x_1(t)+b x_2(t)\}=aT\{x_1(t)\}+bT\{x_2(t)\}
\]

**Time invariance:** If the input is delayed by \(t_0\), the output is delayed by the same amount:
\[
T\{x(t-t_0)\}=y(t-t_0)
\]

For an LTI system, the output is the convolution of the input and impulse response:
\[
y(t)=x(t)*h(t)
\]

### LTI block diagram

~~~mermaid
flowchart LR
    X["Input x(t)"] --> S["LTI system<br/>Impulse response h(t)"]
    S --> Y["Output y(t) = x(t) * h(t)"]
~~~

## Assignment 1 — Continuous-time LTI checks

### Chosen model

\[
x_1(t)=\cos(2\pi t),\qquad x_2(t)=\cos(10\pi t)
\]
\[
h(t)=e^{-2t}u(t)
\]

The first cosine is the low-frequency input and the second is the high-frequency input. The chosen system is causal because its impulse response is zero for negative time.

The combined input is:
\[
x_3(t)=x_1(t)+x_2(t)
\]

Continuous convolution is approximated numerically by:
\[
y(t)\approx \Delta t\sum_k x(k\Delta t)h(t-k\Delta t)
\]
In MATLAB this is implemented using conv multiplied by the time step dt.

### Linearity verification

The script calculates \(y_1=x_1*h\), \(y_2=x_2*h\), and \(y_3=(x_1+x_2)*h\). It then compares \(y_3\) against \(y_1+y_2\). The two plotted curves should overlap.

~~~mermaid
flowchart TD
    A["x₁(t): low-frequency cosine"] --> C["Add inputs"]
    B["x₂(t): high-frequency cosine"] --> C
    C --> D["x₃(t) = x₁(t) + x₂(t)"]
    D --> E["Convolve with h(t)"]
    E --> F["y₃(t)"]
    G["Compute y₁ = x₁*h and y₂ = x₂*h"] --> H["Compare y₃ with y₁ + y₂"]
    F --> H
~~~

### Time-invariance verification

The first input is delayed by \(t_0=0.5\) seconds. The output from this delayed input is compared with the original output delayed by the same amount. The central interval is checked to reduce finite-window boundary effects.

### Impulse response

The selected impulse response is \(h(t)=e^{-2t}u(t)\). It starts at 1 and decays exponentially. For an LTI system, the impulse response completely characterizes the system.

**Expected observation:** The linearity curves overlap, and the two time-invariance curves overlap closely. Small numerical differences may occur due to sampling, interpolation and finite simulation limits.

## Assignment 2 — Discrete-time convolution

Given:
\[
x[n]=\begin{cases}1,&3\leq n\leq8\\0,&\text{otherwise}\end{cases}
\qquad
h[n]=\begin{cases}1,&4\leq n\leq15\\0,&\text{otherwise}\end{cases}
\]

The output is:
\[
y[n]=x[n]*h[n]=\sum_k x[k]h[n-k]
\]

The output index range is:
\[
n_{\min}=3+4=7,\qquad n_{\max}=8+15=23
\]

The input lengths are 6 and 12, so full convolution contains:
\[
N_y=6+12-1=17\text{ samples}
\]

### Convolution process

~~~mermaid
flowchart TD
    A["x[n] = 1 for n = 3,...,8"] --> C["Linear convolution"]
    B["h[n] = 1 for n = 4,...,15"] --> C
    C --> D["y[n] = Σ x[k]h[n-k]"]
    D --> E["Output indices n = 7,...,23"]
~~~

**Expected observation:** Convolving two rectangular sequences produces a trapezoidal sequence: it rises, may have a flat top, and then falls.

## MATLAB commands used

| Command | Purpose |
|---|---|
| conv(x,h) | Full linear convolution |
| interp1(...) | Interpolation for comparing delayed signals |
| max(abs(a-b)) | Maximum absolute difference |
| stem(n,x) | Discrete-time plot |
| plot(t,x) | Plot sampled continuous-time waveform |
| subplot(m,n,p) | Multiple plots in one figure |

## Common mistakes

1. The discrete output index begins at the sum of the input starting indices.
2. Full convolution of lengths M and N has length M+N-1.
3. Numerical continuous convolution requires multiplication by dt.
4. For time invariance, delay the input and compare with the equally delayed output.
5. Small numerical errors are normal in sampled finite-window simulations.
6. Assignment 1's chosen system and frequencies are assumptions because the sheet omits them.

## Viva questions

1. **What is an LTI system?** A system satisfying linearity and time invariance.
2. **What is superposition?** The response to a weighted sum of inputs equals the same weighted sum of their individual responses.
3. **What is time invariance?** A time shift in the input produces the same time shift in the output.
4. **What is an impulse response?** The output of a system for a unit impulse input.
5. **Why is impulse response important?** It completely characterizes an LTI system.
6. **What is convolution?** The operation combining an input with the impulse response to obtain output.
7. **What does conv return?** Full linear convolution by default.
8. **Why multiply by dt?** It converts the sum approximation into an approximation of the continuous-time integral.
9. **Why are there 17 output samples in Assignment 2?** Because 6+12-1=17.
10. **Why can numerical checks have small errors?** Sampling, interpolation and finite-window effects.

## Run the programs

From the repository root:
~~~matlab
run('LAB 2/Assignment 1.m')
run('LAB 2/Assignment 2.m')
run('LAB 2/all.m')
~~~
