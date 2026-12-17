# Repaso final: fórmulas y recetas

Para leer **justo antes de entrar**. Las fórmulas, en la convención del curso; las recetas, paso a paso para cada tipo de ejercicio.

---

## 1. Fórmulas

### Serie de Fourier (periodo $T$)

$$\omega_n = \frac{2\pi n}{T}, \qquad c_n = \int_{-\frac{T}{2}}^{\frac{T}{2}} f(t)\thinspace e^{-j\omega_n t}\thinspace dt \quad (\text{sin } \tfrac{1}{T}), \qquad f(t) = \frac{1}{T}\sum_{n} c_n\thinspace e^{j\omega_n t}$$

$$A_n = \frac{2}{T}\lvert c_n\rvert, \qquad \text{continua} = \frac{c_0}{T}, \qquad P = \sum_{n}\left\lvert\frac{c_n}{T}\right\rvert^2$$

- $A\cos(\omega_1 t + \theta) \Rightarrow c_{\pm 1} = \frac{AT}{2}e^{\pm j\theta}$ · $\mathrm{sen}\thinspace x = \cos\left(x - \frac{\pi}{2}\right)$ · $c_{-n} = \overline{c_n}$
- Señal real: $\lvert c_n\rvert$ par, $\theta_n$ impar, con $\theta_n \in (-\pi, \pi]$

### Tren de pulsos ($V$, $\tau$, $T$, centrado)

$$c_n = V\tau\thinspace\frac{\mathrm{sen}\left(\frac{\omega_n\tau}{2}\right)}{\frac{\omega_n\tau}{2}}, \qquad c_0 = V\tau, \qquad \omega_{AB} = \frac{2\pi}{\tau}, \qquad f_{AB} = \frac{1}{\tau}$$

(ω en rad/s y f en Hz)

- Si $\frac{T}{\tau} = k$ entero → se anulan $n = k, 2k, 3k\dots$

### Transformada de Fourier

$$F(\omega) = \int_{-\infty}^{\infty} f(t)\thinspace e^{-j\omega t}\thinspace dt, \qquad F(0) = \text{área}$$

| $f(t)$ | $F(\omega)$ |
|---|---|
| Pulso centrado ($V$, $\tau$) | $V\tau\thinspace\dfrac{\mathrm{sen}\left(\frac{\omega\tau}{2}\right)}{\frac{\omega\tau}{2}}$ |
| $f(t - t_0)$ | $e^{-j\omega t_0}\thinspace F(\omega)$ |
| $f(t)\thinspace e^{j\omega_0 t}$ | $F(\omega - \omega_0)$ |
| $f(t)\cos\omega_0 t$ | $\tfrac12\left[F(\omega - \omega_0) + F(\omega + \omega_0)\right]$ |
| $\frac{df}{dt}$ | $j\omega\thinspace F(\omega)$ |

$$e^{jx} - e^{-jx} = 2j\thinspace\mathrm{sen}\thinspace x, \qquad e^{jx} + e^{-jx} = 2\cos x, \qquad \cos A\cos B = \tfrac12\left[\cos(A-B) + \cos(A+B)\right]$$

### Sistemas y RC

$$G(\omega) = H(\omega)\thinspace F(\omega), \qquad c'_n = c_n\thinspace H(\omega_n), \qquad A\cos(\omega t) \longrightarrow A\lvert H(\omega)\rvert\cos\big(\omega t + \theta(\omega)\big)$$

$$H(\omega) = \frac{1}{1 + j\frac{\omega}{\omega_0}}, \qquad \lvert H\rvert = \frac{1}{\sqrt{1 + \left(\frac{\omega}{\omega_0}\right)^2}}, \qquad \theta = -\arctan\frac{\omega}{\omega_0}, \qquad t_0 = -\frac{\theta}{\omega}$$

- **Sin distorsión:** $\lvert H\rvert = K$ y $\theta = -\omega t_0$ (lineal). **H no depende de la entrada.**

### Decibelios

$$\text{dB} = 10\log_{10}\frac{P_1}{P_2}, \qquad P\thinspace(\text{mW}) = 10^{\frac{\text{dBm}}{10}} \quad (\text{dBm respecto a } 1~\text{mW}), \qquad \frac{S}{N}~\text{lineal} = 10^{\frac{1}{10}\left(\frac{S}{N}\right)_{\text{dB}}}$$

### Muestreo, PCM y TDM

$$f_N = 2B, \qquad T_s = \frac{1}{f_s}, \qquad M = \frac{v_{\max} - v_{\min}}{\Delta} + 1 ~\to~n^m \ge M, \qquad \text{idx} = \frac{v - v_{\min}}{\Delta}$$

