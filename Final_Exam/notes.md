# EE 474 Final Exam — Notes Sheet

Full version: `notes_full.md`. 2 sheets, both sides, handwritten; simple calculator.

---

## SHEET 1 FRONT — TFs, FVT

### Block diagrams
$T = \dfrac{\text{forward path}}{1+G_L}$, $G_L = K_cG_cG_pH_y$; all TFs share $1+G_L$ → same CL poles, different zeros

| TF | Num. | | TF | Num. |
|---|---|---|---|---|
| $T_{ry}$ | $K_cG_cG_p$ | | $T_{dy}$ | $G_p$ |
| $T_{re}$\* | $1$ | | $T_{de}$\* | $-G_pH_y$ |
| $T_{ru}$ | $K_cG_c$ | | $T_{du}$ | $-K_cG_cG_pH_y$ |

\* $e$ = actuating error $r - H_yy$; tracking error $r - y$ only if $H_y = 1$ (see Non-unity sensor below)

| Num. over $1+G_L$ | Tracking $e = r - y$ | Actuating $e = r - H_yy$ (table) |
|---|---|---|
| From $r$ | $1 + G_L - K_cG_cG_p$ ($=1-T_{ry}$) | $1$ |
| From $d$ | $-G_p$ ($=-T_{dy}$) | $-G_pH_y$ |

- Series $G_1G_2$; parallel $G_1\pm G_2$; feedback $\frac{G}{1+GH}$; $Y = T_{ry}R + T_{dy}D$
- Summer moved downstream past $G$: side input ×$G$. Pick-off moved downstream: branch ×$1/G$
- Stuck → name each summer output, one equation per summer, eliminate
- Clear fractions: $T_{ry} = \frac{K_cN_cN_pD_y}{D_cD_pD_y + K_cN_cN_pN_y}$ (poles of $H_y$ → zeros of $T_{ry}$)

### TF → ODE
$\frac{Y}{U} = \frac{b_1s+b_0}{s^2+a_1s+a_0} \Rightarrow \ddot y + a_1\dot y + a_0y = b_1\dot u + b_0u$; response: $Y=GU$ → PFE

### FVT / IVT / SSE
- **FVT**: $y_{ss} = \lim_{s\to0}sY$, only if $sY$ stable. Step → $K_{DC} = G(0)$
- **IVT**: $y(0^+) = \lim_{s\to\infty}sY$; step slope $\dot y(0^+)\ne0$ only if rel. degree 1
- $e_{ss} = \lim_{s\to0}s\frac{1}{1+G_L}R$. Type $N_0$ = poles of $G_L$ at 0; $K_{Bode}$ = DC gain of $s^{N_0}G_L$

| Input | Type 0 | I | II |
|---|---|---|---|
| Step $1/s$ | $\frac{1}{1+K_{Bode}}$ | 0 | 0 |
| Ramp $1/s^2$ | ∞ | $\frac{1}{K_{Bode}}$ | 0 |
| Accel $1/s^3$ | ∞ | ∞ | $\frac{1}{K_{Bode}}$ |

- Integrator in controller → +1 type, rejects step disturbance; ×amplitude for non-unit inputs
- $K_{Bode}$ = $K_p$ (type 0, step), $K_v$ (I, ramp), $K_a$ (II); ramp slope $A$ → $e_{ss} = A/K_v$ (HW 7, 10)
- **Non-unity sensor $H_y$**: TFs, CL poles, root locus, Bode margins still hold (keep $H_y$ in $G_L$). **Error formulas don't**: $\frac{1}{1+G_L}$ = actuating error $r - H_yy$ (the $T_{re}$ row), not tracking error $r - y$ → SSE table, disturbance $e=-y$, tracking $|T_{re}|$ are unity-only
  - Tracking error: $E = (1 - T_{ry})R$, then FVT (HW 7 4.6). If $H_y(0) = 1$, step SSE same as unity; else $y \to r/H_y(0)$
- **Disturbance** ($r = 0$, $e = -y$): $e_{ss} = -\lim_{s\to0}sT_{dy}D = -T_{dy}(0)\,d_0$; set by controller DC gain ($k_p$/$K_c$, not $k_d$); integrator **in controller** → 0 (HW 10 4.29)

---

## SHEET 1 BACK — Poles ↔ response

