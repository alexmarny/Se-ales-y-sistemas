# Notas: Prácticas de MATLAB (Sesiones 1-5) y Seminario de audio

Fuentes: `03_Practicas_MATLAB/Sesion1..5*.pdf` y `01_Teoria/Seminario_Audio/Seminario_Audio_SyS-2025.pdf`.

Criterio de color (comprobado con el color de cada carácter del PDF):
- **Negro**: para entregar al final de la sesión.
- **Azul**: adicional, trabajo personal, no se entrega.
- La Sesión 1 no usa colores (todo el texto es negro), así que se trata como "para entregar".
- Cuando un párrafo mezcla negro y azul se indica el tramo exacto.

Las funciones `.m` y `.wav` citadas (`rectangular.m`, `espectro`, `inv_espectro`, `redRC`, `H1..H5.m`, `FiltroA/B.m`, `leeraudio.m`, etc.) se proporcionan con la práctica y **no están en los PDF**; sus internos no se describen aquí.

---

## A) PRÁCTICAS

### Sesión 1: Introducción a MATLAB

**Objetivo:** familiarizarse con el entorno: variables, escalares, vectores y matrices, operadores elemento a elemento, gráficas, bucles y funciones propias.
**Color:** sin marcas (todo para entregar).

| Ej. | Apartado | Enunciado resumido | Teoría que refuerza | Funciones MATLAB | Dificultad (estimada) |
|---|---|---|---|---|---|
| 1 | — | Definir variables con 20 expresiones numéricas: `(2·5)+7`, `(2/3)(1.6+0.3²)`, `8-((3²+4³)-√2)`, `2(2¹-5⁻²)`, `5·10⁹`, `2·10⁻⁶`, `e³`, `e^{2πi}`, `sin(π/2)`, `cos²(π/3)`, `|-67|`, `5/(2·7)`, `Imag(4+5i)`, `Re(-2+7i)`, `|1+3i|`, `1+3i`, `log10(10⁻⁵)`, `log2(10)`, `log2(64)`, `√(3²+4²)`. | Números complejos (parte real, imaginaria, módulo); exponenciales y logaritmos. | Operadores aritméticos, `sin`, `cos`, `exp`, `imag`, `real`, `abs`, `log10`, `log2`, `sqrt`. | Baja |
| 2 | — | Definir matrices `A` (3×2), `B` (2×3 con enteros) y `C` (2×2). Definir `t = 0:0.1:0.9`, `y = 0:0.01:10`, `z = 0:0.5:8` con notación `:`. | Vectores y matrices; rangos equiespaciados (base de la discretización temporal). | `[ ; ]`, operador `:` | Baja |
| 3 | — | Obtener nº de filas y columnas de `A = [-2 1.2 5 3 9 0; 0 -2.5 8 0 -1 0]` y de un vector fila `y`, guardándolos en variables. | Dimensiones de señales muestreadas (longitud de vectores). | `size` | Baja |
| 4 | — | Producto elemento a elemento de `v=(1 2 3 4)` y `z=(5 6 7 8)`. | Operaciones punto a punto (base de la multiplicación de señales). | `.*` | Baja |
| 5 | — | División elemento a elemento de `v` entre `z`, y elevar `v` al cuadrado elemento a elemento. | Operaciones punto a punto. | `./`, `.^` | Baja |
| 6 | — | Representar: `f1(t)=sin(3t)·cos(t)`, `f2(t)=sin²(t)`, `f3(t)=5t-2`, `f4(t)=sin(t)/t` (para -10<t<10). Dominio t=0..10 (o -10..10 en f4). Ventanas distintas con `figure`. | Representación de señales en el tiempo; las funciones son de tiempo continuo muestreadas. | `plot`, `figure` | Baja |
| 7 | — | Crear con bucle `for` el vector 1..10. | Bucles. | `for` | Baja |
| 8 | — | Escribir una función que devuelva el producto de todos los elementos de un vector recibido como argumento. | Funciones propias (`function`). | `function` | Baja-media |

