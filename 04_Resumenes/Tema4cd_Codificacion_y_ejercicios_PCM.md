# Notas: Tema 4 (Comunicación digital, codificación y PCM) - Señales y Sistemas, 2º Ing. Informática (USAL)

Fuentes leídas (texto extraído con `pdftotext -layout` y páginas completas):
- `01_Teoria/Tema4_Comunicacion_digital/tema4_c.pdf` (12 págs.)
- `01_Teoria/Tema4_Comunicacion_digital/tema4_d.pdf` (17 págs.)
- `02_Ejercicios/Tema4_Muestreo_y_PCM/1_EjemplosBasicosTema4.pdf` (3 págs.) - "Ejemplos básicos muestreo"
- `02_Ejercicios/Tema4_Muestreo_y_PCM/2_Ejercicio_sistemas_PCM.pdf` (1 pág.) - "Ejercicio sistemas PCM"
- `02_Ejercicios/Tema4_Muestreo_y_PCM/3_Ejercicios_sistemasPCM_1.pdf` (10 págs.) - "Ejercicios sistemas PCM (I)"

Nota de procedimiento: las figuras de formas de onda se revisaron renderizando páginas (tema4_d p.1, p.4, p.7, p.8). Las tablas 4B3T y 3B4B se leyeron de las imágenes porque el texto extraído mezcla columnas.

---

## A) TEORÍA

### A.1 Índice por páginas

**tema4_c.pdf - "T.D. por canales digitales: codificación" (12 págs.)**

| Pág. | Apartado |
|---|---|
| 1 | Codificación: definición; CODEC emisor/receptor; cuándo hay traducción a señal digital (PCM) o solo generación de la señal física |
| 2 | Criterios para la codificación: distribución espectral (sin altas frecuencias; sin componente continua); inmunidad al ruido |
| 3 | Criterios: sincronización emisor-receptor (componente periódica, evitar largas secuencias constantes); interferencia entre símbolos (ISI) |
| 4 | Criterios: detección de errores en nivel físico (paridad, violación de polaridad); inversión de datos; coste y complejidad |
| 5 | Tipos de codificación: clasificación por polaridad (unipolar, polar, bipolar) y duración (NRZ, RZ); ejemplo unipolar |
| 6 | Ejemplos de señal polar y bipolar |
| 7 | Señal NRZ y señal RZ (definiciones y ejemplos) |
| 8 | Código unipolar NRZ: ventajas e inconvenientes |
| 9 | Código polar NRZ: ventajas e inconvenientes |
| 10 | Código bipolar NRZ o AMI: ventajas e inconvenientes |
| 11 | Código polar RZ: ventajas e inconvenientes |
| 12 | Código bipolar RZ: ventajas e inconvenientes |

**tema4_d.pdf - "Tipos de codificación" (17 págs.)**

| Pág. | Apartado |
|---|---|
| 1 | Código Manchester (procedimiento, ventajas, desventajas, Manchester polar) |
| 2 | Códigos diferenciales: definición, ventajas; introducción a NRZ-I |
| 3 | Código diferencial NRZ-I unipolar (procedimiento en dos pasos) y su versión polar |
| 4 | Código Manchester diferencial (estado inicial bajo/alto) |
| 5 | Códigos multinivel (AMI ternario, PAM4, PAM16) |
| 6 | Códigos de bloque: nBmT y nBmB (definición) |
| 7 | Código 4B3T: tabla de codificación |
| 8 | Código 3B4B: palabras balanceadas/no balanceadas |
| 9 | Transmisión en paralelo y en serie |
| 10 | Modo simplex |
| 11 | Modos semidúplex (half-duplex) y dúplex (full-duplex) |
| 12 | Ejemplos: RS-232, RS-485, I2C, bus CAN |
| 13 | Ejemplo: USB 4.0 (conector y pines) |
| 14 | Codificaciones usadas en USB 2.0, 3.0 y 4.0 |
| 15 | Ethernet: 10Base-T, 100Base-TX, 100Base-T4, 1000Base-T, 1000Base-CX |
| 16 | 1000Base-T, 1000BaseZX (fibra), 40G-Base-T (PAM16 + RS-FEC) |
| 17 | 800GBase-DR-8 (fibra, PAM4) |

### A.2 Resumen por apartado