### Notation
$p = -\alpha\pm j\omega$, $\omega_n = \sqrt{\alpha^2+\omega^2}$, $\rho = \alpha/\omega_n = \sin\theta$ ($\theta$ from $j\omega$ axis) $=\cos$(angle from −real axis); ρ = 0.7 → 44.4° / 45.6°; $s^2+2\rho\omega_ns+\omega_n^2$
- Monic $s^2+a_1s+a_0$: $\omega_n=\sqrt{a_0}$, $\alpha = a_1/2$, $\rho = a_1/2\omega_n$; real pole: $\tau = 1/\alpha$
- S-plane units: real axis s⁻¹, imaginary axis rad/s
- Left → faster decay; up → faster oscillation, less damping; radial out → same shape, faster
- ρ = 0 undamped; 0–1 underdamped; 1 critical; >1 overdamped; <0 unstable

### Stability
- All poles strictly LHP. Simple $j\omega$ poles marginal; repeated → unstable. Any $a_i\le0$ → unstable
- Routh 3rd order $s^3+a_1s^2+a_2s+a_3$: stable ⇔ all $a_i>0$ and $a_1a_2>a_3$; at equality crosses at $\omega=\sqrt{a_2}$
- **Definitions**: asymptotically stable = all poles strictly LHP, $y\to y_{ss}$ for any IC; neutral (marginal) = simple $j\omega$ poles, bounded but doesn't decay; BIBO = bounded input → bounded output (needn't converge)
- **Routh array** for $a_0s^n+a_1s^{n-1}+\dots+a_n$:

| | | | |
|---|---|---|---|
| $s^n$ | $a_0$ | $a_2$ | $a_4$ |
| $s^{n-1}$ | $a_1$ | $a_3$ | $a_5$ |
| $s^{n-2}$ | $b_1=\frac{a_1a_2-a_0a_3}{a_1}$ | $b_2=\frac{a_1a_4-a_0a_5}{a_1}$ | |
| $s^{n-3}$ | $c_1=\frac{b_1a_3-a_1b_2}{b_1}$ | $c_2=\frac{b_1a_5-a_1b_3}{b_1}$ | |

- Each new row: cross-multiply the two rows above, divide by the first entry of the row just above; missing entries = 0
- # sign changes in 1st column = # RHP poles; stable ⇔ 1st column all $>0$
- 1st-column 0 → replace with $\varepsilon$. Row of all zeros → $j\omega$ roots: auxiliary poly from the row above, its roots give the crossing; continue with its derivative

### Dominant mode
- Slowest pole with a large residue (near other poles incl. $s=0$, far from zeros)
- Near pole-zero cancellation → invisible; ≳5–10× farther left → negligible
- Dominant-mode formulas: approximate but give design insight; simulated step: exact but one system only. ρ (a pole property) and $e_{ss}$ (FVT) match; $t_r$, $t_s$, P.O. off ~15–30% with extra poles/zeros (HW 7 F, HW 8)

### Specs (dominant mode)

| | 2nd order | 1st order |
|---|---|---|
| $t_p$ | $\pi/\omega$ | — |
| P.O. | $100e^{-\pi\alpha/\omega} = 100e^{-\pi\rho/\sqrt{1-\rho^2}}$ | 0 |
| $t_r$ (10–90) | $1.8/\omega_n$ | $2.2/\alpha$ |
| $t_s$ (2%) | $4/\alpha$ | $4/\alpha$ (1%: 4.6) |

**P.O. → ρ:** $\rho = \sqrt{\frac{\ln^2(PO/100)}{\pi^2+\ln^2(PO/100)}}$ (PO 10% → ρ = 0.59)

| ρ | 0.3 | 0.4 | 0.5 | 0.6 | 0.69 | 0.8 |
|---|---|---|---|---|---|---|
| P.O. % | 37 | 25 | 16 | 9.5 | 5 | 1.5 |
| θ from jω (°) | 17.5 | 23.6 | 30 | 36.9 | 43.6 | 53.1 |

- Region: $t_s\le T$ → $\alpha\ge4/T$; $t_r\le T$ → $\omega_n\ge1.8/T$ (outside circle); P.O. → $\rho\ge\rho_{min}$ (wedge)

### Extra pole / zero moving in toward dominant mode

| | $t_r$ | $t_p$ | P.O. | $t_s$ |
|---|---|---|---|---|
| LHP zero | faster | earlier | ↑ | — |
| LHP pole | slower | later | ↓ | — |

