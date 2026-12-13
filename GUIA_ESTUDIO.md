# Guía de estudio: Señales y Sistemas, examen final del jueves 17 de diciembre

## Formato del examen: 3 partes que hay que aprobar POR SEPARADO

| Parte | Qué evalúa | Material de preparación |
|---|---|---|
| 💻 **MATLAB** | Programar señales, series y transformadas de Fourier, sistemas y PCM | [`05_MATLAB_examen/`](05_MATLAB_examen): chuleta + 14 ejercicios con solución |
| 📝 **Test de teoría** | Conceptos de los 6 temas (el 6 es el seminario de audio) y prácticas | [`06_Test_teoria/`](06_Test_teoria): 120 preguntas con soluciones |
| 🧮 **Problemas** | Fourier, sistemas, muestreo y PCM | [`02_Ejercicios/`](02_Ejercicios) + [`FORMULARIO.md`](FORMULARIO.md) |

Como hay que aprobar las tres, **ninguna parte puede quedarse para el final**. Por eso **todos los días** tienen los tres bloques:

| Bloque | Tiempo/día | Para qué |
|---|---|---|
| 🧮 Teoría + problemas | ≈ 2,5-3 h | Entender el tema del día y hacer sus ejercicios |
| 💻 MATLAB | ≈ 1 h | Programar **con tus manos**: leer código no basta |
| 📝 Test | ≈ 30-45 min | Preguntas del banco sobre lo estudiado y repetir las falladas |

Son **unas 4,5-5 h al día** durante 16 días.

> El peso de cada tema es una estimación: no hay exámenes de otros años en el material. **Confirma con el profesor o en Studium:** si en el examen de MATLAB se pueden usar las funciones de prácticas (`espectro`, `inv_espectro`, `cuantizar`…) y apuntes, cuántas preguntas tiene el test y si resta por fallo.

---

## 1. Qué entra y dónde pesa (estimación)

| Bloque | 🧮 Problemas | 📝 Test | 💻 MATLAB |
|---|---|---|---|
| Tema 1: Introducción | – | ⭐⭐ | – |
| Tema 2a: Señales y Fourier | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ (sesiones 2-3) |
| Tema 2b: Sistemas | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ (sesión 4) |
| Tema 3: Medios de transmisión | ⭐ (dB, ACR, fibra) | ⭐⭐⭐ | – |
| Tema 4a/b: Muestreo, PCM, velocidades, capacidad | ⭐⭐⭐ | ⭐⭐ | ⭐⭐ (sesión 5) |
| Tema 4c/d: Codificación de línea | ⭐ (dibujos) | ⭐⭐⭐ | – |
| Tema 5: Canales analógicos (modulación, FDM) | ⭐⭐ (espectros al modular y demodular) | ⭐⭐ | – |
| Tema 6: Seminario de audio | – | ⭐ | ⭐ (espectrograma) |

**Conclusiones:**
- El **test** depende mucho de la teoría descriptiva: Temas 1 y 3, códigos de línea y sincronización. Esos temas no salen en los problemas, pero hay que memorizarlos.
- **MATLAB** gira en torno a Fourier, sistemas y PCM, igual que los problemas. Estudiar una parte refuerza la otra.

---

## 2. Calendario día a día

**Leyenda:** ejercicios de problemas entre corchetes (ver apartado 3). M01…M14 son los ejercicios de [`05_MATLAB_examen`](05_MATLAB_examen/README.md). P1-P100 son las preguntas de [`06_Test_teoria`](06_Test_teoria/BANCO_PREGUNTAS_TEST.md).

### Semana 1: Fourier

