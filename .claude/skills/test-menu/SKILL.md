---
name: test-menu
description: Hace un test tipo examen de Señales y Sistemas con menú clicable (AskUserQuestion) y opciones barajadas, con tantas preguntas como se pidan, sacadas de 06_Test_teoria/BANCO_PREGUNTAS_TEST.md. Úsala cuando el alumno pida un test, un simulacro de test o repasar preguntas falladas. Argumentos opcionales: número de preguntas, preguntas que incluir (p. ej. «con P5, P11»), bloques (1-7).
---

# Test con menú clicable

El menú (AskUserQuestion) admite **4 preguntas por llamada**. Un test de N preguntas se hace con ⌈N/4⌉ llamadas **seguidas**, sin pararse entre ellas.

## Pasos
1. **Prepara el test** con el script (baraja las opciones y guarda la clave):
   ```bash
   python3 .claude/skills/test-menu/preparar_test.py N [--incluir 5,11,60] [--bloques 4,5] > "$SCRATCH/test.json"
   ```
   - `N`: número de preguntas (por defecto, 30).
   - `--incluir`: números del banco que tienen que entrar (las falladas del registro del plan del día).
   - `--bloques`: limita a esos bloques del banco (1 Tema 1 · 2 Fourier · 3 Sistemas · 4 Medios · 5 Digital · 6 Analógicos · 7 Audio).
   - Guarda el JSON en el scratchpad. **No enseñes la clave** al alumno.
2. **Pregunta sin parar:** por cada elemento de `lotes`, llama a AskUserQuestion con `questions` = ese lote, tal cual. Entre lote y lote **no escribas nada**: ni correcciones ni comentarios. Si el alumno manda un mensaje en lugar de responder, atiéndelo y luego sigue desde el lote que tocaba.
3. **Corrige al final**, en una sola respuesta:
   - La nota (aciertos/N y %).
   - Solo las falladas: ❌ número del test y del banco (P·), lo que marcó, la correcta y una **regla corta** para recordarla. Mira la justificación en la sección «Soluciones del Bloque …» del banco.
   - Una **comprobación rápida** (1-3 preguntas cortas, sin menú) sobre lo fallado.
4. **Apunta** la nota y las falladas (con su número del banco) en el registro del plan del día en `07_Plan_diario/`, y haz commit y push a la rama de trabajo.

## Notas
- Las etiquetas del menú se recortan a ~38 caracteres; el texto completo va en `description`.
- En el banco la correcta suele ser la b: por eso el script baraja siempre.
- Para repetir el mismo test, pasa `--semilla`.
