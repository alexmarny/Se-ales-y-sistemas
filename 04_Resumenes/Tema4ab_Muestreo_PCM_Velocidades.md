# Tema 4 - Sistemas de comunicación digital (notas de estudio)

Fuente: `01_Teoria/Tema4_Comunicacion_digital/tema4_a.pdf` (PCM, muestreo, PAM, TDM) y `tema4_b.pdf` (velocidades, capacidad, sincronización).
Páginas de las notas = páginas impresas en cada PDF.

---

## PARTE A: tema4_a.pdf (25 págs.)

### Índice de contenidos (aprox.)
| Apartado | Páginas |
|---|---|
| Introducción (ventajas, tipos de señal, PCM como A/D) | 2-4 |
| Muestreo: proceso de muestreo | 5 |
| Muestreo: teorema de Nyquist, espectro, reconstrucción, ejemplo voz | 6-10 |
| PAM (modulación por amplitud de pulsos) | 11 |
| Multiplexión por división del tiempo (TDM) | 12-15 |
| PCM: intro, cuantización, ruido de cuantización, codificación | 16-21 |
| PCM: ejemplo completo con 10 canales | 22-25 |
| "Sincronización" y "Métodos de codificación" | Aparecen en el índice de la página 1 (la sincronización está en tema4_b, ver Parte B). **Los "Métodos de codificación" (NRZ, RZ, Manchester, etc.) no aparecen desarrollados en estos PDFs.** |

### 1. Introducción (págs. 2-4)
- **Ventajas digitales**: procesado digital (compresión, reconocimiento de habla, filtrado); codificación eficiente (ruido, ancho de banda, encriptación); uso de **repetidores regenerativos** que eliminan ruido y regeneran la señal sin distorsionarla.
- **Tipos de señal**: digitales por naturaleza (generadas por ordenador) -> solo necesitan codificación de línea; analógicas (voz, música, TV, telemetría) -> necesitan **PCM** y después codificación de línea.
- **Pasos de la conversión A/D (PCM)**:
  1. **Muestreo periódico**: tomar el valor de la señal en instantes periódicos.
  2. **Cuantización**: pasar las muestras a amplitudes discretas.
  3. **Codificación**: convertir los niveles discretos en una señal digital física (binaria, ternaria, cuaternaria; unipolar, bipolar...).
- Pág. 4: esquema general PCM (figura de Huidobro, 2014): muestreo -> secuencia de valores -> codificación binaria (p. ej. 000000010, 00000000, 10000011...) -> señal digital.

### 2. Muestreo de señales (págs. 5-10)

**Proceso de muestreo (pág. 5)**
- Se muestrea f(t) de forma periódica a velocidad f_c (frecuencia de muestreo) obteniendo f_s(t).
- Muestreo ideal: τ -> 0 (muestras puntuales). En la práctica τ es muy pequeño pero apreciable.
- Ecuaciones/definiciones:
  - $T = \dfrac{1}{f_c}$ : periodo de muestreo [s]
  - $f_c$ : velocidad de muestreo [muestras/s = Hz]
  - $\tau$ : tiempo que el interruptor permanece conectado a f(t) [s]

**Teorema de Nyquist (págs. 6-7)**
- Señal de banda limitada a $B$ Hz (sin componentes por encima de B).
- Si
$$f_c \ge 2B$$
no se pierde información y f(t) es reconstruible a partir de f_s(t).
- **Velocidad de Nyquist**: $f_N = 2B$ muestras/s.
- **Periodo de muestreo de Nyquist**: $T_N = \dfrac{1}{2B}$ s.
- Demostración: $f_s(t) = f(t)\cdot S(t)$, donde $S(t)$ es un tren de pulsos de amplitud 1 (función de conmutación) de ancho $\tau$ y periodo $T=1/f_c$ (pág. 7, verificado en imagen).

**Espectro de la señal muestreada (pág. 8)**
- $F_s(f)$ = espectro de f(t) centrado en el origen + réplicas desplazadas en múltiplos de $f_c$ (ponderadas, amplitud decreciente).
- Réplicas centradas en $\pm f_c, \pm 2f_c, \dots$ con bandas $\pm B$ alrededor.

**Reconstrucción (pág. 9)**
- Se recupera f(t) con un **filtro paso bajo** de corte muy abrupto que deje pasar solo F(ω).
- Si $f_c$ es baja, las réplicas se solapan -> **aliasing** (distorsión por interferencia de colas espectrales): imposible recuperar f(t).

