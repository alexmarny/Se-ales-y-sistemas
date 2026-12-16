# Miércoles 16 de diciembre: víspera del examen

**Nada de teoría nueva.** Un ejercicio tipo de **cada problema de papel** que puede salir, con números nuevos, más la lista de errores y las preguntas falladas. A dormir pronto.

| Orden | Bloque | Qué | Tiempo | Estado |
|---|---|---|---|---|
| 0 | 📄 Formulario | Leer [`FORMULARIO.md`](../FORMULARIO.md) entero (sobre todo «Lo que más se falla») | 20' | ✅ |
| 1 | 🧮 Problemas tipo | E1-E7, sin mirar y con el formulario al lado | 7 × 15-20' | ⚠️ E1-E6 (E4-E6 con solución pedida); E7 saltado |
| 2 | 📝 Test | Falladas (`/test-menu` con `--incluir 5,11,46,60,77,100,105`), unas 20 preguntas | 15' | ✅ 20/20 |
| 3 | 🧠 Errores | Lista de errores del [registro del martes](2026-12-15_martes.md), en voz alta | 15' | ⬜ |
| 4 | 💻 De memoria | El bucle de síntesis del tren por RC y la llamada a `spectrogram` | 10' | ⬜ |

**Total:** unas 3 h. Si se alarga, recorta el bloque 4 antes que los problemas.

### Registro del miércoles
*(se rellena al terminar cada bloque)*
- **Empieza a las 18:56.**
- **Bloque 0 ✅ (19:30):** formulario reescrito en LaTeX (sin `\,` ni `/` dentro de las fórmulas, que rompían el visor) y leído.
- **E1 ✅:** cₙ = 2·sen(nπ/4)/(nπ/4) (⚠️ sin simplificar a 8·sen(nπ/4)/(nπ)), c₀ = 2, continua 0,5, AB 2π rad/s = 1 Hz, n múltiplos de 4, c₂ = 4/π, A₂ = 2/π. ⚠️ Escribió «w2 = 2π/4 = π/2» (ω₂ = π; π/2 es el argumento ω₂τ/2). ⚠️ No explicó bien por qué c₂ ≠ A₂ (la amplitud junta n y −n, ×2, y lleva el 1/T).
- **E2:** a) T = π, ω₁ = 2, n = 0, ±1, ±3 ✅ (primero dijo «dos armónicos, 1.º y 2.º»: n = ω/ω₁). c₀ = π, c₁ = 2π·e^{jπ/3}, c₋₁ = 2π·e^{−jπ/3} ✅, |cₙ| ✅, P = 11 ✅. ❌ Añadió «= 2π·e^{j7π/3}» (7π/3 ≡ π/3; sería 5π/3). ❌ «c₃ = π·e^{−jπ/2} = π·e^{jπ/2}» (son conjugados, no iguales). ⚠️ θ±₃ = ±3π/2 (equivale, pero se da en (−π, π]: θ₃ = −π/2). ⚠️ Sin forma binómica (c₃ = −jπ) y sin comprobar Parseval con las amplitudes. Comprobación: 1 + 16/2 + 4/2 = 11 ✅.
- **E3:** ❌ **no sabía plantear F(ω) por definición** (se le dieron los pasos: ∫₀² 3e^{−jωt}dt, primitiva, sacar e^{−jω} y usar e^{jx} − e^{−jx} = 2j·sen x). No entendía sacar factor común e^{−jω} (se le explicó). Después: F = 6e^{−jω}·sen ω/ω ✅, F(0) = 6 = área ✅, AB = π rad/s = 0,5 Hz ✅ (al principio lo olvidó), |F| igual y la fase cambia ✅ (⚠️ sin decir «−ω, lineal»), G = ½[F(ω−10) + F(ω+10)], copias en ±10 con altura 3 ✅ (la altura, tras pedírsela). ⚠️ No hizo la comprobación con la propiedad del desplazamiento.
- **E4 (21:20):** ⚠️ **pidió la solución resuelta** sin dar respuestas propias; se le dio completa. Queda pendiente comprobar que la entiende (ver respuesta a la comprobación). Comprobación: 4·cos(2t) → amplitud 4/√5 ≈ 1,79 y fase −arctan 2 ✅.
- **E5:** fN = 1400 Hz ✅ (⚠️ justificó B = 700 con «primer criterio, paso por 0»: es la f más alta de la señal). ❌ **T_N = 1,4 ms** (es 1/1400 ≈ 0,714 ms). b) 700 → 300 Hz, no se reconstruye ✅. c) ⚠️ **pidió la resolución completa** sin intentarlo; se le dio desarrollada como en el examen. Comprobación: fs = 1200 → aliasing, 700 cae en 500 Hz ✅. Pidió los cálculos y la gráfica del espectro a fs = 1000 (se le dio en texto).
- **E6 (≈21:45):** ⚠️ **pidió la solución resuelta** sin intentarlo; se le dio y una comprobación (pendiente de respuesta).
- **23:05:** se le propuso recortar (E7 y bloque 4) para dormir antes; **decide no recortar nada**. Luego pide pasar al bloque 2: **se salta la comprobación del E6 y el E7 (FDM)**.
- **Bloque 2 · Test de 20 (barajadas; banco: 41 100 28 86 69 11 111 5 33 46 75 104 60 91 20 31 105 57 77 74): 20/20 (100 %) ✅.** Todas las falladas bien: P5, P11, P46, **P60 (por fin)**, P77, P100 y P105.
- **E2:** a) T = π, ω₁ = 2, n = 0, ±1, ±3 ✅ (primero dijo «dos armónicos, el 1.º y el 2.º»). c₀ = π, c₁ = 2π·e^{jπ/3}, c₃ = π·e^{−jπ/2} ✅. ❌ **c₋₁ = c₁ «por ser coseno»** (es el conjugado, 2π·e^{−jπ/3}); no dio c₋₃. ❌ θ₁ = π/2 en la tabla (es π/3); θ₃ como 3π/2 (mejor −π/2, para ver la fase impar); sin los n negativos. ❌ **Parseval = 1 + 4 + 1 = 6** (no sumó n y −n: es 1 + 2·4 + 2·1 = 11) y le puso W.

