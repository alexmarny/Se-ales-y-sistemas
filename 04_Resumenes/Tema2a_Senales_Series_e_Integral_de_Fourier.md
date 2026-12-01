# Tema 2 (parte a): Señales y Sistemas. Notas de estudio

**Fuente:** `01_Teoria/Tema2_Senales_y_Sistemas/tema2_a.pdf` (51 páginas, 2º Ing. Informática, USAL).
**Método:** texto completo extraído con `pdftotext`; fórmulas, figuras y tablas verificadas en imagen (renderizado a 70 ppp). El número de página es el de la diapositiva (coincide con el número de página del PDF).

---

## Índice de contenidos

| Apartado (tal como aparece) | Páginas |
|---|---|
| Portada e índice | 1–2 |
| Clasificación de las señales | 3–10 |
| Señales en el dominio del tiempo y de la frecuencia | 11–14 |
| Repaso números complejos | 15–16 |
| Señales en el dominio de la frecuencia: Serie de Fourier | 17–20 |
| Espectros (amplitud, fase, frecuencia) | 21–23 |
| Ancho de banda | 24–25 |
| Tren de pulsos rectangulares | 26–33 |
| Consideraciones de potencia (Parseval) | 34 |
| Integral de Fourier | 35–42 |
| Integral de Fourier: propiedades | 44–48 |
| Propiedades análogas para series de Fourier | 48 |
| Integral de Fourier: otros ejemplos | 49 |
| Cálculo numérico de la integral de Fourier | 50 |
| Aplicaciones de la integral y series de Fourier | 51 |

> El índice del propio tema (diapositiva 2) lista también los apartados de la parte b (sistemas lineales, función de transferencia, espectro y ancho de banda de un sistema, teorema de respuesta lineal, perturbaciones). **Esos apartados no están en este PDF**, así que no se resumen aquí.

---

## 1. Clasificación de las señales (pp. 3–10)

**Idea general.** La información se codifica en mensajes que se traducen en señales para transmitirse por un medio físico. La naturaleza de la señal depende del medio.

- **Según su naturaleza:**
  - Eléctricas (voltajes/intensidades): medio, cables conductores.
  - Electromagnéticas (ondas): radio, wifi, satélite; medio libre o guías de onda.
  - Ópticas (pulsos luminosos): fibra óptica.
- **Representación:** función dependiente del tiempo $f(t)$ que describe la variación de la magnitud física.
- **Según el número de valores de la función:**
  - *Digitales:* número finito de valores, con saltos abruptos. Ej.: binarias (“1” = V voltios, “0” = 0 V), cuaternarias (4 niveles).
  - *Analógicas:* número infinito de valores, gráfica suave y continua. Ej.: señal telefónica.
- **Según los valores que pueda tomar el tiempo:**
  - *Continuas:* definidas para todo $t \in \mathbb{R}$.
  - *Discretas:* definidas solo en instantes discretos (conjunto finito o infinito).
- **Según se repita su forma de onda:**
  - *Periódicas:* caracterizadas por el período $T$ (segundos), tiempo hasta que la forma de onda se repite.
  - *No periódicas.*

**Senoidal pura** (caso particular): se caracteriza por
- Amplitud $A$: valor máximo en valor absoluto (se usa amplitud pico; unidades V si es eléctrica).
- Periodo $T$ (s).
- Frecuencia:
  $$f = \frac{1}{T}\quad[\text{Hz}=\text{s}^{-1}]$$
- Frecuencia angular:
  $$\omega = \frac{2\pi}{T}\quad[\text{rad/s}]$$
- Fase $\theta$: desplazamiento respecto a una señal de referencia (en radianes).

Ejemplo de la diapositiva 8: $f(t)=A\cos(\omega t)=A\cos(2\pi\cdot 6\,t)$, con $f=6$ Hz, periodo $1/6$ s, fase cero.

Ejemplo de la diapositiva 9: tres senoides de igual frecuencia y amplitud con fases $0$, $+\pi/2$ y $+\pi$:
$$f_1(t)=A\sin(\omega t),\qquad f_2(t)=A\sin\!\left(\omega t+\tfrac{\pi}{2}\right)=f_1\!\left(t+\tfrac{T}{4}\right)$$
Por tener fase $+\pi/2$, $f_2$ está **adelantada** un tiempo $T/4$ respecto a $f_1$. Se propone comprobar que $f_3(t)=A\sin(\omega t+\pi)$ está adelantada $T/2$ respecto a $f_1$.

**Longitud de onda** (p. 10): distancia que una señal simple recorre en un periodo. Depende de la frecuencia (o del periodo) y del medio. Por ejemplo, $c = 3\cdot10^{8}$ m/s en el vacío, menor en el aire y aún menor en un cable. La relación del apunte (texto) es
$$\lambda = v\cdot T = \frac{v}{f}$$
donde $v$ es la velocidad de propagación en el medio.

---

## 2. Señales en el dominio del tiempo y de la frecuencia (pp. 11–14)