**Codificación (tema4_c, p.1-4)**
- Codificar = transformar los datos del ETD emisor en una señal digital. Si la información procede de PCM (muestreo + cuantificación), incluye traducir la señal cuantizada a binaria, ternaria, cuaternaria, etc., y generar la señal física. Si el dato ya es digital, solo se genera la señal física.
- Emisor: CODEC codificador. Receptor: CODEC decodificador.
- Criterios para comparar códigos: (1) espectro, sin altas frecuencias y sin DC (la DC no aporta información, consume potencia y exige conexión directa); (2) inmunidad al ruido, que permite más velocidad; (3) sincronización: incluir reloj en la señal, evitar largas secuencias constantes; (4) interferencia entre símbolos (ISI), causada por el ensanchamiento de los pulsos por el ancho de banda limitado; (5) detección de errores en nivel físico (paridad, violación de polaridad en bipolar); (6) robustez frente a la inversión de polaridad; (7) coste y complejidad.

**Clasificación de señales (tema4_c, p.5-7)**
- Por polaridad: unipolar (un dígito a un valor, el otro a 0); polar (un dígito con polaridad, el otro con la opuesta); bipolar (un dígito con polaridad alterna, el otro 0).
- Por duración del pulso: NRZ (los pulsos ocupan todo el intervalo significativo); RZ (ocupan la mitad, el pulso vuelve a 0 a mitad del intervalo).

**Códigos de línea en banda base (tema4_c, p.8-12)**
- *Unipolar NRZ*: funciona bien en trayectos cortos y protegidos (dentro de un computador). Bajo coste. Inconvenientes: tiene DC, pocas transiciones para el sincronismo, no detecta errores, poca inmunidad al ruido.
- *Polar NRZ*: más inmune al ruido (solo se decide el signo), menos ISI, menos DC (la DC depende del número de 0 y 1). No soluciona sincronismo ni detección de errores.
- *Bipolar NRZ / AMI*: DC despreciable (cada 1 se cancela con el siguiente); mejora el sincronismo para los 1 (no para los 0); detecta errores a nivel físico (dos pulsos seguidos de la misma polaridad); robusto frente a inversión de datos.
- *Polar RZ*: sincronismo para 0 y 1 (siempre hay transición en cada bit, el receptor puede extraer el reloj); menos DC (depende de 0 y 1); menos potencia; más inmune al ruido. Inconveniente: mayor ancho de banda.
- *Bipolar RZ*: versión RZ de AMI; reduce la potencia; no mejora el sincronismo de los 0 ni aporta reloj; mayor ancho de banda.

**Manchester (tema4_d, p.1, figura revisada)**
- "1" = transición positiva a mitad del intervalo; "0" = transición negativa a mitad del intervalo.
- Se puede implementar con una puerta XOR entre NRZ unipolar y una señal de reloj.
- Ventajas: sincronismo (el reloj va incluido); inmunidad al ruido (se detectan transiciones, no niveles absolutos).
- Desventaja: mayor ancho de banda. En la práctica se usa Manchester polar para disminuir la DC.

**Códigos diferenciales (tema4_d, p.2-4)**
- La información está en las transiciones (valor relativo al pulso anterior), no en valores absolutos.
- Ventajas: inmunidad a la inversión de datos; más robustos al ruido (el receptor solo compara el estado actual con el anterior, sin umbrales).
- *NRZ-I unipolar* (figura revisada indirectamente por texto): paso 1, codificar con NRZ unipolar; paso 2, muestrear en la mitad del intervalo: si se detecta "1" hay cambio de estado, si "0" no hay cambio. Versión polar: igual, partiendo de NRZ polar.
- *Manchester diferencial* (figura revisada, p.4): se codifica primero en Manchester. En el instante de inicio de cada bit: "0" = transición; "1" = sin transición. Siempre hay transición a mitad del intervalo (mejora sincronismo). Se usa en la práctica en versión polar para eliminar la DC. Estado inicial: "bajo" o "alto" (dos variantes en la figura).

**Multinivel (tema4_d, p.5)**
- Tres o más estados significativos; cada símbolo representa más de un bit.
- Ejemplos: AMI (ternario); PAM4 (cuaternario, 2 bits por símbolo: 00, 01, 10, 11); PAM16 (16 niveles).
- Ventajas: más velocidad sin aumentar el ancho de banda; permite velocidades mayores sobre par trenzado.
- Desventajas: mayor sensibilidad al ruido (niveles más próximos); mayor complejidad.

