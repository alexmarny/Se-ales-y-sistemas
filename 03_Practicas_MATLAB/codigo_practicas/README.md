# Código de las prácticas

Funciones que da el profesor, organizadas por sesión, y tus ejercicios.

> **Trabaja dentro de la carpeta de la sesión** (`cd Sesion3`, etc.). Hay funciones con el mismo nombre en varias carpetas (`rectangular.m`, `espectro.m`…). Si añades varias carpetas al path a la vez, MATLAB usará la primera que encuentre.

| Carpeta | Contenido |
|---|---|
| `mis_ejercicios/` | Tus scripts de las sesiones 1-2 (`Ej1A.m`…`Ej3.m`). Usan la versión de `rectangular` de `Sesion2/` |
| `Sesion2/` | `rectangular.m` y `rectangular_b.m`, **versión antigua**: devuelven solo `[w, coef]` y **dibujan siempre en `figure(1)`** |
| `Sesion3/` | `rectangular.m`, `rectangular_b.m` y `rectangular_c.m`, **versión nueva**: devuelven `[t, y, w, coef]` y **no dibujan**. También `espectro.m` e `inv_espectro.m` |
| `Sesion4/` | `redRC.m`, `H1.m`…`H5.m`, `FiltroA.m`, `FiltroB.m`, `leeraudio.m`, `escribiraudio.m`, `audio1.wav` + copias de `espectro`, `inv_espectro` y `rectangular_c` |
| `Sesion5/` | `cuantizar.m`, `codificar.m`, `decodificar.m`, `espectro.m`, `espectro_s.m`, `prueba.m`, `pianoA.wav`, `violinA.wav` |
| `Sesion5/soluciones_otro_curso/` | `Ejercicio12.m`, `Ejercicio3.m` y `Ejercicio4.m` (plantilla con huecos). **Tienen errores**: mira abajo |

## Firmas y trampas

| Función | Uso | Cuidado con |
|---|---|---|
| `rectangular` (nueva) | `[t,y,w,coef] = rectangular(V,tau,T,tmin,tmax,m)` | Crea ella el vector `t` (paso π/1000). `coef(1)` es c₀; n = 0…m. No dibuja |
| `rectangular_b` / `rectangular_c` | `[t,y,w,coef] = rectangular_c(V,tau,T,tmin,tmax,m,t0)` | Forma **compleja**: n = −m…m, así que **c₀ está en `coef(m+1)`**. `y` sale compleja: dibuja `real(y)`. `rectangular_c` usa un paso grande (π/60) para que `espectro` vaya rápido |
| `espectro` | `[w,F] = espectro(t,x,P)` | P es el **periodo**. Para una señal no periódica, usa la duración total. `F` es compleja: dibuja `abs(F)` |
| `inv_espectro` | `[t,f] = inv_espectro(w,F,P)` | Usa **el mismo `w`** que devolvió `espectro` |
| `redRC` | `H = redRC(w, w0)` | H = 1/(1 + jω/ω₀), con ω₀ = AB a −3 dB |
| `H1`…`H5` | `H = H1(w)` | H1 solo atenúa · H2 distorsión de atenuación · H3 solo retardo · H4 distorsión de fase · H5 las dos |
| `FiltroA` / `FiltroB` | `H = FiltroA(w)` | Butterworth de orden 8: paso bajo a 5000 rad/s / paso alto a 30000 rad/s. Necesitan la Signal Processing Toolbox |
| `leeraudio` | `[t,y,tfin] = leeraudio('audio1.wav')` | Devuelve `y` como fila |
| `cuantizar` | `[q,ind] = cuantizar(y,vmin,vmax,n)` | **n = nº de bits** (2ⁿ niveles), no nº de niveles. Hace un `plot(q)` por dentro. Necesita la Communications Toolbox (`quantiz`) |
| `codificar` | `c = codificar(ind,n,b)` | b = base (2 binario, 3 ternario, 4 cuaternario). Usa `de2bi` (Communications Toolbox) |
| `decodificar` | `q = decodificar(c,n,b,vmin,vmax)` | Usa `bi2de` |
| `espectro_s` | `[f,P] = espectro_s(y,fs)` | Devuelve frecuencia en **Hz** y **potencia** \|Y\|²/n, no la F de `espectro` |

## Errores en `Sesion5/soluciones_otro_curso/`

No son tuyos ni del profesor: son de otro curso. Úsalos solo como referencia.

- `vmax = 0; vmin = 0;` → el paso de cuantización sale 0. Hay que poner el máximo y el mínimo de la señal (`max(y)`, `min(y)`).
- `Ejercicio12.m`, al final: `plot(f, abs(F))` usa `f` (la frecuencia del La, un número) en lugar de `w`.
- `Ejercicio4.m` es una plantilla con huecos (`f_ini=`, `L=....`): no se ejecuta tal cual.
