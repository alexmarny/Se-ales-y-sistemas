# Formulario: Señales y Sistemas

Las fórmulas siguen **la convención del material del curso**. Entre paréntesis aparece dónde está cada una en los apuntes.

---

## Tema 2a: Señales y Fourier

**Senoide:** f = 1/T · ω = 2πf = 2π/T · λ = v/f

**Complejos:** z = a + jb = |z|e^{jθ} · |z| = √(a²+b²) · θ = arctan(b/a), sumando ±π si a < 0 · e^{jx} = cos x + j sen x · cos x = (e^{jx}+e^{−jx})/2 · sen x = (e^{jx}−e^{−jx})/(2j)

### Serie de Fourier (señales periódicas, T)
- ωₙ = 2πn/T (separación entre armónicos: 2π/T)
- **Compleja:** f(t) = (1/T) Σₙ cₙ e^{jωₙt}, con **cₙ = ∫_{−T/2}^{T/2} f(t) e^{−jωₙt} dt** (¡sin 1/T!)
- **Trigonométrica:** f(t) = a₀/T + (2/T) Σ (aₙ cos ωₙt + bₙ sen ωₙt), con aₙ = ∫ f cos ωₙt dt y bₙ = ∫ f sen ωₙt dt
- **Solo cosenos:** f(t) = c₀/T + (2/T) Σ |cₙ| cos(ωₙt + θₙ), con **cₙ = aₙ − jbₙ = |cₙ|e^{jθₙ}**
- **Amplitud del armónico n = (2/T)|cₙ|** · **Continua = c₀/T** · c₀ = área de un periodo
- cos ω₁t → c₁ = c₋₁ = T/2 · sen ω₁t → c₁ = −jT/2, c₋₁ = +jT/2 · A cos(ω₁t+θ) → c₁ = (AT/2)e^{jθ}
- Señal real: |cₙ| par y θₙ impar (c₋ₙ = cₙ*)
- **Parseval (potencia media):** P = Σₙ |cₙ/T|²

### Tren de pulsos rectangulares (V, τ, T, centrado)
- **cₙ = Vτ · sen(ωₙτ/2)/(ωₙτ/2) = Vτ · sinc(ωₙτ/2)** · c₀ = Vτ · continua = Vτ/T
- **Ancho de banda (primer cero): ω_AB = 2π/τ rad/s, f_AB = 1/τ Hz**
- Si T/τ = k es entero, se anulan los armónicos n = k, 2k, 3k…
- τ pequeño da AB grande (relación inversa). T grande hace los armónicos más juntos (tiende a continuo)
- Fase: 0 si cₙ > 0 y ±π si cₙ < 0
- **Tren triangular (base 2τ):** cₙ = Vτ · sinc²(ωₙτ/2)

### Ancho de banda
- **Criterio 1:** de 0 al primer cero del espectro (o de la envolvente). Si nunca se anula, hasta la caída a la mitad de potencia (|H| = 0,707)
- **Criterio 2 (banda limitada):** f_máx − f_mín

### Integral (transformada) de Fourier
- **F(ω) = ∫_{−∞}^{∞} f(t) e^{−jωt} dt** · f(t) = (1/2π) ∫ F(ω) e^{jωt} dω
- **Pulso rectangular (V, τ):** F(ω) = Vτ · sen(ωτ/2)/(ωτ/2) · F(0) = Vτ = área · ω_AB = 2π/τ
- **Triángulo (base −τ…τ, pico V):** F(ω) = Vτ · [sen(ωτ/2)/(ωτ/2)]²
- Pulso cosenoidal: F = (2Vτ/π) · cos(ωτ/2)/(1 − (ωτ/π)²) · Gaussiana V e^{−t²/2τ²} → √(2π) Vτ e^{−τ²ω²/2}
- **Atajo:** F(ω) = cₙ de la versión periódica cambiando ωₙ por ω

| Propiedad | f(t) | F(ω) |
|---|---|---|
| Linealidad | a f₁ + b f₂ | a F₁ + b F₂ |
| Escalado | f(t/a) | a F(aω) |
| Derivada | df/dt | jω F(ω) |
| Integral | ∫ f dt | F(ω)/(jω) |
| Desplazamiento en el tiempo | f(t − t₀) | e^{−jωt₀} F(ω) |
| Desplazamiento en frecuencia | f(t) e^{jω₀t} | F(ω − ω₀) |
| Modulación | f(t) cos ω₀t | [F(ω−ω₀) + F(ω+ω₀)]/2 |

- f par → F real y par · f impar → F imaginaria pura e impar · |F| siempre par y θ siempre impar
- F(0) = ∫ f dt (área; el área negativa resta)
- Para series vale lo mismo cambiando ω por ωₙ

---

## Tema 2b: Sistemas lineales e invariantes

