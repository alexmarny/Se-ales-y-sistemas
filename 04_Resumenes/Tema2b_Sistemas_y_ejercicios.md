# Tema 2 - Sistemas (Señales y Sistemas, 2º Ing. Informática, USAL)

Fuentes leídas:

- `01_Teoria/Tema2_Senales_y_Sistemas/tema2_b.pdf` (30 págs.)
- `02_Ejercicios/Tema2c_Sistemas/1_EjemplosBasicosSistemas.pdf` (4 págs., "Ejemplos básicos sistemas", ejercicios 1-4)
- `02_Ejercicios/Tema2c_Sistemas/2_Ejercicios_Sistemas.pdf` (14 págs., "Ejercicios sistemas (I)", ejercicios 1-4)

Convención: "p. N" es la página del PDF, que coincide con el número de diapositiva.

Etiquetas usadas:

- **[material]**: dato o resultado tomado del PDF.
- **[cálculo mío]**: resultado derivado por mí a partir del material. No aparece escrito en el PDF.

---

## A) Teoría (tema2_b.pdf)

### A.1 Índice con páginas

| Pág. | Apartado | Resumen |
|---|---|---|
| 1 | Sistemas: conceptos básicos | Un sistema es un conjunto de elementos que actúan juntos para un objetivo. Tiene entradas (salvo aislados), salidas y parámetros (constantes que lo caracterizan). Ejemplos: cable de fibra óptica (entrada = señal en un extremo, salida = señal en el otro) y calefactor (entrada = potencia, salida = temperatura). |
| 2 | Sistemas lineales y efectos sobre las señales | Efectos del paso de una señal por un sistema (medio de transmisión), analizados con Fourier y el ancho de banda. Se estudian sistemas lineales estacionarios (modelados por EDOs lineales de coeficientes constantes). Objetivos: respuesta en frecuencia y efectos distorsionantes. |
| 3 | Tipos de sistemas | Lineal: la salida contiene las mismas componentes de frecuencia que la entrada. No lineal: aparecen componentes de frecuencia nuevas (figura con espectros). |
| 4 | Distorsión | Cambio en la forma de una señal al pasar por un sistema. Ocurre con señales formadas por varias frecuencias (lo habitual). Ejemplo del pulso rectangular que solo se atenúa, no se distorsiona. Normalmente no deseable, aunque en filtros puede ser deseable. |
| 5 | Función de transferencia | H(ω) es única para cada sistema e independiente de la entrada. Relaciona la transformada de la salida con la de la entrada. Se obtiene de las EDOs o experimentalmente con un impulso (o pulso muy estrecho) y un analizador de espectros. |
| 6 | Ejemplo: red RC | Obtención de H(ω) de un filtro RC: entrada v0, salida vs en el condensador. Pasos: 1) ecuaciones del modelo, 2) transformada de Fourier, 3) cociente de ambas ecuaciones. |
| 7 | Espectro de un sistema | Se representa el módulo \|H\| (espectro en amplitud, función par) y la fase θ (espectro en fase, función impar), ambos frente a la frecuencia. El espectro del sistema es su respuesta en frecuencia. |
| 8 | Ancho de banda, criterio 1 | Si \|H\| nunca llega a cero, el ancho de banda va de 0 a ω0, donde \|H(ω0)\| = 0.707 (caída de 3 dB de potencia). Ejemplo: filtro RC con ω0 = 1/RC. |
| 9 | Ancho de banda, criterio 2 | Si \|H\| es no nulo solo en un intervalo finito (banda limitada), el ancho de banda es la diferencia entre la frecuencia positiva más alta y la más baja con \|H\| no nulo. Ejemplos: pasabajas ideal (ω_c) y pasabanda ideal (ω2 - ω1). |
| 10 | Ancho de banda de un canal | El ancho de banda también mide la capacidad de un canal en bps (tema 4). Estrictamente C = 2W para transmisión binaria, aunque en la práctica se usa el mismo término. |
| 11 | Unidades de potencia | Unidad básica: vatio (en la práctica se usa mW). El oído percibe relaciones logarítmicas, así que se usan belios y decibelios (dB). Absolutas: dBW (respecto a 1 W) y dBm (respecto a 1 mW). |
| 12 | Teorema de respuesta lineal (trigonométrica) | Si f(t) = A cos(ω1 t) entra en un sistema lineal estacionario con H, la salida es una senoide de la misma frecuencia, con amplitud multiplicada por \|H(ω1)\| y fase desplazada en θ(ω1). |
| 13 | Ejemplo del teorema (trigonométrica) | Con \|H(±100π)\| = 10, θ(100π) = π/4 y θ(-100π) = -π/4, la entrada 3 cos(2π50t) da g(t) = 30 cos(2π50t + π/4). |
| 14 | Teorema de respuesta lineal (compleja) | Para f(t) = A e^{jω0 t}, la salida es H(ω0) A e^{jω0 t}, es decir, misma frecuencia, atenuada y desfasada por H(ω0). Equivale a la forma trigonométrica con la fórmula de Euler. |
| 15 | Ejemplo del teorema (compleja) | Se descompone f(t) = 3cos(2π50t) = (3/2)(e^{j2π50t} + e^{-j2π50t}), se aplica el teorema a cada exponencial y se obtiene g(t) = 30 cos(2π50t + π/4). |
| 16 | Sistemas lineales estacionarios | Superposición: si f1 → g1 y f2 → g2, entonces a f1 + b f2 → a g1 + b g2. Invariancia temporal: f1(t-τ) → g1(t-τ). De ello se deduce G(ω) = H(ω) F(ω). |
| 17 | Importancia de G = HF | Permite conocer el efecto exacto del medio sobre las señales y el efecto aproximado conociendo solo los anchos de banda de la señal y del sistema. Base del análisis y diseño de comunicaciones y de filtros. |
| 18 | Estudio cualitativo de respuesta en frecuencia | Señal de ancho de banda B (Hz) por un sistema de ancho de banda Bs. Tres casos: B > Bs, B ~ Bs, B < Bs. Se razona comparando los espectros de amplitud superpuestos. |
| 19 | Casos gráficos | B > Bs: salida fuertemente distorsionada (se pierden las frecuencias altas, G ≈ 0 donde F no es nulo, y la salida queda con ancho de banda Bs). B ~ Bs: algo distorsionada, parecida a la entrada. B < Bs: salida réplica de la entrada, G ≈ cte·F (sin distorsión). |
| 20 | Conclusión y ejemplos reales | Para distorsión pequeña, el ancho de banda de la señal debe ser pequeño frente al del sistema. Alta fidelidad: sistema > 20 kHz. Filtros telefónicos: 4 kHz. Radio AM: 2.5 kHz (calidad pobre frente a FM). |
| 21 | Perturbaciones: objetivo y tipos | La señal recibida difiere de la emitida. Sin distorsión: atenuación y retardo. Con distorsión: distorsión de atenuación, distorsión de retardo (de fase) y ruido. El espectro en amplitud y fase de un sistema indica qué perturbación causa. |
| 22 | Atenuación | Pérdida de potencia, inevitable, que crece con la distancia. No distorsiona (solo reduce amplitud). Se mide en dB. Necesita repetidores o amplificadores. Normalmente crece con la frecuencia (distorsión de atenuación). |
| 23 | Retardo | Inevitable. No distorsiona: es un desplazamiento temporal. Ocurre cuando todos los armónicos se retrasan lo mismo, aunque sus desfases sean distintos. Si el retardo depende de la frecuencia, hay distorsión de retardo. |
| 24 | Distorsión de atenuación | Cada armónico se atenúa de forma distinta (causa: constitución interna del medio). Se caracteriza con la respuesta atenuación/frecuencia (figura de un cable telefónico con dos respuestas posibles). Se corrige con un ecualizador de atenuación complementario. |
| 25 | Distorsión de retardo (de fase) | Cada frecuencia viaja a velocidad distinta, así que los armónicos llegan en instantes distintos. Irrelevante en voz telefónica; muy importante en datos a alta velocidad. Se reduce con ecualizadores de retardo de fase complementaria. |
| 26 | Ruido | Señal aleatoria que se suma a la señal (aditivo). Puede causar errores. Limita la capacidad del medio. Se mide con la relación señal/ruido, que debe superar un umbral. No basta con aumentar la potencia (diafonía, saturación, límite de amplificadores). Tipos: térmico/blanco, diafonía e impulsivo. |
| 27 | Ruido térmico y diafonía | Térmico/blanco: inevitable, de origen térmico, con potencia uniforme en todo el espectro. Diafonía (crosstalk): acoplamiento indeseado entre líneas próximas o por captación con antenas. |
| 28 | Ruido impulsivo | Picos de corta duración y gran amplitud, dispersos o en ráfagas. Sin mucha importancia en analógico; muy perjudicial en datos. Ejemplo: 0.01 s de pico ≈ 50 bits perdidos a 4800 bps. |
| 29 | Transmisión sin distorsión | Para cualquier señal hace falta B_s → ∞. Un sistema con \|H\| constante menor que 1 y fase lineal de pendiente negativa igual al retardo produce atenuación y retardo, pero no distorsión. Si \|H\| = 1 constante, solo hay retardo (medio ideal). |
| 30 | Relaciones perturbación-espectro | Resumen: \|H\| constante (>1) y fase lineal produce amplificación y retardo sin distorsión. \|H\| variable con la frecuencia produce distorsión de atenuación. Fase no lineal (o constante) produce distorsión de retardo. |

