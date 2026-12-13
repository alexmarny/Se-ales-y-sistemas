# Tema 5: Transmisión de datos por canales analógicos (modulación)

Fuentes:
- `01_Teoria/Tema5_Canales_analogicos/tema5_a.pdf` (21 diapositivas, versión 2026, parte «a»).
- `02_Ejercicios/Tema5_Canales_analogicos/1_Ejercicios_CanalesAnalogicos.pdf` (3 ejercicios: el 1 y el 2 con solución, **el 3 sin solución**; la de abajo es mía, marcada como [cálculo mío]).

> El nombre del PDF (`tema5_2026_a`) sugiere que hay una parte **b**, que todavía no está en el repositorio.

---

## 1. Teoría (tema5_a)

### 1.1 Introducción (diap. 2-3)
- **Canal analógico:** transporta señales continuas, por aire o por cable. Para mandar datos digitales hay que **modularlos**: pasarlos a una señal analógica, normalmente a frecuencias más altas.
- **MODEM** (modulador/demodulador): es el ETCD de los canales analógicos. Hace **transmisión en banda ancha**, y suele llevar **FDM**.
- **CODEC** (codificador/decodificador): es el ETCD de los canales digitales del Tema 4. Hace **transmisión en banda base** (por ejemplo, una LAN).
- **Cuándo hace falta modular:**
  1. Para transmitir datos digitales **por el aire**.
  2. Cuando el canal es **pasabanda** y la banda base hay que subirla (línea telefónica tradicional).
  3. Para hacer **FDM** en un medio guiado y aprovechar su ancho de banda (ADSL).
  4. Para transmitir directamente una señal **analógica** con FDM (radio y televisión, con AM).

### 1.2 Modulación de una senoide (diap. 4)
- Se varía la **amplitud, la frecuencia o la fase** (o una combinación) de una **portadora** senoidal de alta frecuencia, $A\cos(\omega_c t)$, según la información.
- **Moduladora:** la señal digital con la información.
- **Portadora:** la senoide de frecuencia y amplitud constantes.
- **Modulada:** la portadora modificada. Es analógica y lleva la información.

### 1.3 Métodos básicos (diap. 5-7)
| Método | Qué varía | Qué se mantiene | Regla |
|---|---|---|---|
| **ASK** (Amplitude Shift Keying) | Amplitud | Frecuencia y fase | 1 = amplitud alta, 0 = amplitud baja |
| **OOK** (On-Off Keying), caso particular de ASK | Amplitud | Frecuencia y fase | 1 = amplitud A, 0 = **sin portadora** |
| **FSK** (Frequency Shift Keying) | Frecuencia | Amplitud y fase | 1 = f₁, 0 = f₂ |
| **PSK** (Phase Shift Keying) | Fase | Frecuencia y amplitud | 1 = un desfase, 0 = otro |

**Variantes de PSK (diap. 7):**
- **PSK convencional:** la fase se mide respecto a la **portadora de referencia**. Ejemplo **BPSK (2PSK)**: 1 = 0°, 0 = 180°.
- **PSK diferencial (DPSK):** la fase se mide respecto a la del **símbolo anterior**. Ejemplo: 1 = +270°, 0 = +90° respecto al anterior.
- **Multifase:** varios desfases. Ejemplo de **DPSK cuaternaria** (bits de 2 en 2, desfase respecto al dibit anterior):

| Dibit | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| Desfase | 45° | 135° | 315° | 225° |

### 1.4 QAM (diap. 8-12)
- **Modulación de amplitud en cuadratura:** combina **ASK y PSK**. Se modulan en amplitud **dos portadoras desfasadas 90°** (coseno y seno) y se suman.
- **16-QAM:** 4 niveles de amplitud en cada portadora → 4·4 = 16 combinaciones → **4 bits por símbolo**. Se representa con un **diagrama de constelación**.
- Ejemplos de las diapositivas (el desfase de la suma depende de la relación entre las dos amplitudes):
  - Amplitudes iguales (1 y 1) → **45°** → bits **0011**.
  - Una el doble que la otra → **67,5°** → **0010**, o **22,5°** → **0000**.
  - Amplitudes iguales (2 y 2) → **45°**, pero con más amplitud → **0001**. El mismo ángulo con otro módulo es otro símbolo.