| Día | 🧮 Teoría + problemas | 💻 MATLAB | 📝 Test |
|---|---|---|---|
| **Mar 1** | `tema1.pdf` completo. `tema2_a.pdf` pp. 1-16 (señales y complejos) | Comprueba que tienes MATLAB (licencia USAL o MATLAB Online) y descarga de Studium las funciones de prácticas. **M01** | P1-P16 |
| **Mié 2** | `tema2_a` pp. 17-25 (serie de Fourier, espectros, AB). [H1-E3] [H1-E1] [H1-E2] [S1-E2] [S1-E1] | **M02** + leer la chuleta | P17-P27 + falladas de ayer |
| **Jue 3** | `tema2_a` pp. 26-34 (tren de pulsos: deduce cₙ tú solo; Parseval). [S1-E3] [S1-E5] [S2-E1] [H2-E3] [H2-E2] | **M03** (función `serie_pulsos`) | P28-P33 + falladas |
| **Vie 4** | *(movido al sábado: no se hizo)* | *(movido al sábado)* | Falladas de P1-P33 ✔️ |
| **Sáb 5** | [S1-E4] **[H2-E1]** [H2-E4] (lo del viernes) + `tema2_a` pp. 35-51 (integral de Fourier y propiedades) | **M03** + **M04** + **M05** | P34-P44 + repetir P19 y P32 |
| **Dom 6** | [I1-E1] [I2-E1] [I1-E2] [I1-E3] | **M06** + **M07** | Bloque 2 completo (P17-P44) |

> **Reajuste del 5 de diciembre:** el viernes 4 no se pudo estudiar, así que lo del viernes pasa al sábado y lo del sábado al domingo. Del domingo se quitan "rehaz [H2-E1]" (se hace el sábado por primera vez) y "rehaz M03 sin mirar" (ya está en el minisimulacro del miércoles 9). **M08 pasa al lunes 7.** [S2-E2] queda como recortable. Desde el lunes 7, el calendario sigue igual.

### Semana 2: Sistemas, medios y comunicación digital