- **Dominio del tiempo:** la variable independiente es $t$; muestra cómo varía la señal con el tiempo.
- **Dominio de la frecuencia:** la variable independiente es $\omega$ (rad/s) o $f$ (Hz). Representa amplitud y fase en función de la frecuencia, por lo que en general hacen falta **dos gráficas** (amplitud y fase).

**Ejemplo 1 (p. 11):** armónico $f(t)=V\cos(\omega_0 t)$, con $V$ de amplitud, $f=2$ Hz y fase 0. El apunte lo representa en el dominio del tiempo y de la frecuencia (espectro de amplitud $V$ en el armónico).

**Ejemplo 2 (p. 12):** $f(t)=A_1\cos(\omega_1 t)+A_3\cos(\omega_3 t+\pi)$, con $\omega_1=2\pi$, $\omega_3=6\pi$, $A_1=1$, $A_3=1/3$ y fases $0$ y $\pi$. En el dominio de la frecuencia (eje en Hz): línea de amplitud 1 en 1 Hz y línea de amplitud 1/3 en 3 Hz. No se representa la fase “por brevedad”.

**Ejemplo 3 (p. 13):** igual que el 2 pero con un término constante $A_0=1$ ($\omega_0=0$). Texto del apunte: $f(t)=A_0+A_1\cos(\omega_1 t)+A_3\cos(\omega_3 t+\pi)$, con $A_0=1$, $A_1=1$, $A_3=1/3$. (Esta página se renderizó pero se leyó solo por texto; los valores son los del texto.)

**Pregunta que motiva la serie (p. 14):** si cualquier señal puede formarse sumando cosenos, ¿cuál es su representación en frecuencia? → **Series de Fourier.**

---

## 3. Repaso de números complejos (pp. 15–16)

- Unidad imaginaria: $j=\sqrt{-1}$.
- Forma binómica: $z = a + bj$ ($a$ parte real, $b$ parte imaginaria).
- Forma polar: $z = r\,e^{j\varphi}$ ($r=|z|$ módulo, $\varphi=\arg(z)$ fase o argumento).
- Relaciones:
  $$r=\sqrt{a^2+b^2},\qquad \varphi=\arg(z)=\arctan\frac{b}{a}$$
- Euler:
  $$e^{j\varphi}=\cos\varphi+j\sin\varphi$$
  $$\cos x=\frac{e^{jx}+e^{-jx}}{2},\qquad \sin x=\frac{e^{jx}-e^{-jx}}{2j}$$

**Operaciones en forma polar** ($z_1=r_1e^{j\varphi_1}$, $z_2=r_2e^{j\varphi_2}$):
$$z_1\cdot z_2=r_1r_2\,e^{j(\varphi_1+\varphi_2)},\qquad \frac{z_1}{z_2}=\frac{r_1}{r_2}\,e^{j(\varphi_1-\varphi_2)}$$

**Operaciones en forma binómica:**
- Suma: $(a+bj)+(c+dj)=(a+c)+(b+d)j$
- Producto: $(a+bj)(c+dj)=(ac-bd)+(bc+ad)j$

**Fases especiales:**
- Real positivo: $\varphi=0$.
- Real negativo: $\varphi=\pi$ o $-\pi$.
- Imaginario puro positivo: $\varphi=\pi/2$.
- Imaginario puro negativo: $\varphi=-\pi/2$.

---

## 4. Serie de Fourier (pp. 17–20)

**Idea.** Una señal periódica continua de periodo $T$ se descompone en suma (infinita) de senoides puras con amplitudes y frecuencias distintas.

### 4.1 Forma trigonométrica (senos y cosenos), p. 17

$$f(t)=\frac{a_0}{T}+\frac{2}{T}\sum_{n=1}^{\infty}\left(a_n\cos\omega_n t+b_n\sin\omega_n t\right),\qquad \omega_n=\frac{2\pi}{T}\,n,\quad n=1,2,3,\dots$$

$$a_n=\int_{-T/2}^{T/2} f(t)\cos(\omega_n t)\,dt,\qquad b_n=\int_{-T/2}^{T/2} f(t)\sin(\omega_n t)\,dt$$

- $\omega_n$: frecuencia angular del armónico $n$.
- Cada término del sumatorio es un **armónico**. El armónico $n=1$ es el **fundamental**: $f_1(t)=\frac{2}{T}\left(a_1\cos\omega_1 t+b_1\sin\omega_1 t\right)$.
- El término $a_0/T$ (armónico $n=0$) es el **nivel de continua** o componente de continua. Es un valor constante que se superpone al resto.

### 4.2 Forma trigonométrica solo con cosenos, p. 18

$$f(t)=\frac{a_0}{T}+\frac{2}{T}\sum_{n=1}^{\infty}|c_n|\cos(\omega_n t+\theta_n)$$

Donde (complejo $c_n$):
$$c_n\equiv a_n-jb_n=|c_n|\,e^{j\theta_n}$$
$$|c_n|=\sqrt{a_n^2+b_n^2},\qquad \angle c_n=\arctan\!\left(-\frac{b_n}{a_n}\right)\equiv\theta_n$$