**Códigos de bloque (tema4_d, p.6-8)**
- Dividen el flujo serie en bloques de n bits y codifican cada bloque; se envían serie. Circuitos más complejos; para larga distancia y altas velocidades.
- *4B3T* (4 binario -> 3 ternario, figura revisada p.7): reduce el ancho de banda un 25 % (se reduce la velocidad de modulación; los pulsos son más anchos). Tabla en A.4.
- *3B4B* (3 binario -> 4 binario, figura revisada p.8): DC tiende a cero y hay suficientes transiciones para sincronismo. Aumenta algo el ancho de banda respecto a 4B3T. Tabla en A.4. El codificador lleva una suma acumulada para elegir entre dos opciones y que la DC tienda a 0.

**Transmisión serie/paralelo y modos (tema4_d, p.9-11)**
- Paralelo: n bits en un ciclo de reloj, un cable por bit. Uso interno (bus RAM, CPU-caché). No para largas distancias (desfase entre cables, interferencias).
- Serie: un bit tras otro en n ciclos. Larga distancia, periféricos (SSD, gráfica). En la práctica es más rápida que la paralela.
- Simplex: un sentido (radio, TV, sensores).
- Semidúplex: bidireccional no simultáneo (walkie-talkie, radio aeronáutica).
- Dúplex: simultáneo e independiente (necesita dos cables/fibras, multiplexación en tiempo o frecuencia, o cancelación de eco). Ej.: Gigabit Ethernet, Wi-Fi, telefonía móvil.

**Ejemplos de transmisión (tema4_d, p.12-17)**
- RS-232: NRZ polar con lógica invertida (+15 V = "0", -15 V = "1"); hasta 20 kbps y 15 m.
- RS-485: NRZ polar, señal balanceada, semidúplex por par trenzado; hasta 35 Mbps a 12 m y 100 kbps a 1200 m.
- I2C: maestro-esclavo; SDA (datos, unipolar NRZ, bidireccional) y SCL (reloj); hasta 3.4 Mbps, semidúplex.
- CAN: estándar de automoción (sin detalle de codificación en el material).
- USB 4.0: hasta 40 Gbps; conector USB-C reversible de 24 pines (8 datos de alta velocidad, 8 alimentación/tierra, 2 de configuración de canal, 2 datos antiguos D+/D- para USB 2.0, 2 auxiliares).
- Codificaciones USB: USB 2.0 = NRZ-I unipolar con bit stuffing (tras 6 "1" seguidos se añade un "0" para forzar transición); USB 3.0 = 8B10B; USB 4.0 = 128B132B (por cada 128 bits de datos, 4 de control).
- Ethernet: 10Base-T = Manchester, full dúplex, UTP cat. 3; 100Base-TX = 4B/5B + MLT-3, cat. 5; 100Base-T4 = 8B/6T, half dúplex, 4 pares; 1000Base-T = 4D-PAM5, full dúplex, 4 pares cat. 5e/6; 1000Base-CX = 8B/10B, 2 pares STP.
- 1000BaseZX: fibra monomodo hasta 70 km (λ = 1550 nm), 8B10B, dos niveles de potencia de luz.
- 40G-Base-T: centros de datos, hasta 30 m, PAM16 + RS-FEC (Reed-Solomon), cable cat. 8 (2000 MHz).
- 800GBase-DR-8: clústeres de IA y centros de datos; 500 m a 2 km; fibra OS2 (1310 nm); 8 carriles TX + 8 RX de 100 Gbps; PAM4 (4 niveles de potencia, 2 bits por símbolo); duplex.

### A.3 Fórmulas

El texto teórico (tema4_c y tema4_d) no contiene fórmulas explícitas; son diapositivas con texto, figuras y tablas. Solo aparecen relaciones numéricas:

- Bits por símbolo en PAM4: $\log_2 4 = 2$ bits/símbolo.
- Bits por símbolo en PAM16: $\log_2 16 = 4$ bits/símbolo.
- Reducción de ancho de banda de 4B3T: $\Delta B/B = -25\,\%$.
- Relación ancho de banda-ancho de pulso (inversa, citada en Polar RZ): $B \propto 1/\tau$.

