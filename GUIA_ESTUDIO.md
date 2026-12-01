# Guía de estudio: Señales y Sistemas, examen final del jueves 17 de diciembre

Plan de 16 días, del martes 1 al miércoles 16 de diciembre, con unas **4-5 horas diarias**. Está hecho a partir de todo el material del repositorio: 10 PDFs de teoría, 12 hojas de ejercicios, 5 sesiones de prácticas y el seminario de audio.

> No hay exámenes de otros años en el material. El peso de cada tema está **estimado** a partir de la cantidad de teoría y de ejercicios que tiene cada uno. Si el profesor ha dicho cómo es el examen (tipo test, problemas, si entran las prácticas), ajusta las prioridades.

---

## 1. Qué entra y cuánto pesa (estimación)

| Prioridad | Bloque | Material | Por qué |
|---|---|---|---|
| ⭐⭐⭐ | **Tema 2a: Series e Integral de Fourier** | `tema2_a.pdf` + 7 hojas de ejercicios | Es la base de todo lo demás y el bloque con más ejercicios |
| ⭐⭐⭐ | **Tema 2b: Sistemas lineales** | `tema2_b.pdf` + 2 hojas | Problemas largos de examen: c'ₙ = cₙ·H(ωₙ) y distorsiones |
| ⭐⭐⭐ | **Tema 4a/b: Muestreo, PCM, velocidades, capacidad** | `tema4_a.pdf`, `tema4_b.pdf` + 3 hojas | Problemas numéricos muy mecánicos, fáciles de puntuar |
| ⭐⭐ | **Tema 4c/d: Codificación de línea** | `tema4_c.pdf`, `tema4_d.pdf` | Teoría y dibujo de formas de onda (NRZ, AMI, Manchester…) |
| ⭐⭐ | **Tema 3: Medios de transmisión** | `tema3_a.pdf`, `tema3_b_problemas_cables.pdf` | Teoría con algún cálculo en dB, ACR y fibra |
| ⭐ | **Tema 1: Introducción** | `tema1.pdf` | Teoría descriptiva: OSI/TCP-IP, conmutación, ETD/ETCD |
| ⭐ | **Prácticas MATLAB y seminario de audio** | `03_Practicas_MATLAB/`, seminario | Sirven sobre todo para entender los conceptos; repasa las ideas |

---

## 2. Orden de estudio y por qué

1. **Tema 1**: se lee rápido y da el vocabulario (ETD, ETCD, canal…).
2. **Tema 2a, Fourier**: todo lo demás depende de esto. Si no dominas cₙ, la sinc y el ancho de banda, los Temas 2b y 4 se hacen cuesta arriba.
3. **Tema 2b, Sistemas**: aplica directamente Fourier (G = H·F).
4. **Tema 3, Medios**: enlaza con atenuación, dB, ancho de banda y ruido del Tema 2b.
5. **Tema 4, Comunicación digital**: usa Nyquist (ancho de banda del Tema 2) y capacidad (S/N del Tema 3).
6. **Prácticas y seminario**: repaso de conceptos al final.

---

## 3. Calendario día a día

**Leyenda de ejercicios:** el identificador aparece entre corchetes; la tabla del apartado 4 indica a qué PDF corresponde. ✅ = el PDF trae solución. ⚠️ = solución parcial o sin solución.

### Semana 1: Fourier (la base)

| Día | Teoría | Ejercicios | Horas |
|---|---|---|---|
| **Mar 1** | `tema1.pdf` completo (lectura + esquema OSI/TCP-IP, conmutación, elementos). `tema2_a.pdf` pp. 1-16: clasificación de señales y **números complejos** (binómica ↔ polar) | Ninguno; empieza tu formulario (`FORMULARIO.md` como base) | 4 |
| **Mié 2** | `tema2_a.pdf` pp. 17-25: serie de Fourier (trigonométrica, solo cosenos, compleja), espectros, **ancho de banda** (criterios 1 y 2) | [H1-E3] → [H1-E1] → [H1-E2] → [S1-E2] → [S1-E1] | 4,5 |
| **Jue 3** | `tema2_a.pdf` pp. 26-34: **tren de pulsos** (deduce cₙ = Vτ·sinc(ωₙτ/2) tú solo), Parseval/potencia. Práctica: Sesión 2 (efecto de V, τ y T, armónicos nulos) | [S1-E3] → [S1-E5] → [S2-E1] → [H2-E3] → [H2-E2] | 5 |
| **Vie 4** | Repaso del tren de pulsos sin mirar | [S1-E4] ⚠️ → **[H2-E1]** (apartados a-j) → [H2-E4] ⚠️ → [S2-E2] (difícil) | 5 |
| **Sáb 5** | `tema2_a.pdf` pp. 35-51: **integral de Fourier**, pulso rectangular, **propiedades** (desplazamiento, derivada, modulación, escalado), tabla de pares. Práctica: Sesión 3 (espectro continuo frente a discreto) | [I1-E1] → [I2-E1] | 4,5 |
| **Dom 6** | Repaso de propiedades | [I1-E2] → [I1-E3]. Después **rehaz [H2-E1] sin mirar** | 4,5 |