### A.2 Fórmulas (todas las que aparecen)

**Entrada, salida y función de transferencia**

$$
H(\omega)=\frac{G(\omega)}{F(\omega)}\qquad\Longleftrightarrow\qquad G(\omega)=H(\omega)\,F(\omega)
$$

Donde $F(\omega)$ y $G(\omega)$ son las transformadas de Fourier de la entrada $f(t)$ y de la salida $g(t)$ (p. 5, 16).

**Forma polar y espectros**

$$
H(\omega)=|H(\omega)|\,e^{j\theta(\omega)}
$$

- Espectro en amplitud: $|H(\omega)|$, función par de $\omega$.
- Espectro en fase: $\theta(\omega)$, función impar de $\omega$ (p. 7).
- Consistente con los datos del ejemplo (p. 13): $|H(-100\pi)|=|H(100\pi)|$ y $\theta(-100\pi)=-\theta(100\pi)$.

**Ejemplo de la red RC (p. 6)**

$$
v_0(t)=R\,i(t)+\frac{1}{C}\int i\,dt,\qquad v_s(t)=\frac{1}{C}\int i\,dt
$$

$$
V_0(\omega)=R\,I(\omega)+\frac{I(\omega)}{j\omega C},\qquad V_s(\omega)=\frac{I(\omega)}{j\omega C}
$$