- Far left → no effect. **RHP zero** → step starts the wrong way (undershoot)

### Sketch step from P-Z map
1. Stable? 2. $y_{ss} = G(0)$ 3. Dominant: real → $1-e^{-t/\tau}$; complex → ω, $t_p$, P.O., envelope $e^{-\alpha t}$, $t_s = 4/\alpha$ 4. Adjust for extra poles/zeros 5. Start: 0; flat start if rel. deg ≥ 2

### P-Z map from step (System ID)
1. $K_{DC} = \Delta y/\Delta r$; delay $\tau_d$ = flat start
2. Overshoot → ρ from P.O.; none → 1st order, $\tau$ = time to 63%
3. $\alpha \approx 4/(t_s-\tau_d)$; $\omega_n = \alpha/\rho$; $\omega = \pi/t_p$ = $2\pi$/period
4. $G = K_{DC}\frac{\omega_n^2}{s^2+2\alpha s+\omega_n^2}$; undershoot → RHP zero; only the dominant mode shows
- **From frequency response** (HW 9, `invfreqs`): mag + phase at several ω → can find extra poles/zeros a step can't. You pick # poles/zeros; reject a fit with unstable poles (plant known stable) or poles/zeros faster than the fastest data point; then pick the lowest residual

---

## SHEET 2 FRONT — Root locus and design

### Setup
$a(s)+K_{rlg}b(s)=0$, $G_L = b/a$, $n$ poles, $m$ zeros
- **ANGLE CONDITION** (which points are on the locus): $\angle G_L(s_0) = \sum\angle\text{zeros} - \sum\angle\text{poles} = 180°+360°(l-1)$
- **MAGNITUDE CONDITION** (gain at a locus point): $K_{rlg} = \frac{1}{|G_L(s_0)|} = \frac{\prod|\text{poles}\to s_0|}{\prod|\text{zeros}\to s_0|}$
- **Derivation**: $1 + K_{rlg}G_L(s) = 0$ → $G_L(s) = -1/K_{rlg}$; $-1 = 1\angle(180°+360°(l-1))$ → $|G_L(s)| = 1/K_{rlg}$ (magnitude) and $\angle G_L(s) = 180°+360°(l-1)$ (angle)

### Rules
1. $n$ branches start at the **open-loop** poles (poles of $G_L$, $K=0$); $m$ end at its zeros ($K\to\infty$). Closed-loop poles are points on the locus at the actual $K_{rlg}$ (not the start points)
2. Real axis: left of an **odd** number of real poles + zeros; symmetric about real axis
3. $n-m$ asymptotes: $\alpha_c = \frac{\sum p - \sum z}{n-m}$, $\phi = \frac{180°+360°(l-1)}{n-m}$
4. Departure / arrival (below)
5. $q$ branches meeting spaced $\frac{180°+360°(l-1)}{q}$; break in/out at ±90°
- **Break in/out**: solve $\frac{d}{ds}\left[\frac{a(s)}{b(s)}\right] = 0$, keep roots on the real-axis locus
- **Circle**: 2 real poles + 1 real zero → circle centred on the zero, radius $\sqrt{|z-p_1||z-p_2|}$ = distance zero → break point (1.8: $\sqrt{5\cdot3.25} = 4.03$)
- $j\omega$ crossing: Routh or substitute $s=j\omega$
- **Conditional stability**: ≥3 poles at origin + LHP zeros (e.g. $K_c\frac{(s+3)(s+4)}{s^3}$) → unstable for small $K$, stable for large. Char. eq. $s^3+Ks^2+7Ks+12K$: Routh $7K^2>12K$ → stable for $K>12/7$, crosses at $\omega=\sqrt{12}$

### Rule 4
- **Departure**: $\phi_{dep} = \sum\psi_{zeros} - \sum\phi_{other\ poles} - 180°$
- **Arrival**: $\psi_{arr} = \sum\phi_{poles} - \sum\psi_{other\ zeros} + 180°$
- $q$-fold pole: $q\phi_{dep} = \sum\psi - \sum\phi_{other} - (180°+360°(l-1))$, branches $360°/q$ apart; $q$ = multiplicity of the pole you leave
- Zeros +, poles −; the step direction takes the sign of the pole or zero you're leaving or arriving at