| Día | 🧮 Teoría + problemas | 💻 MATLAB | 📝 Test |
|---|---|---|---|
| **Lun 7** | `tema2_b.pdf` completo. [Sist-B 1] [Sist-B 2] [Sist-B 3] [Sist-I 1] | **M08** (movido del domingo) + repasa el PDF de la Sesión 4 (G = F·H, `redRC`) | P45-P61 |
| **Mar 8** | [Sist-B 4] [Sist-I 3] [Sist-I 4] | **M09** (RC) | Falladas P17-P61 |
| **Mié 9** | **[Sist-I 2]** (90') + repaso de los Temas 2a y 2b | **M10** + 🕐 **minisimulacro MATLAB: M03 + M09 sin mirar, 45'** | 20 preguntas mezcladas P1-P61 |
| **Jue 10** | **Tema 3** (`tema3_a` + `tema3_b`), un día casi solo de teoría: tablas de categorías, fibra, ACR. Ejemplos numéricos de dB | Si tienes las funciones oficiales, Sesión 4 Ej. 3 (filtrar audio). Si no, rehaz **M07** sin mirar | P62-P82 (**2 pasadas**) |
| **Vie 11** | `tema4_a` (Nyquist, TDM, PCM, cuantización). [Mues-1] [Mues-2] [Mues-3] **[PCM-I 1]** | **M11** (PCM) | P83-P91 + falladas del Tema 3 |
| **Sáb 12** | `tema4_b` (baudios, bps, Nyquist/Shannon, sincronización). **[PCM-I 3]** **[PCM-I 2]** | **M12** + **M13** | P92-P96 + falladas |
| **Dom 13** | `tema4_c` + `tema4_d` (códigos de línea: dibuja 101100 en cada uno). **Tema 5** (`tema5_a`, 40') + **[CA-1] [CA-2]** | **M14** + PDF de la Sesión 5 (antes, 10' con el resumen del **Tema 6**, seminario: STFT, fuga, Hamming, Gabor) | P97-P120 + preguntas de respuesta corta |

> **Reajuste del 13 de diciembre:** se añade el **Tema 5** (canales analógicos: ASK/FSK/PSK/QAM, AM, FDM y demodulación), que no estaba en el material. El **Tema 6 es el seminario de audio**, que ya estaba (resumen en `04_Resumenes/Practicas_MATLAB_y_Seminario_Audio.md`); se añaden sus preguntas de test (P113-P120). El Tema 5 entra el domingo 13 y, para hacerle hueco, **[PCM-H] y los detalles de USB y Ethernet de `tema4_d` salen del domingo** (ya eran los últimos recortables). **[CA-3]** entra en el simulacro del lunes. Si existe `tema5_b`, falta añadirlo.

### Recta final

| Día | Plan |
|---|---|
| **Lun 14** | 🎯 **Simulacro completo** (apartado 4): MATLAB 1 h + test 40' + problemas 2 h, sin apuntes y solo con el formulario. Corrige por la tarde |
| **Mar 15** | Dedica **más tiempo a la parte que peor te salió** en el simulacro. Repite las preguntas falladas del test, los ejercicios ❌ de problemas y los MATLAB que no te salieron |
| **Mié 16** | Repaso ligero: chuleta de MATLAB, `FORMULARIO.md`, 30 preguntas mezcladas y el apartado de trampas. **Nada nuevo ni largo.** Prepara el material del examen y duerme bien |
| **Jue 17** | **EXAMEN** 💪 |

> **Si te retrasas**, recorta en este orden: [S2-E2] → [I1-E2] → detalles de USB y Ethernet de `tema4_d` → [PCM-H]. **Nunca recortes el bloque de MATLAB ni el de test**: son partes eliminatorias.

---

## 3. Ejercicios de problemas: dónde están y prioridad

🔴 = imprescindible · 🟡 = recomendable · ✅ = el PDF trae solución · ⚠️ = solución parcial o sin solución

### Series de Fourier: `02_Ejercicios/Tema2a_Series_de_Fourier/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| H1-E1/E2/E3 | `1_EjemplosBasicosSeries_hoja1` | Espectro ↔ f(t), un armónico complejo | Baja | ✅ | 🔴 |
| H2-E1 | `2_EjemplosBasicosSeries_hoja2` (+ `_Solucion_ej1`) | Tren de pulsos completo: cₙ, AB, continua, armónicos nulos, espectro | Media | ⚠️ solo g-h | 🔴 |
| H2-E2 | ídem | Leer la serie hacia atrás (V, τ) | Media | ⚠️ | 🟡 |
| H2-E3 | ídem | AB del tren: 2π/τ rad/s, 1/τ Hz | Baja | ✅ | 🔴 |
| H2-E4 | ídem | AB cuando hay un factor (1 + cos): el primer cero llega antes | Media-alta | ⚠️ | 🟡 |
| S1-E1…E5 | `3_Ejercicios_Series1` | cₙ de cos, sen, cos con fase, mezcla, espectros de A·cos(ωt+θ) | Baja-media | ✅ (E4 parcial) | 🔴 |
| S2-E1 | `4_Ejercicios_Series2` | Construir f(t) desde espectros de amplitud y fase | Media | ✅ | 🔴 |
| S2-E2 | ídem | Pulsos ±V desplazados | Alta | ✅ | 🟡 |

### Integral de Fourier: `02_Ejercicios/Tema2b_Integral_de_Fourier/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| I1-E1 | `1_Ejercicios_IntegralFourier` | Transformada por definición | Media | ✅ | 🔴 |
| I1-E2 | ídem | Tren de triángulos (sinc²) | Alta | ✅ | 🟡 |
| I1-E3 | ídem | Tres pulsos ±V: F(ω), AB, continua, cₙ | Alta | ✅ | 🔴 |
| I2-E1 | `2_Ejercicios_IntegralFourier2` | Triángulo mediante la propiedad de la derivada | Media-alta | ✅ | 🔴 |

### Sistemas: `02_Ejercicios/Tema2c_Sistemas/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| Sist-B 1, 2 | `1_EjemplosBasicosSistemas` | Teorema de respuesta lineal con una senoide | Baja | ✅ | 🔴 |
| Sist-B 3 | ídem | ¿Hay distorsión? (no: \|H\| constante y fase lineal) | Baja | ⚠️ | 🔴 |
| Sist-B 4 | ídem | Filtro por tramos (solución comprobada en MATLAB: **M10**) | Media | ⚠️ | 🔴 |
| Sist-I 1 | `2_Ejercicios_Sistemas` | H = 1/(1+jω) con cos(t) | Baja | ✅ | 🔴 |
| Sist-I 2 | ídem | Problema tipo examen completo | Alta | ✅ | 🔴 |
| Sist-I 3 | ídem | c'ₙ = cₙ·H(ωₙ) con RC | Media | ✅ | 🔴 |
| Sist-I 4 | ídem | Par/impar, filtro triangular, retardo, espectros | Alta | ✅ | 🔴 |

### Muestreo y PCM: `02_Ejercicios/Tema4_Muestreo_y_PCM/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| Mues-1/2/3 | `1_EjemplosBasicosTema4` | Nyquist, muestras, espectro muestreado | Baja-media | ✅ | 🔴 |
| PCM-I 1 | `3_Ejercicios_sistemasPCM_1` | 4 señales TDM, niveles, τ, C, W, códigos | Media | ✅ | 🔴 |
| PCM-I 2 | ídem | 10·sen(20πt), todas las etapas (comprobado: **M11**) | Alta | ✅ | 🔴 |
| PCM-I 3 | ídem | Binario frente a cuaternario (comprobado: **M13**) | Media | ✅ | 🔴 |
| PCM-H | `2_Ejercicio_sistemas_PCM` | Diseño ternario con dibujo de las etapas | Media-alta | ⚠️ | 🟡 |

### Canales analógicos (Tema 5): `02_Ejercicios/Tema5_Canales_analogicos/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| CA-1 | `1_Ejercicios_CanalesAnalogicos` | AM y demodulación con portadora desincronizada 1 Hz | Media | ✅ | 🔴 |
| CA-2 | ídem | FDM de 2 señales y receptor | Media | ✅ | 🔴 |
| CA-3 | ídem | FDM con solape y receptor pasa banda | Media-alta | ⚠️ resuelto en el resumen | 🔴 |

---

## 4. Simulacro del lunes 14

Hazlo **en el orden del examen real**, si lo sabes, con tiempo cerrado y sin apuntes.

### 💻 MATLAB (1 h): ejercicios nuevos, sin solución, variantes de los practicados
1. Tren de pulsos con V = 3, τ = 0,5 y T = 3, **retrasado 0,5 s**. Usa la forma compleja con 100 armónicos. Dibuja la señal, \|cₙ\| y la fase. ¿Qué armónicos se anulan?
2. Pasa ese tren por un RC con ω0 = 2π. Dibuja \|H\|, la fase, los espectros de entrada y salida y las señales en el tiempo. Comenta la distorsión.
3. PCM de x(t) = 5cos(10πt) con paso de 0,25 V y fs = 1,5·fN. Calcula fN, M y m, dibuja muestras y cuantizada, y obtén el código de las 4 primeras muestras.

### 📝 Test (40'): 50 preguntas al azar del banco
Escoge 10 de cada bloque. Corrígelo con la penalización por fallo que aplique el profesor, si la hay.

### 🧮 Problemas (2 h 25'): rehazlos sin mirar
1. **[H2-E1]**, tren de pulsos completo (30')
2. **[I2-E1]**, triángulo con la propiedad de la derivada (20')
3. **[Sist-I 4]**, apartados b, c, f y g (35')
4. **[PCM-I 3]** (20')
5. Dibuja 1011001 en NRZ polar, AMI, Manchester y Manchester diferencial (15')
6. **[CA-3]**, FDM con solape: espectros de cada etapa y receptor (25')

---

## 5. Trampas y avisos del material (¡importante!)

1. **Convención de los cₙ en este curso:** cₙ = ∫_T f(t)·e^{−jωₙt} dt **sin 1/T**, con f(t) = (1/T)·Σ cₙ e^{jωₙt}.
   - La amplitud del armónico n es **(2/T)·|cₙ|** y el nivel de continua es **c₀/T**.
   - Para cos(ω₁t): c₁ = T/2.
   - Parseval: P = Σ |cₙ/T|².
2. **[H1-E1] y [H1-E2] no son la misma señal**, aunque se parezcan. En H1-E1, |cₙ| = 5 y 3, así que las amplitudes son (2/T)·5 = 20 y 12. En H1-E2, las amplitudes son 5 y 3, así que |cₙ| = 5T/2 = 1,25 y 3T/2 = 0,75. Los dos son coherentes con la convención: **|cₙ| no es la amplitud**.
3. **Tren de pulsos:** cuando T/τ es entero se anulan **todos** los múltiplos de T/τ, no solo un armónico.
4. **Ancho de banda:** no siempre es 2π/τ. Si hay otro factor que se anula antes ([H2-E4], [I1-E3]), el AB es ese primer cero.
5. **tema2_b, p. 12:** en la diapositiva el argumento del coseno aparece como |H|. Es una errata: la salida es A·|H(ω₁)|·cos(ω₁t + θ(ω₁)).
6. **Fase con coeficientes negativos:** −1 = e^{±jπ}. Suma ±π a la fase.
7. **PCM:** los niveles se redondean **por exceso** a una potencia de n (21 → 32, 41 → 64).
8. **S/N de cuantización:** los apuntes usan **4,8 + 20·log₁₀M** dB. Usa la del profesor.
9. **Voz telefónica:** 3,1 kHz en una diapositiva y 3,2 kHz en otra. Usa el dato del enunciado.
10. **3B4B:** el texto y la figura no coinciden. Fíate de la figura.
11. **[Sist-I 2]:** la figura no cuadra con T = 6τ. Toma como fiables los cₙ y la T del enunciado.
12. **[PCM-I 2]:** el PDF da x(0,04) = 5,8879, pero el valor exacto es **5,8779**. Ambos se cuantizan a 6, así que no cambia nada.
13. **MATLAB:** `sinc(x)` de MATLAB es sen(πx)/(πx). Para la sinc del curso, escribe `sin(x)./x`.

---

## 6. Cómo estudiar cada bloque

- **🧮 Problemas:**
  - Intenta cada ejercicio 15-20' **sin mirar**. Si te atascas, mira solo el paso siguiente.
  - Marca ✔️ si te salió solo, 🔁 si necesitaste ayuda y ❌ si no te salió. Los 🔁 y ❌ se repiten el día 15.
  - Pasa cada fórmula nueva a tu formulario escrito a mano.
- **💻 MATLAB:**
  - **Escribe el código tú, desde cero**, con la chuleta al lado. Ejecuta, mira la gráfica y compárala con la solución solo al final.
  - Cronométrate: en el examen el tiempo cuenta.
  - Si no tienes MATLAB instalado, puedes usar **MATLAB Online** con la licencia de la USAL o **GNU Octave**, que es gratuito y compatible.
- **📝 Test:**
  - Contesta sin mirar y anota las falladas.
  - Repite al día siguiente **solo las falladas**, hasta que salgan todas.
  - Para las tablas (categorías de cable, OM/OS, códigos de línea, niveles OSI), haz **fichas** y repásalas 10' cada mañana.

---

## 7. Estructura del repositorio

```
01_Teoria/            Apuntes por tema (Temas 1-5 y Tema 6 = Seminario de audio)
02_Ejercicios/        Hojas de problemas, numeradas en el orden recomendado
03_Practicas_MATLAB/  Enunciados de las sesiones 1-5 + codigo_practicas/ (tus .m)
04_Resumenes/         Resumen detallado de cada PDF
05_MATLAB_examen/     Chuleta + 14 ejercicios tipo examen con solución
06_Test_teoria/       Banco de 120 preguntas tipo test con soluciones
FORMULARIO.md         Todas las fórmulas
GUIA_ESTUDIO.md       Esta guía
```

> Los resúmenes y las preguntas de test se generaron a partir de los PDFs. **No son material oficial.** Lo marcado como "[cálculo mío]" o "derivado" no está en los apuntes. Ante cualquier duda, manda el PDF original.