$$
H(\omega)=\frac{V_s(\omega)}{V_0(\omega)}=\frac{1}{1+j\omega RC}
$$

**Ancho de banda del filtro RC (p. 8)**

$$
H(\omega)=\frac{1}{1+j\,\omega/\omega_0},\qquad \omega_0=\frac{1}{RC},\qquad |H(\omega_0)|=\frac{\sqrt2}{2}=0.707
$$

Con $B_s$ en Hz: $2\pi B_s\approx\omega_0$ (figura de p. 8).

**Criterio 2 del ancho de banda (p. 9)**

- Pasabajas ideal: $B=\omega_c-0=\omega_c$.
- Pasabanda ideal: $B=\omega_2-\omega_1$.

**Canal de transmisión (p. 10)**

$$
C=2W\quad\text{(transmisión binaria, en bps)}
$$

**Potencias en decibelios (p. 11)**

$$
10\log_{10}\!\left(\frac{P_A}{P_B}\right)\ \text{dB}
$$

Además, la diapositiva menciona dBW (valor respecto a 1 W) y dBm (valor respecto a 1 mW). Las definiciones concretas no aparecen escritas en el PDF: $P_{\text{dBm}}=10\log_{10}(P/1\,\text{mW})$ es la definición estándar [cálculo mío, es la definición habitual].

**Teorema de respuesta lineal, forma trigonométrica (p. 12)**

Si $f(t)=A\cos(\omega_1 t)$, entonces

$$
g(t)=A\,|H(\omega_1)|\,\cos\!\big(\omega_1 t+\theta(\omega_1)\big)
$$

Las observaciones de la diapositiva dicen que la fase es $\theta(\omega_1)$. Ver la observación de errata en la sección A.3.

**Ejemplo (p. 13)**

Con $|H(\pm100\pi)|=10$, $\theta(100\pi)=\pi/4$, $\theta(-100\pi)=-\pi/4$ y $f(t)=3\cos(2\pi 50t)$:

$$
g(t)=3\,|H(100\pi)|\cos\!\big(2\pi50t+\theta(100\pi)\big)=30\cos\!\big(2\pi50t+\tfrac{\pi}{4}\big)
$$

**Teorema de respuesta lineal, forma compleja (p. 14)**

Si $f(t)=A\,e^{j\omega_0 t}$, entonces

$$
g(t)=\big|H(\omega_0)\big|\,A\,e^{j(\omega_0 t+\theta(\omega_0))}=H(\omega_0)\,A\,e^{j\omega_0 t}
$$

**Ejemplo en forma compleja (p. 15)**

$$
f(t)=\frac{3}{2}\left(e^{j2\pi50t}+e^{-j2\pi50t}\right)
$$

