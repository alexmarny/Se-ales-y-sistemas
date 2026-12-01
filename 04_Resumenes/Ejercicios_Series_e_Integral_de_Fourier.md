# Notas: ejercicios de Series e Integral de Fourier (Señales y Sistemas, USAL)

Fuentes leídas (texto completo con `pdftotext -layout`, todas las páginas):

- `02_Ejercicios/Tema2a_Series_de_Fourier/1_EjemplosBasicosSeries_hoja1.pdf` (3 págs.)
- `02_Ejercicios/Tema2a_Series_de_Fourier/2_EjemplosBasicosSeries_hoja2.pdf` (2 págs.)
- `02_Ejercicios/Tema2a_Series_de_Fourier/2_EjemplosBasicosSeries_hoja2_Solucion_ej1.pdf` (1 pág.)
- `02_Ejercicios/Tema2a_Series_de_Fourier/3_Ejercicios_Series1.pdf` (6 págs.)
- `02_Ejercicios/Tema2a_Series_de_Fourier/4_Ejercicios_Series2.pdf` (4 págs.)
- `02_Ejercicios/Tema2b_Integral_de_Fourier/1_Ejercicios_IntegralFourier.pdf` (7 págs.)
- `02_Ejercicios/Tema2b_Integral_de_Fourier/2_Ejercicios_IntegralFourier2.pdf` (3 págs.)

Páginas renderizadas para ver figuras o fórmulas corruptas: hoja1 p1 y p3, hoja2 p1 y p2, Series1 p2, Series2 p1 y p3, Integral1 p1, p2 y p4, Integral2 p1. Las figuras que no tienen etiquetas legibles se describen como "figura" y se indica lo que se deduce de los textos.

Convenio de coeficientes que usa el material (importante para no equivocarse):

- Serie compleja: f(t) = (1/T) · Σ c_n · e^{j ω_n t}, con c_n = ∫_T f(t) e^{-j ω_n t} dt (= F(ω_n) para un periodo). Por eso c_0 = área del periodo y el espectro de la figura de Series2 se da como |c_n|/T.
- Forma trigonométrica: f(t) = a_0/T + (2/T) · Σ |c_n| cos(ω_n t + θ_n). La amplitud del armónico n es (2/T)·|c_n|.
- Para cos(ω_1 t): c_1 = c_{-1} = T/2. Para sin(ω_1 t): c_1 = -jT/2, c_{-1} = jT/2.

Convenciones de "Ejercicio" usadas abajo: "H1", "H2" = Hoja 1 y Hoja 2 (Series básicos); "S1" = Series de Fourier (I); "S2" = Series de Fourier (II); "I1" = Integral de Fourier; "I2" = Integral de Fourier (II). Los tiempos son estimaciones mías para un estudiante que ya tiene la teoría.

---

## BLOQUE 1: SERIES DE FOURIER

### H1 - Ejercicio 1 (Hoja 1: Ejemplos básicos de series)
- **Enunciado:** Señal periódica de periodo T con espectros de amplitud y fase (sólo frecuencias positivas). Amplitud: |c_n| = 5 en ω = 4π y |c_n| = 3 en ω = 8π. Fase: θ = 0 en 4π y θ = π/3 en 8π. Pide f(t).
- **Conceptos:** serie trigonométrica desde espectro, lectura de módulo y fase.
- **Resultado del material:** f(t) = (2/T)·5·cos(4πt) + (2/T)·3·cos(8πt + π/3).
- **Incidencia (ver sección final):** con T = 0.5 (deducido de H1-E2), la expresión del material da amplitudes 20 y 12, no 5 y 3. Ver "Incidencias".
- **Dificultad:** baja. **Tiempo:** 10 min.

### H1 - Ejercicio 2
- **Enunciado:** Dada f(t) = 2 + 5cos(4πt) + 3cos(8πt + π/3), obtener los c_n y el periodo T.
- **Conceptos:** identificar c_0, c_1, c_2 y ω_n a partir de la trigonométrica.
- **Resultado del material:** c_0 = 2T (a_0 = 2T); |c_1| = 5T/2, θ_1 = 0; |c_2| = 3T/2, θ_2 = π/3; ω_1 = 4π, de donde T = 0.5 s.
- **Dificultad:** baja. **Tiempo:** 10 min.