Las fórmulas de muestreo y PCM que usan los ejercicios están en la sección C.

### A.4 Tabla comparativa de códigos de línea

| Código | Regla de codificación | DC | Sincronismo | Detección de errores (físico) | Robusto a inversión de datos | Ancho de banda | Pág. |
|---|---|---|---|---|---|---|---|
| Unipolar NRZ | 1 = +V, 0 = 0 V, pulso en todo el intervalo | Sí (tiene) | No (pocas transiciones) | No | No indicado | No indicado | tema4_c p.8 |
| Polar NRZ | 1 = +V, 0 = -V (o al revés) | Reducida (depende de nº de 0 y 1) | No | No | No indicado | No indicado | tema4_c p.9 |
| Bipolar NRZ (AMI) | 0 = 0 V, 1 = polaridad alterna | Despreciable | Mejora para 1, no para 0 | Sí (violación de polaridad) | Sí | No indicado | tema4_c p.10 |
| Polar RZ | Pulso que vuelve a 0 a mitad del intervalo | Reducida (depende) | Sí (transición en cada bit) | No indicado | No indicado (más inmune al ruido por ser polar) | Mayor | tema4_c p.11 |
| Bipolar RZ | AMI con pulsos RZ | No indicado | No (no aporta reloj) | No indicado | No indicado | Mayor | tema4_c p.12 |
| Manchester | 1 = transición positiva a mitad, 0 = negativa a mitad | Se usa polar para disminuirla | Sí (reloj incluido) | No indicado | Inmunidad al ruido por transiciones | Mayor | tema4_d p.1 |
| Manchester diferencial | 0 = transición al inicio del bit, 1 = sin transición; transición siempre a mitad | Se usa polar en la práctica | Mejora (transición en mitad) | No indicado | Sí (diferencial) | No indicado | tema4_d p.4 |
| NRZ-I unipolar | Cambio de estado si "1", sin cambio si "0" | No indicado | No indicado | No indicado | Sí (diferencial) | No indicado | tema4_d p.3 |
| NRZ-I polar | Igual que NRZ-I pero partiendo de NRZ polar | Reducida | No indicado | No indicado | Sí | No indicado | tema4_d p.3 |
| AMI (multinivel) | Ternario | Despreciable | Mejora para 1 | Sí | Sí | Igual que binario | tema4_d p.5 |
| PAM4 / PAM16 | 4 / 16 niveles; 2 / 4 bits por símbolo | No indicado | No indicado | No indicado | No indicado | Mayor velocidad a igual BW; más sensible al ruido | tema4_d p.5 |
| 4B3T | Bloque 4 bits -> 3 símbolos ternarios (tabla A.5) | Controlada (mantener cerca de 0) | Suficiente | No indicado | No indicado | Reduce un 25 % | tema4_d p.7 |
| 3B4B | Bloque 3 bits -> 4 bits binarios (tabla A.6) | Tiende a 0 | Suficientes transiciones | No indicado | No indicado | Algo mayor que 4B3T | tema4_d p.8 |
| 4B/5B + MLT-3 (100Base-TX) | Ejemplo Ethernet | - | - | - | - | - | tema4_d p.15 |
| 8B/6T (100Base-T4) | Ejemplo Ethernet | - | - | - | - | - | tema4_d p.15 |
| 4D-PAM5 (1000Base-T) | Ejemplo Ethernet | - | - | - | - | - | tema4_d p.15-16 |
| 8B/10B | Bloques; DC cerca de 0 y sincronismo (1000BaseZX, USB 3.0) | Cerca de 0 | Sí | - | - | - | tema4_d p.14-16 |
| 128B/132B | Bloques (USB 4.0): 4 bits de control por cada 128 | - | - | - | - | Mejor eficiencia | tema4_d p.14 |
| NRZ-I + bit stuffing | USB 2.0 (tras 6 "1" se inserta "0") | - | Sí (fuerza transiciones) | - | - | - | tema4_d p.14 |

### A.5 Tabla 4B3T (tema4_d p.7, leída de la figura)

Cada grupo de 4 bits se sustituye por 3 símbolos (-V, 0, +V). Para 1001, 0011, 1101, 1000, 0110, 1010, 1111, 0000, 0101 y 1100 hay dos opciones (Negativo/Positivo) según el sincronismo y la DC.

