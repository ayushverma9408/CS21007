# Lab 4 — Fourier Series and Fourier Transform

**Course:** CS21007 — Introduction to Data Communication  
**Assignments:** 1 and 2  
**Language:** MATLAB

## Actual waveform results

These vector waveform plots are embedded directly in this README, so visitors can inspect the experiment results on GitHub without running MATLAB. The plots follow the equations and parameter choices documented in the corresponding scripts.

![Lab 4 waveform results](images/lab-4-waveforms.svg)


## Files

| File | Purpose |
|---|---|
| [Assignment 1.m](Assignment%201.m) | Fourier series of a periodic rectangular pulse and reconstruction plots |
| [Assignment 2.m](Assignment%202.m) | Fourier transform, magnitude spectrum and phase spectrum of a decaying exponential |
| [all.m](all.m) | Runs both assignments |

---

## Assignment 1 — Fourier series of a periodic rectangular pulse

The given signal is:
\[
x(t)=\sum_{k=-\infty}^{\infty}\mathbf{1}_{\{|t-2k|\leq\frac12\}}
\]

This is a periodic train of unit-height rectangular pulses centered at even integers.

### Step 1: Period and fundamental frequency

The pulse repeats every 2 seconds:
\[
T=2,\qquad \omega_0=\frac{2\pi}{T}=\pi\text{ rad/s}
\]

The pulse is ON for one second in every two-second period:
\[
\text{Duty cycle}=\frac{\text{ON time}}{\text{Period}}\times100
=\frac12\times100=50\%
\]

### One-period visual

~~~mermaid
flowchart LR
    A["One period: T = 2 s"] --> B["ON: -0.5 ≤ t ≤ 0.5"]
    B --> C["OFF: remaining 1 s"]
    C --> D["Repeat every 2 s"]
~~~

### Step 2: Trigonometric Fourier series

\[
x(t)=\frac{a_0}{2}+\sum_{n=1}^{\infty}
[a_n\cos(n\omega_0t)+b_n\sin(n\omega_0t)]
\]

Choose one period from -1 to 1. The signal is 1 from -1/2 to 1/2 and zero elsewhere.

**DC coefficient:**
\[
a_0=\frac{2}{T}\int_{-T/2}^{T/2}x(t)\,dt
=\int_{-1/2}^{1/2}1\,dt=1
\]
Thus the DC term is \(a_0/2=1/2\).

**Cosine coefficients:**
\[
a_n=\frac{2}{T}\int_{-T/2}^{T/2}x(t)\cos(n\omega_0t)\,dt
\]
\[
a_n=\int_{-1/2}^{1/2}\cos(n\pi t)\,dt
=\frac{2\sin(n\pi/2)}{n\pi}
\]

**Sine coefficients:** The pulse is even and sine is odd. Their product is odd, so:
\[
b_n=0
\]

### Final Fourier series

\[
\boxed{x(t)=\frac12+\sum_{n=1}^{\infty}
\frac{2\sin(n\pi/2)}{n\pi}\cos(n\pi t)}
\]

Only odd harmonics remain:
\[
\boxed{x(t)=\frac12+\frac{2}{\pi}
\left[\cos(\pi t)-\frac{\cos(3\pi t)}{3}
+\frac{\cos(5\pi t)}{5}-\cdots\right]}
\]

### Fourier-series reconstruction

~~~mermaid
flowchart TD
    A["Periodic rectangular pulse x(t)"] --> B["Calculate a₀, aₙ and bₙ"]
    B --> C["Keep first N harmonics"]
    C --> D["Add DC + cosine components"]
    D --> E["Fourier-series approximation"]
    E --> F["Compare with original pulse"]
~~~

The MATLAB script plots the original pulse, partial sums using 1, 3, 9 and 25 harmonics, and an overlay of the original signal with the 25-harmonic approximation. Change N in the script to increase or decrease the number of harmonics.

### Gibbs phenomenon

Near each jump discontinuity, a finite Fourier sum exhibits small oscillations and overshoot. Increasing the number of harmonics makes the approximation sharper and confines the oscillations closer to the jump, but the overshoot does not completely disappear. This is the **Gibbs phenomenon**.

At a discontinuity, the Fourier series converges to the average of the left- and right-hand limits:
\[
x(t_0)=\frac{x(t_0^-)+x(t_0^+)}{2}=\frac{1+0}{2}=0.5
\]

---

## Assignment 2 — Fourier transform of a decaying exponential

Given:
\[
x(t)=e^{-at}u(t),\qquad a>0
\]

The unit-step function is zero for negative time and one for nonnegative time. Thus the signal is zero before time zero and decays exponentially afterward.

### Step 1: Fourier transform

Using the angular-frequency convention:
\[
X(j\omega)=\int_{-\infty}^{\infty}x(t)e^{-j\omega t}\,dt
\]
\[
X(j\omega)=\int_0^\infty e^{-at}e^{-j\omega t}\,dt
=\int_0^\infty e^{-(a+j\omega)t}\,dt
\]
\[
=\left[\frac{-e^{-(a+j\omega)t}}{a+j\omega}\right]_0^\infty
\]