### Sesión 2: Señales en el dominio del tiempo y la frecuencia

**Objetivo:** construir y visualizar series de Fourier trigonométricas de señales periódicas (tren de pulsos y triangular), estudiar el efecto del número de armónicos, de V, τ, T y del desplazamiento temporal, y observar los espectros de línea.
**Colores:** Ej.1 negro. Ej.2 a-d negro; **e) y f) azul**. Ej.3 negro. Ej.4 negro.

**Fórmula del tren de pulsos (imagen de la página 1, Ej. 2):**
$$f(t)=\frac{V\tau}{T}+\frac{2}{T}\sum_{n=1}^{\infty}V\tau\,\frac{\sin\!\left(\frac{\omega_n\tau}{2}\right)}{\frac{\omega_n\tau}{2}}\cos(\omega_n t),\qquad \omega_n=\frac{2\pi n}{T}$$

| Ej. | Apartado | Enunciado resumido | Color | Teoría que refuerza | Funciones MATLAB | Dificultad (estimada) |
|---|---|---|---|---|---|---|
| 1 | — | Señal `f(t)=1+A1·sin(ω1 t)+A2·cos(2ω1 t+θ)` con A1=1, A2=1/2, ω1=2π rad/s, θ=π/3, entre 0 y 5 s. Obtener el periodo aproximado a partir de la gráfica, contar armónicos y ver qué pasa al quitar la continua. | Negro | Periodo y frecuencia fundamental; componente continua; armónicos; forma de onda. | `plot` | Baja-media |
| 2 | a | Serie de Fourier del tren de pulsos con V=4, τ=1, T=2, t∈[-5,5], 400 armónicos. | Negro | Serie trigonométrica de Fourier de un tren de pulsos. | `rectangular.m` | Media |
| 2 | b | Representar con 5, 15, 50, 100, 400 y 1000 armónicos. Explicar qué se observa al aumentar el nº de armónicos. | Negro | Convergencia de la serie: más armónicos, mejor aproximación de la señal. | `rectangular.m` | Media |
| 2 | c | Con 400 armónicos, variar V, τ y T y comprobar en cada gráfica que el cambio es correcto (p. ej. τ=0.5 debe verse en la gráfica). Sin entregar gráficas. | Negro | Relación de V, τ y T con la forma de la señal (amplitud, ancho, periodo). | `rectangular.m` | Media |
| 2 | d | Con V=4, τ=1, T=2, valor de los 5 primeros coeficientes `coef` (el primero es c0). ¿Algún armónico se anula y por qué? ¿Cuánto vale c0 y qué representa? | Negro | Coeficientes de la serie; componente de continua = valor medio. | `rectangular.m` (vector `coef`, primer elemento = c0) | Media |
| 2 | e | Con `rectangular_b.m` (desplazamiento temporal t0), los coeficientes de los 5 primeros armónicos y diferencia con el caso sin desplazar. | **Azul** | Forma compleja de la serie (frecuencias positivas y negativas); efecto del desplazamiento temporal sobre los coeficientes. | `rectangular_b.m` | Media-alta |
| 2 | f | Ubicar en el código de `rectangular_b.m` dónde aparece el desplazamiento t0 y por qué se expresa así. | **Azul** | Propiedad de desplazamiento temporal de la serie de Fourier (fase lineal). | `rectangular_b.m` | Media-alta |
| 3 | a-c (incluido en el bloque negro) | Espectros de amplitud del tren de pulsos (`stem(w,coef)`, `hold on`) para T=2, 5 y 20 con 50 armónicos, con t∈[-50,50], V=4, τ=1; ancho de banda por el 1er criterio y c0 leídos de la gráfica; comparación analítica del ancho de banda y de c0; variación de τ y relación inversa ancho de pulso-ancho de banda. | Negro | Espectro de línea; separación entre armónicos = 2π/T; ancho de banda por primer cero; c0; relación inversa entre τ y ancho de banda. | `stem`, `hold on`, `rectangular.m` | Media |
| 4 | — | Modificar `rectangular.m` para un tren de pulsos **triangulares** con `c_n = V·τ·(sin(ω_n·τ/2)/(ω_n·τ/2))²` (base del triángulo 2τ). Representar con V=5, τ=2, T=5, t∈[-10,10], con 5, 10 y 50 armónicos. | Negro | Coeficientes de la señal triangular (cuadrado de la sinc); aproximación con pocos armónicos. | `rectangular.m` modificado | Media-alta |