| Poles (depart $-1+j$) | Equation | $\phi_{dep}$ |
|---|---|---|
| $0, -1\pm j$ | $-(135+90)-180$ | −45° |
| $0^2, -1\pm j$ | $135+135+90+x=180$ | 180° |
| $0, (-1\pm j)^2$ | $90+90+135+2x=180$ | −67.5°, 112.5° |

### Controllers

| | $G_c$ | $K_c$ + zeros | Adds | Use |
|---|---|---|---|---|
| PD | $k_ds+k_p$ | $K_c(s+\alpha)$: $K_c = k_d$, $\alpha = k_p/k_d$ | zero | position, so-so accuracy |
| PI | $\frac{k_ps+k_i}{s}$ | $K_c\frac{s+\alpha}{s}$: $K_c = k_p$, $\alpha = k_i/k_p$ | zero, pole at 0 | velocity, temp; SSE = 0 |
| PID | $\frac{k_ds^2+k_ps+k_i}{s}$ | $K_c\frac{(s+a)(s+b)}{s}$: $K_c = k_d$, $k_p = K_c(a+b)$, $k_i = K_c\,ab$ | 2 zeros, pole at 0 | ~80% of loops |
| Lead | $K_c\frac{s+z}{s+p}$, $|z|<|p|$ | | like PD, less HF noise | |
| Lag | $K_c\frac{s+z}{s+p}$, $|z|>|p|$ | | like PI, no pole at 0 | |
| Lead-lag | both | | like PID | 5 params |

- **k's → $K_c$ + zeros** (Part 9 pp. 9-42, 44, 45): $K_c$ = leading coeff. of numerator; divide it out, read the zeros. PD time-constant form $K_c(\tau_cs+1)$: $k_p = K_c$, $k_d = K_c\tau_c$, zero $-1/\tau_c$ (HW 10)
- PID double zero at $-z$: $k_p = 2k_dz$, $k_i = k_dz^2$; $k_p^2 \gtrless 4k_dk_i$ → real / complex zeros
- Bare $(s+z)^2$ is improper → always comes with poles (PID: pole at 0)
- Realizable PD/PID: add pole(s) well above $\omega_c$, e.g. $(0.01s+1)$; PD + fast pole = lead

### Design
1. Specs → region ($\alpha$, $\omega_n$, ρ) + SSE → type / $K_{Bode}$
2. Root locus with P: can a gain reach the region? Note $K$ at instability
3. Need SSE = 0 → PI/PID (lag if no pole at 0). Need faster / damped → zero (PD/lead) left of slow poles to "bring in" branches
4. Gain from magnitude condition at chosen $s_0$
5. Verify step response + SSE; controller zeros are CL zeros → more P.O.
- P gain ↑: faster, less SSE, less damping; unstable if $n-m\ge3$
- **Pole placement** (2nd-order CL): pick $s_0 = -\alpha\pm j\omega$ in region → target $s^2 + 2\alpha s + \omega_n^2$; match coefficients of $a(s) + K b(s)$ to solve for $k_p, k_d$ (HW 8 B, HW 10 4.29d)
- Sweep a gain: CL poles vs. $k$ from char. eq.; read ρ at each, pick $k$ for target ρ (HW 8 B.1, HW 9)
- Feedback +: less SSE, rejects disturbance, can stabilize. −: sensor cost, complexity, can destabilize (HW 7)

---

## SHEET 2 BACK — Bode (HW 11)

### Basics
- $20\log_{10}$; ×2 = 6 dB, ×3 = 9.5, ×10 = 20, ×50 = 34, ×100 = 40; 1/√2 = −3 dB; slope −1 = −20 dB/dec
- Bode form $K_{Bode}\frac{1}{s^{n_0}}\frac{(\tau_1s+1)\cdots}{(\tau_as+1)\cdots(\frac{s^2}{\omega_n^2}+\frac{2\rho s}{\omega_n}+1)}$; break at $1/\tau$
- e.g. $2\frac{s+5}{s}\frac{20}{s+20} = 10\frac1s\frac{s/5+1}{s/20+1}$

### Sketch
- Magnitude: through $K_{Bode}$ dB **at ω = 1**, initial slope $-n_0$; at each break pole −1, zero +1, complex pair −2; HF slope $-(n-m)$
- Real pole: −3 dB, −45° at break, phase spread $\omega_b/5$–$5\omega_b$; complex: peak ≈ $\frac{1}{2\rho}$, −90° at $\omega_n$
- Phase ≈ 90° × local slope; pole at origin −90° flat; negative $K$ ±180°

