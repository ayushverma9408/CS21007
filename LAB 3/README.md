# Lab 3 — LTI Convolution and Digital Filters

**Course:** CS21007 — Introduction to Data Communication  
**Assignments:** 3 and 4  
**Language:** MATLAB

## Actual waveform results

These vector waveform plots are embedded directly in this README, so visitors can inspect the experiment results on GitHub without running MATLAB. The plots follow the equations and parameter choices documented in the corresponding scripts.

![Lab 3 waveform results](images/lab-3-waveforms.svg)


## Files

| File | Work |
|---|---|
| [Assignment 3.m](Assignment%203.m) | Continuous-time convolution with shifted impulses |
| [Assignment 4.m](Assignment%204.m) | Discrete-time filter difference equations |
| [all.m](all.m) | Runs both assignments |

## Assignment 3 — Continuous-time convolution with impulses

Given:
\[
x(t)=\begin{cases}
t+1,&0\leq t\leq1\\
2-t,&1<t\leq2\\
0,&\text{otherwise}
\end{cases}
\]
\[
h(t)=\delta(t+2)+2\delta(t+1)
\]

Use the shifted-impulse identity:
\[
x(t)*\delta(t-a)=x(t-a)
\]

Therefore:
\[
\boxed{y(t)=x(t+2)+2x(t+1)}
\]

The impulse at -2 creates a copy shifted left by 2. The impulse at -1 creates a copy shifted left by 1 and doubles its amplitude.

### Convolution diagram

~~~mermaid
flowchart TD
    X["Input x(t)"] --> C["Convolution with h(t)"]
    H["h(t) = δ(t+2) + 2δ(t+1)"] --> C
    C --> Y["y(t) = x(t+2) + 2x(t+1)"]
    Y --> A["Add the two shifted copies"]
~~~

The script plots the original input, the impulse locations/weights, the two shifted terms, and the final output.

**Important:** A Dirac delta is an ideal impulse, not a finite-height ordinary function. The stem plot marks the impulse locations and weights schematically; it does not represent a finite-amplitude pulse.

## Assignment 4 — Discrete-time filter difference equations

The input is:
\[
x[n]=\cos\left(\frac{20\pi n}{256}\right)+
\cos\left(\frac{200\pi n}{256}\right),\quad 0\leq n\leq299
\]

### System 1

\[
y_1[n]=0.5x[n]+0.27x[n-1]+0.77x[n-2]
\]

This system uses only present and past input samples. It is a finite impulse response (FIR) structure.

### System 2

\[
\begin{aligned}
y_2[n]={}&0.45x[n]+0.5x[n-1]+0.45x[n-2]\\
&+0.53y_2[n-1]-0.46y_2[n-2]
\end{aligned}
\]

This system also uses previous output samples. It is recursive and has an infinite impulse response (IIR) structure in general.

The implementation assumes initial rest: unavailable input and output samples before n=0 are zero.

### Filter structure diagram

~~~mermaid
flowchart TD
    X["Input x[n]"] --> F["System 1<br/>Uses present and past inputs"]
    X --> I["System 2<br/>Uses inputs and past outputs"]
    F --> Y1["FIR output y₁[n]"]
    I --> Y2["Recursive IIR output y₂[n]"]
~~~

The code calculates samples sequentially. System 1 depends only on input samples; System 2 must also read the previously calculated output values.

**Expected observation:** The two systems produce different outputs because their coefficients and feedback structures differ, even though they receive the same two-cosine input.

## MATLAB commands used

| Command | Purpose |
|---|---|
| cos(...) | Generate cosine samples |
| zeros(1,N) | Initialize an N-sample row vector |
| for k = 1:N | Process samples sequentially |
| if k > 1 | Check that a previous sample exists |
| stem(n,x) | Plot a discrete-time sequence |
| subplot(m,n,p) | Arrange plots in one figure |

## Common mistakes

1. Plot discrete-time signals against integer sample indices.
2. Check array indices before accessing previous samples.
3. In a recursive system, use previously calculated output values.
4. Preserve the feedback signs exactly as printed in the assignment.
5. State the initial-rest assumption when initial conditions are not specified.
6. Do not model a Dirac delta as a normal finite-height rectangular pulse.

## Viva questions

1. **What is convolution?** The operation combining a signal and impulse response to determine an LTI output.
2. **What is the shifted-impulse property?** x(t)*δ(t-a)=x(t-a).
3. **What does the coefficient 2 do in Assignment 3?** It doubles the shifted copy x(t+1).
4. **Why does δ(t+2) shift left?** It is an impulse at t=-2 and contributes x(t+2).
5. **What is a difference equation?** A relation expressing output samples using present/past inputs and possibly past outputs.
6. **What is an FIR system?** A system with finite-duration impulse response.
7. **What is an IIR system?** A system whose impulse response generally continues indefinitely, often due to feedback.
8. **Which system is recursive?** System 2, because it uses previous output samples.
9. **Why is System 2 calculated in a loop?** Each output depends on earlier output values.
10. **What is initial rest?** Samples before the starting index are assumed to be zero.

## Run the programs

From the repository root:
~~~matlab
run('LAB 3/Assignment 3.m')
run('LAB 3/Assignment 4.m')
run('LAB 3/all.m')
~~~