**Demostración / límite (pág. 10)**
- El solapamiento se evita cuando $B = f_c - B \Rightarrow f_c = 2B$ (frecuencia de muestreo de Nyquist).
- En la práctica se muestrea por encima de Nyquist para: asegurar separación sin solapamiento y simplificar el filtrado.

**Ejemplo: voz telefónica (pág. 10)**
- Ancho de banda de la voz = 3,1 kHz -> Nyquist = 2·3,1 = 6,2 kHz.
- Se usa $f_c = 8$ kHz (cumple Nyquist) -> el receptor oye bien la voz.
- Nota: en la pág. 22 el mismo tipo de señal aparece con A.B = 3,2 kHz (inconsistencia menor entre diapositivas; usar el dato del problema).

### 3. Modulación por amplitud de pulsos (PAM) (pág. 11)
- El tren periódico $S(t)$ (amplitud 1, ancho $\tau$, periodo $T=1/f_c$) es la **portadora**.
- La moduladora es $f(t)$ (la información).
- Se modula la amplitud del tren: $f_s(t) = f(t)\cdot S(t)$.
- Las muestras se transmiten con su valor analógico -> es el paso previo al PCM.

### 4. Multiplexión por división del tiempo (TDM) (págs. 12-15)
- Idea: entre muestras (cada $T$ segundos, con pulsos de ancho $\tau$) queda tiempo libre -> se intercalan muestras de otras fuentes.
- Aplicable a **PAM** (muestras analógicas) y a **PCM** (grupos de bits, forma más habitual).
- Requisito: todas las señales de entrada con el mismo ancho de banda; si no, muestrear a la velocidad del A.B mayor (poco eficiente) o tomar más muestras de las señales de mayor A.B o combinar las lentas.
- Aplicaciones: radio, telefonía, telemetría.
- **Problema 1 - ancho de banda**: el A.B crece proporcional al número de señales N. Con N señales por periodo, cada pulso se reduce a $\tau/N$ y el A.B aumenta un factor N.
- **Problema 2 - sincronización**: el receptor necesita un conmutador sincronizado con el emisor para depositar cada muestra en su canal. Se resuelve con pulsos de marcación especiales insertados periódicamente.

**Ejemplo TDM (págs. 13-14)**
- 10 canales de voz con A.B = 3,2 kHz cada uno; fc = 8000 rotaciones/s (cumple Nyquist, pág. 14).

### 5. PCM: modulación por codificación de pulsos (págs. 16-25)

**Definición y ventajas (pág. 16)**
- Transforma señal analógica en digital: muestreo + cuantización + codificación; en recepción: decodificación y filtrado.
- Ventajas: regenerabilidad (la información no está en la amplitud como en PAM), procesado digital, reducción de ruido/interferencias con codificación adecuada.

**Cuantización (págs. 17-18)**
- Divide la amplitud máxima en un número predeterminado de **niveles discretos** y aproxima cada muestra al nivel más cercano.
- Produce **pérdida irrecuperable de información** (no se puede reconstruir exactamente la señal original). Es asumible porque el receptor no distingue pequeñas variaciones (por ruido y por limitaciones de oído/vista).
- Muestreo y cuantización pueden hacerse separados o conjuntos.
- **Ejemplo (pág. 18, verificado en imagen)**: muestras cada segundo ($T=1$), amplitud $V=7$ dividida en niveles igualmente espaciados (espacio = 1) -> 7 niveles; cada muestra se aproxima al nivel más próximo. En la práctica el espaciado no es uniforme para mejorar frente al ruido.

**Ruido de cuantización (pág. 19, verificado en imagen)**
- Equivale a un ruido térmico aleatorio añadido, aunque la causa sea distinta.
- Si el número de niveles es $M$:
$$\left(\frac{S}{N}\right)_{dB} = 4{,}8 + 20\log_{10} M$$
- Más niveles -> menos ruido de cuantización, pero menor separación entre niveles.

**Codificación de señales cuantizadas (págs. 20-21)**
- Cada nivel se codifica en un grupo de pulsos. Binario: conversión decimal-binaria. Ejemplo de 7 niveles (págs. 20):
  - Nivel 6 -> 110; 5 -> 101; 4 -> 100; 3 -> 011; 2 -> 010; 1 -> 001; 0 -> 000.