- **G(ω) = H(ω) · F(ω)** · H(ω) = |H|e^{jθ(ω)} · |H| par, θ impar
- **Respuesta a una senoide:** A cos(ω₁t) → **A|H(ω₁)| cos(ω₁t + θ(ω₁))** (a cada armónico por separado, y se suma)
- **Señal periódica:** **c'ₙ = cₙ · H(ωₙ)** → |c'ₙ| = |cₙ||H(ωₙ)|, θ'ₙ = θₙ + θ(ωₙ)
- **Red RC:** H(ω) = 1/(1 + jωRC) = 1/(1 + jω/ω₀), ω₀ = 1/RC · **|H| = 1/√(1 + (ω/ω₀)²)**, **θ = −arctan(ω/ω₀)** (no lineal) · |H(ω₀)| = 0,707 (−3 dB). H depende solo del sistema, no de la entrada
- **Sin distorsión:** |H| = K constante y θ(ω) = −ωt₀ (fase lineal) → g(t) = K f(t − t₀). **Retardo t₀ = −θ(ω)/ω**
- **Distorsión de atenuación:** |H| distinto para cada armónico de la señal. **Distorsión de retardo o fase:** θ no lineal (cada armónico con un t₀ distinto)
- Si el AB de la señal es mucho menor que el del sistema, hay poca distorsión. Si el AB de la señal es mayor que el del sistema, la salida sale fuertemente distorsionada
- **dB:** 10·log₁₀(P₁/P₂) · dBm = 10·log(P/1 mW) → **P(mW) = 10^(dBm/10)** (0 dBm = 1 mW, 10 dBm = 10 mW, 20 dBm = 100 mW) · dBW = 10·log(P/1 W) · ganancia en amplitud 20·log₁₀|H|
- Canal binario ideal: C = 2W

---

## Tema 3: Medios de transmisión

- **Atenuación (dB) = 10·log₁₀(P_recibida/P_enviada)** (sale negativa). −3 dB es la mitad de potencia; −6 dB, un cuarto
- Ejemplo de cable: −3 dB cada 20 m → atenuación(x) = −3·x/20 dB
- **Pérdida de retorno:** RL = 10·log₁₀(P_incidente/P_reflejada)
- **S/N:** (S/N)_dB = 10·log₁₀(S/N) = S_dB − N_dB
- **ACR-N (dB) = Atenuación_dB − NEXT_dB.** El **AB del cable** es la f a la que ACR-N = 0 dB (disminuye con la longitud)
- NEXT es siempre más fuerte que FEXT; ambos crecen con la longitud y la frecuencia
- **Fibra:** reflexión total si n₁ > n₂ y φ > φc, con **sen φc = n₂/n₁**. Atenuación de 0,3 dB/km: mitad de potencia a 10 km
- **Dispersión modal** (solo en multimodo): velocidad máxima ≈ (MHz·km)/distancia. La dispersión cromática depende de λ
- **λ = c/f** · radio 30 MHz–1 GHz · microondas 1–300 GHz · infrarrojo 3·10¹¹–2·10¹⁴ Hz

---

## Tema 4: Comunicación digital

### Muestreo, TDM y PCM
- **Nyquist: f_c ≥ 2B** · f_N = 2B · T_N = 1/(2B) · T = 1/f_c (con varias señales, B = el mayor)
- Si f_c < 2B, hay **aliasing**. La reconstrucción se hace con un filtro paso bajo
- El espectro muestreado son réplicas de F en ±f_c, ±2f_c…
- **TDM con N señales:** τ = T/N · AB ≈ 1/τ (multiplicado por N)
- **Niveles:** M = (máx − mín)/Δ + 1, **redondeado por exceso a una potencia de n**
- **M = nᵐ** (n = estados por pulso: 2 binario, 3 ternario, 4 cuaternario; m = pulsos por muestra)
- **Duración del pulso: τ = T_s/(m·N)** · AB de la señal codificada ≈ 1/τ
- **Capacidad del PCM/TDM: C = (m·N)·log₂n·f_s** (el log, **solo de n**) = log₂n/τ
- **S/N de cuantización (apuntes): (S/N)_dB = 4,8 + 20·log₁₀ M**
- Ejemplo de los apuntes: 10 canales, f_c = 8 kHz → T = 125 µs, τ = 12,5 µs (PAM: 80 kHz); 8 niveles → 3 bits → 4,2 µs → unos 240 kHz

### Velocidades y capacidad
- **Velocidad de modulación: V_m = 1/τ (baudios)** · RZ tiene el doble de baudios que NRZ, con los mismos bps
- **Velocidad de transmisión: V_t = V_m · log₂ n = log₂ n / τ (bps)**
- V_t > V_td > V_rtd · **V_rtd = ε · V_td**
- **Nyquist (canal ideal): C = 2W·log₂ n** → W = C/(2·log₂ n)
- **Shannon (canal real): C = W·log₂(1 + S/N)**, con S/N **lineal** = 10^{(S/N)dB/10}
- Ejemplo ADSL: 40 dB → 10⁴; W = 2,2 MHz → C ≈ 29,2 Mbps

