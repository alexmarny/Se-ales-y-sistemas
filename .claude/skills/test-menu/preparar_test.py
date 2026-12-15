#!/usr/bin/env python3
"""Prepara un test del banco con las opciones barajadas.

Uso:
  python3 preparar_test.py N [--incluir 5,11,60] [--bloques 1,4,5] [--semilla 7]

Escribe en stdout un JSON con:
  - "lotes": listas de hasta 4 preguntas, cada una lista para AskUserQuestion
    (question, header, multiSelect, options[label, description]).
  - "clave": {"1": {"banco": 5, "correcta": "Camino dedicado"}, ...}
"""
import argparse, json, random, re, sys
from pathlib import Path

BANCO = Path(__file__).resolve().parents[3] / "06_Test_teoria" / "BANCO_PREGUNTAS_TEST.md"


def limpiar(txt):
    txt = re.sub(r"\*\*(.+?)\*\*", r"\1", txt)
    txt = txt.replace("$", "").replace("\\,", " ")
    return re.sub(r"\s+", " ", txt).strip()


def leer_banco():
    s = BANCO.read_text(encoding="utf-8")
    sols = {int(n): l for n, l in re.findall(r"(?<![\d.,])(\d{1,3})-([a-d])\b", s)}
    preguntas, bloque = {}, 0
    lineas = s.splitlines()
    i = 0
    while i < len(lineas):
        l = lineas[i]
        mb = re.match(r"## Bloque (\d+)", l)
        if mb:
            bloque = int(mb.group(1))
        m = re.match(r"^(\d{1,3})\. (.+)$", l)
        if m and bloque and not l.startswith("###"):
            n, enun = int(m.group(1)), m.group(2)
            cuerpo = []
            j = i + 1
            while j < len(lineas) and lineas[j].startswith(" ") and lineas[j].strip():
                cuerpo.append(lineas[j].strip())
                j += 1
            texto = " ".join(cuerpo)
            ops = re.split(r"(?:^|\s)([a-d])\)\s", " " + texto)
            opciones = {ops[k]: limpiar(ops[k + 1]) for k in range(1, len(ops) - 1, 2)}
            if len(opciones) == 4 and n in sols:
                preguntas[n] = {"n": n, "bloque": bloque, "enunciado": limpiar(enun),
                                "opciones": opciones, "sol": sols[n]}
            i = j
            continue
        i += 1
    return preguntas


def etiqueta(txt, maxlen=38):
    return txt if len(txt) <= maxlen else txt[: maxlen - 1].rstrip() + "…"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("n", type=int)
    ap.add_argument("--incluir", default="")
    ap.add_argument("--bloques", default="")
    ap.add_argument("--semilla", type=int, default=None)
    a = ap.parse_args()
    rnd = random.Random(a.semilla)
    banco = leer_banco()
    bloques = {int(b) for b in a.bloques.split(",") if b}
    fijas = [int(x) for x in a.incluir.split(",") if x and int(x) in banco]
    pool = [k for k, q in banco.items() if k not in fijas and (not bloques or q["bloque"] in bloques)]
    elegidas = fijas + rnd.sample(pool, max(0, min(a.n - len(fijas), len(pool))))
    rnd.shuffle(elegidas)
    lotes, clave = [], {}
    for idx, k in enumerate(elegidas, 1):
        q = banco[k]
        letras = list(q["opciones"])
        rnd.shuffle(letras)
        usadas, options = set(), []
        for L in letras:
            lab = etiqueta(q["opciones"][L])
            while lab in usadas:
                lab += " "
            usadas.add(lab)
            options.append({"label": lab, "description": q["opciones"][L]})
        correcta = options[letras.index(q["sol"])]["label"]
        clave[str(idx)] = {"banco": k, "correcta": correcta}
        item = {"question": f"{idx}/{len(elegidas)} · {q['enunciado']}",
                "header": f"P{idx}", "multiSelect": False, "options": options}
        if not lotes or len(lotes[-1]) == 4:
            lotes.append([])
        lotes[-1].append(item)
    json.dump({"total": len(elegidas), "lotes": lotes, "clave": clave}, sys.stdout,
              ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