$$
g(t)=\frac32\,|H(100\pi)|\,e^{j2\pi50t+j\theta(100\pi)}+\frac32\,|H(-100\pi)|\,e^{-j2\pi50t+j\theta(-100\pi)}=3\cdot10\cos\!\big(2\pi50t+\tfrac{\pi}{4}\big)
$$

**Propiedades de los sistemas lineales estacionarios (p. 16)**

- Superposición: si $f_1\to g_1$ y $f_2\to g_2$, entonces $a f_1+b f_2\to a g_1+b g_2$.
- Invariancia temporal: si $f_1(t)\to g_1(t)$, entonces $f_1(t-\tau)\to g_1(t-\tau)$.
- De ellas: $G(\omega)=H(\omega)F(\omega)$.

**Perturbaciones (p. 22-23, 29)**

Atenuación medida en dB:

$$
[N]=10\log_{10}\!\left(\frac{\text{Potencia enviada}}{\text{Potencia recibida}}\right)\ \text{dB}
$$

Transmisión sin distorsión: el sistema debe tener $B_s\to\infty$. Para un medio con $|H|$ constante menor que 1 y fase lineal de pendiente negativa igual al retardo, la salida tiene atenuación y retardo, sin distorsión. La forma de fase lineal es $\theta(\omega)=-\omega\,t_0$ [cálculo mío: es la interpretación de "pendiente negativa igual al retardo"].

**Ruido impulsivo (p. 28)**

Ejemplo de la diapositiva: 0.01 s de pico ≈ 50 bits perdidos a 4800 bps (cálculo: $4800\cdot0.01=48$ bits).

**Constante de ejemplo (p. 13)**

$H(100\pi)=10\,e^{j\pi/4}$ y $H(-100\pi)=10\,e^{-j\pi/4}$ [material; la forma polar se deduce de los datos].

### A.3 Observaciones sobre la teoría

1. **Errata probable, p. 12.** En el recuadro del teorema, el argumento del coseno aparece escrito como $\omega_1 t + |H(\omega_1)|$. La notación de la diapositiva y las observaciones de abajo indican $\omega_1 t+\theta(\omega_1)$ (fase). Usar la fase $\theta(\omega_1)=\angle H(\omega_1)$.
2. **Figuras no reproducibles como texto.** Las gráficas de p. 3, 4, 7, 8, 9, 18, 19 y 24 se han visto como imagen. Su contenido está descrito en la tabla de la sección A.1.
3. **Teoría sin ejercicios resueltos.** En la teoría no hay ejercicios con solución. Los ejemplos de p. 6, 13 y 15 son los únicos desarrollos.

---

## B) Ejercicios

### Hoja 1: `1_EjemplosBasicosSistemas.pdf`

#### Ejercicio 1.1

- **Enunciado:** $f(t)=2\cos(t)$ entra en un sistema con $H(\omega)=3+4\omega j$, es decir, $H(\omega)=3+4j\omega$. Calcular $g(t)$.
- **Conceptos:** teorema de respuesta lineal (forma trigonométrica), módulo y fase de un complejo.
- **Dificultad:** baja.
- **Solución del material:** la frecuencia es $\omega=1$ rad/s, $|H(1)|=\sqrt{3^2+4^2}=5$, $\theta(1)=\arctan(4/3)=0.927$. Resultado: $g(t)=10\cos(t+0.927)$.
- **Tiempo estimado:** 5 min.

#### Ejercicio 1.2

- **Enunciado:** $f(t)=4\cos(5t)$ entra en un sistema con $H(\omega)=0.3\,e^{-j\omega\pi/2}$. Calcular $g(t)$.
- **Conceptos:** teorema de respuesta lineal, fase lineal, retardo.
- **Dificultad:** baja.
- **Solución del material:** $|H(5)|=0.3$, $\theta(5)=-5\pi/2$. Resultado: $g(t)=1.2\cos(5t-\tfrac{5\pi}{2})$.
- **Equivalencia [cálculo mío]:** $\cos(x-5\pi/2)=\sin x$, así que $g(t)=1.2\sin(5t)$.
- **Tiempo estimado:** 5 min.

#### Ejercicio 1.3

- **Enunciado:** dibujar los espectros en amplitud y fase del sistema del ejercicio 1.2. Después responder: ¿este sistema produce distorsión sobre una señal con varios armónicos? Si sí, ¿de qué tipo? Si no, ¿qué efectos produce?
- **Conceptos:** espectro en amplitud y en fase, atenuación, retardo, distorsión.
- **Dificultad:** baja.
- **Solución del material:** dibujos. Amplitud constante en 0.3. Fase: recta que pasa por el origen con $\tan\alpha=-\pi/2$. **La respuesta a la pregunta de distorsión no aparece en el material.**
- **Respuesta según la teoría [cálculo mío a partir de p. 29]:** no hay distorsión. $|H|$ es constante e igual a 0.3 (menor que 1), y la fase es lineal con pendiente $-\pi/2$. Hay atenuación de 0.3, es decir $20\log_{10}0.3\approx-10.46$ dB, y un retardo $t_0=\pi/2\approx1.57$ s.
- **Tiempo estimado:** 10 min.