### H1 - Ejercicio 3
- **Enunciado:** Señal de periodo T = 2 con único coeficiente no nulo c_1 = 1 + j. Pide f(t).
- **Conceptos:** módulo y fase de un complejo, paso a trigonométrica con un solo armónico.
- **Resultado del material:** |c_1| = √2, θ_1 = arctan(1) = π/4, ω_1 = π. f(t) = √2 · cos(πt + π/4). (Versión renderizada, confirmada.)
- **Dificultad:** baja. **Tiempo:** 10 min.

### H2 - Ejercicio 1 (Hoja 2: Ejemplos básicos de series; solución parcial en el PDF "Solucion_ej1")
- **Enunciado (figura):** tren periódico de pulsos rectangulares. Por la figura: anchura del pulso = 2, altura V = 1, periodo T = 4 (cotas "2", "1" y "4"). Preguntas:
  - a) ¿Cuántos armónicos hace falta sumar?
  - b) Amplitud V de los pulsos.
  - c) Ancho τ de los pulsos.
  - d) Frecuencia de los armónicos, en función de n.
  - e) Valor de los c_n, en función de n.
  - f) Amplitud del tercer armónico (n=3) y c_3. ¿Son iguales?
  - g) ¿Hay algún n con c_n = 0?
  - h) Ancho de banda.
  - i) Nivel de continua.
  - j) Dibujar aproximadamente el espectro en amplitud y en fase.
- **Conceptos:** tren de pulsos, sinc, criterio de ancho de banda por primer corte, nivel de continua.
- **Solución del material (sólo para g y h):** criterio nº 1 (primer cero del espectro, excluido ω = 0). Se resuelve sen(ω_n τ/2) = 0, descartando la solución 0: ω_AB = 2π/τ rad/s, f_AB = 1/τ Hz. Un armónico se anula exactamente si su frecuencia coincide con ω_AB, es decir si n = T/τ es entero. El material concluye que, si T/τ es entero, "habrá un armónico que se anula".
- **Derivado por mí (no está en el material), con V=1, τ=2, T=4:**
  - ω_n = 2πn/4 = πn/2. ω_AB = π rad/s, f_AB = 0.5 Hz.
  - c_0 = Vτ = 2 (área), nivel de continua = c_0/T = 0.5.
  - c_n = Vτ · sen(ω_nτ/2)/(ω_nτ/2) = 4·sen(nπ/2)/(nπ). Así c_1 = 4/π ≈ 1.273; c_2 = 0; c_3 = −4/(3π) ≈ −0.424.
  - Amplitud del armónico n: (2/T)|c_n| = |c_n|/2. Para n=1: 2/π ≈ 0.637. Para n=3: 2/(3π) ≈ 0.212. |c_3| y amplitud no son el mismo valor, porque la amplitud es (2/T)|c_n|.
  - Ceros: todos los n pares (n=2, 4, ...), no sólo n=2. La solución del material menciona "un" armónico, pero el sinc se anula en todos los múltiplos de T/τ = 2.
- **Dificultad:** media. **Tiempo:** 45-60 min (incluye leer la figura y el espectro del apartado j).

### H2 - Ejercicio 2
- **Enunciado:** Serie dada en forma trigonométrica:
  f(t) = (5·0.5)/T + (2/T) · Σ_{n=1}^∞ 5·0.5 · [sen(0.5·2πn/(2T)) / (0.5·2πn/(2T))] · cos(2πn t/T).
  Pide a) los coeficientes c_n (módulo y fase, son complejos en general); b) dibujar aproximadamente f(t).
- **Conceptos:** lectura inversa (de la trigonométrica a c_n), sinc, forma de un tren de pulsos.
- **Resultado (derivado de la expresión, sin solución en el material):** V = 5, τ = 0.5 (Vτ = 2.5). c_0 = Vτ = 2.5. Con ω_n = 2πn/T, el argumento del sinc es ω_nτ/2 = πn/(2T) y c_n = 2.5·sen(πn/(2T))/(πn/(2T)). Los c_n son reales; la fase es 0 o π según el signo del sinc. Como T no está fijado, el resultado queda en función de T.
- **Dificultad:** media. **Tiempo:** 20-25 min.