- Los $c_n$ son los **coeficientes de la serie de Fourier**. Multiplicados por $2/T$ dan las **amplitudes de los armónicos**.
- Armónico fundamental: $f_1(t)=\frac{2}{T}|c_1|\cos(\omega_1 t+\theta_1)$.

### 4.3 Ejemplo (p. 19): $T=1$

Coeficientes no nulos:
$$c_0=1,\qquad c_1=|c_1|e^{j\theta_1}=1\cdot e^{j\pi/2},\qquad c_2=|c_2|e^{j\theta_2}=\tfrac12\,e^{j\pi}$$
Frecuencias: $\omega_n=\frac{2\pi}{1}n$, es decir, $\omega_1=2\pi$, $\omega_2=4\pi$.

$$f(t)=1+2\left(\cos\!\left(2\pi t+\tfrac{\pi}{2}\right)+\tfrac12\cos(2\cdot2\pi t+\pi)\right)=1+2\cos\!\left(2\pi t+\tfrac{\pi}{2}\right)+\tfrac12\cos\!\left(4\pi t+\pi\right)$$

Solo hay dos armónicos no nulos, más el nivel de continua.

### 4.4 Forma compleja, p. 20

$$f(t)=\frac{1}{T}\sum_{n=-\infty}^{\infty}c_n\,e^{j\omega_n t},\qquad c_n=\int_{-T/2}^{T/2} f(t)\,e^{-j\omega_n t}\,dt,\qquad \omega_n=\frac{2\pi}{T}n$$

- Nota: en esta notación, $c_n$ **no** lleva el factor $1/T$ (el $1/T$ está en la síntesis), por lo que $c_0=\int f\,dt$ y el nivel de continua es $c_0/T$.
- Los términos con $n<0$ aparecen matemáticamente, pero no tienen sentido físico como señales reales.

**Ejemplo (p. 20):** periodo $T=2$, dos coeficientes no nulos $c_{-1}$ y $c_1$:
$$f(t)=\frac12\left(e^{-j\pi/4}\,e^{-j\frac{2\pi}{2}t}+e^{j\pi/4}\,e^{j\frac{2\pi}{2}t}\right)$$
Por tanto $c_{\pm1}=e^{\pm j\pi/4}$ con $\omega_1=\pi$. Para el lector: agrupando, $f(t)=\cos(\pi t+\pi/4)$ (simplificación propia, no está en el apunte). Solo hay un armónico.

---

## 5. Espectros (pp. 21–23)

- **Espectro en amplitud:** gráfica de $|c_n|$ frente a la frecuencia (Hz o rad/s). Hay que tener $f(t)$ en forma de serie de Fourier. El cuadrado del espectro en amplitud mide la potencia media disipada en una resistencia de 1 Ω por cada frecuencia.
- **Espectro en fase:** gráfica de $\angle c_n=\theta_n$ frente a la frecuencia.
- **Espectro en frecuencia:** gráfica conjunta de amplitud y fase. En general **no** se puede dibujar en 2D cuando $c_n$ tiene parte real e imaginaria no nulas. Casos en que sí se puede:
  - $c_n$ real positivo: $c_n=a_n$; el espectro en frecuencia coincide con el de amplitud (fase 0).
  - $c_n$ real positivo y negativo: la fase se indica con el signo; ya no coincide con el de amplitud.
  - $c_n$ imaginario puro: $c_n=-jb_n\Rightarrow jc_n=b_n$; se dibuja $jc_n$ frente a la frecuencia y coincide con el espectro en amplitud.

**Ejemplo (pp. 21–22),** para $f(t)=1+2\cos\!\left(2\pi t+\tfrac{\pi}{2}\right)+\tfrac12\cos(4\pi t+\pi)$, $T=1$:
- Espectro en amplitud: $|c_0|=1$ (continua), $|c_1|=1$ en $2\pi$, $|c_2|=\tfrac12$ en $4\pi$.
- Espectro en fase: $\angle c_1=\pi/2$ en $2\pi$, $\angle c_2=\pi$ en $4\pi$.

---

## 6. Ancho de banda (pp. 24–25)

**Definición:** intervalo de frecuencias donde se concentra la mayor parte de la potencia de la señal. Fuera de él, la potencia es pequeña o nula. Es una medida de la dispersión en frecuencia.

**Señal de banda limitada:** ocupa un intervalo finito de frecuencias y no tiene componentes fuera de él.

**Criterio 1º** (señales que no son de banda limitada): el AB va de 0 hasta el **primer paso por cero del espectro en amplitud**.
- Si el espectro no pasa nunca por cero: de 0 hasta la frecuencia donde la potencia cae a la mitad.
- Si el espectro es discreto (señal periódica): el primer cruce por cero se refiere a la menor frecuencia donde se anula la **envolvente** del espectro.