*Nota de referencia (cálculo propio a partir de las fórmulas del enunciado, no aparece en el PDF):* con T=2 y τ=1, `ω_n·τ/2 = πn/2`, así que el seno se anula para n par; por tanto los armónicos 2 y 4 se anulan, y c0 = Vτ/T = 2.

### Sesión 3: Espectros de señales periódicas y no periódicas. Integral de Fourier

**Objetivo:** comparar espectros discretos (serie) con espectros continuos (integral de Fourier), usar la función general `espectro` y la inversa `inv_espectro`, y estudiar el efecto de desplazar la señal y de la forma del pulso.
**Colores:** **Ej.1 completo azul** (a-d). Ej.2 negro. Ej.3 negro.

| Ej. | Apartado | Enunciado resumido | Color | Teoría que refuerza | Funciones MATLAB | Dificultad (estimada) |
|---|---|---|---|---|---|---|
| 1 | a | Tren de pulsos rectangulares: T=8, V=5, τ=1, centrado en t=0, de -40 a 40 s, 50 armónicos, con `rectangular_c.m`. | **Azul** | Serie de Fourier de un tren de pulsos. | `rectangular_c.m` | Baja-media |
| 1 | b | Calcular los coeficientes con `espectro`, comprobar que coinciden con `coef` de `rectangular_c.m`, y superponer `plot(w,F1)` con `stem(w,coef)`. Explicar el uso de `espectro` para serie (señal periódica) e integral (no periódica, con T ajustable). | **Azul** | Coeficientes de la serie y su espectro; integral de Fourier mediante muestreo. | `espectro`, `plot`, `stem` | Media |
| 1 | c | Superponer la integral de Fourier de un pulso rectangular único, `F2(ω) = 5·sen(ω/2)/(ω/2)`. Preguntas: por qué el espectro no periódico es continuo y el periódico discreto; ancho de banda de ambas señales (espectros y analítico); c0 de cada señal; cómo cambia F2 si el pulso dura 0.3 s (solo escribir la expresión). | **Azul** | Espectro continuo frente a discreto; ancho de banda por primer cero; integral de Fourier de un pulso (sinc). | `espectro` | Media-alta |
| 1 | d | Tren del apartado a) retrasado t0=2 (con `rectangular_c.m`). Calcular los coeficientes con `espectro` y representar el espectro en amplitud. Explicar por qué no es posible representar el espectro "en frecuencia" (en el PDF no se detalla más). | **Azul** | Propiedad de desplazamiento temporal: cambia la fase de los coeficientes, no el módulo. | `rectangular_c.m`, `espectro`, `plot(abs(...))` | Media-alta |
| 2 | — | Obtener las señales temporales de F1(ω) y F2(ω) con `inv_espectro` (usando como vector de frecuencias el del apartado 1.b). Para F2 usar T=80 para visualizar mejor. Comprobar que la inversa de F1 es el tren original y la de F2 un pulso único, y que amplitudes y duraciones coinciden con los parámetros. | Negro | Transformada inversa; dualidad tiempo-frecuencia. | `inv_espectro`, `plot` | Media |
| 3 | — | Espectro en amplitud de un pulso triangular no periódico (T=80) y de un tren periódico de pulsos triangulares (T=10), con V=5, τ=1, t∈[-40,40], 400 armónicos. Comparar, indicar simetrías y si son continuos o discretos. Desplazar ambas señales respecto a t=0 y repetir; decir si ahora se puede representar el espectro en frecuencia y por qué. Variar τ (3 variaciones) y comentar el ancho de banda. | Negro | Espectro de un pulso triangular (sinc²); simetrías del módulo; efecto del desplazamiento; relación τ-ancho de banda. | `rectangular_c.m` modificado, `espectro`, `plot(w,abs(F))` | Media-alta |