| Binario | Opción 1 | Opción 2 |
|---|---|---|
| 0001 | 0 -V +V | - |
| 0111 | -V 0 +V | - |
| 0100 | -V +V 0 | - |
| 0010 | +V -V 0 | - |
| 1011 | +V 0 -V | - |
| 1110 | 0 +V -V | - |
| 1001 | -V -V -V | +V -V +V |
| 0011 | -V -V 0 | 0 0 +V |
| 1101 | -V 0 -V | 0 +V 0 |
| 1000 | 0 -V -V | +V 0 0 |
| 0110 | -V -V +V | -V +V +V |
| 1010 | +V -V -V | +V +V -V |
| 1111 | 0 0 -V | +V +V 0 |
| 0000 | 0 -V 0 | +V 0 +V |
| 0101 | -V 0 0 | 0 +V +V |
| 1100 | -V +V -V | +V +V +V |

### A.6 Tabla 3B4B (tema4_d p.8, leída de la figura)

Palabras de 3 bits -> 4 símbolos binarios de 2 niveles (-V, +V). Según la figura, las filas de 001 a 110 aparecen en la columna "Cero" (bloque "palabras no balanceadas") y 000 y 111 tienen dos opciones (bloque "palabras balanceadas"). El codificador elige la opción que mantiene la suma de DC a 0. Según la figura, 111 elige +V-V+V+V porque hasta ahí van nueve -V y siete +V.

| Binario | Opción 1 | Opción 2 |
|---|---|---|
| 001 | -V -V +V +V | - |
| 010 | -V +V -V +V | - |
| 100 | +V -V -V +V | - |
| 011 | -V +V +V -V | - |
| 101 | +V -V +V -V | - |
| 110 | +V +V -V -V | - |
| 000 | -V -V +V -V | +V +V -V +V |
| 111 | -V +V -V -V | +V -V +V +V |

Discrepancia en el material: el texto de la diapositiva dice "balanceadas: de la 000 a la 110", pero la figura agrupa 000 y 111 como "balanceadas" y 001-110 como "no balanceadas". Se sigue la figura.

### A.7 Notas de calidad del material teórico
- En tema4_d p.4 la lista de "Ventajas" del Manchester diferencial queda cortada: solo aparece "Las derivadas de la codificación diferencial".
- En tema4_d p.8 el texto dice que las palabras balanceadas son "de la 000 a la 110", pero la figura las agrupa de otra forma (ver A.6).

---

## B) EJERCICIOS

Convención: H1 = `1_EjemplosBasicosTema4.pdf`, H2 = `2_Ejercicio_sistemas_PCM.pdf`, H3 = `3_Ejercicios_sistemasPCM_1.pdf`.

### H1.E1 - Nyquist y velocidad de muestreo (pág. 1)
- **Enunciado**: $f(t) = 10 + 8\sin(4\pi t) + 3\cos(8\pi t)$ se transmite por PCM. ¿Cuál es la velocidad de muestreo mínima para recuperar la señal sin pérdida?
- **Conceptos**: teorema de Nyquist ($f_s \ge 2B$), ancho de banda por frecuencia máxima con espectro nulo después.
- **Dificultad**: baja.
- **Solución del material**: armónicos $f_1 = 2$ Hz ($4\pi = 2\pi f_1$) y $f_2 = 4$ Hz ($8\pi = 2\pi f_2$). $B = 4$ Hz. $f_C = 2B = 8$ Hz. Se muestrea al menos 8 veces por segundo.
- **Tiempo estimado**: 5-10 min.

### H1.E2 - Primeras muestras (pág. 1)
- **Enunciado**: valor de las 3 primeras muestras de la señal de H1.E1 con $f_s = 8$ Hz.
- **Conceptos**: periodo de muestreo $T_s = 1/f_s$; evaluación de la señal en $t = nT_s$.
- **Dificultad**: baja.
- **Solución del material**: $T_s = 1/8$ s. $f(0) = 13$; $f(1/8) = 15$; $f(2/8) = 13$.
- **Tiempo estimado**: 5 min.