**Criterio 2º** (señales de banda limitada): AB = frecuencia más alta − frecuencia más baja contenidas en la señal.

**Ejemplos del apunte:**
- Señal periódica con muchas frecuencias entre 1000 y 5000 Hz: banda limitada, criterio 2º. AB = 4000 Hz.
- Pulsos rectangulares periódicos: frecuencias desde 0 hasta infinito, criterio 1º.
- Voz humana: frecuencias entre 200 Hz y 15000 Hz → AB = 15000 − 200 = **14800 Hz** (criterio 2º).
- Emisora FM (Radio 1 de RNE, 94.5 MHz) con canal de 150 kHz: frecuencias entre 94.425 MHz y 94.575 MHz (criterio 2º). Se estudia en el tema 5.

---

## 7. Tren de pulsos rectangulares (pp. 26–33)

**Definición (p. 26):** tren de pulsos de amplitud $V$, duración $\tau$ y periodo $T$, centrado en $t=0$.

Definición en un periodo (p. 27), verificada en imagen:
$$f(t)=\begin{cases}V & \text{si } 0<|t|\le \tau/2\\ 0 & \text{si } \tau/2<|t|\le T/2\end{cases}$$

Serie de Fourier (p. 26): $f(t)=\dfrac{a_0}{T}+\dfrac{2}{T}\sum_{n=1}^\infty |c_n|\cos(\omega_n t+\theta_n)$, con $\omega_n=\dfrac{2\pi}{T}n$. Hay que determinar $c_0$ y $c_n$ (módulo y fase).

### 7.1 Cálculo de $c_n$ (p. 27), paso a paso

Se sustituye $f(t)$ en $c_n=\int_{-T/2}^{T/2} f(t)e^{-j\omega_n t}\,dt$. Solo contribuye el intervalo $|t|\le\tau/2$:

$$c_n=\int_{-\tau/2}^{\tau/2}V e^{-j\omega_n t}\,dt=\left.\frac{V e^{-j\omega_n t}}{-j\omega_n}\right|_{-\tau/2}^{\tau/2}=V\,\frac{e^{-j\omega_n\tau/2}-e^{j\omega_n\tau/2}}{-j\omega_n}$$

$$=V\,\frac{2j\sin\!\left(\omega_n\frac{\tau}{2}\right)}{j\omega_n}=V\tau\,\frac{\sin\!\left(\omega_n\frac{\tau}{2}\right)}{\omega_n\frac{\tau}{2}}$$

Dado que $\omega_n\tau/2$ aparece en el denominador, el resultado se escribe con la **función sinc**:

$$\boxed{\,c_n=V\tau\,\frac{\sin\!\left(\omega_n\frac{\tau}{2}\right)}{\omega_n\frac{\tau}{2}}=V\tau\,\operatorname{sinc}\!\left(\omega_n\frac{\tau}{2}\right)\,}$$

**Función sinc** (p. 28):
$$\operatorname{sinc}(x)=\frac{\sin x}{x}$$
- Tiende a 0 cuando $x\to\pm\infty$.
- Tiende a 1 cuando $x\to0$; en $x=0$ hay indeterminación y se redefine $\operatorname{sinc}(0)=1$.
- Por eso $c_0=V\tau$ (valor de $c_n$ en $n=0$).

Interpretación: el nivel de continua es $c_0/T=V\tau/T$, es decir, $V$ multiplicado por el ciclo de trabajo $\tau/T$.

### 7.2 Espectro del tren de pulsos (pp. 29–30)

- Espectro **discreto** (la señal es periódica), con **infinitos** valores.
- Es la función sinc muestreada en $\omega_n=n\,2\pi/T$. La envolvente discontinua es solo una ayuda gráfica.
- Espectro en amplitud: $|c_n|=V\tau\,|\operatorname{sinc}(\omega_n\tau/2)|$, todos positivos.
- Espectro en fase: $\theta_n=0$ si $c_n>0$ y $\theta_n=\pm\pi$ si $c_n<0$. Se elige $\pm\pi$ para guardar la simetría impar.
- Los armónicos de los lóbulos negativos se dibujan hacia abajo en el espectro en frecuencia.

### 7.3 Consideraciones (pp. 32–33)

- Los armónicos están en múltiplos de $\omega_0=2\pi/T$, separados $2\pi/T$ rad/s.
- Al aumentar la frecuencia, disminuye la amplitud; la energía se concentra en frecuencias bajas.
- Si $T$ disminuye (más pulsos por segundo): aumenta la separación entre armónicos. Variación más rápida = componentes de mayor frecuencia.
- Si $T$ aumenta: los armónicos se juntan y el espectro se aproxima a continuo.
- **Influencia de $\tau$ en el AB** ($\omega_{AB}=2\pi/\tau$):
  - $\tau$ disminuye → AB aumenta (relación inversa entre ancho del pulso y dispersión en frecuencia).
  - $\tau$ aumenta → AB disminuye; el contenido se concentra en torno a cero.