*Nota de referencia (deducido de la fórmula de la sesión 2 con V=5, τ=1, T=8, no está en el PDF):* c0 = Vτ/T = 5/8 = 0.625. El primer cero de la sinc está en ω = 2π/τ, de ahí la relación inversa entre τ y el ancho de banda.

### Sesión 4: Señales a través de sistemas lineales estacionarios y distorsiones

**Objetivo:** estudiar cómo un sistema LTI modifica una señal (amplitud y fase de H(ω)), identificar distorsiones, aplicar el teorema de respuesta lineal con superposición, y filtrar audio real.
**Colores:** Ej.1: a, b, d, e negro; c negro salvo **las viñetas ω0 = 4π y ω0 = 100π, en azul** (la de ω0 = 4π/6 es negra). Ej.2: **a, b azul; c negro; d, e, f, g azul**. Ej.3: a, b negro; **c, d azul**.

**Sistema RC (Ej. 1.c):** $H(\omega)=\dfrac{1}{1+j\,\omega/\omega_0}$, implementado en `redRC.m` como `sistema1 = redRC(w, 4*pi)`.

| Ej. | Apartado | Enunciado resumido | Color | Teoría que refuerza | Funciones MATLAB | Dificultad (estimada) |
|---|---|---|---|---|---|---|
| 1 | a | Tren de pulsos: T=5, V=2.5, τ=1, centrado en t=0; de -30 a 30 s; 50 armónicos (`rectangular_c.m`). | Negro | Serie de Fourier de un tren de pulsos. | `rectangular_c.m` | Baja |
| 1 | b | Coeficientes F1 y frecuencias w con `espectro`. | Negro | Espectro de línea. | `espectro` | Baja |
| 1 | c | Evaluar H(ω) en las frecuencias w para ω0 = 4π/6, 4π y 100π; representar módulo y fase; analizar cuándo hay distorsión de la señal de a). | Negro (el bloque) / **azul las viñetas ω0=4π y 100π** | Respuesta en frecuencia de un filtro paso bajo RC; ancho de banda del sistema frente al de la señal; distorsión. | `redRC`, `plot(w,abs(...))`, `plot(w,angle(...))` | Media |
| 1 | d | G(ω)=F(ω)·H(ω) con `G1=F1.*sistema1`; representar espectros antes (F1) y después (G1) del sistema elegido en la entrega. Efecto del sistema en frecuencia. | Negro | Relación entrada-salida en frecuencia; filtrado. | `.*`, `plot` | Media |
| 1 | e | Señal temporal tras el sistema con `inv_espectro`, representarla y justificar si es la esperada. | Negro | Transformada inversa; interpretación de filtrado en el tiempo. | `inv_espectro` | Media |
| 2 | a | Señal de 3 armónicos en [0, 4] s: ω = 2π, 6π, 8π; amplitudes A = 1, -1/2, 1/4; fase 0. Representarla en el tiempo. | **Azul** | Suma de componentes sinusoidales; espectro de línea. | `plot` | Media |
| 2 | b | Espectro en amplitud y fase de H1.m en [0, 10π]. Analizar si distorsiona la señal. Aplicar teorema de respuesta lineal y superposición. Representar la señal antes y después del sistema. | **Azul** | Teorema de respuesta lineal; superposición (cada armónico se multiplica por H(ω_k)); distorsión de amplitud y de fase. | `H1.m`, `plot` | Media-alta |
| 2 | c | Repetir b) para `H2.m`. | Negro | Igual que b). | `H2.m` | Media-alta |
| 2 | d | Repetir b) para `H3.m`. | **Azul** | Igual que b). | `H3.m` | Media-alta |
| 2 | e | Repetir b) para `H4.m`. | **Azul** | Igual que b). | `H4.m` | Media-alta |
| 2 | f | Repetir b) para `H5.m`. | **Azul** | Igual que b). | `H5.m` | Media-alta |
| 2 | g | ¿Se podría haber hecho la simulación con `espectro` e `inv_espectro` como en el ejercicio 1? Justificar y, si es posible, hacerlo en MATLAB. | **Azul** | Relación entre serie y transformada según el carácter periódico o no de la señal. | `espectro`, `inv_espectro` | Media |
| 3 | a | Cargar `audio1.wav` con `[t,f,tfin]=leeraudio('audio1.wav')`, calcular su espectro con `espectro` (periodo = tfin) y representar el módulo. | Negro | Espectro de una señal de audio no periódica (integral de Fourier). | `leeraudio`, `espectro`, `sound(f,44100)` | Baja-media |
| 3 | b | Espectro en amplitud de `FiltroA.m` en las frecuencias de a). ¿Qué tipo de filtro es y cuál es su frecuencia de corte? (criterio: primer corte por cero). | Negro | Filtros paso bajo/alto; frecuencia de corte como ancho de banda del sistema. | `FiltroA.m`, `espectro` | Media |
| 3 | c | Integral de Fourier de la señal tras pasar por FiltroA (como en 1.d); espectro resultante frente al inicial; pasar al tiempo con `inv_espectro` y escuchar. | Negro | Filtrado en frecuencia; efecto audible. | `inv_espectro`, `sound` | Media |
| 3 | d | Repetir b) y c) con `FiltroB.m`. | **Azul** | Comparación de dos filtros. | `FiltroB.m` | Media |

