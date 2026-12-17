# Lab 5 — Text Signals, Analog Modulation and Line Coding

**Course:** CS21007 — Introduction to Data Communication  
**Programming problems:** 1, 2 and 3  
**Language:** MATLAB

## Actual waveform results

These vector waveform plots are embedded directly in this README, so visitors can inspect the experiment results on GitHub without running MATLAB. The plots follow the equations and parameter choices documented in the corresponding scripts.

![Lab 5 waveform results](images/lab-5-waveforms.svg)


## Files

| File | Work |
|---|---|
| [Problem 1 - Text to Signals.m](Problem%201%20-%20Text%20to%20Signals.m) | ASCII text to binary, unipolar digital waveform and BFSK analog-like waveform |
| [Problem 2 - Analog Modulation.m](Problem%202%20-%20Analog%20Modulation.m) | AM, FM and PM signal generation |
| [Problem 3 - Line Coding.m](Problem%203%20-%20Line%20Coding.m) | Seven line-coding schemes for the given bit stream |
| [all.m](all.m) | Runs all three programs |

The assignment asks us to choose suitable signals. Numerical choices and encoding conventions are stated in the scripts so that the experiments are reproducible.

---

## Problem 1 — Convert text into analog-like and digital signals

### Chosen example

The MATLAB program uses the text **HELLO**. Each character is converted into its 8-bit ASCII representation, most-significant bit first.

Example:
- A has ASCII decimal value 65.
- Its 8-bit binary representation is 01000001.

The program uses two representations of the serialized bit stream.

### Digital signal: unipolar NRZ

\[
1\rightarrow +1,\qquad 0\rightarrow 0
\]

Each bit occupies one bit interval \(T_b\). The bit rate is \(R_b=1/T_b\).

### Analog-like signal: binary frequency shift keying (BFSK)

A sinusoidal carrier is selected according to the bit:
\[
s(t)=
\begin{cases}
A\cos(2\pi f_0t),&\text{bit }0\\
A\cos(2\pi f_1t),&\text{bit }1
\end{cases}
\]

The experiment uses \(f_0=2\) Hz for bit 0 and \(f_1=5\) Hz for bit 1. Each bit begins a new tone interval. This is a simple illustrative BFSK waveform; phase continuity between bit intervals is not enforced.

### Conversion flow

~~~mermaid
flowchart TD
    A["Input text: HELLO"] --> B["Convert characters to ASCII"]
    B --> C["Convert ASCII values to 8-bit binary"]
    C --> D["Serialize bits, MSB first"]
    D --> E["Unipolar NRZ digital waveform"]
    D --> F["BFSK analog-like waveform"]
~~~

**Expected plots:** ASCII values, a sinusoidal waveform whose frequency changes with bit values, and a two-level unipolar digital waveform.

**Why is the signal called analog-like?** The BFSK waveform is continuous-valued in amplitude and uses sinusoidal carrier tones, unlike the rectangular voltage levels of the digital line signal. It represents a basic digital modulation method.

---

## Problem 2 — Amplitude, frequency and phase modulation

A low-frequency message is used to modify a higher-frequency carrier.

### Chosen signals

\[
m(t)=A_m\cos(2\pi f_mt)
\]
\[
c(t)=A_c\cos(2\pi f_ct)
\]

The program uses \(A_m=A_c=1\), \(f_m=2\) Hz and \(f_c=20\) Hz. It uses AM modulation index \(\mu=0.7\), FM modulation index \(\beta=3\), and PM sensitivity \(k_p=\pi/2\) radians.

### A. Amplitude Modulation (AM)

In AM, the carrier amplitude changes according to the message:
\[
\boxed{s_{AM}(t)=A_c[1+\mu m_n(t)]\cos(2\pi f_ct)}
\]
where \(m_n(t)=m(t)/A_m\) is the normalized message and \(0\leq\mu\leq1\) is used to avoid overmodulation in this experiment.

The envelope follows the message shape.

### B. Frequency Modulation (FM)

In FM, the instantaneous frequency changes with the message:
\[
\boxed{s_{FM}(t)=A_c\cos[2\pi f_ct+\beta\sin(2\pi f_mt)]}
\]
The carrier amplitude remains constant while the spacing of its oscillations varies.

### C. Phase Modulation (PM)

In PM, the carrier phase changes directly with the message:
\[
\boxed{s_{PM}(t)=A_c\cos[2\pi f_ct+k_pm_n(t)]}
\]

### Modulation overview

~~~mermaid
flowchart TD
    M["Message signal m(t)"] --> AM["AM: vary carrier amplitude"]
    M --> FM["FM: vary instantaneous frequency"]
    M --> PM["PM: vary carrier phase"]
    C["High-frequency carrier"] --> AM
    C --> FM
    C --> PM
    AM --> A["AM waveform"]
    FM --> F["FM waveform"]
    PM --> P["PM waveform"]
~~~

### What to observe

| Modulation | What changes? | What remains constant? |
|---|---|---|
| AM | Carrier amplitude / envelope | Carrier frequency |
| FM | Instantaneous frequency | Carrier amplitude |
| PM | Instantaneous phase | Carrier amplitude |

The script plots the message, unmodulated carrier, AM with its envelopes, FM and PM.

---

## Problem 3 — Digital line-coding schemes

Given data:
\[
\boxed{0110001110000111011}
\]

The input contains 19 bits. The program uses amplitude \(A=1\) and plots each encoded sequence against bit time.

### Encoding conventions used

Some line-code polarities differ between textbooks. The following conventions are explicitly implemented in the MATLAB script.