Since a is positive, the exponential tends to zero as t tends to infinity:
\[
\boxed{X(j\omega)=\frac{1}{a+j\omega}}
\]

### Step 2: Magnitude spectrum

Multiplying numerator and denominator by the complex conjugate:
\[
X(j\omega)=\frac{a-j\omega}{a^2+\omega^2}
\]
Therefore:
\[
\boxed{|X(j\omega)|=\frac{1}{\sqrt{a^2+\omega^2}}}
\]

The magnitude is even in frequency and has its maximum \(1/a\) at \(\omega=0\).

### Step 3: Phase spectrum

The denominator \(a+j\omega\) has angle \(\tan^{-1}(\omega/a)\). Since it is in the denominator:
\[
\boxed{\angle X(j\omega)=-\tan^{-1}\left(\frac{\omega}{a}\right)}
\]

The phase is odd in frequency and equals zero at \(\omega=0\).

### Transform workflow

~~~mermaid
flowchart TD
    A["x(t) = e^(-at)u(t), a > 0"] --> B["Apply Fourier transform integral"]
    B --> C["X(jω) = 1/(a + jω)"]
    C --> D["Magnitude: 1/√(a² + ω²)"]
    C --> E["Phase: -tan⁻¹(ω/a)"]
    D --> F["Plot magnitude spectrum"]
    E --> G["Plot phase spectrum"]
~~~

### Parameter assumption

The assignment gives \(a>0\), but does not specify a numerical value. The MATLAB script uses **a = 1** as an illustrative value. Change a in the script if your instructor specifies another value.

The frequency axis is angular frequency \(\omega\), measured in rad/s, not hertz.

---

## MATLAB concepts used

| MATLAB expression | Meaning |
|---|---|
| mod(t+1,2) | Creates a repeating time coordinate for the pulse train |
| double(condition) | Converts logical true/false values to 1/0 |
| sin(n*pi/2) | Calculates the Fourier cosine coefficient pattern |
| cos(n*w0*t) | Generates the nth harmonic |
| 1./(a+1j*w) | Evaluates the complex Fourier transform at each frequency |
| abs(X) | Magnitude of a complex spectrum |
| angle(X) | Phase of a complex spectrum in radians |
| subplot(m,n,p) | Arranges multiple plots in one figure |

## Common mistakes

1. Use the fundamental angular frequency \(\omega_0=2\pi/T\), not \(1/T\).
2. Do not forget the DC term \(a_0/2\).
3. The rectangular pulse is even, so all sine coefficients \(b_n\) are zero.
4. Even harmonics vanish for this centered 50% duty-cycle pulse train.
5. At a jump, the Fourier series converges to the midpoint of the two side limits.
6. angle(X) returns radians; do not label it as degrees.
7. The Fourier transform uses angular frequency \(\omega\) in rad/s.
8. The transform formula assumes \(a>0\); the script checks this condition.
9. The sheet does not give a numerical a; the code's a=1 is an explicit example value.

## Viva questions

1. **What is a Fourier series?** A representation of a periodic signal as a sum of harmonically related sine and cosine waves.
2. **What is the fundamental period here?** \(T=2\) seconds.
3. **What is the fundamental angular frequency?** \(\omega_0=\pi\) rad/s.
4. **What is the duty cycle?** 50%, because the pulse is ON for half of each period.
5. **Why are all sine coefficients zero?** The signal is even, so its product with an odd sine function integrates to zero over a symmetric interval.
6. **Why do even harmonics vanish?** The coefficient contains \(\sin(n\pi/2)\), which is zero for even n.
7. **What is the DC component?** The average value of the pulse train, equal to 0.5.
8. **What is the Gibbs phenomenon?** Oscillatory overshoot near a jump in a finite Fourier-series approximation.
9. **What value does the Fourier series take at a discontinuity?** The average of the left- and right-hand limits.
10. **What is the Fourier transform of \(e^{-at}u(t)\)?** \(1/(a+j\omega)\), for \(a>0\).
11. **What is the magnitude spectrum?** \(1/\sqrt{a^2+\omega^2}\).
12. **What is the phase spectrum?** \(-\tan^{-1}(\omega/a)\).
13. **Why is the magnitude spectrum even?** Its formula depends on \(\omega^2\).
14. **Why is the phase spectrum odd?** The arctangent is an odd function of frequency.
15. **What is the difference between Fourier series and Fourier transform?** Fourier series represents periodic signals using discrete harmonics; Fourier transform represents aperiodic signals using a continuous frequency spectrum.

## Run the programs

From the repository root:
~~~matlab
run('LAB 4/Assignment 1.m')
run('LAB 4/Assignment 2.m')
run('LAB 4/all.m')
~~~