### H2 - Ejercicio 3
- **Enunciado:** Ancho de banda de una señal periódica de pulsos rectangulares de amplitud V, anchura τ y periodo T, en Hz y en rad/s.
- **Resultado del material (solución de la hoja, criterio de primer cero):** ω_AB = 2π/τ rad/s; f_AB = 1/τ Hz. Ver H2-E1 para el análisis del armónico que coincide con el ancho de banda.
- **Dificultad:** baja. **Tiempo:** 5 min.

### H2 - Ejercicio 4
- **Enunciado:** Ancho de banda de una señal cuyos coeficientes son c_n = 10 · [sen(ω_nτ/2)/(ω_nτ/2)] · (1 + cos(ω_nτ)). Pide el ancho de banda y el porqué.
- **Conceptos:** sinc combinado con un factor coseno; los ceros de cada factor pueden no coincidir.
- **Solución del material:** no incluida.
- **Derivado por mí (no está en el material):** (1 + cos ω_nτ) = 2cos²(ω_nτ/2) se anula en ω_nτ = π, es decir ω = π/τ, que es anterior al primer cero del sinc (ω_nτ = 2π). Entonces el primer cero del espectro es ω_AB = π/τ rad/s, f_AB = 1/(2τ) Hz. El "porqué" es que el factor coseno anula el espectro antes que el sinc, así que el ancho de banda no es el primer cero del sinc (2π/τ) sino el del factor coseno.
- **Dificultad:** media-alta (el porqué requiere pensar el factor coseno). **Tiempo:** 20 min.

### S1 - Ejercicio 1
- **Enunciado:** Coeficientes c_n del desarrollo de f(t) = cos(ω_1 t), con ω_1 = 2π/T.
- **Conceptos:** serie trigonométrica con sólo cosenos; c_n desde la definición (integral); simetría par => c_n reales y pares.
- **Resultado del material:** a_0 = 0, a_1 = 1, b_n = 0. c_1 = c_{-1} = T/2; el resto son cero.
- **Método 2 (integral, confirmado en render):** c_n = ∫_{-T/2}^{T/2} cos(ω_1 t) e^{-jω_n t} dt = ∫ cos(ω_1 t) cos(ω_n t) dt − j∫ cos(ω_1 t) sen(ω_n t) dt. La segunda integral es nula siempre; la primera sólo es no nula para n = ±1, con valor T/2.
- **Dificultad:** baja. **Tiempo:** 15 min.

### S1 - Ejercicio 2
- **Enunciado:** c_n de f(t) = sen(ω_1 t).
- **Resultado del material:** b_1 = 1 => c_1 = −j·T/2; c_{-1} = j·T/2. Espectro impar, coeficientes imaginarios puros.
- **Dificultad:** baja. **Tiempo:** 10 min.

### S1 - Ejercicio 3
- **Enunciado:** c_n en forma compleja de f(t) = cos(2t + π/4).
- **Resultado del material:** ω_1 = 2 rad/s => T = π. |c_1| = T/2 (=π/2 en este caso), θ_1 = π/4. c_1 = (T/2)·e^{jπ/4}; c_{-1} = (T/2)·e^{-jπ/4}.
- **Dificultad:** baja-media. **Tiempo:** 15 min.

### S1 - Ejercicio 4 (la solución del material está incompleta)
- **Enunciado:** f(t) = 1 + sen(ω_1 t) + 2cos(ω_1 t) + cos(2ω_1 t + π/4). Pide c_n en forma compleja.
- **Solución del material:** sólo la descomposición en f_1 (continua + n=1) y f_2 (armónico 2). Indica que c_1 queda en forma binómica (a_1 − jb_1) y c_2 en forma polar (|c_2|·e^{jθ_2}), pero no desarrolla los valores.
- **Derivado por mí (no está en el material), con c_n = T · (coeficiente estándar):** c_0 = T; c_1 = T − jT/2 (a_1 = 2, b_1 = 1); c_2 = (T/2)·e^{jπ/4}; c_{-1} = conj(c_1); c_{-2} = conj(c_2).
- **Dificultad:** media. **Tiempo:** 25 min.