### H1.E3 - Espectro de la señal muestreada a 10 Hz (pág. 1-3)
- **Enunciado**: dibujar el espectro en amplitud de la señal sin muestrear y de la muestreada del ejercicio anterior, con $f_s = 10$ Hz.
- **Conceptos**: coeficientes de la serie de Fourier; simetría par del módulo; espectro muestreado = espectro original + réplicas centradas en $f_s$ con amplitud decreciente.
- **Dificultad**: media.
- **Solución del material**: $T = 0.5$ s. $c_0 = 10T = 5$; $|c_1| = 2$ (armónico $4\pi$, $f_1 = 2$ Hz); $|c_2| = 3/4$ (armónico $8\pi$, $f_2 = 4$ Hz). Fase: se convierte el seno en coseno ($8\sin(4\pi t) = 8\cos(4\pi t - \pi/2)$), pero no se pide el espectro de fase. La réplica se centra en $f_s = 10$ Hz = $20\pi$ rad/s.
- **Tiempo estimado**: 10-15 min.

### H2.E1 - Diseño PCM multiplexado con codificación ternaria (1 pág.)
- **Enunciado**: sistema PCM multiplexado en el tiempo para $x_1$ (5 kHz) y $x_2$ (20 kHz).
  - a) Frecuencia de muestreo mínima para no perder información de ninguna señal.
  - b) Muestreo a esa frecuencia; señales entre -1 y 1; separación entre niveles 0.1; codificación ternaria; ancho de banda mínimo del canal ideal para la señal multiplexada.
  - c) Dibujar en el tiempo, con instantes significativos: i) salida del multiplexor; ii) señal cuantizada; iii) señal codificada en ternario (cualquier codificación); iv) señal decodificada y demultiplexada; v) señales finales. Indicar anchos de pulso. Los valores de amplitud no hace falta calcularlos.
- **Conceptos**: Nyquist con mayor ancho de banda; cuantización (21 niveles); codificación $M = n^m$; ancho de banda del canal con codificación $n$; diagrama temporal de las etapas PCM.
- **Solución**: **no trae solución**. Las fórmulas necesarias aparecen en H3.E1 y H3.E3 (ver sección C). Para el apartado a), H3.E3 a) aplica el mismo criterio ($f_N = 2B_{max}$), lo que daría 40 kHz, pero esto es una deducción por analogía y no una solución del PDF.
- **Dificultad**: media (a, b) y alta (c, por la cantidad de gráficas).
- **Tiempo estimado**: 30-40 min.

### H3.E1 - Multiplexado de 4 señales de 16 kHz (pág. 1-4)
- **Enunciado**: sistema PCM que acepta 4 señales limitadas en frecuencia a 16 kHz, valores entre -1 y 1. Primeras muestras: $-0.54$; $0.78$; $-0.91$; $0.32$.
  - a) Frecuencia mínima $f_N$ del conmutador y representación de la señal multiplexada tras el muestreador con $f_s = 1.25 f_N$.
  - b) Cuantización con 21 niveles y codificación binaria: capacidad y ancho de banda del canal de salida.
  - c) Representación detallada de cada etapa del PCM.
- **Conceptos**: Nyquist ($f_s \ge 2B$); $T_s = 1/f_s$; cuantización; $M = n^m$ (por exceso); $\tau = T_s/(m \cdot N)$; capacidad $C = \log_2 n / \tau$; ancho de banda ideal $W = C/(2\log_2 n)$.
- **Solución del material**:
  - a) $B = 16$ kHz (primer paso por cero). $f_N = 2B = 32$ kHz. $f_s = 1.25 \cdot 32 = 40$ kHz. $T_s = 25\,\mu s$.
  - Muestras multiplexadas: $-0.54$, $0.78$, $-0.91$, $0.32$ (una por señal en cada $T_s$).
  - b) 21 niveles: separación 0.1; $M = 32$ por exceso; $32 = 2^m \Rightarrow m = 5$. Bits por $T_s$: $5 \cdot 4 = 20$. $\tau = 25\,\mu s / 20 = 1.25\,\mu s$. $C = \log_2 2 / (1.25\cdot10^{-6}) = 800$ kbps. Canal ideal: $C = 2W \Rightarrow W = 400$ kHz.
  - c) Cuantización: $-0.54 \to -0.5$ (nivel 5, código 00101); $0.78 \to 0.8$ (nivel 18, 10010); $-0.91 \to -0.9$ (nivel 1, 00001); $0.32 \to 0.3$ (nivel 13, 01101). Asignación: 00000 = -1, 00001 = -0.9, etc.