### Sesión 5: Simulación de sistemas PCM

**Objetivo:** construir un sistema PCM (muestreo, cuantización, codificación, transmisión sin error, decodificación y filtrado paso bajo) primero con una señal sintética (tres armónicos de La4) y después con audio real (violín), y estudiar espectrogramas.
**Colores:** Ej.1 completo azul. Ej.2: intro y b negro; **a) mezcla**: "a)" y las frases "Probar con diferente número de niveles de cuantización" y "Considerar como límites de cuantización…" en azul, el resto negro; **c) azul**. Ej.3 completo azul (intro, a, b). Ej.4: a-f negro; **g y h azul**.

| Ej. | Apartado | Enunciado resumido | Color | Teoría que refuerza | Funciones MATLAB | Dificultad (estimada) |
|---|---|---|---|---|---|---|
| 1 | a | Señal sintética de tres armónicos de La4 (fundamental convencional 442 Hz). Identificar el periodo y los niveles máximo y mínimo de voltaje en `plot(t,y)`. | **Azul** | Periodo de una señal periódica compuesta; armónicos (múltiplos de la fundamental). | `plot` | Baja |
| 1 | b | Espectro con `espectro()`: ancho de banda, frecuencias y amplitudes de los tres armónicos principales; comprobar que la principal es un La. | **Azul** | Espectro de línea; ancho de banda; identificación de frecuencia fundamental. | `espectro` | Media |
| 2 | intro | Diseño de PCM. Muestreo implícito al dar valores a `t`; probar frecuencias de muestreo por encima y por debajo de Nyquist. | Negro | Teorema de muestreo (Nyquist); aliasing al muestrear por debajo. | — | Media |
| 2 | a | Cuantizar con `cuantizar(y,vmin,vmax,n)` (2ⁿ niveles, p. ej. n=2 da 4 niveles). Observar el ruido de cuantización con pocos niveles. Usar como límites el máximo y mínimo de la señal y comentar qué pasa si no son adecuados. | Mezcla: "a)" + frases finales en **azul**, resto negro | Cuantización uniforme; ruido de cuantización; influencia del rango. | `cuantizar` | Media |
| 2 | b | Codificar/decodificar: `codificar(index,n,b)` y `decodificar(c,n,b,vmin,vmax)` con codificación binaria, ternaria y cuaternaria (base b). El canal no altera la señal. | Negro | Codificación PCM en base b; número de bits por símbolo. | `codificar`, `decodificar` | Media |
| 2 | c | Filtro paso bajo `lowpass(q,f,fs,…)`; probar frecuencias de corte por encima y por debajo del ancho de banda y describir tiempo y frecuencia. | **Azul** | Filtro paso bajo ideal; ancho de banda; relación de la frecuencia de corte con la distorsión. | `lowpass` | Media |
| 3 | intro | Audio real `violinA.wav` (La4 de violín). Canal 1 del estéreo; `audioread` devuelve la señal y la frecuencia de muestreo; `sound(y,fs)` para escuchar. | **Azul** | Audio como señal muestreada; estéreo/mono. | `audioread`, `sound` | Baja |
| 3 | a | Representar en tiempo (niveles máx/mín) y en frecuencia con `espectro_s(y,fs)`; ancho de banda, frecuencias y amplitudes de los 3 armónicos principales; comprobar que la fundamental es un La. | **Azul** | Espectro de un sonido real; comparación con la señal sintética. | `espectro_s` | Media |
| 3 | b | Repetir el sistema PCM con al menos 3 niveles y escuchar el ruido de cuantización; probar varias frecuencias de corte del paso bajo y escuchar la distorsión. | **Azul** | Ruido de cuantización audible; efecto del filtrado en el audio. | `cuantizar`, `codificar`, `decodificar`, `lowpass`, `sound` | Media |
| 4 | intro | Chirp sinusoidal de 220 Hz a 880 Hz en 2 s. Usar `spectrogram`. | Negro | Señal no estacionaria; espectrograma. | `spectrogram` | Media |
| 4 | d | Completar el código del chirp, escucharlo con `sound`, dibujar la señal temporal y el espectro en amplitud. | Negro | Generación de señales; espectro de una señal de frecuencia variable. | `sound`, `plot`, `espectro` | Baja-media |
| 4 | e | Espectrograma del chirp con los valores por defecto (ventana Hamming de tamaño N/8, solapamiento 50 %). | Negro | Valores por defecto de la STFT. | `spectrogram` | Media |
| 4 | f | Comparar ventana Hamming (`hamming(L)`) y rectangular (`rectwin(L)`) con L=600. Diferencias y por qué. | Negro | Fuga espectral (leakage) y ventaneo; compromiso entre lóbulo principal y lóbulos secundarios. | `hamming`, `rectwin`, `spectrogram` | Media |
| 4 | g | Hamming con tamaño de ventana muy grande y muy pequeño. Diferencias y cuál es más adecuado. | **Azul** | Límite de Gabor: ventana corta = buena resolución temporal y mala frecuencial; ventana larga al revés. | `hamming`, `spectrogram` | Media |
| 4 | h | Con L≈2000 y solapamiento pequeño y grande (fracción de L, menor que L). ¿Es importante el solapamiento? | **Azul** | Solapamiento en la STFT (recomendable al menos 50 %, según el seminario). | `spectrogram` | Media |