- Relación general (pág. 21):
$$M = n^{m}$$
  - $M$ = nº de niveles de cuantización
  - $n$ = nº de alturas posibles por pulso (n=2 binario; n=3 ternario...)
  - $m$ = nº de pulsos por muestra
  - Ejemplos de la diapositiva: $M=8$, $n=2 \Rightarrow m=3$; $M=9$, $n=3 \Rightarrow m=2$.
- **Código multinivel**: pulsos con más de 2 alturas (no confundir con niveles de cuantización).
- **Código binario**, el más usado porque: mayor inmunidad al ruido (solo hay que detectar presencia/ausencia de pulso); la señal se puede regenerar en etapas intermedias; codificadores/decodificadores sencillos y baratos.

**Inconveniente del binario (pág. 22)**
- Mayor ancho de banda: hay que meter más pulsos por periodo de muestreo y son más estrechos. Solución: código multinivel para reducir A.B.

**Ejemplo completo PCM, 10 canales (págs. 22-25)**
- Entrada: 10 canales, cada uno con A.B = 3,2 kHz (en la pág. 22 aparece como B = 30 Hz-3,2 kHz).
- Transmisor: multiplexor -> cuantizador -> codificador. Receptor: decodificador -> demultiplexor -> filtro por cada señal.
- Muestreo: $f_c = 8000$ muestras/s. Nyquist: $f_c > 2\cdot A.B = 6400$ Hz -> se cumple.
- Periodo entre muestras de un mismo canal: $T = \dfrac{1}{8000} = 125\ \mu s$.
- Con 10 canales el pulso se reduce a $\tau = 125/10 = 12{,}5\ \mu s$.
- Ancho de banda de la PAM multiplexada: $A.B = \dfrac{1}{\tau} = \dfrac{1}{12{,}5\,\mu s} = 80\ \text{kHz}$ (verificado en imagen pág. 23; es 10 veces el A.B de 8 kHz que tendría 1/125 µs sin multiplexar: el A.B aumenta un factor 10).
- Cuantizador de 8 niveles con pasos enteros: $M=8$, $n=2 \Rightarrow m = \log_2 8 = 3$ bits/muestra (págs. 24).
- Duración de cada bit: $\dfrac{12{,}5\ \mu s}{3} = 4{,}2\ \mu s$.
- Ancho de banda de la señal binaria: $A.B = \dfrac{1}{4{,}2\,\mu s} \approx 240$ kHz (apuntes redondean; 1/4,2 µs = 238 kHz). Aumenta un factor 3 respecto a la PAM.

> Cálculo derivado (no escrito en los apuntes): la velocidad binaria total es $8000 \cdot 3 \cdot 10 = 240$ kb/s, coherente con los 240 kHz anteriores.

---

## PARTE B: tema4_b.pdf (21 págs.)

### Índice de contenidos (aprox.)
| Apartado | Páginas |
|---|---|
| Conceptos previos: símbolo, estado significativo, instante e intervalo significativo | 1-2 |
| Velocidad de modulación (velocidad de señalización) | 3-4 |
| Velocidad de transmisión serie | 5-7 |
| Velocidad de transferencia y velocidad real de transferencia | 8 |
| Capacidad de un canal y parámetros | 9 |
| Relación señal/ruido | 10 |
| Capacidad de Nyquist (canal ideal) y de Shannon (canal real) + ejemplo ADSL | 11-12 |
| Ejemplos de capturas de red WiFi (sin fórmulas) | 13-15 |
| Sincronización (problema, bit, carácter, bloque; asíncrona/síncrona) | 16-21 |

### 1. Conceptos previos (págs. 1-2)
- **Símbolo**: porción de señal que representa una unidad mínima de información (un bit, o un grupo de bits: 00, 01, 10, 11...). Tiene una duración y se traduce en uno o varios **estados significativos**.
- **Estado significativo**: valor discreto que toma la señal en el canal para cada símbolo. Ejemplos:
  - Unipolar: 2 estados (+V, 0).
  - Bipolar: 3 estados (+V, 0, -V).
  - Fibra óptica: 2 estados (luz / no luz).
  - FSK (tema 5): 2 estados (frecuencias f1 y f2).
- **Instante significativo**: instante en que la señal cambia de estado.
- **Intervalo significativo** (is, también "intervalo de señalización"): tiempo mínimo entre dos instantes significativos, durante el cual la señal se mantiene constante. Para la mayoría de codificaciones: $is = \tau$.

