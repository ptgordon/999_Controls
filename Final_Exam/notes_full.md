# EE 474 Final Exam — Notes

Allowed: **2 sheets, both sides, handwritten**; simple calculator. Topics (review sheet): block diagram → TF, FVT, PFE, step response ↔ P-Z map, root locus, $t_r$/$t_s$/P.O. from poles, TF → time model, design, HW 11 Bode discussion.

## Block diagrams → TF (Part 3/4)

### Standard loop ($r$, $d$ at plant input, sensor $H_y$)
$$T = \frac{\text{forward path (input → output)}}{1 + \text{loop gain}},\qquad G_L = K_cG_cG_pH_y$$

| TF | Numerator | | TF | Numerator |
|---|---|---|---|---|
| $T_{ry}$ | $K_cG_cG_p$ | | $T_{dy}$ | $G_p$ |
| $T_{re}$ | $1$ | | $T_{de}$ | $-G_pH_y$ |
| $T_{ru}$ | $K_cG_c$ | | $T_{du}$ | $-K_cG_cG_pH_y$ |

- All six share the denominator $1+G_L$ → **same closed-loop poles**; zeros differ
- Superpose: $Y = T_{ry}R + T_{dy}D$ (other input = 0)

### Reduction rules
- Series $G_1G_2$; parallel $G_1 \pm G_2$; negative feedback $\dfrac{G}{1+GH}$ (positive: $1-GH$)
- Move a **summing junction** past $G$ (downstream): multiply the side input by $G$; upstream: divide by $G$
- Move a **pick-off** point downstream past $G$: multiply the branch by $1/G$; upstream: by $G$
- Inner loops first, then outer
- Stuck? Name the summer outputs ($e$, $x_1, \dots$), write one algebraic equation per summer, eliminate
- Clear inner fractions: $\dfrac{N_cN_p D_y}{D_cD_pD_y + N_cN_pN_y}$; poles of $H_y$ become **zeros** of $T_{ry}$
- Char. eq.: $1 + G_L(s) = 0$ ⇔ $D_cD_pD_y + K_cN_cN_pN_y = 0$
- Check: units of $T$ = [out]/[in]; DC gain $T_{ry}(0)$ makes sense

## TF → time-domain model (Part 4b)

- Cross-multiply, $s^k \to d^k/dt^k$ (zero ICs):
  $$\frac{Y}{U} = \frac{b_1 s + b_0}{s^2 + a_1 s + a_0} \;\Longrightarrow\; \ddot y + a_1\dot y + a_0 y = b_1\dot u + b_0 u$$
- Order of ODE = # poles; zeros put derivatives of $u$ on the right
- Response to a given input: $Y = G(s)U(s)$ → PFE → inverse LT (one term per pole of $Y$: plant poles **and** input poles)
- Impulse: $Y = G$. Step: $Y = G/s$. Ramp: $Y = G/s^2$
- Pure delay $e^{-s\tau_d}$ ↔ $u(t-\tau_d)$ (not rational)

## FVT and steady-state error (Part 8)

- **FVT**: $y_{ss} = \lim_{s\to0} sY(s)$, valid **only if $sY$ is stable** (all poles of $sY$ in LHP). Check first!
- Step into $G$: $y_{ss} = G(0) = K_{DC}$
- **IVT**: $y(0^+) = \lim_{s\to\infty} sY(s)$ (helps sketching: step response of strictly proper $G$ starts at 0; initial slope $\dot y(0^+) = \lim_{s\to\infty} sG(s)$, nonzero only if relative degree = 1)
- Error: $e_{ss} = \lim_{s\to0} s\,T_{re}(s)R(s)$, $T_{re} = \dfrac{1}{1+G_L}$
- **Loop-gain poles are zeros of $T_{re}$** → integrator in $G_L$ kills step error

**System type** $N_0$ = # poles of $G_L$ at the origin; $K_{Bode}$ = DC gain of $G_L$ after removing $s^{N_0}$ (product of DC gains around the loop)