### 7.4 Ancho de banda del tren de pulsos (p. 31)

Criterio 1º: primer paso por cero del espectro, resolviendo $c_n=0$ y despejando $\omega_n$:
$$\omega_{AB}=\frac{2\pi}{\tau}\quad(\text{rad/s})$$
Según la señal, puede coincidir o no con un armónico exacto.

---

## 8. Consideraciones de potencia (p. 34)

**Circuito DC** (R = 1 Ω): $P=VI=\dfrac{V^2}{R}=V^2$.

**Señal exponencial compleja** (un único armónico), $V(t)=c\,e^{j\omega t}$:
$$P(t)=|V(t)|^2,\qquad \overline{P}=\frac{1}{T}\int_0^T|V(t)|^2\,dt=|c|^2$$

**Señal periódica general**, con $V(t)=\dfrac{1}{T}\sum_{n=-\infty}^{\infty}c_n e^{j\omega_n t}$ (verificado en imagen):
$$\boxed{\,\overline{P}=\sum_{n=-\infty}^{\infty}\left|\frac{c_n}{T}\right|^2\,}$$

- La potencia media disipada es proporcional a la suma de los coeficientes de la serie al cuadrado.
- **Teorema de Parseval (señales periódicas):** la potencia de la señal aplicada a una resistencia de 1 Ω es la suma de las potencias de cada componente de frecuencia (armónico).
- Coherencia de la notación: con $c_n=\int f e^{-j\omega_n t}dt$ y $f=\frac1T\sum c_n e^{j\omega_n t}$, $c_n/T$ es el coeficiente exponencial “real” y la potencia es la suma de sus módulos al cuadrado.
- El apunte **no** trata la energía de señales no periódicas ni un Parseval para la transformada de Fourier.

---

## 9. Integral de Fourier (pp. 35–42)

### 9.1 Idea (pp. 35–36)

- Cualquier función definida en un intervalo de $T$ segundos puede desarrollarse en serie de Fourier de periodo $T$ si se repite artificialmente fuera de ese intervalo.
- Al aumentar $T$ hasta infinito, la serie se convierte en la **integral de Fourier**.

**Deducción (pp. 36–37):** la separación entre armónicos consecutivos es
$$\Delta\omega_n=\omega_n-\omega_{n-1}=\frac{2\pi}{T}\quad\Rightarrow\quad\frac{1}{T}=\frac{\Delta\omega_n}{2\pi}$$
Sustituyendo en la serie:
$$f(t)=\frac{1}{T}\sum_n c_n e^{j\omega_n t}=\frac{1}{2\pi}\sum_n c_n e^{j\omega_n t}\,\Delta\omega_n$$
Cuando $T\to\infty$, $\Delta\omega\to0$, el sumatorio pasa a integral y $c_n$ pasa a $F(\omega)$.

### 9.2 Par de transformadas (p. 37 y p. 43), verificado en imagen

$$\boxed{\,F(\omega)=\int_{-\infty}^{\infty}f(t)\,e^{-j\omega t}\,dt\,}\qquad\text{(directa, integral de Fourier / transformada de Fourier)}$$

$$\boxed{\,f(t)=\frac{1}{2\pi}\int_{-\infty}^{\infty}F(\omega)\,e^{j\omega t}\,d\omega\,}\qquad\text{(inversa)}$$

Notación de par: $f(t)\overset{\mathcal F}{\longleftrightarrow}F(\omega)$, o $\mathcal{F}\{f(t)\}=F(\omega)$.

| Señales periódicas | Señales no periódicas |
|---|---|
| $\Delta\omega_n=2\pi/T$ | $\Delta\omega\to0$ (con $T\to\infty$) |
| $\omega_n$ discreta | $\omega$ continua (infinitos armónicos) |
| Espectro discreto | Espectro continuo |
| $f(t)=\frac1T\sum c_n e^{j\omega_n t}$ | $f(t)=\frac{1}{2\pi}\int F(\omega)e^{j\omega t}d\omega$ |
| $c_n=\int_{-T/2}^{T/2}f(t)e^{-j\omega_n t}dt$ | $F(\omega)=\int_{-\infty}^{\infty}f(t)e^{-j\omega t}dt$ |

### 9.3 Espectros continuos (p. 38)

$$F(\omega)=|F(\omega)|\,e^{j\theta(\omega)}$$

- Espectro en amplitud: $|F(\omega)|$ frente a la frecuencia.
- Espectro en fase: $\theta(\omega)$ frente a la frecuencia.
- Espectro en frecuencia: solo se dibuja si $F(\omega)$ es real pura o imaginaria pura (en el caso imaginario, se dibuja $jF(\omega)$).
- Las definiciones de espectro y de ancho de banda son las mismas que en periódicas, con espectros continuos.

---

## 10. Pulso rectangular (pp. 39–42)

- El pulso rectangular se ve como un tren de pulsos cuando $T\to\infty$ (p. 39).
- Resultado: la transformada es la función sinc, pero **continua**. $\operatorname{sinc}(0)=1$.