### S1 - Ejercicio 5
- **Enunciado:** Dibujar los espectros en amplitud y fase de f(t) = A·cos(ω_1 t + θ).
- **Resultado del material:** c_1 = (T/2)·A·e^{jθ}; c_{-1} = (T/2)·A·e^{-jθ}. Espectro de amplitud: valor T·A/2 en ±ω_1 (par). Espectro de fase: θ en +ω_1 y −θ en −ω_1 (impar).
- **Dificultad:** baja-media. **Tiempo:** 15 min.

### S2 - Ejercicio 1
- **Enunciado (figura):** espectros de amplitud |c_n|/T y de fase. Amplitud: 0.4 en ±10 rad/s, 0.2 en ±20 rad/s. Fase: −0.1π en ω = 10, −0.2π en ω = 20, y simétrica impar (0.1π en −10, 0.2π en −20). Pide la serie y la expresión temporal.
- **Conceptos:** lectura de espectros con la convención |c_n|/T; construcción de f(t) desde la forma trigonométrica o la compleja.
- **Resultado del material:** ω_1 = 10 rad/s (T = 2π/10). c_1 = 0.4T·e^{-j0.1π}, c_2 = 0.2T·e^{-j0.2π}; forma trigonométrica: f(t) = 0.8·cos(10t − 0.1π) + 0.4·cos(20t − 0.2π). (Los dos métodos del material coinciden.)
- **Dificultad:** media. **Tiempo:** 20 min.

### S2 - Ejercicio 2
- **Enunciado:** Tren periódico de pulsos de altura V, anchura τ y periodo T (figura: pulsos alternados +V/−V con signos por bloques). Obtener los coeficientes a partir de los de un tren de pulsos rectangulares.
- **Conceptos:** tren de pulsos (sinc), propiedad de desplazamiento temporal, linealidad, identidad de Euler para el seno.
- **Resultado del material:** c_n del tren de pulsos: Vτ·sen(ω_nτ/2)/(ω_nτ/2). Desplazando ±τ/2 y sumando, c_n = −2j·Vτ·sen²(ω_nτ/2)/(ω_nτ/2). Coeficientes imaginarios puros (señal impar). Nota: el material indica que también puede resolverse con integral de Fourier de un periodo y ω = ω_n.
- **Dificultad:** alta. **Tiempo:** 40 min.

---

## BLOQUE 2: INTEGRAL DE FOURIER

### I1 - Ejercicio 1
- **Enunciado:** Integral de Fourier de f(t) = e^{-at} para t ≥ 0 y f(t) = −e^{at} para t < 0 (a > 0).
- **Conceptos:** definición de la transformada; señal impar => transformada imaginaria pura e impar.
- **Resultado del material:** F(ω) = −2jω/(a² + ω²). Espectro impar e imaginario puro (la figura muestra jF(ω) como una curva impar). Se pide comprobar simetrías de amplitud (par) y fase (impar).
- **Dificultad:** media. **Tiempo:** 25 min.

### I1 - Ejercicio 2
- **Enunciado (figura):** tren periódico de pulsos triangulares de altura V y anchura τ, alternando arriba/abajo (el texto lo llama "dientes de sierra", pero la figura muestra triángulos alternados). Periodo T = 2τ (de la solución). Pide:
  - a) Expresión general de los c_n usando la integral de Fourier de un pulso triangular de anchura τ centrado.
  - b) Los 5 primeros coeficientes (n = 0..4), y amplitud y fase de los armónicos dentro de 2 veces el ancho de banda.
- **Conceptos:** pulso triangular = convolución de dos rectángulos (F ∝ sinc²); desplazamiento; trenes de pulsos.
- **Resultado del material:**
  - Transformada del triángulo de base τ (confirmada en render): F_t(ω) = V·(τ/2)·[sen(ωτ/4)/(ωτ/4)]².
  - Tren: c_n = j·sen(nπ/2)·(…)·sinc²(ω_nτ/4), con ω_1 = π/τ. Por eso c_0 = c_2 = c_4 = 0, y c_1 = +j·(8Vτ/π²), c_3 = −j·(8Vτ/(9π²)).
  - Amplitud (2/T)|c_1| = 8V/π² ≈ 0.81·V, fase π/2. Armónico 3: amplitud 8V/(9π²) ≈ 0.090·V, fase −π/2.
  - Ancho de banda: primer cero en n = 2, ω_2 = 2π/τ. El material toma los armónicos 1 y 3 dentro de "2 veces" el ancho de banda.
