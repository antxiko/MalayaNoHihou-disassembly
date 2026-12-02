#!/usr/bin/env python3
"""GIF jugados: el juego corriendo en tools/malaya_run.py con su propio codigo, una imagen cada 3 cuadros.

Para llegar a una pantalla no se juega la aventura: se empieza una partida y se salta como salta el selector
secreto de pantallas (b1:BF2F): `ld (0cc8eh),hl / ld sp,(0cc82h) / call entra_en_pantalla / jp bucle`, con HL = la
entrada del mapa. Desde ahi corre el bucle del juego: los objetos hacen lo suyo.

Escenas:
  intro              la avioneta, la historia y la primera pantalla
  pantalla N         la entrada N del mundo, con sus objetos, 300 cuadros
  enemigo T          el tipo T en la primera entrada del mundo donde sale
  protagonista       andar, saltar, golpear y agacharse en la primera pantalla

Uso:  gif_juego.py <escena> [arg] <fichero.gif>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from malaya_run import Malaya  # noqa: E402

CADA = 3
# las teclas por su direccion de GTSTCK (b0:7965) y los botones de GTTRIG (b0:79C3 salto, b0:79D4 accion)
PALANCA = {"der": 3, "izq": 7, "arriba": 1, "abajo": 5}


class Grabadora:
    def __init__(self, g):
        self.g, self.fotos = g, []

    def cuadros(self, n, palanca=None, salto=False, accion=False, graba=True):
        g = self.g
        g.palanca = {0: PALANCA[palanca]} if palanca else {}
        g.botones = ({0} if salto else set()) | ({3} if accion else set())
        for _ in range(n):
            g.cuadros(1)
            if graba and g.cuadro % CADA == 0:
                self.fotos.append(g.foto().crop((0, 0, 256, 192)))
        g.palanca, g.botones = {}, set()

    def guarda(self, ruta):
        out, dur = [], []
        for im in self.fotos:
            if out and im.tobytes() == out[-1].tobytes():
                dur[-1] += 1000 * CADA // 60
            else:
                out.append(im)
                dur.append(1000 * CADA // 60)
        out[0].save(ruta, save_all=True, append_images=out[1:], duration=dur, loop=0, optimize=True)
        print(ruta, len(out), "imagenes", sum(dur) // 1000, "s")


def partida(rec, graba=False):
    g = rec.g
    g.arranca()
    rec.cuadros(300, graba=graba)                   # el titulo
    rec.cuadros(5, salto=True, graba=graba)          # START
    rec.cuadros(1600, graba=graba)                   # la intro y la primera pantalla


def a_entrada(rec, d):
    """Salta a la entrada del mundo de b1:d como el selector (b1:BF2F) y deja correr el juego."""
    g = rec.g
    g.h, g.l = d >> 8, d & 0xFF
    g.pc = 0xBF2F


def entradas_con(tipo):
    return [e for e in F.mundo() if not e.get("fin") and any(o["tipo"] == tipo for o in e["objetos"])]


def intro(ruta):
    rec = Grabadora(Malaya())
    rec.g.arranca()
    rec.cuadros(300, graba=False)
    rec.cuadros(5, salto=True)
    rec.cuadros(1500)
    rec.guarda(ruta)


def pantalla(n, ruta, cuadros=300):
    rec = Grabadora(Malaya())
    partida(rec)
    e = [x for x in F.mundo() if not x.get("fin")][n]
    a_entrada(rec, e["dir"])
    rec.cuadros(40, graba=False)
    rec.cuadros(cuadros)
    rec.guarda(ruta)


def enemigo(tipo, ruta, cuadros=300):
    es = entradas_con(tipo)
    if not es:
        sys.exit("el tipo 0x%02X no sale en el mundo" % tipo)
    rec = Grabadora(Malaya())
    partida(rec)
    a_entrada(rec, es[0]["dir"])
    rec.cuadros(40, graba=False)                     # el fundido de entrada
    rec.cuadros(cuadros)
    rec.guarda(ruta)


def protagonista(ruta):
    rec = Grabadora(Malaya())
    partida(rec)
    for paso in (("der", 0, 0, 45), (None, 0, 1, 20), ("izq", 0, 0, 45), (None, 1, 0, 30), ("der", 1, 0, 30),
                 (None, 0, 1, 20), ("abajo", 0, 0, 20), ("abajo", 0, 1, 20), (None, 0, 0, 20)):
        p, s, a, n = paso
        rec.cuadros(n, palanca=p, salto=bool(s), accion=bool(a))
    rec.guarda(ruta)


def todos(carpeta):
    """Un GIF por cada tipo de objeto con rutina que sale en el mundo: carpeta/tipo_TT.gif."""
    os.makedirs(carpeta, exist_ok=True)
    tipos = sorted({o["tipo"] for e in F.mundo() if not e.get("fin") for o in e["objetos"]})
    d = F.tramo(0, 0x5E18, 222)
    for t in tipos:
        if t >= 111 or (d[2 * t] | d[2 * t + 1] << 8) == 0x5EF6:
            continue
        try:
            enemigo(t, os.path.join(carpeta, "tipo_%02X.gif" % t))
        except Exception as ex:                      # noqa: BLE001
            print("tipo 0x%02X: %s" % (t, ex))


if __name__ == "__main__":
    a = sys.argv
    if len(a) == 3 and a[1] == "todos":
        todos(a[2])
        sys.exit()
    if len(a) == 3 and a[1] in ("intro", "protagonista"):
        {"intro": intro, "protagonista": protagonista}[a[1]](a[2])
    elif len(a) == 4 and a[1] == "pantalla":
        pantalla(int(a[2], 0), a[3])
    elif len(a) == 4 and a[1] == "enemigo":
        enemigo(int(a[2], 0), a[3])
    else:
        sys.exit(__doc__)