### 1.5 Modulación en amplitud, AM (diap. 13)
- Es lo mismo que ASK, pero con una moduladora **analógica** $m(t)$:
$$s(t) = m(t)\cos(\omega_c t)$$
- Se usa en radio y televisión comerciales.

### 1.6 Portadoras de alta frecuencia (diap. 14-15)
- **Antenas más pequeñas:** el tamaño de la antena es del orden de $\lambda = c/f$.
  - Audio de 1 kHz sin modular → λ = **300 km**, una antena imposible.
  - Con una portadora de 1 MHz → λ = 300 m, una antena viable.
- Permiten **FDM**: el ancho de banda del canal se reparte en bandas y cada comunicación va en la suya.
  - **FM:** de 88 a 108 MHz, **100 emisoras** de **180 kHz** cada una, con **20 kHz** de separación entre ellas (100·200 kHz = 20 MHz).
  - **TV:** VHF (30-300 MHz) y UHF (300-3000 MHz), con **8 MHz** por canal.
- TDM y FDM se pueden combinar: varios canales TDM, cada uno en su banda de frecuencia.

### 1.7 Espectro de OOK, ASK y AM (diap. 16-17)
- Si $f(t)$ vale 1 o 0, la señal modulada es:
$$f_{OOK}(t) = A f(t)\cos(\omega_c t) = A f(t)\,\frac{e^{j\omega_c t} + e^{-j\omega_c t}}{2}$$
- Aplicando el **desplazamiento en frecuencia** de la integral de Fourier:
$$\boxed{F_{OOK}(\omega) = \frac{A}{2}\big[F(\omega - \omega_c) + F(\omega + \omega_c)\big]}$$
- **Características del espectro:**
  - Aparecen **dos bandas laterales** simétricas alrededor de **±ωc**.
  - Cada banda es el espectro original con la **misma forma**, multiplicado por **A/2**.
  - **El ancho de banda se duplica:** si la original ocupa 2πB, la modulada ocupa **4πB** (criterio 2.º).
- Lo mismo vale para **ASK y AM**.

### 1.8 Demodulación (diap. 18-21)
**Síncrona o coherente:** se multiplica por una portadora local **de la misma frecuencia y en fase**, y luego se pasa por un **filtro paso bajo**:
$$f(t)\cos(\omega_c t)\cdot k\cos(\omega_c t) = \frac{k}{2}f(t)\big[1 + \cos(2\omega_c t)\big]$$
- El paso bajo quita la parte en **2ωc** y deja $\frac{k}{2}f(t)$. Se recupera la señal salvo una constante, que se corrige con un amplificador.
- **Problema:** mantener el **sincronismo de fase** es difícil, sobre todo a larga distancia (igual que en el Tema 4, pero con portadoras de alta frecuencia). Hay dos soluciones:
  - **Portadora piloto:** el emisor la manda superpuesta y el receptor la usa para sincronizarse.
  - **Lazo de bloqueo de fase (PLL):** anula la diferencia de fase entre la señal modulada y la portadora local.

**Detección de envolvente:**
- Un **dispositivo no lineal** seguido de un **paso bajo**. Es simple y barato, y evita el problema del sincronismo.
- **No sirve para FSK ni PSK**, porque en ellas la información no va en la amplitud.

---

## 2. Fórmulas
| Qué | Fórmula |
|---|---|
| AM, ASK, OOK | $s(t) = m(t)\cos(\omega_c t)$ |
| Espectro modulado | $S(\omega) = \tfrac{1}{2}\big[M(\omega - \omega_c) + M(\omega + \omega_c)\big]$ (por A/2 si la portadora tiene amplitud A) |
| Ancho de banda | $AB_{mod} = 2\cdot AB_{original}$ (2πB → 4πB) |
| Producto de cosenos | $\cos A\cos B = \tfrac{1}{2}[\cos(B - A) + \cos(B + A)]$ |
| Coseno al cuadrado | $\cos^2 A = \tfrac{1}{2}[1 + \cos 2A]$ |
| Demodulación síncrona | $\times\cos(\omega_c t)$ → $\tfrac{1}{2}f(t) + $ (parte en 2ωc) → paso bajo → ×2 |
| Longitud de onda | $\lambda = c/f$, con c = 3·10⁸ m/s |