- **Dificultad**: media.
- **Tiempo estimado**: 25-30 min.

### H3.E2 - Sinusoide con PCM binario, Δ = 0.5 V (pág. 4-7)
- **Enunciado**: $x(t) = 10\sin(20\pi t)$ por PCM binaria con separación entre niveles de 0.5 V.
  - a) Función de cada bloque (muestreador, cuantizador, codificador, decodificador, filtro).
  - b) Espectro en amplitud.
  - c) Muestras mínimas por segundo sin pérdida.
  - d) Con $f_s = 1.25 f_N$, representar la señal en el tiempo a la salida de cada elemento.
- **Conceptos**: Nyquist; ancho de banda de un único armónico; cuantización con 41 niveles; codificación binaria; forma de onda en cada etapa.
- **Solución del material**:
  - a) Bloques: muestreador, cuantizador, codificador, decodificador, filtro (descripción breve).
  - b) Espectro de un único armónico en $\omega = \pm 20\pi$ rad/s. La figura del PDF no se lee bien en el texto extraído, así que no se fija aquí la escala exacta del eje.
  - c) $B = 20\pi/2\pi = 10$ Hz. $f_N = 2B = 20$ Hz (20 muestras/s).
  - d) $f_s = 1.25 \cdot 20 = 25$ Hz; $T_s = 0.04$ s. Señal original: $T = 0.1$ s. Muestras: $x(0) = 0$; $x(0.04) = 5.8879$ (así aparece en el PDF; el valor exacto es $10\sin(0.8\pi) = 5.8779$, comprobado con MATLAB/Octave; la cuantización a 6 no cambia); $x(0.08) = -9.5106$.
  - Cuantización (paso 0.5, rango -10..10): $0 \to 0$; $5.8879 \to 6$; $-9.5106 \to -9.5$.
  - Niveles: $M = 41$ (de -10 a 10 con paso 0.5); se usan 64 por exceso, $64 = 2^m \Rightarrow m = 6$.
  - Códigos (6 bits): $0$ = nivel 20 = **010100**; $6$ = nivel 32 = **100000**; $-9.5$ = nivel 1 = **000001**.
  - Ancho del pulso: $\tau = T_s/6$.
- **Dificultad**: alta (muchos pasos y figuras).
- **Tiempo estimado**: 45-60 min.

### H3.E3 - Multiplexado de 3 señales (5, 10, 20 kHz) (pág. 8-10)
- **Enunciado**: PCM multiplexando 3 señales limitadas a 5, 10 y 20 kHz.
  - a) Frecuencia mínima de muestreo.
  - b) Con muestreo a esa frecuencia, 32 niveles: capacidad y ancho de banda mínimos del canal, binario y cuaternario.
  - c) Alternativas para una multiplexación más eficiente.
- **Conceptos**: Nyquist con el mayor ancho de banda; $M = n^m$ (por exceso); $\tau$ con $N$ señales; capacidad; ancho de banda ($C = 2W\log_2 n$).
- **Solución del material**:
  - a) $f_N = 2 \cdot 20000 = 40$ kHz. $T_s = 25\,\mu s$.
  - b) Binario: 32 niveles, $m = 5$. Bits por $T_s$: $5 \cdot 3 = 15$. $\tau = 25\,\mu s/15 = 1.6667\,\mu s$. $C = 600$ kbps. $W = 300$ kHz.
    - Cuaternario: $32 = 4^m$ no tiene solución exacta; por exceso, $64 = 4^3 \Rightarrow m = 3$ símbolos por señal (6 bits). $\tau = T_s/(3\cdot3) = 2.7778\,\mu s$. $C = 2/\tau = 720$ kbps. $W = C/(2\log_2 4) = 180$ kHz.
  - c) Tomar más muestras solo de la señal más rápida; combinar las señales lentas en una analógica de mayor ancho de banda antes de PCM.
- **Dificultad**: media.
- **Tiempo estimado**: 25-30 min.

---

## C) PATRONES DE PROBLEMA Y PROGRESIÓN

