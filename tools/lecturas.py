#!/usr/bin/env python3
"""Que bytes de los bancos de datos lee el juego, MEDIDO ejecutando sus propias rutinas en tools/malaya_run.py:
el titulo, las 508 entradas del mundo montadas con b0:55C4 (casillas, choque, paleta, objetos y sus patrones), los
93 mensajes escritos con b0:51CF, cada cancion y cada efecto tocados 900 cuadros por el motor, la contrasena y el final.

Uso:  lecturas.py [salida.json]    escribe {banco: [direcciones leidas]} (por defecto work/lecturas.json)
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from malaya_run import Malaya  # noqa: E402


def mide():
    g = Malaya()
    g.arranca()
    g.cuadros(300)                                  # titulo
    g.botones = {0}
    g.cuadros(5)
    g.botones = set()
    g.cuadros(600)                                  # la intro y la partida
    for e in F.mundo():
        if e.get("fin"):
            continue
        g.mem[0xCC8E] = e["dir"] & 255
        g.mem[0xCC8F] = e["dir"] >> 8
        try:
            g.rutina_con_cuadros(0x55C4)
        except Exception:
            pass
    for m in range(93):
        try:
            g.rutina_con_cuadros(0x51CF, l=m, d=2, e=3)
        except Exception:
            pass
    for c in range(16):
        g.rutina(0x497E, a=c)
        g.cuadros(900)
    for ef in range(32):
        g.rutina(0x49B2, a=ef)
        g.cuadros(200)
    out = {}
    for (bb, a) in g.leido:
        if bb is None:
            continue
        out.setdefault(bb // 2, set()).add(a)
    return {k: sorted(v) for k, v in out.items()}


if __name__ == "__main__":
    r = mide()
    ruta = sys.argv[1] if len(sys.argv) > 1 else os.path.join(RAIZ, "work", "lecturas.json")
    json.dump(r, open(ruta, "w"))
    for b in sorted(r):
        print("b%d: %d bytes leidos" % (b, len(r[b])))
