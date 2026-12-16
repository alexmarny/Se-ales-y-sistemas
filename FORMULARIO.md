# Formulario: Señales y Sistemas

Las fórmulas siguen **la convención del material del curso**.

---

## Tema 2a: Señales y Fourier

**Senoide:** $f = \dfrac{1}{T}$ · $\omega = 2\pi f = \dfrac{2\pi}{T}$ · $\lambda = \dfrac{v}{f}$

**Complejos:**

$$z = a + jb = \lvert z\rvert e^{j\theta}, \qquad \lvert z\rvert = \sqrt{a^2+b^2}, \qquad \theta = \arctan\frac{b}{a}~~(\pm\pi \text{ si } a<0)$$

$$e^{jx} = \cos x + j\thinspace\mathrm{sen}\thinspace x, \qquad \cos x = \frac{e^{jx}+e^{-jx}}{2}, \qquad \mathrm{sen}\thinspace x = \frac{e^{jx}-e^{-jx}}{2j}$$

### Serie de Fourier (señales periódicas, periodo $T$)

- $\omega_n = \dfrac{2\pi n}{T}$ (separación entre armónicos: $\tfrac{2\pi}{T}$)
- **Compleja** (¡$c_n$ sin $\tfrac{1}{T}$!):

$$f(t) = \frac{1}{T}\sum_{n=-\infty}^{\infty} c_n\thinspace e^{j\omega_n t}, \qquad \boxed{c_n = \int_{-\frac{T}{2}}^{\frac{T}{2}} f(t)\thinspace e^{-j\omega_n t}\thinspace dt}$$

- **Trigonométrica:**

$$f(t) = \frac{a_0}{T} + \frac{2}{T}\sum_{n=1}^{\infty}\left(a_n\cos\omega_n t + b_n\thinspace\mathrm{sen}\thinspace\omega_n t\right), \qquad a_n = \int_T f\cos\omega_n t\thinspace dt, \quad b_n = \int_T f\thinspace\mathrm{sen}\thinspace\omega_n t\thinspace dt$$

- **Solo cosenos:**

$$f(t) = \frac{c_0}{T} + \frac{2}{T}\sum_{n=1}^{\infty}\lvert c_n\rvert\cos(\omega_n t + \theta_n), \qquad c_n = a_n - j b_n = \lvert c_n\rvert e^{j\theta_n}$$

- **Amplitud del armónico $n$ $= \dfrac{2}{T}\lvert c_n\rvert$** · **Continua $= \dfrac{c_0}{T}$** · $c_0$ = área de un periodo
- $\cos\omega_1 t \Rightarrow c_1 = c_{-1} = \dfrac{T}{2}$ · $\mathrm{sen}\thinspace\omega_1 t \Rightarrow c_1 = -j\dfrac{T}{2},~c_{-1} = +j\dfrac{T}{2}$ · $A\cos(\omega_1 t+\theta) \Rightarrow c_1 = \dfrac{AT}{2}e^{j\theta}$
- Señal real: $\lvert c_n\rvert$ par y $\theta_n$ impar ($c_{-n} = \overline{c_n}$)
- **Parseval (potencia media):**

$$P = \sum_{n=-\infty}^{\infty}\left\lvert\frac{c_n}{T}\right\rvert^2$$

### Tren de pulsos rectangulares ($V$, $\tau$, $T$, centrado)

$$\boxed{c_n = V\tau\thinspace\frac{\mathrm{sen}\left(\frac{\omega_n\tau}{2}\right)}{\frac{\omega_n\tau}{2}} = V\tau\thinspace\mathrm{sinc}\negthinspace\left(\frac{\omega_n\tau}{2}\right)}, \qquad c_0 = V\tau, \qquad \text{continua} = \frac{V\tau}{T}$$