*Nota:* en el PDF la función aparece escrita como `spectogram(señal,ventana,samples_overlapping)`. El nombre correcto en MATLAB es `spectrogram`.

---

## B) SEMINARIO DE AUDIO (58 diapositivas)

Texto extraído de las 58 páginas. Se han renderizado 15 diapositivas cuyo contenido clave es una gráfica o fórmula (13, 16, 21, 22, 25, 26, 30, 31, 32, 42, 44, 46, 53, 54, 57). Las numeraciones de diapositiva siguen la del pie de cada una.

### Índice

| Diapositivas | Bloque |
|---|---|
| 1-2 | Título e introducción: el análisis de señales sonoras (música) aplica técnicas de la asignatura. |
| 3-5 | Conceptos musicales: timbre (forma de onda), duración, altura (frecuencia), volumen (amplitud); partituras. Estimaciones: detección de ataque (onset), intensidad (media cuadrática), timbre (zero crossing rate). |
| 6-8 | Transformada de Fourier como herramienta principal; preguntas sobre detectar la misma nota o el mismo instrumento a partir de espectros. |
| 9-12 | Caracterización de sistemas: impulso (espectro plano); ejemplo de la respuesta acústica de una sala (disparo, grabación, espectro de la sala, uso de ese espectro para "pasar" otra señal). |
| 13-14 | Ejemplo chirp (A3 = 220 Hz a A5 = 880 Hz) en tiempo y frecuencia; preguntas. |
| 15-18 | Espectrograma: STFT porque las señales musicales son no estacionarias; ejemplo del chirp (16); aplicaciones (instrumentos, voz, ritmo, timbre, tonalidad, voz). |
| 19-22 | Fuga espectral (leakage): la DFT trata la señal como periódica; discontinuidades en los extremos; aparecen frecuencias "falsas". |
| 23-25 | Ventaneo: dividir la señal en fragmentos supuestamente periódicos; la ventana como "sistema" que atenúa los extremos (25: ilustración). |
| 26-28 | STFT: fórmula (26); decisiones de tamaño de ventana y solapamiento; límite de Gabor (28). |
| 29-32 | Experimentos propuestos: Hamming frente a rectangular (30), tamaño pequeño frente a grande (31), solapamiento grande frente a pequeño (32). |
| 33 | Propiedades del sonido: convertir los datos en parámetros que capturen lo relevante. |
| 34-46 | Problema 1, detección de frecuencias y notas: segmentación (framing), eventos y tempo, estimación de frecuencias fundamentales, problemas (armónicos, reverberación, desafinación), fase (phase vocoder), log-mel y cepstrum, autotune (PSOLA, 46). |
| 47-57 | Problema 2, recuperación de audio: metadatos frente a contenido; huella digital (constelación de picos locales, 53-54); hashes y tabla de coincidencias (56-57). |
| 58 | Preguntas. |