### Semana 2: Sistemas, medios y comunicación digital

| Día | Teoría | Ejercicios | Horas |
|---|---|---|---|
| **Lun 7** | `tema2_b.pdf` completo: H(ω), red RC, espectro del sistema, AB (0,707 / −3 dB), **teorema de respuesta lineal**, dB/dBm, atenuación, retardo, distorsiones, ruido, **condiciones de no distorsión** | [Sist-B 1] → [Sist-B 2] → [Sist-B 3] ⚠️ → [Sist-I 1] | 5 |
| **Mar 8** | Práctica: Sesión 4 (RC, G = F·H, filtros) | [Sist-B 4] ⚠️ → [Sist-I 3] → [Sist-I 4] | 5 |
| **Mié 9** | Repaso de los Temas 2a y 2b juntos | **[Sist-I 2]** (90 min, el más completo; usa los cₙ de [I1-E3]). Rehaz [Sist-I 4 f-g] sin mirar | 4 |
| **Jue 10** | `tema3_a.pdf` (par trenzado, categorías, coaxial, fibra: reflexión total, modos, OM/OS, medios no guiados) y `tema3_b` (atenuación en dB, pérdida de retorno, NEXT/FEXT, **ACR-N**, S/N, dispersión modal y cromática) | Ejemplos numéricos de los apuntes (dB cada 20 m, fibra 0,3 dB/km, ACR = 0 → ancho de banda del cable, MHz·km) | 4,5 |
| **Vie 11** | `tema4_a.pdf`: muestreo, **Nyquist**, aliasing, PAM, **TDM**, cuantización, ruido de cuantización (S/N = 4,8 + 20·log M), **M = nᵐ**, ejemplo de 10 canales (rehazlo tú) | [Mues-1] → [Mues-2] → [Mues-3] → **[PCM-I 1]** | 5 |
| **Sáb 12** | `tema4_b.pdf`: símbolo, Vm (baudios), Vt (bps), Vtd y Vrtd, **capacidad de Nyquist y Shannon** (ejemplo ADSL), **sincronización** (asíncrona/síncrona, START/STOP) | **[PCM-I 3]** (binario y cuaternario) → **[PCM-I 2]** | 5 |
| **Dom 13** | `tema4_c.pdf` + `tema4_d.pdf`: criterios de codificación, unipolar/polar/bipolar, NRZ/RZ, AMI, Manchester (y diferencial), NRZ-I, multinivel (PAM4/16), 4B3T, 3B4B, simplex/dúplex, ejemplos (USB, Ethernet). **Dibuja 101100 en cada código** | **[PCM-H]** ⚠️ (sin solución, úsalo como prueba). Práctica: Sesión 5 (PCM, espectrograma) | 5 |

### Recta final

| Día | Qué hacer | Horas |
|---|---|---|
| **Lun 14** | **Simulacro** (apartado 5), 3 h sin apuntes y solo con el formulario. Después corrígelo con las soluciones | 4,5 |
| **Mar 15** | Rehaz los ejercicios que fallaste en el simulacro y los marcados ❌ durante el plan. Repasa la teoría de memoria: Tema 1, Tema 3 y la tabla de códigos de línea. Lee por encima el seminario de audio (STFT, fuga espectral, ventanas, Gabor) | 4,5 |
| **Mié 16** | Repaso ligero: formulario, "trampas" (apartado 6) y una pasada rápida por un ejercicio de cada tipo. **Ningún ejercicio largo nuevo.** Duerme bien | 2-3 |
| **Jue 17** | **EXAMEN** 💪 | |

> **Si te retrasas:** el sábado 12 y el domingo 13 tienen algo de margen. Si vas muy justo, recorta S2-E2, I1-E3 y las partes descriptivas de tema4_d (USB y Ethernet) antes que cualquier ejercicio de PCM o de sistemas.