- **Ancho de banda (primer cero):** $\omega_{AB} = \dfrac{2\pi}{\tau}$ rad/s, $f_{AB} = \dfrac{1}{\tau}$ Hz
- Si $\tfrac{T}{\tau} = k$ es entero, se anulan los armónicos $n = k, 2k, 3k, \dots$
- $\tau$ pequeño → AB grande (relación inversa). $T$ grande → armónicos más juntos (tiende a continuo)
- Fase: $0$ si $c_n > 0$ y $\pm\pi$ si $c_n < 0$
- **Tren triangular (base $2\tau$):** $c_n = V\tau\thinspace\mathrm{sinc}^2\negthinspace\left(\dfrac{\omega_n\tau}{2}\right)$

### Ancho de banda

- **Criterio 1:** de $0$ al primer cero del espectro (o de la envolvente). Si nunca se anula, hasta la mitad de potencia ($\lvert H\rvert = 0{,}707$)
- **Criterio 2 (banda limitada):** $f_{\max} - f_{\min}$

### Integral (transformada) de Fourier

$$\boxed{F(\omega) = \int_{-\infty}^{\infty} f(t)\thinspace e^{-j\omega t}\thinspace dt}, \qquad f(t) = \frac{1}{2\pi}\int_{-\infty}^{\infty} F(\omega)\thinspace e^{j\omega t}\thinspace d\omega$$

- **Pulso rectangular ($V$, $\tau$):** $F(\omega) = V\tau\thinspace\dfrac{\mathrm{sen}\left(\frac{\omega\tau}{2}\right)}{\frac{\omega\tau}{2}}$ · $F(0) = V\tau$ = área · $\omega_{AB} = \dfrac{2\pi}{\tau}$
- **Triángulo (base $-\tau \dots \tau$, pico $V$):** $F(\omega) = V\tau\left[\dfrac{\mathrm{sen}\left(\frac{\omega\tau}{2}\right)}{\frac{\omega\tau}{2}}\right]^2$
- **Pulso cosenoidal:** $F(\omega) = \dfrac{2V\tau}{\pi}\cdot\dfrac{\cos\left(\frac{\omega\tau}{2}\right)}{1 - \left(\frac{\omega\tau}{\pi}\right)^2}$
- **Gaussiana:** $V e^{-\frac{t^2}{2\tau^2}} \thickspace\longrightarrow\thickspace \sqrt{2\pi}\thinspace V\tau\thinspace e^{-\frac{\tau^2\omega^2}{2}}$
- **Atajo:** $F(\omega)$ = el $c_n$ de la versión periódica cambiando $\omega_n$ por $\omega$

| Propiedad | $f(t)$ | $F(\omega)$ |
|---|---|---|
| Linealidad | $a f_1 + b f_2$ | $a F_1 + b F_2$ |
| Escalado | $f\left(\tfrac{t}{a}\right)$ | $a\thinspace F(a\omega)$ |
| Derivada | $\dfrac{df}{dt}$ | $j\omega\thinspace F(\omega)$ |
| Integral | $\displaystyle\int f\thinspace dt$ | $\dfrac{F(\omega)}{j\omega}$ |
| Desplazamiento en el tiempo | $f(t - t_0)$ | $e^{-j\omega t_0}\thinspace F(\omega)$ |
| Desplazamiento en frecuencia | $f(t)\thinspace e^{j\omega_0 t}$ | $F(\omega - \omega_0)$ |
| Modulación | $f(t)\cos\omega_0 t$ | $\tfrac12\left[F(\omega-\omega_0) + F(\omega+\omega_0)\right]$ |

- $f$ par → $F$ real y par · $f$ impar → $F$ imaginaria pura e impar · $\lvert F\rvert$ siempre par y $\theta$ siempre impar
- $F(0) = \int f\thinspace dt$ (área; el área negativa resta)
- Para series vale lo mismo cambiando $\omega$ por $\omega_n$

---

## Tema 2b: Sistemas lineales e invariantes

$$\boxed{G(\omega) = H(\omega)\thinspace F(\omega)}, \qquad H(\omega) = \lvert H(\omega)\rvert\thinspace e^{j\theta(\omega)} \quad (\lvert H\rvert \text{ par},~\theta \text{ impar})$$

- **Respuesta a una senoide** (a cada armónico por separado, y se suma):

$$A\cos(\omega_1 t) \thickspace\longrightarrow\thickspace A\thinspace\lvert H(\omega_1)\rvert\cos\big(\omega_1 t + \theta(\omega_1)\big)$$