$$\tau = \frac{T_s}{m\thinspace N}, \qquad V_m = \frac{1}{\tau}~(\text{baudios}), \qquad C = (m\thinspace N)\log_2 n\cdot f_s = \frac{\log_2 n}{\tau}~(\text{bps})$$

$$C_{\text{Nyquist}} = 2W\log_2 n ~\Rightarrow~W = \frac{C}{2\log_2 n}, \qquad C_{\text{Shannon}} = W\log_2\left(1 + \frac{S}{N}\right), \qquad \left(\frac{S}{N}\right)_{\text{dB}} = 4{,}8 + 20\log_{10} M$$

- **1 / µs = MHz (o Mbps).** El log, **solo de $n$**.

### Modulación

$$s(t) = m(t)\cos\omega_c t ~\longrightarrow~S(\omega) = \tfrac12\left[M(\omega - \omega_c) + M(\omega + \omega_c)\right], \qquad F_{\text{OOK}} = \frac{A}{2}\left[F(\omega - \omega_c) + F(\omega + \omega_c)\right]$$

- ASK = amplitud · FSK = frecuencia · **PSK = fase (±A con la misma portadora)** · DPSK = respecto al símbolo anterior · 16-QAM = 4 bits
- Envolvente: no sirve para FSK ni PSK · Síncrona: misma frecuencia **y fase** (PLL o piloto)

---

## 2. Recetas por tipo de ejercicio

### A. Serie de Fourier de un tren de pulsos
1. $\omega_n = \frac{2\pi n}{T}$ (**sustituye T primero**).
2. Argumento: $\frac{\omega_n\tau}{2}$ en función de $n$ (p. ej. $\frac{n\pi}{3}$).
3. $c_n = V\tau\cdot\frac{\mathrm{sen}(\text{arg})}{\text{arg}}$ y **simplifica** (dividir entre $\frac{n\pi}{k}$ es multiplicar por $\frac{k}{n\pi}$).
4. $c_0 = V\tau$; continua $= \frac{c_0}{T}$.
5. AB: $\frac{2\pi}{\tau}$ rad/s y $\frac{1}{\tau}$ Hz.
6. Armónicos nulos: múltiplos de $\frac{T}{\tau}$.
7. Amplitud: $A_n = \frac{2}{T}\lvert c_n\rvert$ (≠ $c_n$: junta $n$ y $-n$ y lleva el $\frac{1}{T}$).

### B. Serie de Fourier de una suma de senoides
1. $\omega_1$ = máximo común divisor de las frecuencias → $T = \frac{2\pi}{\omega_1}$.
2. Cada término: $n = \frac{\omega}{\omega_1}$.
3. Pasa los senos a coseno: $\mathrm{sen}\thinspace x = \cos\left(x - \frac{\pi}{2}\right)$.
4. $c_0 = \text{constante}\cdot T$ · $c_n = \frac{AT}{2}e^{j\theta}$ · $c_{-n}$ = conjugado. Dalos también en binómica ($-j\pi$…).
5. Espectros: $\lvert c_n\rvert$ (par) y $\theta_n \in (-\pi, \pi]$ (impar).
6. Parseval $\sum\lvert\frac{c_n}{T}\rvert^2$ y comprobación: continua² $+ \sum\frac{A^2}{2}$.

### C. Transformada por definición (pulso no centrado)
1. $F(\omega) = \int_{a}^{b} V e^{-j\omega t}\thinspace dt$ (solo donde vale $V$).
2. Primitiva: $\frac{e^{-j\omega t}}{-j\omega}$ → $V\cdot\frac{e^{-j\omega a} - e^{-j\omega b}}{j\omega}$.
3. Saca factor común $e^{-j\omega t_c}$ con $t_c = \frac{a+b}{2}$ (el **centro**).
4. Usa $e^{jx} - e^{-jx} = 2j\thinspace\mathrm{sen}\thinspace x$ y simplifica las $j$.
5. **Comprueba:** pulso centrado $V\tau\thinspace\mathrm{sinc}$ × $e^{-j\omega t_c}$.
6. $F(0)$ = área · AB $= \frac{2\pi}{\tau}$ · $\lvert F\rvert$ no cambia; la fase gana $-\omega t_c$ (lineal).
7. Si se multiplica por $\cos\omega_0 t$: copias en $\pm\omega_0$ con **altura ½ × F(0)**.