---

## 1. Problemas tipo (uno de cada)

> Cómo hacerlos: escribe cada paso, con unidades y alturas. Las soluciones están plegadas: ábrelas **solo** después de responder.

### E1 · Serie de Fourier de un tren de pulsos (tipo H2-E1)
Tren de pulsos rectangulares centrado en el origen, con **V = 2, τ = 1 s y T = 4 s**.
- a) cₙ en función de n, simplificado al máximo, y c₀.
- b) Componente continua.
- c) Ancho de banda (criterio 1.º) en rad/s y en Hz.
- d) ¿Qué armónicos se anulan?
- e) c₂ y amplitud del 2.º armónico. ¿Son iguales? ¿Por qué?

<details><summary>Solución</summary>

- a) ωₙ = 2πn/4 = nπ/2 → argumento ωₙτ/2 = **nπ/4** → **cₙ = 2·sen(nπ/4)/(nπ/4) = 8·sen(nπ/4)/(nπ)**; **c₀ = Vτ = 2**.
- b) Continua = c₀/T = **0,5**.
- c) ω_AB = 2π/τ = **2π rad/s**, f_AB = 1/τ = **1 Hz**.
- d) T/τ = 4 → se anulan **n = 4, 8, 12…** (múltiplos de 4).
- e) c₂ = 8·sen(π/2)/(2π) = **4/π ≈ 1,273**; amplitud = (2/T)|c₂| = **2/π ≈ 0,637**. No son iguales: la amplitud junta n y −n (×2) y lleva el 1/T.
</details>

### E2 · Serie de Fourier de una suma de senoides (tipo S1/S2)
f(t) = **1 + 4·cos(2t + π/3) + 2·sen(6t)**.
- a) Periodo T y frecuencia fundamental ω₁. ¿Qué armónicos (n) aparecen?
- b) Todos los cₙ no nulos (convención del curso, cₙ sin 1/T).
- c) Espectros de amplitud |cₙ| y de fase θₙ (di los valores).
- d) Potencia media por Parseval. Compruébala con las amplitudes.

<details><summary>Solución</summary>