- **Señal periódica:** $c'_n = c_n\thinspace H(\omega_n)$ → $\lvert c'_n\rvert = \lvert c_n\rvert\thinspace\lvert H(\omega_n)\rvert$, $\theta'_n = \theta_n + \theta(\omega_n)$
- **Red RC** ($\omega_0 = \tfrac{1}{RC}$):

$$H(\omega) = \frac{1}{1 + j\omega RC} = \frac{1}{1 + j\frac{\omega}{\omega_0}}, \qquad \lvert H\rvert = \frac{1}{\sqrt{1 + \left(\frac{\omega}{\omega_0}\right)^2}}, \qquad \theta = -\arctan\frac{\omega}{\omega_0}~\text{(no lineal)}$$

  $\lvert H(\omega_0)\rvert = 0{,}707$ ($-3$ dB). **$H$ depende solo del sistema, no de la entrada.**
- **Sin distorsión:** $\lvert H\rvert = K$ constante y $\theta(\omega) = -\omega t_0$ (fase lineal) → $g(t) = K f(t - t_0)$. **Retardo:** $t_0 = -\dfrac{\theta(\omega)}{\omega}$
- **Distorsión de atenuación:** $\lvert H\rvert$ distinto para cada armónico. **Distorsión de retardo o fase:** $\theta$ no lineal (cada armónico con un $t_0$ distinto)
- AB de la señal ≪ AB del sistema → poca distorsión. AB de la señal > AB del sistema → salida muy distorsionada
- **Decibelios:**

$$\text{dB} = 10\log_{10}\frac{P_1}{P_2}, \qquad \text{dBm} = 10\log_{10}\frac{P}{1~\text{mW}} \thickspace\Rightarrow\thickspace \boxed{P\thinspace(\text{mW}) = 10^{\frac{\text{dBm}}{10}}}, \qquad \text{dBW} = 10\log_{10}\frac{P}{1~\text{W}}$$

  $0$ dBm $= 1$ mW · $10$ dBm $= 10$ mW · $20$ dBm $= 100$ mW · ganancia en amplitud: $20\log_{10}\lvert H\rvert$
- Canal binario ideal: $C = 2W$

---

## Tema 3: Medios de transmisión

- **Atenuación:** $A_{\text{dB}} = 10\log_{10}\dfrac{P_{\text{recibida}}}{P_{\text{enviada}}}$ (sale negativa). $-3$ dB = mitad de potencia; $-6$ dB = un cuarto
- Ejemplo de cable: $-3$ dB cada 20 m → $A(x) = -3\thinspace\dfrac{x}{20}$ dB
- **Pérdida de retorno:** $RL = 10\log_{10}\dfrac{P_{\text{incidente}}}{P_{\text{reflejada}}}$
- **S/N:** $\left(\tfrac{S}{N}\right)_{\text{dB}} = 10\log_{10}\tfrac{S}{N} = S_{\text{dB}} - N_{\text{dB}}$
- **ACR-N:** $\text{ACR-N}_{\text{dB}} = A_{\text{dB}} - \text{NEXT}_{\text{dB}}$. El **AB del cable** es la $f$ a la que ACR-N $= 0$ dB (baja con la longitud)
- NEXT es siempre más fuerte que FEXT; ambos crecen con la longitud y la frecuencia
- **Fibra:** reflexión total si $n_1 > n_2$ y $\varphi > \varphi_c$, con $\mathrm{sen}\thinspace\varphi_c = \dfrac{n_2}{n_1}$. Con $0{,}3$ dB/km, mitad de potencia a 10 km
- **Dispersión modal** (solo multimodo): $v_{\max} \approx \dfrac{\text{MHz·km}}{\text{distancia}}$. La cromática depende de $\lambda$
- $\lambda = \tfrac{c}{f}$ · radio 30 MHz–1 GHz · microondas 1–300 GHz · infrarrojo $3\cdot10^{11}$–$2\cdot10^{14}$ Hz

---

## Tema 4: Comunicación digital

### Muestreo, TDM y PCM