### D. Señal periódica por una RC
1. Lista las frecuencias de la entrada (incluida la continua, $\omega = 0$).
2. Tabla: $\omega$ · $\frac{\omega}{\omega_0}$ · $\lvert H\rvert$ · $\theta$ (**ω entre ω₀, no ω**).
3. Cada término: **amplitud × |H|** y **fase + θ**.
4. Escribe $y(t)$ completa.
5. Retardos: $t_0 = -\frac{\theta}{\omega}$ para cada armónico.
6. Conclusión: distorsión de **atenuación** (|H| distinto) **y de fase** (retardos distintos; −arctan no es lineal).

### E. Muestreo y aliasing
1. $B$ = frecuencia **más alta** de la señal → $f_N = 2B$.
2. Si $f_s < f_N$ → aliasing: cada tono $f_0 > \frac{f_s}{2}$ cae en $\lvert f_s - f_0\rvert$; los de $f_0 < \frac{f_s}{2}$ se quedan. **Da los números.**
3. ¿Se mezclan o se disfrazan? → no se reconstruye.
4. Si $f_s \ge f_N$: réplicas en $k f_s \pm f_0$ (**tonos sueltos**, no bandas).
5. Paso bajo: corte **entre $B$ y la réplica más baja ($f_s - B$)**, p. ej. $\frac{f_s}{2}$.

### F. PCM/TDM
1. $f_N = 2B$ → $f_s$ (con el factor) → $T_s$ en µs.
2. $M = \frac{v_{\max} - v_{\min}}{\Delta} + 1$ → la primera potencia $n^m \ge M$ → $m$.
3. $\tau = \frac{T_s}{m N}$ (**paréntesis**) → $V_m = \frac{1}{\tau}$ baudios.
4. $C = (m N)\log_2 n\cdot f_s$ **con unidades** → $W = \frac{C}{2\log_2 n}$.
5. Cambiar de binario a cuaternario: recalcula $m$; $C$ **solo se mantiene si $n^m$ da los mismos niveles**.
6. Código de una muestra: $\text{idx} = \frac{v - v_{\min}}{\Delta}$ → binario con $m$ bits (resta 16, 8, 4, 2, 1).
7. $\left(\frac{S}{N}\right)_{\text{dB}} = 4{,}8 + 20\log_{10} M$ (**en dB**).
8. Orden del PCM: filtro antialiasing → **muestreo → cuantización → codificación** → código de línea.

### G. Modulación y FDM
1. $Z(\omega)$ con la propiedad de modulación: **½** de cada espectro en $\pm f_c$.
2. Para cada copia: **banda de dónde a dónde (con unidades)** y **altura = factor × altura original**.
3. ¿Solape? Compara el borde superior de una con el inferior de la siguiente.
4. Receptor, **etapa por etapa** (sin saltarse el pasa banda): cada copia de altura $h$ en $f_0$ × $\cos\omega_c t$ → dos copias de altura $\frac{h}{2}$ en $f_0 \pm f_c$.
5. Paso bajo (corte y ganancia): di **qué queda** (señal + colas, con su banda y su altura).
6. Conclusión: ¿se recupera? **El solape no se arregla en el receptor.**
7. Portadora mínima: $f_2 - B_2 \ge f_1 + B_1$ (mejor con banda de guarda).
8. Sincronismo de **frecuencia y fase** con **PLL** o portadora piloto.

### H. Códigos de línea
- NRZ polar: 1 = +, 0 = − · **AMI = bipolar NRZ**: 0 = 0, los 1 alternan ±V
- **Manchester: el 1 sube (−/+), el 0 baja (+/−)**
- Manchester diferencial: siempre transición a mitad; el 0 también al inicio

### I. MATLAB (lo que más se falla)

```matlab
f = w/(2*pi);   tau = Ts/(m*N);   M = (vmax - vmin)/delta + 1;
y = zeros(1, length(t));             % inicializar antes de acumular
for n = 1:length(c)
    y = y + c(n)*exp(1i*w(n)*t);     % t, NO t0 (t0 solo dentro de cn)
end
y = real(y)/T;                       % 1/T FUERA del bucle
H = 1./(1 + 1i*w/w0);   c_sal = c .* H;
spectrogram(y, hamming(L), L/2, [], fs, 'yaxis')
fprintf('%s\n', dec2bin(idx, m))
```

---

## 3. Lo que más se falla
- Paréntesis: `w/(2*pi)`, `Ts/(m*N)` · **unidades siempre** (C en kbps, S/N en dB)
- ±A con la misma portadora = **PSK** · conmutación de **mensajes** = cada nodo almacena el mensaje entero y lo reenvía
- **dBm respecto a 1 mW** · **H(ω) no depende de la entrada**
- RC: atenuación **y** fase · FDM: altura = factor × original, bandas con unidades, etapa por etapa