---

## 4. Ejercicios: dónde están y cuáles son imprescindibles

🔴 = imprescindible · 🟡 = recomendable · ⚪ = si da tiempo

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
| S2-E2 | ídem | Pulsos ±V desplazados (desplazamiento + linealidad) | Alta | ✅ | 🟡 |

### Integral de Fourier: `02_Ejercicios/Tema2b_Integral_de_Fourier/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| I1-E1 | `1_Ejercicios_IntegralFourier` | Transformada por definición (exponencial impar) | Media | ✅ | 🔴 |
| I1-E2 | ídem | Tren de triángulos (sinc²) y amplitudes de los armónicos | Alta | ✅ | 🟡 |
| I1-E3 | ídem | Tres pulsos ±V: F(ω), AB, continua, cₙ | Alta | ✅ | 🔴 (lo usa Sist-I 2) |
| I2-E1 | `2_Ejercicios_IntegralFourier2` | Triángulo mediante la propiedad de la derivada | Media-alta | ✅ | 🔴 |

### Sistemas: `02_Ejercicios/Tema2c_Sistemas/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| Sist-B 1, 2 | `1_EjemplosBasicosSistemas` | Teorema de respuesta lineal con una senoide | Baja | ✅ | 🔴 |
| Sist-B 3 | ídem | Espectros de H: ¿hay distorsión? (no: \|H\| constante y fase lineal) | Baja | ⚠️ | 🔴 |
| Sist-B 4 | ídem | Filtro por tramos, AB, distorsión de atenuación y de fase | Media | ⚠️ | 🔴 |
| Sist-I 1 | `2_Ejercicios_Sistemas` | H = 1/(1+jω) con cos(t) | Baja | ✅ | 🔴 |
| Sist-I 2 | ídem | Problema tipo examen completo: c'ₙ, salida, distorsiones | Alta | ✅ | 🔴 |
| Sist-I 3 | ídem | c'ₙ = cₙ·H(ωₙ) con RC | Media | ✅ | 🔴 |
| Sist-I 4 | ídem | Par/impar, filtro triangular, retardo t₀, espectros | Alta | ✅ | 🔴 |

### Muestreo y PCM: `02_Ejercicios/Tema4_Muestreo_y_PCM/`
| ID | PDF | Qué practica | Dif. | Sol. | |
|---|---|---|---|---|---|
| Mues-1/2/3 | `1_EjemplosBasicosTema4` | Nyquist, valores de las muestras, espectro muestreado (réplicas) | Baja-media | ✅ | 🔴 |
| PCM-I 1 | `3_Ejercicios_sistemasPCM_1` | 4 señales TDM, 21→32 niveles, τ, C, W, códigos | Media | ✅ | 🔴 |
| PCM-I 2 | ídem | 10·sen(20πt), Δ = 0,5 V, todas las etapas dibujadas | Alta | ✅ | 🔴 |
| PCM-I 3 | ídem | 3 señales, binario frente a cuaternario, TDM eficiente | Media | ✅ | 🔴 |
| PCM-H | `2_Ejercicio_sistemas_PCM` | Diseño ternario con dibujo de todas las etapas | Media-alta | ⚠️ ninguna | 🟡 (prueba final) |

### Prácticas MATLAB: `03_Practicas_MATLAB/`
No hace falta volver a programarlas. Repasa **qué demuestra cada una**:
- **Sesión 2**: más armónicos dan mejor aproximación; c₀ = Vτ/T; los armónicos se anulan si T/τ es entero; el desplazamiento cambia la fase pero no el módulo.
- **Sesión 3**: espectro discreto (señal periódica) frente a continuo (pulso aislado); el triángulo da sinc².
- **Sesión 4**: filtro RC con ω₀ según el AB de la señal; G = F·H; filtros de audio.
- **Sesión 5**: PCM completo, aliasing por debajo de Nyquist, ruido de cuantización, espectrograma (ventana Hamming frente a rectangular, tamaño de ventana, solapamiento).

---

## 5. Simulacro del lunes 14 (3 h, solo con el formulario)