### 2. Velocidad de modulación (págs. 3-4)
- **Definición**: inversa de la duración del intervalo significativo; se mide en **baudios**. 1 baudio = 1 intervalo significativo por segundo.
$$V_m = \frac{1}{is}\qquad [V_m] = \text{baudio}$$
- Como $is = \tau$ en la mayoría de codificaciones:
$$V_m = \frac{1}{\tau}$$
- $V_m$ está relacionada con la rapidez de variación de la señal. Es inversamente proporcional al ancho de pulso.

**Ejemplo NRZ vs RZ (pág. 4, verificado en imagen)**
- Mismo mensaje 1 0 1 1 0 1. En NRZ el bit 1 ocupa un pulso completo; en RZ, medio pulso.
- Como $\tau_{NRZ} = 2\,\tau_{RZ}$:
$$V_m^{NRZ} = \frac{1}{\tau_{NRZ}},\qquad V_m^{RZ} = \frac{1}{\tau_{RZ}} = 2\,V_m^{NRZ}$$
- Conclusión: la RZ tiene el doble de velocidad de modulación (baudios) que la NRZ, pero la **misma** velocidad de transmisión (bps).

### 3. Velocidad de transmisión serie (págs. 5-7)
- **Definición**: número de dígitos binarios transmitidos por unidad de tiempo por un circuito de datos, tengan o no información. Unidad: bps.
$$V_t = \frac{m}{T}\qquad [V_t] = \text{bps}$$
  - $m$ = nº de dígitos binarios transmitidos
  - $T$ = tiempo considerado [s]
- Si la línea tiene $n$ **estados significativos**, cada estado lleva $\log_2 n$ bits:
$$V_t = \frac{\log_2 n}{\tau} = V_m\cdot\log_2 n$$

**Ejemplos (pág. 6)**
- Ejemplo 1: $n=2 \Rightarrow \log_2 2 = 1 \Rightarrow V_t = V_m$.
- Ejemplo 2: $n=8 \Rightarrow \log_2 8 = 3 \Rightarrow V_t = 3V_m$. Con $V_m = 1600$ baudios: $V_t = 4800$ bps (sin cambiar el ancho de pulso).
- Conclusión: aumentar los estados significativos sube $V_t$ sin subir $V_m$ (no se estrechan pulsos, así que no aumenta el ancho de banda).

**Formas de maximizar $V_t$ (pág. 7)**
- Disminuir $\tau$ (pulsos más estrechos) -> sube el ancho de banda (desventaja: canal más ancho).
- Aumentar $n$ sin subir $V_m$:
  - Subir la potencia de señal con separación entre niveles constante -> limitado por el medio y la potencia de la fuente.
  - Reducir la separación entre niveles con potencia constante -> limitado por el ruido y la sensibilidad del receptor.
  - Más niveles -> codificación más compleja.

### 4. Velocidad de transferencia y velocidad real (pág. 8)
- **Velocidad de transferencia** (sólo bits de información, no de control):
$$V_{td} = \frac{num}{T}$$
  - Se puede expresar en bytes/s, caracteres/s o bloques/s.
- **Velocidad real de transferencia**: bits por unidad de tiempo aceptados como válidos por el receptor (sin errores). Concepto del enlace de datos.
- Relación entre velocidades:
$$V_t > V_{td} > V_{rtd}, \qquad V_{rtd} = \varepsilon\cdot V_{td}$$
  - $\varepsilon$ = eficiencia del sistema de transmisión (fracción útil).

### 5. Capacidad del canal y relación señal/ruido (págs. 9-10)
- **Capacidad** $C$ = máxima velocidad de transmisión (bps) que permite el canal:
$$C = \max(V_t)$$
- Parámetros:
  - **Ancho de banda W** (ejemplos: cat. 6A 500 MHz; cat. 8 2 GHz; coaxial hasta 1,8 GHz; fibra óptica 100 THz).
  - **Ruido** del canal (movimiento aleatorio de electrones; se suma a la señal y origina errores).
  - **Nº de estados significativos** (canal ideal sin ruido).
- **Relación señal/ruido** en potencia (medida en el receptor):
$$\left(\frac{S}{N}\right)_W = \frac{\text{potencia señal}}{\text{potencia ruido}}$$
- En decibelios:
$$\left(\frac{S}{N}\right)_{dB} = 10\log_{10}\left(\frac{S}{N}\right)_W$$
- Cuanto mayor es S/N, menos errores. S/N limita el número máximo de estados significativos.