### Códigos de línea (resumen)
| Código | Regla | DC | Sincronismo | Detecta errores |
|---|---|---|---|---|
| Unipolar NRZ | 1 = +V, 0 = 0 | Sí | Mala | No |
| Polar NRZ | 1 = +V, 0 = −V | Menor | Mala | No |
| AMI (bipolar NRZ) | 0 = 0, 1 = ±V alternos | ≈ 0 | Buena en los 1 | Sí (violación) |
| Polar RZ | Pulso que vuelve a 0 a mitad del bit | Menor | Buena | No (más AB) |
| Manchester | 1 = subida a mitad, 0 = bajada a mitad | Polar ≈ 0 | Reloj incluido | No (más AB) |
| Manchester diferencial | 0 = transición al inicio, 1 = sin transición; siempre transición a mitad | Polar ≈ 0 | Sí | Inmune a la inversión |
| NRZ-I | 1 = cambio de estado, 0 = sin cambio | | | Inmune a la inversión |
| PAM4 / PAM16 | 2 / 4 bits por símbolo | | | Más sensibles al ruido |
| 4B3T | 4 bits → 3 símbolos ternarios | Controlada | Sí | AB −25 % |
| 3B4B | 3 bits → 4 binarios | → 0 | Sí | |

**Asíncrona:** START + 8 bits de datos + paridad + 1-2 STOP, poco eficiente. **Síncrona:** bloques de unos 1500 B, con el reloj en la codificación (Manchester); más eficiente.

### Tema 5: modulación (canales analógicos)
- **AM / ASK / OOK:** s(t) = m(t)·cos(ωc t) → **S(ω) = ½[M(ω − ωc) + M(ω + ωc)]** (×A si la portadora tiene amplitud A). **El AB se duplica:** 2πB → 4πB
- **cos A·cos B = ½[cos(B − A) + cos(B + A)]** · **cos²A = ½[1 + cos 2A]**
- **Demodulación síncrona:** × cos(ωc t) **igual y en fase** → ½f(t) + parte en 2ωc → paso bajo → ×2. Sincronismo: portadora piloto o PLL
- **Envolvente:** no lineal + paso bajo, barata; **no sirve para FSK ni PSK**
- ASK: amplitud · OOK: 0 = sin portadora · FSK: frecuencia · PSK: fase (BPSK 0°/180°; DPSK respecto al símbolo anterior) · **QAM:** dos portadoras a 90°; 16-QAM = 4 bits/símbolo
- λ = c/f (antena ∝ λ) · FM: 88-108 MHz, 100 canales de 180 kHz + 20 kHz de guarda · TV: 8 MHz por canal

---

## Tema 6: Seminario de audio
- Señal **no estacionaria** (música, voz) → **STFT/espectrograma**: Fourier por ventanas de longitud L, solapadas **al menos el 50 %**
- **Fuga espectral:** la ventana rectangular corta de golpe → discontinuidades → lóbulos laterales altos (sinc). **Hamming** atenúa los extremos → menos fuga
- **Gabor:** ventana **corta** → buena resolución en **tiempo**, mala en frecuencia; ventana **larga** → al revés
- Impulso → espectro plano (excita todas las frecuencias) · Huella digital = constelación de picos del espectrograma · Chirp ascendente = línea que sube

---

## ⚠️ Lo que más se falla (repásalo antes de entrar)
- **Paréntesis:** `f = w/(2*pi)` · `tau = Ts/(m*N)` · `M = (vmax - vmin)/delta + 1` · comparación entre paréntesis: `V*(abs(t) <= tau/2)`
- **Síntesis:** en la exponencial va **t**; t₀ solo dentro de cₙ (e^{−jωₙt₀}). Inicializa antes de acumular y el 1/T fuera del bucle. `zeros(1, 2*m+1)`. Funciones locales **al final**
- **Manchester polar:** **el 1 sube (−/+), el 0 baja (+/−)**; cada casilla, un + y un −. **AMI = bipolar NRZ**
- **±A con la misma portadora = PSK** (no ASK). F_OOK = (A/2)[F(ω−ωc) + F(ω+ωc)]
- **Conmutación:** circuitos = camino dedicado · mensajes = cada nodo almacena el mensaje entero · paquetes = trozos por rutas distintas
- **Asíncrona** = START + datos + paridad + STOP por carácter · **Síncrona** = bloques con STX/ETX
- Cifrado y compresión = **presentación** · 16-QAM = **4 bits** · AB del cable: **ACR-N = 0 dB** · dBm respecto a **1 mW**
- **RC:** distorsión de **atenuación y de fase** (−arctan no es lineal)
- **FDM:** altura de la copia = factor × altura original · bandas de dónde a dónde, con unidades · sigue la señal etapa por etapa · **el solape no se arregla en el receptor**