- **Dificultad:** alta. **Tiempo:** 60 min.

### I1 - Ejercicio 3 (figura, incidencia de ambigüedad)
- **Enunciado (figura):** señal que es "una porción de información transmitida": pulsos de altura V y anchura 2τ, una zona "τ" marcada en la figura. Por la solución: tres pulsos de anchura 2τ, con signos +V (centrado en −2τ), −V (centrado en 0) y +V (centrado en +2τ). Pide:
  - a) Integral de Fourier con las propiedades y el espectro de un pulso rectangular.
  - b) Ancho de banda y componente de continua; coherencia con las propiedades.
  - c) Coeficientes de la serie (suponiendo que se transmite de forma continua). c_n para n=0..4.
  - d) Representar el espectro en frecuencia.
- **Conceptos:** desplazamiento, pulso rectangular, criterio de primer cero, c_0 = área.
- **Resultado del material:**
  - F(ω) = V·2τ·sen(ωτ)/(ωτ)·(2cos(2ωτ) − 1).
  - Ancho de banda: el primer cero es el de 2cos(2ωτ) − 1 = 0, es decir 2ωτ = π/3, f = 1/(12τ) Hz. El otro factor, sen(ωτ) = 0, da ceros en f = 1/(2τ) y posteriores, que son más altos.
  - Componente continua: F(0) = 2Vτ, igual al área (V2τ − V2τ + V2τ). Coherente.
  - Periodo: T = 6τ. ω_n = πn/(3τ). c_0 = 2Vτ; c_1 = −6√3·Vτ/π; c_2 = −3√3·Vτ/π; c_3 = 0; c_4 = 3√3·Vτ/(2π) (recalculado por mí a partir de la fórmula; la línea de c_4 está corrupta en el PDF). c_{-1} = c_1.
- **Dificultad:** alta. **Tiempo:** 60 min.

### I2 - Ejercicio 1 (figura)
- **Enunciado (figura):** pulso triangular centrado en t = 0, base 2τ (de −τ a τ) y altura V. Calcular su integral de Fourier a partir de la de un pulso rectangular, usando la propiedad de la transformada de la derivada.
- **Conceptos:** derivada en el tiempo <=> jω; derivar el triángulo da un par de pulsos rectangulares de altura ±V/τ.
- **Resultado del material:** f(t) = dg/dt es un par de rectángulos de anchura τ y altura ±V/τ, desplazados ±τ/2 (+V/τ en [−τ, 0], −V/τ en [0, τ]). Su transformada es F(ω) = 2j·V·sen(ωτ/2)·sen(ωτ/2)/(ωτ/2)·… (el material la deja en forma de sinc). Al dividir por jω: G(ω) = Vτ·[sen(ωτ/2)/(ωτ/2)]². Real y par, como corresponde a un triángulo par.
- **Dificultad:** media-alta. **Tiempo:** 40 min.

---

## PATRONES QUE SE REPITEN

1. **Lectura de espectros (H1-E1, H1-E2, S1-E5, S2-E1):** módulo y fase; ω_1 da T; el espectro de amplitud es par y el de fase impar en señales reales.
2. **Cambio trigonométrica <-> compleja (H1-E2, H1-E3, S1-E3, S1-E4):** (2/T)|c_n| es la amplitud; c_n = T·(a_n − jb_n)/2 para funciones con seno y coseno.
3. **Tren de pulsos y sinc (H2-E1, H2-E2, H2-E3, H2-E4, S2-E2):** c_n = Vτ·sinc(ω_nτ/2); nivel de continua Vτ/T; el ancho de banda es el primer cero; el armónico se anula si T/τ es entero.
4. **Descomponer en pulsos desplazados (S2-E2, I1-E2, I1-E3, I2-E1):** linealidad + desplazamiento temporal (factor e^{−jωt0}) para reconstruir la señal a partir de un pulso básico.
5. **Derivar para simplificar (I2-E1):** la derivada del triángulo es dos rectángulos; dividir por jω al volver.
6. **Pulso triangular = sinc² (I1-E2, I2-E1):** la F de un triángulo de base b es (V·b/2)·sinc²(ωb/4)... el material usa esta forma; comprobar la base antes de usarla.
7. **c_0 = área de un periodo (I1-E3, H2-E1):** comprobación rápida de los resultados.