### 6. Capacidad de Nyquist y de Shannon (págs. 11-12)
**Canal ideal (Nyquist)**, pág. 11:
$$C = 2W\log_2 n$$
- Para binario ($n=2$): $C = 2W$.
- Aumentar $C$: subir $W$ (cable de mejor calidad) o $n$ (con los límites ya vistos).

**Canal real (Shannon)**, pág. 12:
$$C = W\log_2\left(1 + \frac{S}{N}\right)_W$$
- Límite superior de la velocidad libre de errores para ancho de banda $W$ y S/N dada.
- Para subir $C$: más $W$ o más S/N (esto último es más difícil, depende del canal).

**Ejemplo ADSL (pág. 12, verificado en imagen)**
- Datos: $(S/N)_{dB} = 40$ dB, $W = 2{,}2$ MHz.
- Paso 1: $40 = 10\log_{10}(S/N)_W \Rightarrow \log_{10}(S/N)_W = 4 \Rightarrow (S/N)_W = 10^4 = 10000$.
- Paso 2: $C = 2{,}2\cdot 10^{6}\cdot\log_2(10001) \approx 29{,}2$ Mbps.
- Lectura: no se puede transmitir sin errores por encima de ~29,2 Mbps.

### 7. Ejemplos de capturas WiFi (págs. 13-15)
- Son capturas de pantalla de un cliente WiFi (sin fórmulas). Datos legibles:
  - Pág. 13 (Site Monitor): SNR 27 dB (RoamAbout AP), 11 dB (Compaq), 9 dB (D-Link); ruido -92, -94, -94 dBm.
  - Pág. 14 (Link Test, "Good connection"): SNR 20 dB en ambas estaciones; nivel de señal -70 y -77 dBm; ruido -90 y -97 dBm; 373 enviados, 372 recibidos, 0 perdidos, todos a 11 Mbps (100%).
  - Pág. 15 (Link Test, "Marginal connection"): SNR 10 dB y 8 dB; señal -83 y -91 dBm; ruido -93 y -97 dBm; 108 enviados, 105 recibidos, 2 perdidos; reparto de tasas 11/5,5/2/1 Mbps con porcentajes (p. ej. 5,5 Mbps = 70% y 60%).
- Idea: a menor S/N, las tasas bajan de 11 Mbps a 5,5, 2 y 1 Mbps (adaptación de la velocidad al S/N).

### 8. Sincronización (págs. 16-21)
- **Problema**: los relojes emisor y receptor tienen la misma frecuencia nominal, pero no exacta (desajuste = **jitter**). Sin sincronización el receptor muestrea en instantes erróneos.
- **Niveles**: de **bit** (identificar cada bit), de **carácter** (grupos de 8 bits), de **bloque** (grupos de bytes). Pág. 16: ejemplo con un error de 1 bit en la recepción por falta de sincronismo.
- **Sincronismo de bit**: el receptor sincroniza su reloj local con el del emisor.
- **Sincronismo de carácter**: determinar inicio y fin de cada carácter (necesario en asíncrona).
- **Sincronismo de bloque**: inicio y fin del bloque mediante delimitadores STX, ETB o ETX (necesario en síncrona).

**Transmisión asíncrona (págs. 18-20)**
- Relojes independientes; caracteres enviados a intervalos irregulares.
- Estructura de cada carácter: línea en reposo | bit START | 8 bits de datos | bit de paridad | 1 o 2 bits STOP | reposo.
- Simple y adecuada para flujo irregular, pero ineficiente (muchos bits de control). Origen: teleimpresoras mecánicas.
- Funciones del START: sincronismo de bit (el receptor muestrea ~16 veces más rápido que la velocidad de modulación y, al detectar transición 1->0, arranca su reloj; la lectura oficial se hace hacia la mitad del bit, típicamente muestreo nº 8); sincronismo de carácter (contar 8 bits + STOP).
- Funciones del STOP: garantizar la transición 1->0 al inicio del siguiente carácter; detección de errores (tras los datos siempre debe llegar un 1).

**Transmisión síncrona (pág. 21)**
- Unidad fundamental: el **bloque** (caracteres agrupados; tamaño estándar 1500 bytes).
- Compromiso tamaño de bloque: si es pequeño baja el rendimiento; si es grande, más retransmisiones ante errores.
- Sin separación temporal dentro del bloque; reloj común.
- Modos de proporcionar reloj al receptor: (a) cable exclusivo para el reloj (caro, propenso a errores, solo cortas distancias); (b) **codificación que incluye el reloj** (método más usado; p. ej. Manchester: el receptor separa datos y reloj).
- Alta velocidad y mucho más eficiente que la asíncrona.