**Receta para cualquier problema de modulación:**
1. Escribe la señal de cada etapa en el tiempo.
2. Pasa cada producto de cosenos a sumas, o los cosenos a exponenciales con Euler.
3. Cada $x(t)e^{\pm j\omega_0 t}$ da $X(\omega \mp \omega_0)$: el espectro **se copia** en ±ω₀ con el coeficiente que lleve delante (½ o ¼).
4. Dibuja todas las copias y mira si **se solapan**.
5. Aplica los filtros: lo que cae dentro de la banda pasa multiplicado por la altura del filtro, y lo demás desaparece.

---

## 3. Ejercicios (`1_Ejercicios_CanalesAnalogicos.pdf`)

### Ej. 1: demodulación con la portadora desincronizada 1 Hz (págs. 1-3, ✅ con solución)
**Enunciado:**
- x(t) tiene un espectro de altura 6 que ocupa de −2π·100 a 2π·100.
- Se modula con cos(2π·1320t) para obtener r(t).
- En el receptor, r(t) se multiplica por **cos(2π·1321t)**, que da y(t), y se pasa por un paso bajo H de altura 2 y corte 2π·200.
- Se pide:
  - a) R(ω) y su dibujo.
  - b) Y(ω) y su dibujo.
  - c) ¿Se recupera x(t)?
  - d) ¿Cómo se haría bien?

**Solución:**
- a) $R(\omega) = \tfrac12 X(\omega - 2\pi1320) + \tfrac12 X(\omega + 2\pi1320)$. Son dos copias de **altura 3** que van de 1220 a 1420 Hz (y sus simétricas).
- b) $y = \tfrac12 x(t)[\cos(2\pi\cdot 1\,t) + \cos(2\pi\cdot 2641\,t)]$, así que $Y = \tfrac14[X(\omega \mp 2\pi) + X(\omega \mp 2\pi\cdot2641)]$. Son copias de **altura 1,5** en ±1 Hz y ±2641 Hz.
- c) **No se recupera.** Las copias en +1 y −1 Hz **se solapan** en la banda base y el filtro no las puede separar. La causa es que la portadora del receptor va **desincronizada 1 Hz**.
- d) Multiplicando por **cos(2π·1320t)**, la misma portadora, con un paso bajo de corte por encima de 100 Hz y un amplificador ×2.

### Ej. 2: FDM con dos señales (págs. 4-7, ✅ con solución)
**Enunciado:**
- X(f) tiene altura 2 y ocupa ±500 Hz. Y(f) tiene altura 4 y ocupa ±500 Hz.
- $z = x\cos(2\pi1000t) + y\cos(2\pi2000t)$.
- Se pide:
  - a) Los espectros de cada etapa.
  - b) El receptor que extrae x(t).
  - c) Las dificultades del receptor.

**Solución:**
- a) $Z = \tfrac12X(\omega\mp2\pi1000) + \tfrac12Y(\omega\mp2\pi2000)$. Las copias de X tienen **altura 1** y van de 500 a 1500 Hz. Las de Y tienen **altura 2** y van de 1500 a 2500 Hz. **No se solapan.**
- b) El receptor es: × cos(2π1000t) → paso bajo de 500 Hz → amplificador ×2.
  - $Z_1 = \tfrac12X + \tfrac14X(\mp2000) + \tfrac14Y(\mp3000) + \tfrac14Y(\mp1000)$.
  - Después del paso bajo queda ½X (altura 1). Con el ×2 se recupera **X** (altura 2).