#### Ejercicio 1.4

- **Enunciado:** señal periódica $x(t)=\cos(2\pi t)+0.5\,\sin(6\pi t)$. Transmisión por un sistema con

$$
|H(\omega)|=\begin{cases}0.5 & |\omega|<4\pi\\ 0.2 & 4\pi\le|\omega|\le8\pi\\ 0 & |\omega|>8\pi\end{cases}\qquad \theta(\omega)=-\frac{1}{4}\,\omega
$$

  - a) Representar los espectros en amplitud y fase del sistema y calcular su ancho de banda.
  - b) Expresión matemática de la señal en el tiempo después del sistema. Nota del enunciado: no hace falta calcular los coeficientes de Fourier.
  - c) ¿Produce distorsión de atenuación sobre $x(t)$? ¿Por qué?
  - d) ¿Produce distorsión de fase o de retardo sobre $x(t)$? ¿Por qué?
- **Conceptos:** ancho de banda (criterio 2), teorema aplicado armónico a armónico, filtro por tramos, distorsión de atenuación y de retardo.
- **Dificultad:** media.
- **Solución del material:** "no desarrollada". Lo que hay es un manuscrito con:
  - Espectro en amplitud: escalón 0.5 para $|\omega|<4\pi$ y 0.2 para $4\pi\le|\omega|\le8\pi$.
  - Espectro en fase: recta con $\tan\alpha=-1/4$.
  - Ancho de banda: $\omega_{AB}=8\pi$ rad/s.
  - Apartado b: se aplica el teorema a cada armónico y se suman los resultados (linealidad). Los armónicos están en tramos distintos de $H$.
- **Comprobación orientativa de b [cálculo mío, no está en el material]:** el armónico $2\pi$ cae en el primer tramo ($|H|=0.5$, $\theta=-\pi/2$) y el armónico $6\pi$ en el segundo ($|H|=0.2$, $\theta=-3\pi/2$). Resulta $y(t)=0.5\sin(2\pi t)+0.1\cos(6\pi t)$. Conviene verificarlo antes de usarlo.
- **Respuesta orientativa a c y d [cálculo mío]:** c) sí hay distorsión de atenuación, porque los armónicos se atenúan de forma distinta (0.5 y 0.2). d) no hay distorsión de fase, porque $\theta$ es lineal en $\omega$. El retardo es $t_0=1/4$ s.
- **Tiempo estimado:** 40 min.

### Hoja 2: `2_Ejercicios_Sistemas.pdf` ("Ejercicios sistemas (I)")

#### Ejercicio 2.1

- **Enunciado:** $x(t)=\cos(t)$ pasa por el sistema $H(\omega)=\dfrac{1}{1+j\omega}$. Obtener $y(t)$.
- **Conceptos:** teorema de respuesta lineal, módulo y fase de un cociente de complejos.
- **Dificultad:** baja.
- **Solución del material:** $|H(1)|=\frac{1}{\sqrt{1^2+1^2}}=\frac{1}{\sqrt2}$, $\theta(1)=-\arctan(1)=-\pi/4$. Resultado: $y(t)=\frac{1}{\sqrt2}\cos\!\big(t-\frac{\pi}{4}\big)$.
- **Tiempo estimado:** 10 min.

#### Ejercicio 2.2

- **Enunciado:**
  - Señal periódica de periodo $T=6\tau=12\cdot10^{-5}$ s, con $\tau=2\cdot10^{-5}$ s [cálculo mío].
  - Coeficientes de Fourier dados: $c_0=2V\tau$; $c_1=-V\tau\dfrac{6\sqrt3}{\pi}$; $c_2=-V\tau\dfrac{3\sqrt3}{\pi}$; $c_3=0$; $c_4=V\tau\dfrac{3\sqrt3}{2\pi}$.
  - Figura: pulso de altura $V$ y anchura $2\tau$, después un bloque $-V$, y así sucesivamente. Ver observación de la figura en la sección C.
  - Sistema:

$$
H(\omega)=\begin{cases}0.7\,e^{-j0.05\,\omega} & |\omega|<25\cdot10^3\pi\\ 0.3\,e^{-j0.1\,\omega} & 25\cdot10^3\pi<|\omega|<70\cdot10^3\pi\\ 0 & |\omega|>75\cdot10^3\pi\end{cases}
$$

  - a) Coeficientes de Fourier de la señal después del sistema.
  - b) Expresión en el tiempo de la señal después del sistema.
  - c) Expresión en el tiempo de la señal antes del sistema, en forma de senos y cosenos, usando solo $n\le4$.
  - d) Aplicar el teorema a cada armónico de la señal de entrada y comprobar que sale lo mismo que en b).
  - e) ¿Hay distorsión? Justificar con atenuación y retardo de cada armónico.
- **Conceptos:** serie de Fourier (forma compleja y trigonométrica), $c'_n=c_n H(\omega_n)$, módulo y fase, filtro por tramos, distorsión de atenuación y de retardo, retardo $t_0$.
- **Dificultad:** alta.
- **Solución del material (completa):**
  - Frecuencias: $\omega_1=16.66\cdot10^3\pi$, $\omega_2=33.33\cdot10^3\pi$, $\omega_3=50\cdot10^3\pi$, $\omega_4=66.66\cdot10^3\pi$. El armónico $n=5$ ($\omega_5=83.33\cdot10^3\pi$) cae fuera de banda, por eso solo se dan hasta $n=4$.
  - Coeficientes de salida: $c'_0=1.4V\tau$; $c'_1=V\tau\frac{4.2\sqrt3}{\pi}e^{j(-0.833\cdot10^3\pi-\pi)}$; $c'_2=V\tau\frac{0.9\sqrt3}{\pi}e^{j(-3.333\cdot10^3\pi-\pi)}$; $c'_3=0$; $c'_4=V\tau\frac{0.9\sqrt3}{2\pi}e^{-j6.666\cdot10^3\pi}$.
  - Salida: $y(t)=y_0+y_1+y_2+y_4$, con $y_0=\frac{0.7V}{3}$; $y_1=-V\frac{1.4\sqrt3}{\pi}\cos(\omega_1t-0.833\cdot10^3\pi)$; $y_2=-V\frac{0.3\sqrt3}{\pi}\cos(\omega_2t-3.333\cdot10^3\pi)$; $y_3=0$; $y_4=V\frac{0.15\sqrt3}{\pi}\cos(\omega_4t-6.666\cdot10^3\pi)$.
  - Entrada en senos y cosenos [material]: $x(t)=\frac V3-V\frac{2\sqrt3}{\pi}\cos(\omega_1t)-V\frac{\sqrt3}{\pi}\cos(\omega_2t)+V\frac{\sqrt3}{2\pi}\cos(\omega_4t)$.
  - d) Se comprueba que aplicar el teorema armónico a armónico da el mismo $y(t)$.
  - e) Atenuación: el armónico 1 se atenúa por 0.7 y los armónicos 2 y 4 por 0.3. Hay distorsión de atenuación. Retardo: los armónicos 2 y 4 tienen el mismo retardo, pero el 1 tiene otro, así que hay distorsión de retardo. Los valores $t_{01}=0.05$ s y $t_{02}=0.1$ s son [cálculo mío a partir de las fases $-0.05\,\omega$ y $-0.1\,\omega$]; la solución no los escribe con número.
- **Tiempo estimado:** 90 min.

#### Ejercicio 2.3

- **Enunciado:** señal periódica con coeficientes no nulos $c_0=1$, $c_1=\frac14$, $c_2=\frac12$, $c_3=\frac13$, y frecuencia fundamental $\omega_1=2\pi$ rad/s. Sistema $H(\omega)=\dfrac{1}{1+j\omega}$.
  - a) Coeficientes de Fourier de la señal de salida.
  - b) Expresión en el tiempo de la señal antes del sistema.
  - c) Expresión en el tiempo de la señal después del sistema.
- **Conceptos:** $c'_n=c_nH(\omega_n)$, forma trigonométrica con $2|c_n|$ (con $T=1$), teorema de respuesta lineal.
- **Dificultad:** media.
- **Solución del material:**
  - $T=1$ s. Entrada: $x(t)=1+\frac12\cos(2\pi t)+\cos(4\pi t)+\frac23\cos(6\pi t)$.
  - $c'_0=1$, $c'_1=\frac{1}{4(1+j2\pi)}$, $c'_2=\frac{1}{2(1+j4\pi)}$, $c'_3=\frac{1}{3(1+j6\pi)}$.
  - Salida: $y(t)=1+\frac12|H(\omega_1)|\cos(2\pi t-\arctan2\pi)+|H(\omega_2)|\cos(4\pi t-\arctan4\pi)+\frac23|H(\omega_3)|\cos(6\pi t-\arctan6\pi)$, con $|H(\omega_k)|=\frac{1}{\sqrt{1+(2\pi k)^2}}$.
  - La solución comprueba que el teorema armónico a armónico da lo mismo.