- **Nyquist:** $f_c \ge 2B$ · $f_N = 2B$ · $T_N = \dfrac{1}{2B}$ · $T = \dfrac{1}{f_c}$ (con varias señales, $B$ = el mayor)
- Si $f_c < 2B$ hay **aliasing**. Reconstrucción con un filtro paso bajo
- El espectro muestreado son réplicas de $F$ en $\pm f_c, \pm 2f_c, \dots$
- **TDM con $N$ señales:** $\tau = \tfrac{T}{N}$ · AB $\approx \tfrac{1}{\tau}$ (multiplicado por $N$)
- **Niveles** (redondeado por exceso a una potencia de $n$):

$$M = \frac{v_{\max} - v_{\min}}{\Delta} + 1, \qquad M = n^m$$

  ($n$ = estados por pulso: 2 binario, 3 ternario, 4 cuaternario; $m$ = pulsos por muestra)
- **Duración del pulso:** $\boxed{\tau = \dfrac{T_s}{m\thinspace N}}$ · AB de la señal codificada $\approx \tfrac{1}{\tau}$
- **Capacidad del PCM/TDM** (el log, **solo de $n$**):

$$\boxed{C = (m\thinspace N)\thinspace\log_2 n\thickspace f_s = \frac{\log_2 n}{\tau}}$$

- **S/N de cuantización (apuntes):** $\left(\tfrac{S}{N}\right)_{\text{dB}} = 4{,}8 + 20\log_{10} M$
- Ejemplo de los apuntes: 10 canales, $f_c = 8$ kHz → $T = 125~\mu$s, $\tau = 12{,}5~\mu$s (PAM: 80 kHz); 8 niveles → 3 bits → $4{,}2~\mu$s → unos 240 kHz

### Velocidades y capacidad

- **Velocidad de modulación:** $V_m = \dfrac{1}{\tau}$ (baudios) · RZ tiene el doble de baudios que NRZ, con los mismos bps
- **Velocidad de transmisión:** $V_t = V_m\log_2 n = \dfrac{\log_2 n}{\tau}$ (bps)
- $V_t > V_{td} > V_{rtd}$ · $V_{rtd} = \varepsilon\thinspace V_{td}$
- **Nyquist (canal ideal):** $C = 2W\log_2 n \thickspace\Rightarrow\thickspace W = \dfrac{C}{2\log_2 n}$
- **Shannon (canal real):** $C = W\log_2\negthinspace\left(1 + \dfrac{S}{N}\right)$, con $\tfrac{S}{N}$ **lineal** $= 10^{\frac{1}{10}\left(\frac{S}{N}\right)_{\text{dB}}}$
- Ejemplo ADSL: 40 dB → $10^4$; $W = 2{,}2$ MHz → $C \approx 29{,}2$ Mbps

### Códigos de línea (resumen)

| Código | Regla | DC | Sincronismo | Detecta errores |
|---|---|---|---|---|
| Unipolar NRZ | 1 = $+V$, 0 = 0 | Sí | Mala | No |
| Polar NRZ | 1 = $+V$, 0 = $-V$ | Menor | Mala | No |
| AMI (bipolar NRZ) | 0 = 0, 1 = $\pm V$ alternos | ≈ 0 | Buena en los 1 | Sí (violación) |
| Polar RZ | Pulso que vuelve a 0 a mitad del bit | Menor | Buena | No (más AB) |
| Manchester | 1 = subida a mitad, 0 = bajada a mitad | Polar ≈ 0 | Reloj incluido | No (más AB) |
| Manchester diferencial | 0 = transición al inicio, 1 = sin ella; siempre transición a mitad | Polar ≈ 0 | Sí | Inmune a la inversión |
| NRZ-I | 1 = cambio de estado, 0 = sin cambio | | | Inmune a la inversión |
| PAM4 / PAM16 | 2 / 4 bits por símbolo | | | Más sensibles al ruido |
| 4B3T | 4 bits → 3 símbolos ternarios | Controlada | Sí | AB −25 % |
| 3B4B | 3 bits → 4 binarios | → 0 | Sí | |

