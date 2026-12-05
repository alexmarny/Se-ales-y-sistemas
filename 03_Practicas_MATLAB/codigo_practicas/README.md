# Código de las prácticas

Funciones que da el profesor, ordenadas por sesión, y tus propios ejercicios.

> **Cómo usarlas:** en MATLAB, entra en la carpeta de la sesión (`cd Sesion3`) o añádela al path con `addpath('Sesion3')`. **No añadas varias sesiones a la vez:** hay funciones con el mismo nombre y versiones distintas, como `rectangular.m` en la sesión 2 y en la 3.

```
codigo_practicas/
├── Sesion2/   rectangular.m, rectangular_b.m           (versión antigua: dibujan solas en figure(1))
├── Sesion3/   rectangular.m, rectangular_b.m,           (versión nueva: devuelven t e y, no dibujan)
│              rectangular_c.m, espectro.m, inv_espectro.m
├── Sesion4/   redRC.m, H1.m…H5.m, FiltroA.m, FiltroB.m, leeraudio.m, escribiraudio.m,
│              espectro.m, inv_espectro.m, rectangular_c.m, audio1.wav
├── Sesion5/   cuantizar.m, codificar.m, decodificar.m, espectro.m, espectro_s.m, prueba.m,
│              pianoA.wav, violinA.wav
│   └── soluciones_otro_curso/   Ejercicio3.m, Ejercicio12.m, Ejercicio4.m (plantilla con huecos)
└── mis_ejercicios/   Ej1A…Ej3.m (sesiones 1-2), Sesion3_ejercicios.m
```

---

## Qué hace cada función

### Series de Fourier (sesiones 2 y 3)
| Llamada | Qué hace | Ojo |
|---|---|---|
| `[w,coef] = rectangular(V,tau,T,tmin,tmax,m)` **(Sesion2)** | Serie del tren de pulsos. Devuelve ωₙ y cₙ para n = 0…m | **Dibuja sola en `figure(1)`** y machaca lo que haya. No devuelve la señal |
| `[t,y,w,coef] = rectangular(V,tau,T,tmin,tmax,m)` **(Sesion3)** | Igual, pero **devuelve también t e y** y no dibuja | Paso de tiempo π/1000 |
| `[t,y,w,coef] = rectangular_b(V,tau,T,tmin,tmax,m,t0)` | Forma **compleja** (n = −m…m), con un **retardo t0** | `y` sale compleja: usa `real(y)`. `coef(m+1)` es c₀ |
| `[t,y,w,coef] = rectangular_c(...)` | Como `rectangular_b`, con paso π/60 | Es la que se usa en las sesiones 3 y 4 |

En todas, `coef` es **cₙ sin 1/T** (la convención del curso): c₀ = Vτ y la continua es c₀/T.

### Integral de Fourier (sesiones 3, 4 y 5)
| Llamada | Qué hace | Ojo |
|---|---|---|
| `[w,F] = espectro(t,x,P)` | Integral de Fourier numérica (con FFT) de la señal x(t). **P = periodo** de la señal; si no es periódica, usa la duración total | `t` con paso uniforme. Devuelve ω en rad/s, de −ω_max a ω_max |
| `[t,f] = inv_espectro(w,F,P)` | Transformada inversa: de F(ω) a f(t) | Usa **el mismo `w` que dio `espectro`**. `t` sale centrado en 0 |
| `[f,P] = espectro_s(y,fs)` (Sesion5) | Espectro de **potencia** de un audio | Eje en **Hz**, no rad/s |

### Sistemas (sesión 4)
| Llamada | Qué hace |
|---|---|
| `H = redRC(w,w0)` | Red RC: H = 1/(1 + jω/ω₀). ω₀ es el AB a −3 dB |
| `H1(w)` | Solo atenúa (0.7): **sin distorsión** |
| `H2(w)` | sen(ω/20): **distorsión de atenuación** |
| `H3(w)` | e^{−j0.1ω}: retardo puro, fase lineal: **sin distorsión** |
| `H4(w)` | e^{−j0.005ω³}: fase no lineal: **distorsión de retardo** |
| `H5(w)` | H2·H4: **las dos distorsiones** |
| `FiltroA(w)` / `FiltroB(w)` | Butterworth de orden 8: paso bajo a 5000 rad/s / paso alto a 30000 rad/s (necesita el *Signal Processing Toolbox*) |
| `[t,y,tfin] = leeraudio('audio1.wav')` | Lee un audio y devuelve t, la señal (fila) y la duración |
| `escribiraudio('salida.wav',y)` | Guarda un audio a 44100 Hz |

**Esquema típico de la sesión 4:** `[w,F] = espectro(t,x,P);` → `G = F.*redRC(w,w0);` → `[t2,g] = inv_espectro(w,G,P);`

### PCM (sesión 5)
| Llamada | Qué hace | Ojo |
|---|---|---|
| `[q,ind] = cuantizar(s,vmin,vmax,n)` | Cuantiza con **2ⁿ niveles** (**n = bits**, no niveles) entre vmin y vmax. Devuelve la señal cuantizada y el índice de nivel | **Dibuja sola** con `plot(q)`. Necesita el *Communications Toolbox* (`quantiz`) |
| `c = codificar(ind,n,b)` | Pasa cada índice a **n dígitos en base b** (2 binaria, 3 ternaria, 4 cuaternaria) y los pone en fila | Necesita `de2bi` (*Communications Toolbox*) |
| `q = decodificar(c,n,b,vmin,vmax)` | Lo contrario: de los dígitos a la señal cuantizada | Usa los mismos n, b, vmin y vmax |

---

## Avisos sobre `Sesion5/soluciones_otro_curso/`
Son soluciones de otro curso (2022). **No las copies sin revisarlas**, porque tienen errores:
- `vmax = 0; vmin = 0;` → con eso Δ = 0 y `cuantizar` falla. Hay que poner `vmax = max(y); vmin = min(y);`.
- `Ejercicio12.m`, al final: `plot(f,abs(F))` usa `f` (la frecuencia del La, un número) en vez de `w`.
- `Ejercicio12.m` calcula los pulsos con `log2(2^m)/log2(b)`, pero `codificar` usa n = m dígitos en base b. Solo coincide cuando b = 2.
- `Ejercicio4.m` es una plantilla con huecos (`f_ini=`, `L=....`): es el M14.

## Avisos sobre `mis_ejercicios/Sesion3_ejercicios.m`
- Se ha añadido la línea `[w,F1] = espectro(t,y,T);` en el apartado 1b: sin ella, `w` y `F1` no existían y el script daba error.
- Comprobado en Octave (sin gráficas): AB = 2π rad/s, c₀ = 5, continua 0.625, error de la inversa ≈ 1e−14, y el AB del triángulo es 2π/τ para τ = 0.5, 1, 2 y 4.