| Input | $R(s)$ | Type 0 | Type I | Type II |
|---|---|---|---|---|
| Step $1^+(t)$ | $1/s$ | $\dfrac{1}{1+K_{Bode}}$ | $0$ | $0$ |
| Ramp $t\,1^+(t)$ | $1/s^2$ | $\infty$ | $\dfrac{1}{K_{Bode}}$ | $0$ |
| Accel. $\tfrac12 t^2 1^+(t)$ | $1/s^3$ | $\infty$ | $\infty$ | $\dfrac{1}{K_{Bode}}$ |

- Errors are for unit inputs; scale by amplitude. For $H_y \ne 1$ compute $T_{re}$ directly
- Raise $K_{Bode}$ → smaller error (but less damping); PI / PID / integrator raises type by 1
- Disturbance error: $\lim_{s\to0} s\,T_{dy}D$; an integrator **in the controller** (upstream of $d$) zeros it

## PFE (Part 3b)

- Make denominator monic, pull out $K_{rlg}$; $Y = \sum \dfrac{C_i}{s-p_i}$ → $y = \sum C_i e^{p_i t}$
- **Cover-up**: $C_i = [(s-p_i)Y(s)]_{s=p_i}$
- **Graphical**: $C_i = K_{rlg}\dfrac{\prod \text{vectors zeros}\to p_i}{\prod \text{vectors other poles}\to p_i}$ (multiply mags, add/subtract angles, atan2)
- **Plug & chug**: common denominator, match coefficients of $s^k$
- **Repeated pole** $(s-p)^2$: $\dfrac{C_{1}}{(s-p)^2} + \dfrac{C_{2}}{s-p}$ ↔ $C_1te^{pt} + C_2e^{pt}$; $C_1 = [(s-p)^2Y]_{p}$, $C_2 = \frac{d}{ds}[(s-p)^2Y]_{p}$
- **Complex pair** $-\alpha \pm j\omega$, residue $C = |C|\angle\phi$ at the upper pole: $y = 2|C|e^{-\alpha t}\cos(\omega t + \phi)$
- Not strictly proper? Long-divide first ($\delta(t)$ term)
- Checks: step's pole at 0 has residue $K_{DC}$; $\sum C_i = K_{rlg}$ if relative degree 1, $=0$ if ≥ 2 (impulse resp. starts at 0)

## Pole locations ↔ response (Part 5)

### Pole pair notation
$p = -\alpha \pm j\omega$; $\quad \omega_n = \sqrt{\alpha^2+\omega^2}$ (radius); $\quad \rho = \alpha/\omega_n = \sin\theta$ ($\theta$ from the $j\omega$ axis) $= \cos$(angle from −real axis)
$$\frac{\omega_n^2}{s^2 + 2\rho\omega_n s + \omega_n^2},\qquad \alpha = \rho\omega_n,\ \ \omega = \omega_n\sqrt{1-\rho^2}$$
- Monic $s^2 + a_1 s + a_0$: $\omega_n = \sqrt{a_0}$, $\rho = a_1/(2\omega_n)$, $\alpha = a_1/2$
- Real pole $-\alpha$: $e^{-\alpha t}$, time constant $\tau = 1/\alpha$

| Move the poles | Effect |
|---|---|
| Left (α ↑) | faster decay, better damping |
| Up (ω ↑) | faster oscillation, less damping |
| Radially out (ωn ↑, ρ fixed) | same shape, time rescaled (faster) |
| Toward $j\omega$ axis | less damping; on it = sustained oscillation; RHP = unstable |

- P-Z map does **not** show $K_{DC}$ or $K_{rlg}$
- S-plane units: real axis s⁻¹, imaginary axis rad/s

### Stability
- Stable ⇔ all poles strictly LHP. Non-repeated poles on $j\omega$ = marginal; repeated on $j\omega$ ($1/s^2$) = unstable
- Routh, 2nd order $s^2+a_1s+a_2$: stable ⇔ $a_1, a_2 > 0$
- Routh, 3rd order $s^3+a_1s^2+a_2s+a_3$: stable ⇔ all $a_i > 0$ **and** $a_1a_2 > a_3$ (equality → $j\omega$ crossing; gives $K$ at instability and $\omega = \sqrt{a_2}$)
- Any coefficient negative or missing → unstable