**Cálculo directo (p. 40), verificado en imagen:**
$$F(\omega)=\int_{-\infty}^{\infty}f(t)e^{-j\omega t}dt=\int_{-\tau/2}^{\tau/2}Ve^{-j\omega t}dt=\frac{V}{-j\omega}\left[e^{-j\omega\tau/2}-e^{j\omega\tau/2}\right]=V\tau\,\frac{\sin(\omega\tau/2)}{\omega\tau/2}$$

**Atajo (p. 40):** si ya se conoce $c_n$ de la versión periódica, basta sustituir $\omega_n$ por $\omega$ continua:
$$c_n=V\tau\,\frac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}\quad\longrightarrow\quad F(\omega)=V\tau\,\frac{\sin(\omega\tau/2)}{\omega\tau/2}$$
El atajo vale para cualquier señal de la que se conozcan los $c_n$ de su versión periódica.

**Espectros (p. 41):**
- Espectro en frecuencia: real, puede dibujarse en un solo gráfico.
- Espectro en amplitud: $|F(\omega)|$ con lóbulo principal en $\omega=0$ y ceros en $\omega=2\pi n/\tau$.
- Espectro en fase: $\theta(\omega)$ toma $0$ o $\pm\pi$ (cambios de signo en los ceros).

**Ancho de banda (p. 42), criterio 1º:**
$$\omega_{AB}=\frac{2\pi}{\tau}\ \text{rad/s},\qquad f_{AB}=\frac{1}{\tau}\ \text{Hz}$$
Se obtiene resolviendo $F(\omega)=0$ y despejando $\omega$.
- Relación inversa tiempo-frecuencia: si $\tau$ disminuye, el espectro se expande según $1/\tau$.

**Componente de continua (p. 42):**
$$F(0)=V\tau\cdot\operatorname{sinc}(0)=V\tau\quad(\text{coincide con el área del pulso: }V\cdot\tau)$$

---

## 11. Propiedades de la integral de Fourier (pp. 44–48)

Todas verificadas en imagen (pp. 46–47).

| Propiedad | Señal | Transformada |
|---|---|---|
| **Linealidad** (p. 44) | $a f_1(t)+b f_2(t)$ | $aF_1(\omega)+bF_2(\omega)$ |
| **Escalado (relación tiempo-frecuencia)** (p. 46) | $f(t/a)$ | $a\,F(a\omega)$ |
| **Derivada** (p. 46) | $\dfrac{df}{dt}$ | $j\omega F(\omega)$ |
| **Integral** (p. 46) | $\displaystyle\int f(t)\,dt$ | $\dfrac{F(\omega)}{j\omega}$ |
| **Desplazamiento en el tiempo** (p. 46) | $f(t-t_0)$ | $e^{-j\omega t_0}F(\omega)$ |
| **Desplazamiento en frecuencia** (p. 47) | $f(t)e^{j\omega_0 t}$ | $F(\omega-\omega_0)$ |
| **Modulación** (p. 47) | $f(t)\cos\omega_0 t$ | $\dfrac{F(\omega-\omega_0)+F(\omega+\omega_0)}{2}$ |

**Notas de las propiedades:**
- **Componente de continua y área (p. 44):** $F(0)=\int f(t)\,dt$, es decir, el área bajo la curva. El área negativa cuenta negativa. Ejemplo 1 (pulso rectangular): $F(0)=V\tau$. Ejemplo 2 (dos rectángulos $+V\tau$ y $-V\tau$): $F(0)=0$.
- **Par/impar (p. 45):**
  - $f(t)=f(-t)$ (par) ⟹ $F(\omega)$ es real pura y par.
  - $f(-t)=-f(t)$ (impar) ⟹ $F(\omega)$ es imaginaria pura e impar.
  - Para cualquier $f(t)$: $|F(\omega)|$ es **par** y $\theta(\omega)$ es **impar**.
- **Relación inversa tiempo-frecuencia (p. 46):** si se estrechan los pulsos, sube el AB (ms → µs pasa de kHz a MHz).
- **Desplazamiento temporal, ejemplo (p. 47):** pulso centrado con $F(\omega)$ conocida. Para el pulso retrasado $\tau/2$: $f_1(t)=f(t-\tau/2)$, $F_1(\omega)=F(\omega)e^{-j\omega\tau/2}$. Para el adelantado $\tau/2$: $f_2(t)=f(t+\tau/2)$, $F_2(\omega)=F(\omega)e^{+j\omega\tau/2}$.
- **Modulación (p. 47):** multiplicar por $\cos\omega_0 t$ desplaza el espectro a $\pm\omega_0$ y lo reduce a la mitad de amplitud en cada copia.

**Series de Fourier (p. 48):** todas las propiedades anteriores valen para series sustituyendo $\omega$ por $\omega_n$. Por ejemplo, $f(t-t_0)\leftrightarrow e^{-j\omega_n t_0}c_n$.
- La componente de continua de una señal **periódica** ($c_0$) coincide con el área bajo la curva de **un único periodo**.
- Ejemplo del apunte: tren de pulsos, $c_0=V\tau$ = área de un periodo ($V\cdot\tau$).