---

## Observaciones sobre el material
- "Métodos de codificación" figura en el índice de tema4_a pero **no se desarrolla** en estos PDFs (solo el ejemplo NRZ/RZ de tema4_b, pág. 4, y la mención a Manchester en tema4_b, pág. 21). Si entra en examen, mirar el material del profesor.
- Inconsistencia de cifras: voz de 3,1 kHz (tema4_a pág. 10) frente a 3,2 kHz en el ejemplo de 10 canales (tema4_a pág. 22).
- Redondeo: $1/4{,}2\,\mu s = 238$ kHz, los apuntes escriben 240 kHz.
- La fórmula de S/N de cuantización de los apuntes es $4{,}8 + 20\log_{10}M$ dB. Otra expresión habitual (uniforme, $M=2^m$) da $6{,}02\,m + 1{,}76$ dB, que equivale a $20\log_{10}M + 1{,}76$ dB; la constante difiere. Se transcribe la de los apuntes; confirmar la versión que pide el profesor.
- Las figuras de tema4_a (pág. 4, esquema PCM; pág. 18, muestreo+cuantización; pág. 23, señal PAM multiplexada) y las de tema4_b (págs. 13-15, capturas WiFi) se revisaron en imagen.

---

## Probable en examen (deducido del material)
1. **Nyquist**: dado B, calcular $f_N = 2B$ y $T_N = 1/(2B)$; comprobar si una $f_c$ dada cumple $f_c \ge 2B$; explicar el aliasing si no se cumple. Ejemplo tipo: voz 3,1 kHz con 8 kHz.
2. **TDM con N canales**: periodo $T = 1/f_c$; ancho de pulso $\tau = T/N$; $A.B = 1/\tau$ (factor N sobre el caso sin multiplexar).
3. **PCM**: número de niveles $M$ a partir de $m$ bits ($M = n^m$); bits por muestra $m = \log_n M$; ancho de pulso codificado $\tau' = \tau/m$; $A.B = 1/\tau'$. Ejemplo completo: 10 canales, 8 kHz, 8 niveles -> 125 µs, 12,5 µs, 80 kHz, 4,2 µs, 240 kHz.
4. **Ruido de cuantización**: calcular $(S/N)_{dB} = 4{,}8 + 20\log_{10}M$ para un M dado, o despejar M para un S/N objetivo.
5. **Velocidades**:
   - $V_m = 1/\tau$ (baudios) a partir de $\tau$ dado.
   - $V_t = \log_2 n / \tau$ o $V_t = V_m\log_2 n$ (bps), con $n$ estados (p. ej., $n=8$, $V_m=1600$ -> 4800 bps).
   - Comparación NRZ/RZ: $V_m^{RZ} = 2V_m^{NRZ}$, mismo $V_t$.
   - Velocidad real: $V_{rtd} = \varepsilon V_{td}$ con $\varepsilon$ dado; comprobar $V_t > V_{td} > V_{rtd}$.
6. **Relación S/N**: pasar de dB a lineal ($10^{(S/N)_{dB}/10}$) y al revés.
7. **Capacidad**:
   - Nyquist (canal ideal): $C = 2W\log_2 n$; caso binario $C = 2W$.
   - Shannon (canal real): $C = W\log_2(1+S/N)$; cálculo tipo ADSL (40 dB, 2,2 MHz -> 29,2 Mbps).
   - Discusión: cómo aumentar C (W o S/N) y el compromiso con el número de niveles.
8. **Sincronización**: explicar sincronismo de bit / carácter / bloque; estructura de un carácter asíncrono (START, 8 datos, paridad, 1-2 STOP); diferencia asíncrona/síncrona; por qué la sincronización síncrona usa codificación con reloj (p. ej. Manchester) y por qué es más eficiente.
9. **Conceptos**: símbolo, estado significativo, intervalo significativo ($is=\tau$), diferencia entre velocidad de modulación (baudios), de transmisión (bps) y de transferencia (bytes/s, sin control).
10. **Ventajas PCM vs PAM**: regeneración de la señal, codificación binaria inmune al ruido, por qué el binario aumenta el A.B y cómo reducirlo con multinivel.