- a) ω₁ = 2 rad/s → **T = π s**. Aparecen n = 0, ±1 (2 rad/s) y ±3 (6 rad/s).
- b) c₀ = 1·T = **π** · A·cos(ω₁t + θ) → c₁ = (AT/2)e^{jθ}: **c₁ = 2π·e^{jπ/3}, c₋₁ = 2π·e^{−jπ/3}** · 2·sen(6t) → **c₃ = −jπ, c₋₃ = +jπ**.
- c) |c₀| = π, |c±₁| = 2π, |c±₃| = π · θ₀ = 0, θ±₁ = ±π/3, θ₃ = −π/2, θ₋₃ = +π/2 (|cₙ| par, θ impar).
- d) P = Σ|cₙ/T|² = 1² + 2·2² + 2·1² = **11**. Comprobación: 1² + 4²/2 + 2²/2 = 1 + 8 + 2 = 11 ✅.
</details>

### E3 · Integral de Fourier (tipo I1)
f(t) es un pulso de **altura 3 entre t = 0 y t = 2** (no está centrado).
- a) F(ω) **por definición** (la integral) y compruébalo con la propiedad del desplazamiento.
- b) F(0) y qué significa. Ancho de banda (criterio 1.º).
- c) ¿|F(ω)| cambia por estar desplazado? ¿Y la fase?
- d) g(t) = f(t)·cos(10t): escribe G(ω) en función de F y di dónde está y qué altura tiene.

<details><summary>Solución</summary>

- a) F(ω) = ∫₀² 3e^{−jωt} dt = 3(1 − e^{−j2ω})/(jω) = 3e^{−jω}(e^{jω} − e^{−jω})/(jω) = **6·e^{−jω}·sen(ω)/ω**. Con propiedades: pulso centrado Vτ·sinc(ωτ/2) = 6·sen(ω)/ω, retrasado t₀ = 1 → ×e^{−jω} ✅.
- b) **F(0) = 6 = área** del pulso. ω_AB = 2π/τ = **π rad/s** (0,5 Hz).
- c) |F| **no cambia** (|e^{−jω}| = 1); la fase gana un término **lineal −ω** (retardo puro).
- d) **G(ω) = ½[F(ω − 10) + F(ω + 10)]**: dos copias centradas en ±10 rad/s con pico **3** (la mitad de 6).
</details>

### E4 · Sistemas: señal periódica por una RC (tipo Sist-I 3/4)
x(t) = **2 + 3·cos(t) + cos(3t)** entra en una RC con **H(ω) = 1/(1 + jω)** (ω₀ = 1 rad/s).
- a) |H| y θ en cada frecuencia de la entrada.
- b) y(t) completa.
- c) Retardo de cada armónico. ¿Hay distorsión? ¿De qué tipo(s)? Justifícalo.

<details><summary>Solución</summary>

- a) ω = 0: |H| = 1, θ = 0 · ω = 1: |H| = 1/√2 ≈ **0,707**, θ = −arctan 1 = **−π/4** · ω = 3: |H| = 1/√10 ≈ **0,316**, θ = −arctan 3 ≈ **−1,249 rad (−71,6°)**.
- b) **y(t) = 2 + 2,121·cos(t − π/4) + 0,316·cos(3t − 1,249)**.
- c) t₀ = −θ/ω: ω = 1 → **0,785 s**; ω = 3 → **0,416 s**. Hay **distorsión de atenuación** (|H| distinto en cada armónico) **y de fase** (retardos distintos: θ = −arctan, no lineal).
</details>

### E5 · Muestreo y aliasing (tipo Mues)
x(t) = **cos(2π·300t) + cos(2π·700t)**.
- a) Frecuencia de Nyquist.
- b) Se muestrea a **fs = 1000 Hz**. ¿Qué frecuencias aparecen entre 0 y 500 Hz? ¿Se puede reconstruir x(t)?
- c) Con **fs = 2000 Hz**: ¿dónde están las primeras réplicas? ¿Entre qué frecuencias pondrías el corte del paso bajo de reconstrucción?

<details><summary>Solución</summary>

- a) B = 700 Hz → **fN = 1400 Hz**.
- b) 300 Hz se queda; 700 Hz cae en 1000 − 700 = **300 Hz** (aliasing). Las dos se mezclan en 300 Hz → **no se puede reconstruir**.
- c) Réplicas en 2000 ± 300 = 1700 y 2300, 2000 ± 700 = 1300 y 2700 Hz… El paso bajo, con corte **entre 700 y 1300 Hz** (p. ej. 1000 Hz).
</details>