**Asíncrona:** START + 8 bits de datos + paridad + 1-2 STOP, poco eficiente. **Síncrona:** bloques de unos 1500 B, con el reloj en la codificación (Manchester); más eficiente.

### Tema 5: modulación (canales analógicos)

- **AM / ASK / OOK** ($\times A$ si la portadora tiene amplitud $A$; **el AB se duplica**: $2\pi B \to 4\pi B$):

$$s(t) = m(t)\cos(\omega_c t) \thickspace\longrightarrow\thickspace \boxed{S(\omega) = \tfrac12\left[M(\omega - \omega_c) + M(\omega + \omega_c)\right]}$$

- **Trigonometría:**

$$\cos A\cos B = \tfrac12\left[\cos(B - A) + \cos(B + A)\right], \qquad \cos^2 A = \tfrac12\left[1 + \cos 2A\right]$$

- **Demodulación síncrona:** $\times\cos(\omega_c t)$ **igual y en fase** → $\tfrac12 f(t)$ + parte en $2\omega_c$ → paso bajo → $\times 2$. Sincronismo: portadora piloto o PLL
- **Envolvente:** no lineal + paso bajo, barata; **no sirve para FSK ni PSK**
- ASK: amplitud · OOK: 0 = sin portadora · FSK: frecuencia · PSK: fase (BPSK 0°/180°; DPSK respecto al símbolo anterior) · **QAM:** dos portadoras a 90°; 16-QAM = 4 bits/símbolo
- $\lambda = \tfrac{c}{f}$ (antena $\propto \lambda$) · FM: 88-108 MHz, 100 canales de 180 kHz + 20 kHz de guarda · TV: 8 MHz por canal

---

## Tema 6: Seminario de audio

- Señal **no estacionaria** (música, voz) → **STFT/espectrograma**: Fourier por ventanas de longitud $L$, solapadas **al menos el 50 %**
- **Fuga espectral:** la ventana rectangular corta de golpe → discontinuidades → lóbulos laterales altos (sinc). **Hamming** atenúa los extremos → menos fuga
- **Gabor:** ventana **corta** → buena resolución en **tiempo**, mala en frecuencia; ventana **larga** → al revés
- Impulso → espectro plano (excita todas las frecuencias) · Huella digital = constelación de picos del espectrograma · Chirp ascendente = línea que sube

---

## ⚠️ Lo que más se falla (repásalo antes de entrar)

- **Paréntesis:** `f = w/(2*pi)` · `tau = Ts/(m*N)` · `M = (vmax - vmin)/delta + 1` · comparación entre paréntesis: `V*(abs(t) <= tau/2)`
- **Síntesis:** en la exponencial va **$t$**; $t_0$ solo dentro de $c_n$ ($e^{-j\omega_n t_0}$). Inicializa antes de acumular y el $\tfrac{1}{T}$ fuera del bucle. `zeros(1, 2*m+1)`. Funciones locales **al final**
- **Manchester polar:** **el 1 sube ($-~+$), el 0 baja ($+~-$)**; cada casilla, un $+$ y un $-$. **AMI = bipolar NRZ**
- **$\pm A$ con la misma portadora = PSK** (no ASK). $F_{\text{OOK}}(\omega) = \dfrac{A}{2}\left[F(\omega-\omega_c) + F(\omega+\omega_c)\right]$
- **Conmutación:** circuitos = camino dedicado · mensajes = cada nodo almacena el mensaje entero y lo reenvía · paquetes = trozos por rutas distintas
- **Asíncrona** = START + datos + paridad + STOP por carácter · **Síncrona** = bloques con STX/ETX
- Cifrado y compresión = **presentación** · 16-QAM = **4 bits** · AB del cable: **ACR-N = 0 dB** · **dBm respecto a 1 mW**
- **$H(\omega)$ es única para cada sistema y no depende de la entrada**
- **RC:** distorsión de **atenuación y de fase** ($-\arctan$ no es lineal)
- **FDM:** altura de la copia = factor × altura original · bandas de dónde a dónde, con unidades · sigue la señal etapa por etapa (sin saltarte el pasa banda) · **el solape no se arregla en el receptor**