- **Tiempo estimado:** 30 min.

#### Ejercicio 2.4

- **Enunciado:** señal periódica de periodo $T=10\cdot10^{-6}$ s, con 6 armónicos dentro de banda: $c_0=0$; $c_1=3j$; $c_2=-2j$; $c_3=j$; $c_4=-0.5j$; $c_5=0.3j$; $c_6=-0.05j$.
  - Sistema:

$$
H(\omega)=\begin{cases}\left(1-\dfrac{|\omega|}{2\pi\cdot4\cdot10^5}\right)e^{-j2.5\cdot10^{-6}\,\omega} & |\omega|\le2\pi\cdot4\cdot10^5\ \text{rad/s}\\[2mm] 0 & |\omega|>2\pi\cdot4\cdot10^5\ \text{rad/s}\end{cases}
$$

  - a) ¿La señal en el tiempo es par o impar? Justificar.
  - b) Coeficientes de Fourier de la señal después del sistema.
  - c) Expresión en el tiempo de la señal después del sistema.
  - d) Expresión en el tiempo de la señal antes del sistema, en senos y cosenos, con $n\le4$ (el enunciado dice 4 pero los armónicos no nulos llegan a 6; la solución usa $n\le6$).
  - e) Aplicar el teorema a cada armónico de d) y comprobar que sale lo mismo que en c).
  - f) ¿Qué distorsiones hay? ¿Mantiene la señal su forma?
  - g) ¿Hay retardo? ¿Cuánto vale?
  - h) Dibujar los espectros antes y después (amplitud, fase y, si es posible, frecuencia).
- **Conceptos:** simetría (par/impar), coeficientes imaginarios, filtro con caída lineal de amplitud, fase lineal y retardo, espectros.
- **Dificultad:** alta.
- **Solución del material:**
  - a) Impar, porque los coeficientes son imaginarios puros, así que solo quedan los $b_n$.
  - b) $\omega_n=n\cdot2\pi\cdot10^5$ rad/s. $c'_0=0$; $c'_1=\frac94$ (fase 0); $c'_2=j$ (módulo 1, fase $\pi/2$); $c'_3=-\frac14$ (módulo $\frac14$, fase $\pi$); $c'_4=c'_5=c'_6=0$, porque $H=0$ a partir de $8\pi\cdot10^5$.
  - c) $y(t)=\frac{9}{2T}\cos(\omega_1t)+\frac{2}{T}\cos(\omega_2t+\frac{\pi}{2})+\frac{1}{2T}\cos(\omega_3t+\pi)$. Equivale a $\frac{9}{2T}\cos\omega_1t-\frac2T\sin\omega_2t-\frac{1}{2T}\cos\omega_3t$ [cálculo mío].
  - d) $x(t)=-\frac6T\sin\omega_1t+\frac4T\sin\omega_2t-\frac2T\sin\omega_3t+\frac1T\sin\omega_4t-\frac{0.6}{T}\sin\omega_5t+\frac{0.1}{T}\sin\omega_6t$.
  - e) Con $y_1=-\frac{9}{2T}\sin(\omega_1t-\frac\pi2)$, $y_2=\frac2T\sin(\omega_2t-\pi)$, $y_3=-\frac1{2T}\sin(\omega_3t-\frac{3\pi}2)$, $y_4=0$. Coincide con c).
  - f) Hay distorsión de atenuación, porque cada armónico se atenúa de forma distinta y algunos quedan bloqueados. No hay distorsión de fase, porque $\theta$ es lineal. La forma sí cambia, por la atenuación.
  - g) Retardo constante $t_0=2.5\cdot10^{-6}$ s. Se obtiene de la fase del primer armónico, $t_0=\frac{0.5\pi}{\omega_1}$, y de $H(\omega)=-2.5\cdot10^{-6}\,\omega\equiv-t_0\omega$.
  - h) Espectro en frecuencia: la solución afirma que es posible "para la señal antes, porque los coeficientes son reales positivos y negativos" (ver observación de la sección C). Después no es posible, por ser complejos; sí se dibujan amplitud y fase por separado.
- **Tiempo estimado:** 60 min.

---

## C) Patrones y observaciones

### C.1 Tipos de problema que se repiten

