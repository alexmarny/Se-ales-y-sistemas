# Preparación del examen de MATLAB

La parte de MATLAB se aprueba por separado, así que hay que **escribir código con soltura**, no solo entenderlo. Aquí tienes:

1. **Chuleta de sintaxis**, con lo que sale en las prácticas.
2. **14 ejercicios tipo examen** (M01-M14), en orden de dificultad y basados en las sesiones 1-5. La solución de cada uno está en `soluciones/`.
3. **Funciones propias** (`serie_pulsos.m`, `mi_espectro.m`, `mi_inv_espectro.m`, `producto_vector.m`) para practicar aunque no tengas las funciones oficiales.

> ✅ Todas las soluciones se han ejecutado sin errores en GNU Octave 8.4, que es compatible con MATLAB. Los resultados numéricos coinciden con las soluciones oficiales. Las **gráficas no se han podido ver** porque el servidor donde se probaron no tiene pantalla. Ejecútalas tú en MATLAB y mira que salgan bien.

> ⚠️ **Pregunta al profesor (o mira Studium):**
> - ¿Se pueden usar en el examen las funciones de las prácticas? Lo más probable es que sí, y que incluso pidan usarlas o modificarlas (la Sesión 2 pide modificar `rectangular.m`).
> - ¿Se puede consultar la documentación o los apuntes?
>
> Las funciones del profesor de las sesiones 2-5 están en [`03_Practicas_MATLAB/codigo_practicas/`](../03_Practicas_MATLAB/codigo_practicas/README.md), separadas por sesión y con sus firmas y trampas. **Practica cada ejercicio de las dos formas: con tu función y con la del profesor.**

---

## 1. Chuleta de sintaxis

### Vectores y operaciones
```matlab
t = 0:0.01:5;              % de 0 a 5 con paso 0.01
t = linspace(-5,5,1001);   % 1001 puntos entre -5 y 5
length(t), size(A)         % número de elementos / [filas columnas]
v.*z  v./z  v.^2           % ¡operaciones ELEMENTO A ELEMENTO, con punto!
sum(v), prod(v), max(v), min(v), mean(v), abs(v)
find(v > 0)                % índices que cumplen la condición
x(1)                       % el PRIMER elemento es el 1, no el 0 → coef(1) = c0
```

### Complejos
```matlab
z = 3 + 4j;                % también 3+4i
abs(z), angle(z)           % módulo y fase (rad)
real(z), imag(z), conj(z)
exp(1j*pi/3)               % forma polar
```

### Señales típicas
```matlab
f = 1 + sin(2*pi*t) + 0.5*cos(4*pi*t + pi/3);   % suma de senoides
p = V*(abs(t) <= tau/2);                          % pulso rectangular centrado
tri = V*max(1 - abs(t)/tau, 0);                   % pulso triangular (base 2*tau)
s = sin(x)./x;  s(x==0) = 1;                      % sinc DEL CURSO
% ⚠️ La función sinc() de MATLAB es sin(pi*x)/(pi*x). ¡No es la misma!
```

### Gráficas
```matlab
figure;                     % ventana nueva
plot(t, f); grid on; hold on;
stem(w, abs(coef));         % espectro de líneas (series)
stairs(ts, xq);             % señal cuantizada o retenida
subplot(2,1,1);             % 2 filas, 1 columna, gráfica 1
title('...'); xlabel('t (s)'); ylabel('f(t)'); legend('a','b');
xlim([0 10]); ylim([-1 1]);
```

### Bucles y funciones
```matlab
for n = 1:N
    f = f + (2/T)*coef(n+1)*cos(w(n+1)*t);
end
% Una función va en un fichero aparte con el MISMO nombre (serie_pulsos.m):
function [w, coef, f] = serie_pulsos(V, tau, T, N, t)
    ...
end
% Funciones anónimas, muy útiles para H(w):
H = @(w) 1 ./ (1 + 1j*w/w0);
```

### Integrales numéricas y PCM
```matlab
[w, F] = espectro(t, f, P);            % integral de Fourier (función del profe; P = periodo o duración)
[t2, f2] = inv_espectro(w, F, P);      % inversa: usa el MISMO w que dio espectro (t2 sale centrado en 0)
F = trapz(t, f.*exp(-1j*w0*t));        % lo mismo en una sola ω0 (NO está en el temario: solo para comprobar)
idx = round((x - vmin)/delta);         % nivel de cuantización
xq  = vmin + idx*delta;                % valor cuantizado
dec2bin(idx, m)                        % código binario de m bits
ceil(log2(M))                          % bits necesarios para M niveles
sound(y, fs); [y, fs] = audioread('a.wav');
spectrogram(y, hamming(L), L/2, [], fs, 'yaxis');
```

### Fórmulas que tendrás que programar
| Qué | Código |
|---|---|
| Serie del tren de pulsos | `coef = V*tau*sin(w*tau/2)./(w*tau/2)`, con `w = 2*pi*(0:N)/T` |
| Reconstrucción | `f = coef(1)/T + (2/T)*sum(coef(n)*cos(w(n)*t))` |
| Con fase | `(2/T)*abs(c)*cos(w*t + angle(c))` |
| Desplazamiento t0 | `c.*exp(-1j*w*t0)` |
| Sistema | `cs = c.*H(w)` (serie) · `G = F.*H` (transformada) |
| RC | `H = 1./(1 + 1j*w/w0)` |

---

## 2. Ejercicios tipo examen

Intenta cada uno **sin mirar la solución**, con un límite de tiempo. Después compara con `soluciones/`.