## PROGRESIÓN RECOMENDADA (de menor a mayor dificultad)

**Bloque Series:**
1. H1-E3 (un solo armónico complejo) y H1-E1 y H1-E2 (lectura de espectros y trigonométrica).
2. S1-E2, S1-E1 (coseno/seno, cálculo con integral).
3. S1-E3 y S1-E5 (desfase y espectro de A·cos(ωt+θ)).
4. S2-E1 (construir señal desde espectros con fases).
5. H2-E3 (ancho de banda, regla general).
6. H2-E2 (lectura inversa de un tren de pulsos).
7. S1-E4 (mezcla de armónicos, solución incompleta).
8. H2-E1 (tren de pulsos completo, a-j).
9. H2-E4 (ancho de banda con factor coseno).
10. S2-E2 (tren de pulsos con desplazamiento; la más larga del bloque).

**Bloque Integral:**
1. I1-E1 (integral directa, sin trucos).
2. I2-E1 (triángulo con la propiedad de la derivada).
3. I1-E2 (tren de triángulos, varios coeficientes y amplitudes).
4. I1-E3 (tres pulsos, ancho de banda, continua, coeficientes; el ejercicio más exigente del material, y es el que tiene la figura ambigua).

---

## INCIDENCIAS Y PUNTOS A VERIFICAR (revisar antes de usar como referencia)

1. **H1-E1 vs H1-E2 (convención de amplitudes):** H1-E1 aplica (2/T)·5 y (2/T)·3 a los valores del espectro, lo que con T = 0.5 da amplitudes 20 y 12. H1-E2, con la misma señal invertida, da amplitudes 5 y 3 (|c_1| = 5T/2). Con la convención del curso, el espectro de H1-E1 debería leer |c_1| = 5T/2 = 1.25 y |c_2| = 3T/2 = 0.75, o bien la solución de H1-E1 debería ser f = 5cos + 3cos. Hay que confirmarlo con el profesor.
2. **I1-E3 (figura y solución):** la solución supone tres pulsos contiguos de anchura 2τ (+, −, +) y T = 6τ. Si el tren se repite con periodo 6τ, los pulsos extremos de periodos consecutivos se tocan, y el dibujo no lo deja claro. Conviene comprobar el enunciado (¿hay hueco de 2τ?, ¿es T = 8τ?). Los c_n dependen de esta suposición.
3. **H2-E1 (número de armónicos nulos):** el material menciona "un" armónico nulo cuando T/τ es entero; en realidad se anulan todos los múltiplos de T/τ (c_2, c_4, ... en H2-E1).
4. **I1-E2 (nombre de la señal):** el texto dice "dientes de sierra" y la figura muestra triángulos alternados de base τ con T = 2τ. Son pulsos triangulares, no sierra.
5. **Convención en S1-E1 (método 2):** la integral del material es c_n = ∫_T f e^{−jω_n t} dt (sin 1/T), lo que da c_1 = T/2. Es la convención del curso (ver arriba), pero es distinta de la forma estándar c_n = (1/T)∫…, que da 1/2. Conviene no mezclar las dos.
6. **Solución incompleta:** S1-E4 y H2-E4 (sólo se pide el porqué) no tienen solución numérica en el material.
7. **Ilegibilidad de fórmulas:** en el texto extraído salen corruptas las expresiones finales de I1-E2 (c_n y c_3 exactos), I1-E3 (c_4) y S2-E2 (forma final de c_n). Los valores de esta nota se han comprobado a partir de las expresiones que se ven en las páginas renderizadas o se han recalculado; no se han copiado tal cual del texto.