1. **Aplicar el teorema de respuesta lineal a una senoide.** Calcular $|H(\omega_1)|$ y $\theta(\omega_1)$ y escribir la salida $A|H|\cos(\omega_1t+\theta)$. Aparece en Hoja 1 ejercicios 1 y 2, y en Hoja 2 ejercicio 1.
2. **Trabajar con complejos de $H$.** Módulo y fase de cocientes y productos: $|1+j\omega|$, $\arctan$, signos y $\pm\pi$ cuando el coeficiente es negativo. Ejercicios Hoja 2 2.1 y 2.3, y casi todos los pasos de 2.2 y 2.4.
3. **Serie de Fourier con $c'_n=c_nH(\omega_n)$.** Es el tipo central del tema. Aparece en Hoja 2 ejercicios 2.2, 2.3 y 2.4. Pasos: frecuencias $\omega_n=2\pi n/T$, evaluar $H$ en cada una, comprobar bandas, pasar a senos y cosenos o a la forma con $|c'_n|$ y fase.
4. **Filtro por tramos (bandas).** $H$ definida a trozos con corte: los armónicos fuera de banda desaparecen. Aparece en Hoja 1 ejercicio 4 y Hoja 2 ejercicios 2.2 y 2.4.
5. **Identificar la distorsión a partir de $|H|$ y $\theta$.** Atenuación si $|H|$ varía con $\omega$. Retardo si $\theta$ no es lineal, o si el retardo cambia entre armónicos. Aparece en todos los apartados "¿hay distorsión?" de la hoja.
6. **Calcular el retardo $t_0=-\theta/\omega$ en fase lineal.** Hoja 1 ejercicio 3 (con $t_0=\pi/2$) y Hoja 2 ejercicio 2.4 (con $t_0=2.5\cdot10^{-6}$ s).
7. **Ancho de banda de un sistema.** Hoja 1 ejercicio 4 (con $\omega_{AB}=8\pi$), relacionado con el criterio 2 de la teoría.
8. **Simetría par/impar.** Hoja 2 ejercicio 2.4 a): coeficientes imaginarios puros implican señal impar.

### C.2 Trucos y errores habituales

- Un coeficiente negativo, como $-j$ o $-1$, añade $-\pi$ a la fase al convertir a módulo y fase.
- Identidades útiles, usadas en las soluciones: $\cos(\alpha-\pi)=-\cos\alpha$ y $-\sin(\alpha-\pi/2)=\cos\alpha$.
- La forma trigonométrica con $\frac{2}{T}$ y los coeficientes $c_n$ depende de la normalización. Las soluciones de Hoja 2 usan $a_n=c_n$ con factor $\frac2T$. Conviene revisar esa convención al examinarse.
- Al pasar de $\omega_n t+\theta_n$ a la forma $\omega_n(t-t_0)$, el retardo sale de dividir por $\omega_n$.

### C.3 Observaciones sobre el material (incoherencias y lagunas)

1. **Hoja 1, ejercicio 3, pregunta de distorsión.** No tiene respuesta escrita en el material. La respuesta derivada está en la sección B.
2. **Hoja 1, ejercicio 4.** La solución está sin desarrollar y solo hay un manuscrito con el espectro y el ancho de banda.
3. **Hoja 2, ejercicio 2.2, figura del pulso.** Dibuja un pulso positivo de anchura $2\tau$ y un bloque negativo que se extiende también $2\tau$, aunque la cota de $\tau$ solo marca la mitad. El periodo visual de la figura parece $4\tau$, mientras que el enunciado dice $T=6\tau$. La solución usa los $c_n$ y $T$ del enunciado, no la figura. Hay que tomar los $c_n$ como los datos fiables.
4. **Hoja 2, ejercicio 2.4 h).** La solución afirma que se puede dibujar el espectro en frecuencia antes del sistema porque los coeficientes "son reales positivos y negativos (no hay partes imaginarias)". Eso contradice el apartado a), que dice que los coeficientes son imaginarios puros. La descripción correcta de los coeficientes es imaginaria.
5. **Hoja 2, ejercicio 2.4, enunciado.** Pide la expresión "antes del sistema" con $n\le4$, pero la solución usa $n\le6$, porque hay 6 armónicos no nulos. La solución es la correcta.
6. **Hoja 2, ejercicio 2.3, notación.** La solución escribe $c_1=\frac14$, $c_2=\frac12$, $c_3=\frac13$, pero el enunciado del PDF aparece con los signos y las igualdades corruptos al extraer el texto. Se ha leído la imagen para confirmarlo.
7. **Teoría p. 12.** La fase aparece escrita como $|H(\omega_1)|$ en el argumento del coseno. Véase la observación A.3.1.
</content>