| # | Basado en | Enunciado | Tiempo |
|---|---|---|---|
| **M01** | Sesión 1 | Define z = 3+4j y muestra módulo, fase (en rad y en grados), parte real e imaginaria. Calcula e^{2πj}, log2(64) y la fase de −3 y de −2j. Crea t = 0:0.1:0.9 y halla sus filas y columnas. Con v = [1 2 3 4] y z = [5 6 7 8], calcula v.*z, v./z y v.^2. Rellena un vector 1..10 con un `for` y escribe una función `producto_vector(v)` que haga lo mismo que `prod` | 15' |
| **M02** | Sesión 2, Ej. 1 | Representa f(t) = 1 + sen(2πt) + ½cos(4πt + π/3) entre 0 y 5 s. Calcula el periodo, compruébalo en la gráfica y dibújala también sin la componente continua (`subplot`) | 10' |
| **M03** | Sesión 2, Ej. 2 | Programa `serie_pulsos(V,tau,T,N,t)` que sume la serie del tren de pulsos. Con V = 4, τ = 1, T = 2 y t ∈ [−5, 5], dibuja la serie con 5, 15, 50 y 400 armónicos. Muestra c0…c4: ¿qué armónicos se anulan y por qué? ¿Cuánto vale la continua? | 25' |
| **M04** | Sesión 2, Ej. 3 | Dibuja con `stem` el espectro en amplitud del tren (V = 4, τ = 1, 50 armónicos) para T = 2, 5 y 20 en la misma gráfica. Marca el AB = 2π/τ. ¿Qué cambia con T? | 15' |
| **M05** | Sesión 2, Ej. 4 | Tren triangular con cₙ = Vτ·sinc²(ωₙτ/2), V = 5, τ = 2, T = 5, t ∈ [−10, 10], con 5, 10 y 50 armónicos. ¿Por qué converge más rápido que el rectangular? | 15' |
| **M06** | Sesión 2 e-f, Sesión 3 1d | Forma compleja (n = −N..N) del tren (V = 4, τ = 1, T = 4), sin desplazar y retrasado t0 = 1. Dibuja las dos señales, \|cₙ\| y la fase. Demuestra numéricamente que el módulo no cambia | 20' |
| **M07** | Sesión 3 | Calcula con `espectro(t, f, P)` (la función del profesor) la integral de Fourier de un pulso aislado (V = 5, τ = 1) y compárala con la analítica Vτ·sinc(ωτ/2) para ω ∈ [−6π, 6π]. Calcula F(0) y el AB. *Extra, fuera del temario:* hazlo también con `trapz` | 20' |
| **M08** | Sesión 3, Ej. 2 | A partir de F(ω) = 5·sinc(ω/2), recupera f(t) con `[t2, f] = inv_espectro(w, F, P)` y comprueba que es un pulso de altura 5 y ancho 1. *Truco:* el `w` tiene que ser el que devuelve `espectro`; consíguelo con `[w, ~] = espectro(t, zeros(size(t)), L)` | 15' |
| **M09** | Sesión 4, Ej. 1 | Tren de pulsos (V = 2.5, τ = 1, T = 5, 50 armónicos) a través de un RC, H = 1/(1+jω/ω0), con ω0 = 4π/6, 4π y 100π. Para cada ω0, dibuja \|H\|, la fase, los espectros de entrada y salida y las señales en el tiempo. ¿En qué casos hay distorsión? | 30' |
| **M10** | Sist. básicos, Ej. 4 / Sesión 4, Ej. 2 | x(t) = cos 2πt + 0.5 sen 6πt a través de un H por tramos (\|H\| = 0.5 si \|ω\| < 4π; 0.2 hasta 8π; 0 fuera; fase −ω/4). Calcula y(t) armónico a armónico y explica qué distorsiones hay | 20' |
| **M11** | PCM (I), Ej. 2 | PCM de x = 10 sen(20πt) con paso de 0.5 V y fs = 1.25·fN. Calcula fN, M y m. Dibuja las muestras, la señal cuantizada (`stairs`) y los códigos binarios de las 3 primeras muestras | 25' |
| **M12** | Muestreo / Sesión 5 | f(t) = 10 + 8 sen 4πt + 3 cos 8πt. Muestréala a 10 Hz y a 5 Hz y reconstrúyela con interpolación sinc. Compara los errores y explica el aliasing | 25' |
| **M13** | PCM (I), Ej. 1 y 3 | Script "calculadora": a partir de los anchos de banda, el nº de señales, los niveles y la base (2 o 4), saca fN, Ts, m, τ, C y W | 15' |
| **M14** | Sesión 5, Ej. 4 | Chirp de 220 a 880 Hz en 2 s. Espectrograma con ventana Hamming y con rectangular (L = 600). Diferencias (fuga espectral, Gabor) | 15' |

### Errores típicos que penalizan
- Olvidar el **punto** en `.*`, `./` o `.^` al operar vectores.
- Usar `sinc()` de MATLAB pensando que es sen(x)/x.
- Pensar que `coef(0)` existe: los índices empiezan en 1.
- Una **división 0/0** en ω = 0, que da NaN: trátala aparte.
- Paso de `t` demasiado grande (curvas a picos) o rango de `ω` corto en la inversa.
- Dibujar un espectro complejo con `plot(w, c)`: usa `abs` y `angle`.
- No poner `figure` y machacar la gráfica anterior; no poner títulos ni ejes.
- Funciones guardadas con un nombre de fichero distinto al de la función.