### Dominant mode
- Slowest mode (closest to $j\omega$ axis) **with a large residue**
- Large residue: near other poles (incl. step's $s=0$), far from zeros
- Near pole-zero cancellation → tiny residue → mode invisible even if slow
- Poles/zeros **≳ 5–10× farther left** than the dominant mode → negligible

## Time specs from poles (Part 6)

| Spec | 2nd-order dominant | 1st-order dominant |
|---|---|---|
| Peak time | $t_p = \pi/\omega$ | — |
| Overshoot | $\text{P.O.} = 100\,e^{-\pi\alpha/\omega} = 100\,e^{-\pi\rho/\sqrt{1-\rho^2}}$ | none |
| Rise time 10–90% | $t_r \approx 1.8/\omega_n$ | $t_r \approx 2.2/\alpha = 2.2\tau$ |
| Settling 2% | $t_s \approx 4/\alpha = 4/(\rho\omega_n)$ | $t_s \approx 4/\alpha$ |
| Settling 1% | $t_s \approx 4.6/\alpha$ | $4.6\tau$ |

- Overshoot → damping: $\rho = \sqrt{\dfrac{\ln^2(\text{P.O.}/100)}{\pi^2 + \ln^2(\text{P.O.}/100)}}$
- Overshoot depends **only on ρ**; $t_s$ depends **only on α**; $t_r$ mainly on $\omega_n$

| ρ | 0.2 | 0.3 | 0.4 | 0.5 | 0.6 | 0.69 | 0.7 | 0.8 | 0.9 |
|---|---|---|---|---|---|---|---|---|---|
| P.O. % | 52.7 | 37.2 | 25.4 | 16.3 | 9.5 | 5.0 | 4.6 | 1.5 | 0.2 |

| P.O. % | 1 | 2 | 5 | 10 | 15 | 20 | 25 | 30 | 40 |
|---|---|---|---|---|---|---|---|---|---|
| min ρ | 0.83 | 0.78 | 0.69 | 0.59 | 0.52 | 0.46 | 0.40 | 0.36 | 0.28 |

### Specs → allowed S-plane region (intersection)
- $t_s \le T$ → $\alpha \ge 4/T$ (left of a vertical line)
- $t_r \le T$ → $\omega_n \ge 1.8/T$ (outside a circle)
- P.O. $\le M$ → $\rho \ge \rho_{min}$ (inside a wedge, half-angle $\cos^{-1}\rho$ from −real axis)
- Example: $t_s \le 1.1$, $t_r \le 0.35$, P.O. $\le 7\%$ → $\alpha \ge 3.64$, $\omega_n \ge 5.14$, $\rho \ge 0.65$

### Extra pole / zero (Table 8: the take-home)

| Moves in toward dominant mode | $t_r$ | $t_p$ | P.O. | $t_s$ |
|---|---|---|---|---|
| Extra **LHP zero** | faster | earlier | **up** | no effect |
| Extra **LHP pole** | slower | later | down | no effect |
| Either, far left | — | — | — | — |

- Why (graphical residue): zero adds angle $\phi_a$ to the dominant residue → steeper initial rise
- **RHP zero** (non-minimum phase): step response **starts the wrong way** (undershoot)
- Zero near a pole: cancels that mode (small residue)

## Step response ↔ P-Z constellation (Parts 5–7)

### Sketch step response from P-Z map
1. Stable? Any RHP / $j\omega$ poles → say so
2. $y_{ss} = K_{DC} = G(0)$ (need gain, not just the map); FVT
3. Dominant mode: real → no overshoot, $\sim 1 - e^{-t/\tau}$; complex → oscillation at $\omega$, period $2\pi/\omega$, P.O. from ρ
4. Envelope $e^{-\alpha t}$; settled by $4/\alpha$; peak at $\pi/\omega$
5. Extra zeros/poles: adjust per Table 8; RHP zero → initial undershoot
6. Start: $y(0)=0$ if strictly proper; initial slope 0 if relative degree ≥ 2 (S-shaped start), nonzero if 1
7. Faster modes: small wiggles that die early; slow pole near a zero: slow small "creep" tail

### P-Z constellation (model) from a step response (System ID)
1. $K_{DC} = \Delta y_{ss}/\Delta r$
2. Delay $\tau_d$: flat start before response
3. Overshoot? → 2nd-order dominant: $\rho$ from P.O.; no overshoot, starts with nonzero slope → 1st-order
4. $\alpha$ from settling: $\alpha \approx 4/(t_s - \tau_d)$; or 1st order: $\tau$ = time to 63%
5. $\omega_n = \alpha/\rho$; $\omega = \omega_n\sqrt{1-\rho^2}$ (or $\omega = \pi/t_p$, or $2\pi$/period)
6. Model: $G = K_{DC}\dfrac{\omega_n^2}{s^2 + 2\alpha s + \omega_n^2}$, poles $-\alpha \pm j\omega$
- Undershoot first → RHP zero; overshoot with fast rise but slow settling → zero near dominant mode or slow pole-zero pair
- Step response only identifies the **dominant mode**

## Design procedure (Parts 6, 9)

1. Specs → S-plane region ($\alpha_{min}$, $\omega_{n,min}$, $\rho_{min}$) + accuracy (type / $K_{Bode}$ from SSE table)
2. Sketch root locus of plant with P control. Can a gain put the dominant poles in the region? Note unstable $K$.
3. If not, pick a structure (Table 1):
   - Need **zero step error** → add integrator (PI, PID); lag if pole at 0 not allowed
   - Need **faster / more damped** → add zero (PD, lead) to pull branches left
   - Both → PID or lead-lag
4. Place the zero(s): left of the slow plant poles, near or just left of them, to "bring in" the branches; PI zero near the origin (just left of the slowest pole)
5. Tune gain: magnitude condition $K_{rlg} = \dfrac{\prod |\text{poles}\to s_0|}{\prod |\text{zeros}\to s_0|}$ at the chosen $s_0$
6. Verify (exact): closed-loop poles, step response, SSE. Iterate; remember closed-loop zeros (controller zeros appear in $T_{ry}$, push up P.O.)
- Gain ↑ (P): faster, less SSE, less damping, eventually unstable if $n-m \ge 3$
- Part 9 example: P → SSE 0.64; PD (zero at −5) → 2× faster, SSE 0.26; PI → SSE 0, slow; PID (double zero −3) → SSE 0 and fast

## Root Locus (Part 9)

### Setup
- Char. eq: $a(s) + K_{rlg}\,b(s) = 0$, $G_L(s) = b(s)/a(s)$; $n$ poles, $m$ zeros
- **Angle condition**: $\sum\angle(\text{zeros}\to s) - \sum\angle(\text{poles}\to s) = 180° + 360°(l-1)$
- **Magnitude condition**: $K_{rlg} = 1/|G_L(s_0)| = \dfrac{\prod|\text{poles}\to s_0|}{\prod|\text{zeros}\to s_0|}$ (sets the gain at a point on the locus)
- Every point on the locus obeys the angle condition; every rule below falls out of it
- **Derivation**: $1 + K_{rlg}G_L(s) = 0$ → $G_L(s) = -1/K_{rlg}$; $-1 = 1\angle(180°+360°(l-1))$ → $|G_L(s)| = 1/K_{rlg}$ (magnitude) and $\angle G_L(s) = 180°+360°(l-1)$ (angle)

### Rules (§3.4, p. 9-29)
1. $n$ branches start at the **open-loop** poles (poles of $G_L$, $K=0$); $m$ end at its zeros ($K\to\infty$). Closed-loop poles are points on the locus at the actual $K_{rlg}$ (not the start points)
2. Real axis is on the locus **left of an odd number** of real poles + zeros
   - 2.a Symmetric about the real axis (conjugate pairs)
3. $n-m$ branches go to $\infty$ along asymptotes
   - Centroid $\alpha_c = \dfrac{\sum \text{poles} - \sum \text{zeros}}{n-m}$
   - Angles $\phi = \dfrac{180° + 360°(l-1)}{n-m}$, $l = 1\ldots n-m$
4. Departure / arrival angles at complex poles / zeros (below)
5. $q$ branches meeting at a point are spaced $\dfrac{180° + 360°(l-1)}{q}$; $q=2$ → break in/out at $\pm 90°$
- **Break in/out**: solve $\frac{d}{ds}\left[\frac{a(s)}{b(s)}\right] = 0$, keep roots on the real-axis locus
- **Circle**: 2 real poles + 1 real zero → circle centred on the zero, radius $\sqrt{|z-p_1||z-p_2|}$ = distance zero → break point (1.8: $\sqrt{5\cdot3.25} = 4.03$)
- $j\omega$ crossing: Routh or substitute $s=j\omega$
- **Conditional stability**: ≥3 poles at origin + LHP zeros (e.g. $K_c\frac{(s+3)(s+4)}{s^3}$) → unstable for small $K$, stable for large. Char. eq. $s^3+Ks^2+7Ks+12K$: Routh $7K^2>12K$ → stable for $K>12/7$, crosses at $\omega=\sqrt{12}$

### Rule 4 — departure / arrival
- Idea: stand just next to pole $p_k$. Every other angle ≈ its angle to $p_k$ (fixed), so the only free angle is the step direction. Choose it to satisfy the angle condition.
- **Departure, single pole**: $\phi_{dep} = \sum\psi_{zeros} - \sum\phi_{other\ poles} - 180°$
- **Arrival, single zero**: $\psi_{arr} = \sum\phi_{poles} - \sum\psi_{other\ zeros} + 180°$
- **Repeated ($q$-fold) pole**: $q\,\phi_{dep} = \sum\psi - \sum\phi_{other} - (180° + 360°(l-1))$
  - Solve for $q\phi$, divide by $q$, branches spaced $360°/q$ ($q=2$ → opposite directions)
  - $q$ is the multiplicity of the pole you are **leaving**, not the others
- −180° ≡ +180° (textbooks write +180°)
- Signs: zeros $+$, poles $-$, and the step direction counts as a pole ($-$). All-plus shortcut ($\sum\phi + x = 180°$) only works with **no zeros**.

**Examples** — departure from $-1+j$:

| Poles | Angles to $-1+j$ | Equation | $\phi_{dep}$ |
|---|---|---|---|
| $0,\ -1\pm j$ | $0$: 135°, $-1-j$: 90° | $-(135+90) - 180$ | $-45°$ |
| $0^2,\ -1\pm j$ | $0$: 135° ×2, $-1-j$: 90° | $135+135+90+x = 180$ | $180°$ |
| $0,\ (-1\pm j)^2$ | $0$: 135°, $-1-j$: 90° ×2 | $90+90+135+2x = 180$ | $-67.5°,\ 112.5°$ |

## Controller design (Part 9 §4)

### Standard structures (Table 1, p. 9-38)

| Structure | $G_c(s)$ | Zeros / poles added | Use |
|---|---|---|---|
| P | $k_p$ | — | |
| PD | $k_d s + k_p$ | 1 zero | position control, so-so accuracy |
| PI | $\dfrac{k_p s + k_i}{s}$ | 1 zero, pole at 0 | motor velocity, temperature |
| PID | $\dfrac{k_d s^2 + k_p s + k_i}{s}$ | 2 zeros, pole at 0 | ~80% of loops |
| Lead | $K_c\dfrac{s+z_1}{s+p_1}$, $\lvert z_1\rvert<\lvert p_1\rvert$ | like PD, less HF noise | |
| Lag | $K_c\dfrac{s+z_1}{s+p_1}$, $\lvert z_1\rvert>\lvert p_1\rvert$ | like PI, no pole at 0 | |
| Lead-lag | $K_c\dfrac{(s+z_1)(s+z_2)}{(s+p_1)(s+p_2)}$ | like PID, no pole at 0 | 5 params |

### Introducing a double zero
- Use the **controller**. PID: $G_c = \dfrac{k_d(s^2 + \frac{k_p}{k_d}s + \frac{k_i}{k_d})}{s}$
- Double zero at $-z$: numerator $= k_d(s+z)^2$ → **$k_p = 2k_d z$, $k_i = k_d z^2$**
- Discriminant: $k_p^2 = 4k_dk_i$ double real; $>$ two distinct real; $<$ complex pair
- Bare $(s+z)^2$ is improper (more zeros than poles), so it can't be built and it amplifies noise. Poles always come with it:
  - PID → pole at origin
  - Lead-lag with $z_1=z_2$ → two poles $p_1, p_2$
  - Two lead stages → $(s+z)^2/(s+p)^2$, $p$ far left
- Effect: pulls 2 branches in, $n-m$ drops by 2 (fewer asymptotes); arrival at double zero is $q=2$, branches 180° apart

## Bode Plots (FreqResp I §1.5–3, FreqResp II §1)

### dB cheat sheet
- $|G|_{dB} = 20\log_{10}|G|$; slope "−1" = −20 dB/decade, "−2" = −40 dB/decade
- ×√2 = 3 dB, ×2 = 6 dB, ×3 = 9.5 dB, ×10 = 20 dB, ×50 = 34 dB, ×100 = 40 dB
- 1% = −40 dB, 10% = −20 dB, 1/√2 = −3 dB

### Bode standard form
$$G_L(s) = K_{Bode}\,\frac{1}{s^{n_0}}\,\frac{(\tau_1 s+1)(\tau_2 s+1)\cdots}{(\tau_a s+1)(\tau_b s+1)\cdots\left(\frac{s^2}{\omega_n^2}+\frac{2\rho s}{\omega_n}+1\right)}$$
- $n_0$ = poles at origin = **system type**; $K_{Bode}$ = DC gain after pulling out $s^{n_0}$
- Break frequency of each term = $1/\tau$ = |pole| or |zero|; complex pair breaks at $\omega_n$
- Example: $2\dfrac{s+5}{s}\dfrac{20}{s+20} = 10\,\dfrac{1}{s}\,\dfrac{\frac15 s+1}{\frac1{20}s+1}$ → $K_{Bode}=10$, $n_0=1$, breaks at 5 (zero) and 20 (pole)

### Sketch the magnitude (construction lines)
1. Bode form; list break points and slope change at each: real pole −1, real zero +1, complex pair ±2
2. Pick 3–5 decades covering the breaks
3. **Height**: low-freq asymptote passes through $|K_{Bode}|$ dB **at ω = 1 rad/s** (even if ω = 1 is outside that interval)
4. **Initial slope** = $-n_0$
5. At each break add the slope change; construction lines meet at the breaks
6. Smooth the curve:
   - Real pole: **−3 dB** below the corner at the break (zero: +3 dB); visible from $\omega_b/5$ to $5\omega_b$
   - Complex pair: resonant peak $M_p \approx \dfrac{1}{2\rho}$ (ρ = 0.2 → 2.5× ≈ 8 dB); lower ρ = taller peak, sharper step
- Slope in any interval = (# zeros − # poles) to the left of it, origin included
- High-freq slope = $-(n-m)$, the relative degree
- Low-freq: $K_{Bode}/\omega^{n_0}$; high-freq: leading coefficients, e.g. $\dfrac{2s+200}{s^3+\dots}\to \dfrac{2}{\omega^2}$

### Sketch the phase
1. Construction line in each interval = **90° × slope** of the magnitude there
2. Vertical steps at break points; smooth through them
- Real pole: −90° total, **−45° at the break**; most of it between $\omega_b/5$ and $5\omega_b$, but some lag shows from $\omega_b/100$ to $100\omega_b$ (zero: same, +)
- Complex pair: −180° total, −90° at $\omega_n$; low ρ → abrupt step
- Pole at origin: flat −90° everywhere; negative $K$ adds ±180°

| Term | Magnitude slope change | Phase change | At the break |
|---|---|---|---|
| Real pole | −1 (−20 dB/dec) | −90° | −3 dB, −45° |
| Real zero | +1 | +90° | +3 dB, +45° |
| Complex poles | −2 | −180° | peak ≈ $1/(2\rho)$, −90° |
| Pole at origin | starts at −1 | −90° flat | — |

### Reading the Bode plot (loop gain $KG_L$)

| Measure | How to read it |
|---|---|
| Type $n_0$ | Low-freq slope = $-n_0$ |
| $K_{Bode}$ | Low-freq asymptote height at ω = 1 rad/s |
| $\omega_c$ crossover | First frequency where $\lvert KG_L\rvert$ = 0 dB |
| Phase margin | $\text{PM} = 180° + \angle KG_L(j\omega_c)$ |
| Gain margin | At $\omega_{cp}$ (phase = −180°): $\text{GM} = -\lvert KG_L(j\omega_{cp})\rvert_{dB}$; **Inf** if phase never reaches −180° (2-pole plants) |
| Stable? | PM > 0 and GM > 0 (usually $\omega_c < \omega_{cp}$) |
| Step SSE (type 0) | $\dfrac{1}{1+K_{Bode}}$ |
| Ramp SSE (type 1) | $\dfrac{1}{K_{Bode}}$ |
| Tracking error at $\omega_t$ | $\lvert T_{re}\rvert \approx \dfrac{1}{\lvert KG_L(j\omega_t)\rvert}$ when $\lvert KG_L\rvert \gg 1$ (2% needs ≥ 34 dB) |
| Disturbance at $\omega_d$ | $\lvert T_{dy}\rvert \approx \dfrac{1}{\lvert K_cG_c(j\omega_d)\rvert}$ for $\omega \ll \omega_b$ → want big controller gain |
| Sensor noise at $\omega_s$ | $\lvert T_{vy}\rvert \approx \lvert KG_L(j\omega_s)\rvert$ for $\omega \gg \omega_b$ → want low HF gain |

- **PM is read at ωc, GM is read at ωcp.** Gain up → magnitude curve up, phase curve unchanged → ωc moves right → phase lower there → **PM drops**
- Bandwidth $\omega_b$ is closed-loop ($T_{ry}$ down 3 dB from DC); $\omega_b \gtrsim \omega_c$

### PM / ωc → time-domain (dominant mode, rules of thumb)

| Link | Approximation |
|---|---|
| PM → damping | $\rho \approx \text{PM}/100$ |
| ρ → overshoot | $\text{P.O.} = 100\,e^{-\pi\rho/\sqrt{1-\rho^2}}$ |
| $\omega_c$ → bandwidth | $\omega_b \approx \sqrt2\,\omega_c$ |
| $\omega_c$ → $\omega_n$ | $\omega_n \approx \omega_c\sqrt{1+(\text{PM}/100)^2}$ |
| Rise time | $t_r \approx \dfrac{1.8}{\omega_n} \approx \dfrac{2}{\omega_b} \approx \dfrac{\sqrt2}{\omega_c}$ |
| Peak time | $t_p \approx \pi/\omega_c$ |
| Settling time | $t_s \approx \dfrac{4}{\rho\,\omega_n} \approx \dfrac{4}{\omega_c\,(\text{PM}/100)}$ |
- Higher ωc → faster everything; higher PM → less overshoot. Approximate: always check the step response (HW 11: lead-lag had higher ωc than P but slower $t_r$)

### Three regions and compensators (HW 11)
- **Region I** (low ω, well below ωc): accuracy → want **high gain**
- **Region II** (around ωc): speed (ωc) and damping (PM)
- **Region III** (high ω): noise → want **low gain / steep roll-off**

| Compensator | Filter shape | Region I | Region II | Region III | Tuning rule |
|---|---|---|---|---|---|
| P, gain ↑ | flat | gain ↑ | ωc ↑, PM ↓ | gain ↑ | — |
| Lead, $\alpha<1$ | high-pass | gain ↓ (if $K_c$ small) | PM ↑, ωc ↑ | gain ↑ (worse noise) | Phase peak at ωc: $\omega_{max} = \dfrac{1}{\tau\sqrt\alpha}$, $\phi_{max} = \sin^{-1}\dfrac{1-\alpha}{1+\alpha}$ |
| Lag, $\alpha>1$ | low-pass | gain ↑ (α × its HF gain) | small PM loss | gain ↓ | Max lag ≥ a decade below ωc, so little phase lost at ωc |
| Lead-lag | band-stop | gain ↑ | PM ↑ | gain ↑ | Lead peak at ωc, lag well below |
- Lead: HF/LF gain ratio = $1/\alpha$; lag: LF/HF ratio = $\alpha$. E.g. $\alpha = 0.05$ → 26 dB rise; $\alpha = 20$ → 26 dB drop
- Low-freq gain changes are **hard to see on a root locus** (lag pole/zero sit near the origin); easy on a Bode plot