### Conceptos clave y fórmulas

**Fórmula de la STFT (diapositiva 26), transcrita tal cual aparece en el slide:**
$$\mathrm{STFT}\{x\}(n)=\sum_{n=0}^{R-1}x(n-m)\,w(n)\,e^{-i\omega n}$$
- $w(n)$: función de ventana de tamaño $R$.
- $x(n)$: señal; $m$: valor del solapamiento (*overlapping*).
- El slide reutiliza la letra $n$ como índice de suma y como instante; se transcribe así porque es lo que aparece.
- Según el slide, la STFT es el cálculo de varias DFT en cascada, y el espectrograma es la STFT sobre toda la señal.

**Conceptos clave:**
- **Señal no estacionaria**: las estadísticas cambian con el tiempo; por eso no sirve una única transformada de Fourier (diapositiva 15).
- **Fuga espectral (leakage)**: la DFT asume periodicidad. Entre el principio y el fin de un segmento hay discontinuidades, y el espectro muestra frecuencias que no existen (diapositivas 19-22).
- **Ventaneo**: fragmentar la señal y multiplicarla por una ventana. Las muestras cerca de 0 de la ventana se atenúan y las altas se mantienen (23-24). Ventana clásica (rectangular): tiene fuga. Ventana Hamming: solución parcial.
- **Compromiso de Gabor**: ventana corta, mayor resolución temporal y menor frecuencial; ventana larga, al revés. Hay que buscar el equilibrio (28).
- **Solapamiento**: recomendable que sea al menos del 50 % para no perder datos (28).
- **Constelación y huella digital**: picos locales de la STFT (puntos "estrella" con timestamp y frequency stamp) forman una huella robusta al ruido y a la compresión (52-54).
- **Hashes**: cada audio tiene un hash, y cada hash contiene la lista de instantes en los que aparece el evento; la comparación se hace entre hashes (56-57). La diapositiva 57 muestra los mapas de hashes y una tabla de funciones indicadoras con la función de coincidencia (*matching function*) para cada desplazamiento temporal.
- **Detección de frecuencia fundamental**: autocorrelación (en tiempo o en el espectro), análisis del espectro, cepstrum (39-44). Problemas: fundamentales "disfrazadas" (armónicos) y frecuencias desafinadas.
- **Phase vocoder**: estudia la fase para seguir las fluctuaciones de las frecuencias a partir de la distancia angular entre coeficientes (diapositiva 41).
- **Espectro log-mel**: representación logarítmica que ayuda a ver la fundamental (42).
- **Autotune**: en el dominio de la frecuencia (ecualizadores) o en el tiempo con autocorrelación y PSOLA (45-46).