| Scheme | Binary 1 | Binary 0 |
|---|---|---|
| Unipolar NRZ | \(+A\) | \(0\) |
| Bipolar AMI | Alternating \(+A,-A\) | \(0\) |
| NRZ-L | \(+A\) | \(-A\) |
| NRZ-I | Transition at start of bit | No transition |
| Manchester | Low-to-high mid-bit | High-to-low mid-bit |
| Differential Manchester | No start transition | Start transition |
| Pseudoternary | \(0\) | Alternating \(+A,-A\) |

For NRZ-I and Differential Manchester, the initial line level is \(-A\). For AMI and pseudoternary, the first nonzero pulse is \(+A\).

### A. Unipolar NRZ

Only positive voltage and zero voltage are used. A 1 is represented by \(+A\), while a 0 is represented by zero.

### B. Bipolar AMI

AMI means Alternate Mark Inversion. Every binary 1 alternates between positive and negative voltage. Every binary 0 is zero voltage.

~~~mermaid
flowchart LR
    A["Input bit"] --> B{"Is it 1?"}
    B -->|Yes| C["Transmit alternating +A / -A"]
    B -->|No| D["Transmit 0"]
~~~

### C. NRZ-L

The voltage level itself represents the bit value. In this implementation, 1 is \(+A\) and 0 is \(-A\).

### D. NRZ-I

The presence or absence of a transition represents the data. Here, a 1 causes a transition at the beginning of the bit, while a 0 causes no transition.

### E. Manchester

There is always a transition in the middle of every bit interval. This implementation uses:
- 1: low-to-high transition.
- 0: high-to-low transition.

### F. Differential Manchester

There is always a middle transition for clock recovery. The data is represented by whether there is a transition at the beginning:
- 0: transition at the beginning.
- 1: no transition at the beginning.

The initial level is specified in the MATLAB file.

### G. Pseudoternary

This is the inverse idea of AMI:
- Binary 1 is zero voltage.
- Binary 0 alternates between positive and negative voltage.

### Line-coding summary diagram

~~~mermaid
flowchart TD
    D["Digital bit stream"] --> U["Unipolar NRZ"]
    D --> B["Bipolar AMI"]
    D --> L["NRZ-L"]
    D --> I["NRZ-I"]
    D --> M["Manchester"]
    D --> DM["Differential Manchester"]
    D --> P["Pseudoternary"]
~~~

**Expected plots:** Seven separate line-coded waveforms, all using the same 19-bit input. Manchester and Differential Manchester use two half-bit levels per bit; the other schemes use one level per bit.

---

## MATLAB functions used

| Function / expression | Purpose |
|---|---|
| double(text) | Converts characters to ASCII numeric values |
| dec2bin(value,8) | Converts an ASCII value to an 8-bit binary string |
| reshape(...) | Serializes the character bit rows into one bit stream |
| repelem(...) | Repeats each bit to create a sampled waveform |
| cos(2*pi*f*t) | Generates a sinusoidal carrier |
| stairs(...) | Plots rectangular digital line-code waveforms |
| subplot(...) | Places multiple signal plots in one figure |
| xline(...) | Marks bit boundaries in the line-code plots |

## Common mistakes

1. ASCII conversion must preserve 8 bits per character for this experiment.
2. The order of transmitted bits must be stated; this program uses MSB first.
3. BFSK mapping must use different frequencies for binary 0 and 1.
4. AM changes amplitude, FM changes instantaneous frequency, and PM changes phase.
5. Keep the AM modulation index at or below 1 for an undistorted conventional AM envelope.
6. AMI alternates the polarity of successive 1s; zeros remain at zero.
7. NRZ-I represents transitions, not fixed absolute voltage values.
8. Manchester always has a middle transition.
9. Differential Manchester always has a middle transition; the start transition carries the data.
10. Pseudoternary alternates the pulses for zeros, not ones.
11. Clearly state the polarity convention because line-code definitions can vary by textbook.

## Viva questions

1. **What is ASCII?** A character encoding that assigns numeric codes to text characters.
2. **Why convert text to binary?** Digital communication systems transmit information as bit sequences.
3. **What is BFSK?** Binary frequency shift keying, where two carrier frequencies represent binary 0 and 1.
4. **What is a carrier signal?** A periodic high-frequency signal modified to carry information.
5. **What is modulation?** Varying a carrier parameter according to an information signal.
6. **What changes in AM?** Carrier amplitude.
7. **What changes in FM?** Instantaneous carrier frequency.
8. **What changes in PM?** Carrier phase.
9. **What is modulation index in AM?** A ratio describing the extent of carrier amplitude variation relative to its unmodulated amplitude.
10. **What is line coding?** Mapping digital bits into signal levels or transitions for transmission.
11. **What is AMI?** Alternate Mark Inversion; successive 1s alternate polarity.
12. **What is the difference between NRZ-L and NRZ-I?** NRZ-L uses an absolute voltage level; NRZ-I uses a transition to represent a bit.
13. **Why does Manchester need more transitions?** It guarantees a transition in the middle of each bit for clock synchronization.
14. **What is the difference between Manchester and Differential Manchester?** Manchester uses transition direction; Differential Manchester uses the presence or absence of a start transition.
15. **What is pseudoternary?** A code where 1 is zero voltage and successive 0s alternate positive and negative pulses.
16. **What is a major advantage of bipolar codes?** Alternating pulse polarities can help detect certain transmission errors and reduce DC content.

## Run the programs

From the repository root:
~~~matlab
run('LAB 5/Problem 1 - Text to Signals.m')
run('LAB 5/Problem 2 - Analog Modulation.m')
run('LAB 5/Problem 3 - Line Coding.m')
run('LAB 5/all.m')
~~~