Rehaz **sin mirar la solución** (los ejercicios ya se hicieron días antes):
1. **[H2-E1]**, tren de pulsos, todos los apartados (35 min)
2. **[I2-E1]**, triángulo con la propiedad de la derivada (25 min)
3. **[Sist-I 4]**, apartados b, c, f y g (40 min)
4. **[PCM-I 3]**, binario y cuaternario (25 min)
5. **[PCM-H]**, apartados a y b, y dibujo de iii (20 min)
6. **Teoría** (35 min). Contesta por escrito:
   - Dibuja 1011001 en NRZ polar, AMI, Manchester y Manchester diferencial.
   - Diferencias entre transmisión síncrona y asíncrona; funciones de los bits START y STOP.
   - ¿Qué es el ACR-N y cómo se relaciona con el ancho de banda del cable?
   - Diferencias entre dispersión modal y cromática; condición de reflexión total.
   - Capacidad de Shannon para 30 dB y 1 MHz.
   - Niveles OSI frente a TCP/IP; diferencias entre conmutación de circuitos y de paquetes.

Después de corregirlo, anota los fallos y repásalos el martes 15.

---

## 6. Trampas y avisos del material (¡importante!)

1. **Convención de los cₙ en este curso:** cₙ = ∫_T f(t)·e^{−jωₙt} dt **sin 1/T**, con f(t) = (1/T)·Σ cₙ e^{jωₙt}.
   - La amplitud del armónico n es **(2/T)·|cₙ|** y el nivel de continua es **c₀/T**.
   - Para cos(ω₁t): c₁ = c₋₁ = T/2, no 1/2.
   - Parseval: P = Σ |cₙ/T|².
   - No la mezcles con la convención "estándar" de internet o de otros libros.
2. **[H1-E1] frente a [H1-E2]** parecen inconsistentes en las amplitudes por esta misma convención. Revisa cuál aplica el profesor.
3. **Tren de pulsos:** cuando T/τ es entero se anulan **todos** los múltiplos de T/τ, no solo un armónico, aunque la solución diga "un armónico".
4. **Ancho de banda:** no es siempre 2π/τ. Si hay otro factor que se anula antes ([H2-E4], [I1-E3]), el AB es ese primer cero.
5. **tema2_b, p. 12:** en la diapositiva el argumento del coseno aparece como |H|. Es una errata: la salida es A·|H(ω₁)|·cos(ω₁t + θ(ω₁)).
6. **Fase con coeficientes negativos:** −1 = e^{±jπ}. Suma ±π a la fase.
7. **PCM:** los niveles se redondean **por exceso** a una potencia de n (21 → 32, 41 → 64). Si son 32 en cuaternario, 4³ = 64, así que m = 3.
8. **S/N de cuantización:** los apuntes usan **4,8 + 20·log₁₀M** dB, no la fórmula 6,02m + 1,76 de otros libros. Usa la del profesor.
9. **Voz telefónica:** 3,1 kHz en una diapositiva y 3,2 kHz en otra. Usa siempre el dato que dé el enunciado.
10. **3B4B:** el texto y la figura no coinciden sobre cuáles son las palabras "balanceadas". Fíate de la figura (000 y 111 tienen dos opciones).
11. **[Sist-I 2]:** la figura no cuadra con T = 6τ. Toma como fiables los cₙ y la T del enunciado.

---

## 7. Cómo estudiar cada día (método)

- **Teoría (≈1/3 del tiempo):** lee el PDF con el resumen de `04_Resumenes/` al lado. Pasa cada fórmula nueva a tu formulario **escrito a mano**.
- **Ejercicios (≈2/3):** intenta cada uno 15-20 min **sin mirar la solución**. Si te atascas, mira solo el siguiente paso. Marca ✔️ si te salió solo, 🔁 si necesitaste ayuda y ❌ si no te salió. Los 🔁 y ❌ se repiten el día 15.
- **Al final del día (10 min):** escribe de memoria las 5 fórmulas o ideas clave del día.
- **Repaso espaciado:** cada mañana, 15 min repasando lo del día anterior.

---

## 8. Estructura del repositorio

```
01_Teoria/            Apuntes por tema (Tema1, Tema2, Tema3, Tema4, Seminario_Audio)
02_Ejercicios/        Hojas de ejercicios, numeradas en el orden recomendado
03_Practicas_MATLAB/  Enunciados de las sesiones 1-5
04_Resumenes/         Resumen detallado de cada PDF (fórmulas, ejemplos, ejercicios y avisos)
FORMULARIO.md         Todas las fórmulas en una página
GUIA_ESTUDIO.md       Esta guía
```

> Los resúmenes de `04_Resumenes/` se generaron automáticamente a partir de los PDFs. Lo marcado como "[cálculo mío]" o "derivado" **no está** en el material oficial. Ante cualquier duda, manda el PDF original.