---

## 12. Otros ejemplos de transformadas (p. 49), verificados en imagen

**Pulso triangular** (base $[-\tau,\tau]$, pico $V$):
$$f(t)=\begin{cases}V\left(\frac{t}{\tau}+1\right) & -\tau\le t\le 0\\[2pt] V\left(-\frac{t}{\tau}+1\right) & 0\le t\le\tau\end{cases}\qquad F(\omega)=(V\tau)\left[\frac{\sin(\omega\tau/2)}{\omega\tau/2}\right]^2$$

**Pulso cosenoidal** (soporte $|t|\le\tau/2$):
$$f(t)=\begin{cases}V\cos\!\left(\dfrac{\pi t}{\tau}\right) & |t|\le\tau/2\\[2pt] 0 & \text{en otro caso}\end{cases}\qquad F(\omega)=\frac{2V\tau}{\pi}\,\frac{\cos(\omega\tau/2)}{1-\left(\frac{\omega\tau}{\pi}\right)^2}$$

**Pulso gaussiano:**
$$f(t)=V\,e^{-t^2/(2\tau^2)},\qquad F(\omega)=\sqrt{2\pi}\,V\tau\,e^{-\tau^2\omega^2/2}$$

*Nota:* el texto extraído del PDF pone $2\pi$ en lugar de $\sqrt{2\pi}$ en la gaussiana; la imagen de la diapositiva muestra $\sqrt{2\pi}$, que es el resultado correcto.

---

## 13. Cálculo numérico de la integral de Fourier (p. 50)

- Se puede calcular la integral de Fourier (espectros, AB, componente de continua…) de forma numérica a partir de muestras $x_k$ ($k=1\dots N$) tomadas experimentalmente, sin resolver $F(\omega)$ analíticamente.
- Esquema: señal en el tiempo (p. ej. audio) → muestreo → secuencia discreta → analizador de espectros (transformada discreta) → espectro.
- En MATLAB se usa la función `[w,F]=espectro(t,y)` (según el apunte).

## 14. Aplicaciones (p. 51)

Transmisión en redes y telefonía; análisis y tratamiento de audio; procesamiento de imágenes; análisis de señales eléctricas; aplicaciones médicas (ECG, EEG); procesamiento digital de señales (DSP).

---

## Ejemplos resueltos de los apuntes

**E1. Tren de pulsos: coeficientes y espectro** (pp. 26–31)
- *Enunciado:* tren de amplitud $V$, duración $\tau$, periodo $T$, centrado en $t=0$.
- *Pasos:* (1) definir $f(t)=V$ para $|t|\le\tau/2$ y $0$ en el resto del periodo; (2) $c_n=\int_{-\tau/2}^{\tau/2}Ve^{-j\omega_n t}dt$; (3) integrar y simplificar con Euler; (4) identificar sinc.
- *Resultado:* $c_n=V\tau\,\dfrac{\sin(\omega_n\tau/2)}{\omega_n\tau/2}$, $c_0=V\tau$, $\omega_n=2\pi n/T$.
- *Espectro:* discreto, envolvente sinc, primer cero en $\omega=2\pi/\tau$ (AB, criterio 1º).

**E2. Pulso rectangular no periódico** (pp. 39–42)
- *Enunciado:* pulso $V$ con duración $\tau$ centrado en $0$.
- *Resultado:* $F(\omega)=V\tau\,\dfrac{\sin(\omega\tau/2)}{\omega\tau/2}$, $F(0)=V\tau$ (área), $\omega_{AB}=2\pi/\tau$, $f_{AB}=1/\tau$.
- *Atajo:* sustituir $\omega_n\to\omega$ en $c_n$ del tren de pulsos.

**E3. Serie de un armónico y de dos armónicos** (pp. 19–22)
- *Enunciado:* $c_0=1$, $c_1=e^{j\pi/2}$, $c_2=\tfrac12 e^{j\pi}$, $T=1$.
- *Resultado:* $f(t)=1+2\cos(2\pi t+\pi/2)+\tfrac12\cos(4\pi t+\pi)$. Espectro en amplitud: $1$ en $2\pi$, $\tfrac12$ en $4\pi$. Espectro en fase: $\pi/2$ en $2\pi$, $\pi$ en $4\pi$.

**E4. Serie compleja con $c_{\pm1}$** (p. 20)
- *Enunciado:* $T=2$, $c_{-1}=e^{-j\pi/4}$, $c_1=e^{j\pi/4}$.
- *Resultado:* $f(t)=\tfrac12\left(e^{-j\pi/4}e^{-j\pi t}+e^{j\pi/4}e^{j\pi t}\right)$ (un solo armónico, $\omega_1=\pi$).