### E6 · PCM/TDM + códigos de línea (tipo PCM-I 1/2/3)
**5 señales de 3 kHz** cada una, de **−2 a +2 V**, cuantizadas con **Δ = 0,1 V** y muestreadas a **fs = 1,2·fN**.
- a) fN, fs y Ts.
- b) **Binario:** M, m, τ (µs), velocidad de modulación, C (kbps) y W de Nyquist.
- c) **Cuaternario:** m, τ, C y W. ¿Qué cambia y qué no?
- d) Código binario de una muestra de **+1,3 V**.
- e) S/N de cuantización (dB) con los niveles del binario.
- f) Dibuja **1011** en NRZ polar, AMI, Manchester y Manchester diferencial.

<details><summary>Solución</summary>

- a) **fN = 6 kHz**, **fs = 7,2 kHz**, **Ts ≈ 138,9 µs**.
- b) M = (2 − (−2))/0,1 + 1 = **41** → 64 niveles → **m = 6**. τ = Ts/(m·N) = 138,9/30 ≈ **4,63 µs**; Vm = 1/τ = **216 kbaudios**; **C = (m·N)·log₂n·fs = 30·1·7200 = 216 kbps**; W = C/(2·log₂n) = **108 kHz**.
- c) 4³ = 64 ≥ 41 → **m = 3**; τ = 138,9/15 ≈ **9,26 µs**; Vm = 108 kbaudios; **C = 15·2·7200 = 216 kbps (igual)**; **W = 216/(2·2) = 54 kHz (la mitad)**.
- d) idx = (1,3 − (−2))/0,1 = 33 → **100001**.
- e) (S/N) = 4,8 + 20·log₁₀ 64 ≈ **40,9 dB**.
- f) NRZ polar: + − + + · AMI: +V 0 −V +V · Manchester: −/+ · +/− · −/+ · −/+ (el 1 sube) · Manchester diferencial: transición siempre a mitad; con un 0, también al inicio.
</details>

### E7 · Modulación y FDM (tipo CA-1/2/3)
X(f): **altura 4, ±3 kHz** · Y(f): **altura 2, ±3 kHz**.
z(t) = **x(t)·cos(2π·10k·t) + y(t)·cos(2π·15k·t)**.
- a) Z(f): bandas (de dónde a dónde, en kHz) y alturas de cada copia. ¿Hay solape?
- b) Receptor para x(t): × cos(2π·10k·t) → paso bajo de altura 2 y corte 3 kHz. ¿Qué sale? ¿Se recupera x(t)?
- c) ¿Qué portadora mínima f₂ tendría que usar y(t) para que no haya solape? ¿Y qué haría falta en el receptor para que todo funcione (sincronismo)?

<details><summary>Solución</summary>

- a) **Z = ½X(f ∓ 10k) + ½Y(f ∓ 15k)**. X: **7-13 kHz, altura 2**. Y: **12-18 kHz, altura 1**. **Solape en 12-13 kHz** (y en las negativas).
- b) z·cos(10k) = ½x + ½x·cos(2π·20k·t) + ½y[cos(2π·5k·t) + cos(2π·25k·t)]. En la banda base: **½X (altura 2)** y, de Y, copias en **±(2-8) kHz con altura 0,5**. El paso bajo (±3 kHz, ×2) deja **X (altura 4) + la cola de Y en 2-3 kHz (altura 1)** → **x(t) sale contaminada**: el solape no se arregla en el receptor.
- c) f₂ − 3 ≥ 13 → **f₂ ≥ 16 kHz** (mejor algo más, p. ej. 17 kHz, para dejar banda de guarda). En el receptor, la portadora tiene que ir **sincronizada en frecuencia y en fase** (portadora piloto o PLL).
</details>

---

## 2-4. Repaso final
- **Test:** `/test-menu 20 --incluir 5,11,46,60,77,100,105`. P60 (dBm = respecto a 1 mW) la ha fallado **dos veces**.
- **Errores:** los del registro del martes (paréntesis, t frente a t₀, Manchester, PSK, conmutación de mensajes, alturas y bandas en FDM).
- **De memoria:** `y = zeros(1,length(t)); for n = 1:length(c), y = y + c(n)*exp(1i*w(n)*t); end; y = y/T;` y `spectrogram(y, hamming(L), L/2, [], fs, 'yaxis')`.