### C.1 Fórmulas que usan los ejercicios (todas del material)
- Nyquist: $f_s \ge 2B$; $f_N = 2B$; $B$ = frecuencia máxima con espectro nulo después (criterio de frecuencia máxima) o primer paso por cero (criterio del primer cero).
- Muestreo: $T_s = 1/f_s$; muestras $x(nT_s)$.
- Multiplexado: $B$ = el mayor de los anchos de banda de las señales.
- Cuantización: número de niveles $M$ = (máx - mín)/$\Delta$ + 1; si $M$ no es potencia exacta, se toma la potencia de $n$ por exceso (ej.: 21 -> 32 en binaria; 41 -> 64; 32 en cuaternaria -> 64).
- Codificación: $M = n^m$, con $n$ = nº de estados (2, 3, 4...) y $m$ = bits por nivel.
- Duración del pulso: $\tau = T_s/(m \cdot N)$, con $N$ = nº de señales multiplexadas (bits por $T_s$ = $m \cdot N$). En codificación de $n$ estados, los bits por pulso son $\log_2 n$ y el pulso se alarga; en H3.E3 cuaternario: $\tau = T_s/(3\cdot3)$.
- Velocidad y capacidad: $V_t = \log_2(n)/\tau$; $C = V_t$ (canal que justamente transmite la señal).
- Ancho de banda de canal ideal: $C = 2W\log_2 n \Rightarrow W = C/(2\log_2 n)$.
- Frecuencia angular: $\omega_n = 2\pi n/T$; relación $\omega = 2\pi f$.
- Espectro muestreado: réplicas centradas en $\pm n\,\omega_s$ con $\omega_s = 2\pi f_s$.
- Teorema de respuesta lineal (en hojas de sistemas, no PCM): $c'_n = c_n H(\omega_n)$, $|c'_n| = |c_n||H(\omega_n)|$, $\angle c'_n = \angle c_n + \angle H(\omega_n)$.

### C.2 Patrones que se repiten
1. Hallar $B$ y $f_N$ a partir del espectro, o de las frecuencias de los armónicos (H1.E1, H3.E2 apdo. c).
2. Calcular $T_s$ y las primeras muestras (H1.E2, H3.E2 apdo. d).
3. Número de niveles por exceso y bits por nivel: siempre en potencias de $n$ (H3.E1 b, H3.E2 d, H3.E3 b).
4. Capacidad y ancho de banda del canal: $C = \log_2 n/\tau$ y $W = C/(2\log_2 n)$ (H3.E1 b, H3.E3 b).
5. Dibujar formas de onda en cada etapa: muestreada -> cuantizada -> codificada -> decodificada (H2.E1 c, H3.E1 c, H3.E2 d).
6. Dibujar espectros muestreados con réplicas (H1.E3).
7. Comparar binaria vs. cuaternaria: menos ancho de banda con más niveles, más sensibilidad al ruido (H3.E3 b y tema4_d p.5).

### C.3 Progresión recomendada
1. Teoría: tema4_c p.1-4 (criterios), luego p.5-12 (códigos de línea básicos: unipolar, polar, bipolar, RZ).
2. Teoría: tema4_d p.1-4 (Manchester y diferenciales), p.5-8 (multinivel y bloques).
3. H1.E1 -> H1.E2 -> H1.E3 (Nyquist, muestras, espectro muestreado).
4. H3.E1 (multiplexado, capacidad, codificación de línea).
5. H3.E2 (sinusoide completo, con todas las etapas gráficas).
6. H3.E3 (multiplexado con binaria y cuaternaria; comparación de capacidades).
7. H2.E1 (diseño completo con codificación ternaria; sin solución en el PDF, sirve como prueba final).

Tiempo total estimado: unas 3-4 horas para todo el bloque, sin contar la teoría.

---

## Observaciones sobre el material
- H3.E1 b indica "21 niveles" pero usa $M = 32$ por exceso; coherente con la regla de la hoja.
- H3.E1 c y H3.E2 d asignan códigos desde el nivel más bajo (nivel 0 = mínimo de la escala): 00000 = -1 en H3.E1, 000000 = -10 en H3.E2.
- H3.E2 (apdo. b-d) el texto extraído pierde algunos símbolos ($V$, $\tau$); los valores numéricos citados en las notas son los que aparecen en el solucionario.
- H2.E1 no tiene solución en el PDF: las indicaciones de este apartado son deducciones de otras hojas, no solución oficial.