### Conexión con la teoría de la asignatura

| Concepto del seminario | Dónde aparece en la teoría/prácticas |
|---|---|
| Transformada de Fourier y espectro en amplitud | Serie y transformada de Fourier (Sesiones 2-3), espectros con `espectro` |
| Caracterización de un sistema con impulsos y respuesta en frecuencia | Sistemas LTI y `H(ω)` (Sesión 4), filtros `redRC`, `FiltroA/B` |
| Discretización y muestreo de la señal | Sesión 5 (PCM, Nyquist, frecuencia de muestreo) |
| Ventaneo y fuga espectral (DFT) | Relacionado con la periodicidad de la serie (Sesión 3: señal periódica frente a no periódica) y con la sesión 5 (ventanas Hamming/rectangular) |
| Compromiso tiempo-frecuencia (Gabor) | Relación inversa entre ancho de pulso y ancho de banda (Sesiones 2-3) |
| Filtro paso bajo y frecuencia de corte | Sesiones 4 y 5 (`lowpass`, `FiltroA`) |
| Solapamiento y espectrograma | Sesión 5, Ejercicio 4 (apartados f-h) |
| Cuantización y ruido | Sesión 5, Ejercicio 2 (`cuantizar`) |

---

## C) CONCEPTOS DE PRÁCTICAS CON PROBABILIDAD DE CAER EN EL EXAMEN TEÓRICO

Selección según lo que las prácticas fuerzan a entender (el examen real puede no coincidir):

1. **Serie de Fourier de tren de pulsos**: forma de $f(t)$, coeficientes $c_n\propto \frac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}$, componente continua $c_0=V\tau/T$, separación de armónicos $2\pi/T$, efecto de aumentar el número de armónicos (Gibbs no aparece en el PDF; es un concepto asociado).
2. **Ancho de banda por primer cero** y relación inversa entre ancho de pulso $\tau$ y ancho de banda.
3. **Espectro de línea (serie) frente a espectro continuo (integral de Fourier)**; integral de un pulso rectangular: $F(\omega)=V\tau\,\frac{\sin(\omega\tau/2)}{\omega\tau/2}$ (con $\tau=1$ coincide con $5\sin(\omega/2)/(\omega/2)$).
4. **Espectro del tren de pulsos triangulares**: $c_n = V\tau\left(\frac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}\right)^2$.
5. **Desplazamiento temporal**: no cambia el módulo del espectro, sí la fase; forma compleja con frecuencias negativas y positivas.
6. **Sistema LTI en frecuencia**: $G(\omega)=F(\omega)H(\omega)$; filtro RC paso bajo $H(\omega)=\frac{1}{1+j\omega/\omega_0}$; distorsión de amplitud y de fase; teorema de respuesta lineal con superposición (Sesión 4, Ejercicio 2).
7. **Frecuencia de corte de un filtro** como ancho de banda según el primer corte por cero.
8. **PCM**: muestreo (Nyquist, aliasing), cuantización uniforme con $2^n$ niveles, ruido de cuantización, codificación en base $b$ (binaria, ternaria, cuaternaria), decodificación.
9. **Espectrograma / STFT**: resolución tiempo-frecuencia, efecto de la ventana (Hamming frente a rectangular: fuga espectral), tamaño de ventana, solapamiento.
10. **Señales periódicas frente a no periódicas**: qué transformada usar (`espectro` sirve para ambas) y por qué un espectro de un tren periódico es discreto.

---