- c) Hay dos riesgos:
  - **Sincronismo de frecuencia**, como en el Ej. 1.
  - **Sincronismo de fase**, sobre todo a larga distancia. Se resuelve con un **PLL** (lazo de bloqueo de fase).

### Ej. 3: FDM con solape (pág. 8, ⚠️ sin solución en el PDF; resuelto por mí) [cálculo mío]
**Enunciado:**
- X₁(f) tiene una forma casi rectangular, de altura 4, que ocupa ±65 MHz.
- X₂(f) es un triángulo de altura 4 que ocupa ±75 MHz.
- Para la FDM, X₁ se modula con cos a 500 MHz y X₂ con cos a 600 MHz.
- Receptor:
  1. Pasa banda de altura 2 entre 525 y 675 MHz.
  2. Multiplica por cos(2π·600t).
  3. Paso bajo de altura 2 y corte en 75 MHz.
- Se pide:
  - a) Los espectros de cada fase de la multiplexión.
  - b) ¿Se recibe bien alguna señal? ¿Qué habría que cambiar para recibir bien la segunda?

**Solución:**
- **a)** $Z(f) = \tfrac12X_1(f\mp500) + \tfrac12X_2(f\mp600)$, con f en MHz.
  - Copia de X₁: **altura 2**, de **435 a 565 MHz**.
  - Copia de X₂: triángulo de **altura 2** con el pico en 600 MHz, de **525 a 675 MHz**.
  - **Se solapan entre 525 y 565 MHz**: el FDM está **mal diseñado**, porque las portadoras están demasiado juntas.
- **b) Etapa por etapa:**
  1. **Pasa banda (525-675, ×2):** pasa la copia de X₂ entera, ahora con pico 4, pero **también la cola de X₁** entre 525 y 565 MHz, con altura ≈ 4.
  2. **× cos(600 MHz):** cada banda se copia en f ∓ 600, con factor ½. X₂ vuelve a la banda base (−75 a 75), y su parte en 1200 MHz se descarta. La cola de X₁ cae en **35-75 MHz**, porque 600 − 565 = 35 y 600 − 525 = 75.
  3. **Paso bajo (< 75 MHz, ×2):** a la salida sale X₂ **más la cola de X₁ en 35-75 MHz**.
- **Conclusión:**
  - **X₂ no se recibe bien:** la contamina X₁.
  - **X₁ tampoco:** el pasa banda la corta casi entera y la portadora del receptor no es la suya.
- **Cambios para recibir bien X₂:**
  - Separar las portadoras para que no haya solape: hace falta $f_2 - 75 \ge 500 + 65$, es decir, **f₂ ≥ 640 MHz**. Por ejemplo, 650 MHz para dejar banda de guarda. O, al revés, bajar f₁ a **≤ 460 MHz**.
  - Centrar el pasa banda en la nueva f₂ (f₂ ± 75 MHz) y que el receptor multiplique por **cos(2πf₂t)**, sincronizado.
  - Con las dos ganancias de 2 (pasa banda y paso bajo), la salida sale **2·x₂(t)**. Para recuperar x₂ exacta, una de las dos tendría que ser 1.

---

## 4. Probable en examen (deducido del material)
1. **Problema de espectros** como los ejercicios 1-3: modular, multiplexar en FDM y demodular, dibujando cada etapa con las copias y sus alturas. Cuidado con los **solapes**, tanto por FDM mal diseñado como por una portadora desincronizada.
2. **Test:**
   - ASK/OOK/FSK/PSK: qué varía en cada una.
   - DPSK frente a PSK convencional.
   - QAM: dos portadoras a 90°; 16-QAM lleva 4 bits por símbolo.
   - MODEM frente a CODEC, y banda ancha frente a banda base.
   - Para qué sirve una portadora de alta frecuencia: antena ∝ λ, y FDM.
   - El ancho de banda **se duplica** al modular.
   - Síncrona frente a envolvente. La de envolvente **no sirve para FSK ni PSK**.
   - Portadora piloto y PLL.
3. **MATLAB** (probablemente fuera del examen, pero sirve para ver la idea): modular con `.*cos(wc*t)` y comparar los espectros con `espectro`.
