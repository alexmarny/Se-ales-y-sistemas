# Miércoles 9 de diciembre: el problema tipo examen

**Objetivo del día:** hacer un problema de examen completo de principio a fin. El **I1-E3** da los cₙ de la señal (tres pulsos +, −, +) y el **Sist-I 2** la pasa por un sistema por tramos.

| Orden | Bloque | Qué | Estado |
|---|---|---|---|
| 0 | 📝 Calentamiento | Dirección del desfase y Parseval | ✅ 2/2 |
| 1 | 🧮 H2-E2 sin mirar | Leer la serie hacia atrás | ✅ (fallo: c₀ ≠ c₀/T) |
| 2 | 🧮 I1-E3 desde cero | F(ω), AB, continua, cₙ | ✅ (fallos: sinc(2ωτ), sen = 0 en "90°") |
| 3 | 🧮 **Sist-I 2** | Problema tipo examen completo (a-e) | ✅ (fallo: factor 5 en 0.05·ω₁) |
| 4 | 📝 Test | 20 preguntas mezcladas de P1-P61 | ✅ **16/20** |
| ➕ | 📝 Repaso de fórmulas | 12 preguntas sobre el formulario | ✅ **9/12** |
| 5 | 💻 **M10** | Sist-B 4 en MATLAB | ✅ (hecho el jueves, con `Htramos.m`) |
| 6 | 🕐 **Minisimulacro** | **M03 + M09 sin mirar**, 45' | ⏳ Pendiente |

---

## Lo que queda hoy (después de Redes)

### 💻 M10 (≈ 20')
Enunciado en [`05_MATLAB_examen/README.md`](../05_MATLAB_examen/README.md). Es el **Sist-B 4** que hiciste ayer en papel: x(t) = cos(2πt) + 0.5·sen(6πt) por el filtro por tramos. Comprueba en MATLAB que la salida es **0.5·sen(2πt) + 0.1·cos(6πt)**. Solución: [`M10_filtro_por_tramos.m`](../05_MATLAB_examen/soluciones/M10_filtro_por_tramos.m).

### 🕐 Minisimulacro MATLAB (45', cronometrado, sin mirar)
1. **M03:** serie del tren de pulsos.
2. **M09:** el tren por los tres RC (`rectangular_c` → `espectro` → `redRC` → `inv_espectro`).

Sin apuntes ni soluciones. Al acabar, compara con [`05_MATLAB_examen/soluciones/`](../05_MATLAB_examen/soluciones/) y apunta qué no te salió.

---

## Fallos de hoy (para el calentamiento del jueves)

| Fallo | Regla |
|---|---|
| **Dirección del desfase** (3.ª vez) | Método "argumento = 0": despeja t. Si sale **negativo**, la señal empieza **antes** → **adelantada**. **Fase + = ventaja** |
| **c₀ frente a continua** (P22, H2-E2) | **Continua = c₀/T**. Los cₙ no llevan 1/T |
| **Fase de −j** (P21) | −j → **−π/2** (abajo). ±π solo para los reales negativos |
| **Derivada** (P41) | df/dt → **× jω** (signo +) |
| **Simetría** (P37) | Par → **real y par**; impar → imaginaria e impar |
| **Teorema de respuesta lineal** | Multiplica por \|H\| **y** suma θ. Si ω₁ = ω₀ en un RC: \|H\| = 0.707 y θ = −π/4 |
| **c'₀** | Se evalúa H en **ω = 0**: la continua nunca se retrasa |
| **sen = 0** | En 0, π, 2π. **π = 180°**, no 90° |

---

## Jueves 10
**Tema 3** (`tema3_a` + `tema3_b`): casi solo teoría. MATLAB: Sesión 4, Ej. 3 (filtrar el audio con `FiltroA`/`FiltroB`, necesita el *Signal Processing Toolbox*) o, si no lo tienes, rehaz **M07** sin mirar. Test: P62-P82 (2 pasadas). Calentamiento con los fallos de arriba.