### Reading $KG_L$

| | |
|---|---|
| Type, $K_{Bode}$ | LF slope, LF height at ω = 1 |
| $\omega_c$ | $|KG_L| = 0$ dB |
| PM | $180° + \angle KG_L(j\omega_c)$ |
| GM | $-|KG_L|_{dB}$ at phase −180°; ∞ if never |
| Tracking at $\omega_t$ | $|T_{re}| \approx 1/|KG_L|$ (2% → ≥ 34 dB) |
| Disturbance | $|T_{dy}| \approx 1/|K_cG_c|$ at low ω → big controller gain |
| Sensor noise | $|T_{vy}| \approx |KG_L|$ at high ω → low HF gain |

- Gain ↑ → magnitude up, phase same → $\omega_c$ right → PM ↓
- Margins assume the usual pattern (stable for $K < K_{crit}$); they don't say whether raising or lowering $K$ destabilizes (e.g. conditionally stable systems) → check root locus

### PM, $\omega_c$ → time
$\rho\approx PM/100$; $\omega_b\approx\sqrt2\,\omega_c$; $\omega_n\approx\omega_c\sqrt{1+(PM/100)^2}$; $t_r\approx\sqrt2/\omega_c$; $t_p\approx\pi/\omega_c$; $t_s\approx\frac{4}{\omega_c\,PM/100}$
- Approximate: always check step (HW 11: lead-lag higher $\omega_c$ than P but slower $t_r$)

### Regions and compensators
| Region | Where | Controls | Want |
|---|---|---|---|
| I | low ω, well below $\omega_c$ | accuracy: SSE, tracking, disturbance rejection | high gain |
| II | near $\omega_c$ | speed ($\omega_c$), damping / stability (PM) | enough $\omega_c$ and PM |
| III | high ω, above $\omega_c$ | noise sensitivity | low gain (roll-off) |

| | Shape | I | II | III | Rule |
|---|---|---|---|---|---|
| P ↑ | flat | ↑ | $\omega_c$↑ PM↓ | ↑ | — |
| Lead $\alpha<1$ | high-pass | ↓ | PM↑ $\omega_c$↑ | ↑ | $\omega_{max} = \frac{1}{\tau\sqrt\alpha}$ at $\omega_c$, $\phi_{max} = \sin^{-1}\frac{1-\alpha}{1+\alpha}$ |
| Lag $\alpha>1$ | low-pass | ↑ | small PM loss | ↓ | ≥ decade below $\omega_c$ |
| Lead-lag | band-stop | ↑ | PM↑ | ↑ | lead at $\omega_c$, lag well below |

- Gain ratio $1/\alpha$ (lead) or $\alpha$ (lag); $\alpha=0.05$ or 20 → 26 dB
- LF gain changes are easy to see on Bode, hard on root locus

---

## EXTRA — Laplace, PFE

### Laplace
$\delta \to 1$, $1^+\to\frac1s$, $t\to\frac1{s^2}$, $e^{-\alpha t}\to\frac{1}{s+\alpha}$, $te^{-\alpha t}\to\frac{1}{(s+\alpha)^2}$, $\sin\omega t\to\frac{\omega}{s^2+\omega^2}$, $\cos\omega t\to\frac{s}{s^2+\omega^2}$, delay $e^{-s\tau_d}$

### PFE
- Monic, pull out $K_{rlg}$; $Y=\sum\frac{C_i}{s-p_i}$ → $y=\sum C_ie^{p_it}$
- **Cover-up** $C_i = [(s-p_i)Y]_{p_i}$; **graphical** $C_i = K_{rlg}\frac{\prod|\text{zeros}\to p_i|}{\prod|\text{other poles}\to p_i|}$, angles add/subtract (atan2)
- Repeated: $\frac{C_1}{(s-p)^2}+\frac{C_2}{s-p}$ → $C_1te^{pt}+C_2e^{pt}$, $C_2 = \frac{d}{ds}[(s-p)^2Y]_p$
- Complex $-\alpha\pm j\omega$, $C=|C|\angle\phi$ (upper pole): $2|C|e^{-\alpha t}\cos(\omega t+\phi)$
- Checks: step pole at 0 has residue $K_{DC}$; $\sum C_i = K_{rlg}$ (rel. deg 1) or 0 (≥2)