**E5. Señal con dos cosenos, en el dominio del tiempo y de la frecuencia** (p. 12)
- *Enunciado:* $f(t)=\cos(2\pi t)+\tfrac13\cos(6\pi t+\pi)$.
- *Resultado:* líneas en 1 Hz (amplitud 1) y 3 Hz (amplitud 1/3).

**E6. Ancho de banda** (pp. 24–25)
- *Voz humana* 200–15000 Hz: AB = 14800 Hz (criterio 2º).
- *Canal FM* de 150 kHz: frecuencias entre 94.425 y 94.575 MHz (criterio 2º).

**E7. Propiedad de desplazamiento** (p. 47)
- *Enunciado:* conocida $F(\omega)$ del pulso centrado, hallar $F_1$ y $F_2$ de los pulsos desplazados $\tau/2$.
- *Resultado:* $F_1=F(\omega)e^{-j\omega\tau/2}$ (retrasado), $F_2=F(\omega)e^{+j\omega\tau/2}$ (adelantado).

**E8. Modulación** (p. 47)
- *Enunciado:* $f_m(t)=f(t)\cos\omega_0 t$.
- *Resultado:* $F_m(\omega)=\dfrac{F(\omega-\omega_0)}{2}+\dfrac{F(\omega+\omega_0)}{2}$.

**E9. Componente de continua** (p. 44)
- Pulso rectangular: $F(0)=V\tau$ (área del rectángulo).
- Dos rectángulos de signos opuestos ($+V\tau$ y $-V\tau$): $F(0)=0$.

---

## Probable en examen

Los siguientes tipos de pregunta se deducen directamente del material:

1. **Coeficientes de Fourier de un tren de pulsos.** Calcular $c_n$ (y $c_0$) a partir de $V$, $\tau$, $T$; expresarlo con sinc; ser capaz de **derivarlo** paso a paso.
2. **Espectros de una señal dada en forma de serie.** Dibujar espectro en amplitud, en fase y en frecuencia. Usar las reglas de los casos particulares (real, imaginario puro).
3. **Paso de forma trigonométrica a exponencial y viceversa.** Relaciones $c_n=a_n-jb_n=|c_n|e^{j\theta_n}$, $|c_n|=\sqrt{a_n^2+b_n^2}$, $\theta_n=\arctan(-b_n/a_n)$, y las fórmulas de Euler.
4. **Ancho de banda.** Aplicar criterio 1º (primer cruce por cero) y criterio 2º (banda limitada, máximo − mínimo). Para el tren de pulsos y el pulso rectangular: $2\pi/\tau$ rad/s y $1/\tau$ Hz.
5. **Transformada de un pulso rectangular** por definición o por el atajo del tren de pulsos.
6. **Propiedades de la transformada:** linealidad, derivada, integral, desplazamiento en tiempo y en frecuencia, modulación, escalado. Aplicarlas a pulsos desplazados o modulados.
7. **Simetría:** señal par/impar y su efecto en $F(\omega)$ (real/imaginaria, espectro de amplitud par y de fase impar).
8. **Componente de continua** como área bajo la curva (en periódicas, área de un periodo).
9. **Potencia media con Parseval:** $\overline{P}=\sum_n|c_n/T|^2$ para señales periódicas, o $|c|^2$ para un único armónico.
10. **Cálculo cualitativo de la relación tiempo-frecuencia:** si $\tau$ disminuye, AB aumenta; si $T$ aumenta, el espectro se hace más denso.
11. **Clasificación de señales y parámetros de una senoide:** $f=1/T$, $\omega=2\pi/T$, desfase, adelanto/retraso de $T/4$ o $T/2$, longitud de onda $\lambda=v/f$.
12. **Números complejos:** forma binómica ↔ polar, producto y cociente en polar, fase de números reales e imaginarios puros.

---

## Discrepancias y avisos sobre el material

- **Gaussiana:** la diapositiva 49 tiene $F(\omega)=\sqrt{2\pi}\,V\tau\,e^{-\tau^2\omega^2/2}$; el texto extraído trae `2π`. Vale la de la imagen.
- **Parseval (p. 34):** la fórmula es $\sum|c_n/T|^2$ porque el apunte define $V(t)=\frac1T\sum c_n e^{j\omega_n t}$ con $c_n$ sin el $1/T$. Si en clase se usa $f=\sum c_n e^{j\omega_n t}$, la fórmula cambia a $\sum|c_n|^2$. Conviene tener clara la convención.
- **Ejemplo de la p. 20:** $c_{\pm1}$ se leen de la diapositiva. La simplificación a $\cos(\pi t+\pi/4)$ es de estas notas, no del apunte.
- **Ejemplo 3 (p. 13):** se leyó solo el texto; la diapositiva no se verificó en imagen.
- **Longitud de onda (p. 10):** la fórmula $\lambda=v\cdot T$ viene del texto; la diapositiva usa símbolos corruptos.
- Las diapositivas 2, 14, 16, 25, 33, 43, 46 son índices, transiciones o texto ya cubierto arriba. No aportan fórmulas nuevas.
