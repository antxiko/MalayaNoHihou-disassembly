#!/usr/bin/env python3
"""Las canciones tocadas por su propio motor (b0:4634, desde la interrupcion), ejecutado en tools/malaya_run.py.

El motor escribe el PSG directamente por los puertos 0xA0/0xA1 (b0:46ED, 46FB): aqui se apuntan esas escrituras
cuadro a cuadro. El juego arranca hasta el titulo, se calla todo (b0:4498), se pone la cancion (b0:497E) y se
llama a b0:4634 una vez por cuadro.

DONDE SE REPITE: los punteros, las cuentas y las vueltas de subrutina de las 3 pistas (+1-+4, +0B-+0E de 0xCF20 +
15 * n) se resumen cada cuadro; el primer estado que vuelve a salir marca la vuelta (las envolventes de los canales
pueden ir a otro paso: no cuentan). La cancion acaba cuando las tres pistas estan en su orden de fin: b0:47B4 deja
el canal callado (0x3F) y la cuenta en 0x10 cada cuadro.

Uso:  musica.py mide              duracion y vuelta de cada cancion (work/canciones.json)
      musica.py mp3 <n> <fichero> el MP3 de la cancion n (una vuelta mas con fundido si se repite)
      musica.py todas <carpeta>   los MP3 de las 10 canciones de CANCIONES
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

MAXIMO = 60 * 240
# Donde suena cada una (leido en el codigo y en el mundo, tools/formatos.py): (numero, fichero, es, en, donde)
CANCIONES = [
    (0x01, "01-historia", "La historia", "The story", "b1:827F, la intro"),
    (0x02, "02-campo", "El campo", "The fields", "26 pantallas del mundo (objeto tipo 6)"),
    (0x03, "03-cancion3", "Cancion 3", "Song 3", "11 pantallas (objeto tipo 6)"),
    (0x04, "04-cancion4", "Cancion 4", "Song 4", "10 pantallas (objeto tipo 6)"),
    (0x05, "05-cancion5", "Cancion 5", "Song 5", "3 pantallas (objeto tipo 6)"),
    (0x06, "06-cancion6", "Cancion 6", "Song 6", "3 pantallas (objeto tipo 6)"),
    (0x07, "07-cancion7", "Cancion 7", "Song 7", "12 pantallas (objeto tipo 6)"),
    (0x08, "08-fin-de-partida", "Fin de la partida", "Game over", "b0:439D"),
    (0x09, "09-final", "El final", "The ending", "b0:7A7A"),
    (0x0A, "0A-muerte", "Muerte", "Death", "b0:6B2E"),
]


# 0xCFA4/0xCFA5 en un MSX de verdad (openMSX, Sony HB-F900, medido por tools/omsx_psg.tcl): 0xFF
RAM_REAL = {0xCFA4: 0xFF, 0xCFA5: 0xFF}


class Grabadora:
    """Apunta (registro, valor) de cada escritura al PSG por el puerto 0xA1."""

    def __init__(self, g):
        self.g = g
        self.cuadro = []
        orig = g.maq.escribe

        def escribe(p, v):
            if p & 0xFF == 0xA1:
                self.cuadro.append((g.maq.psg_reg, v & 0xFF))
            orig(p, v)
        g.maq.escribe = escribe


def maquina():
    from malaya_run import Malaya
    g = Malaya()
    g.arranca()
    g.cuadros(300)                  # el titulo: la RAM como la deja el juego
    return g, Grabadora(g)


def toca(g, gr, n, maximo=MAXIMO, corta=True, siembra=None):
    """siembra {direccion: valor}: la RAM del motor como estaba al pedir la cancion (0xCFA4, el ultimo periodo de
    ruido, no lo borra nadie: en un MSX vale lo que hubiera en la RAM)."""
    g.rutina(0x4498)                # calla todo
    for d, v in (siembra or {}).items():
        g.mem[d] = v
    g.rutina(0x497E, a=n)
    cuadros, vistos = [], {}
    for k in range(maximo):
        gr.cuadro = []
        g.rutina(0x4634)
        cuadros.append(list(gr.cuadro))
        if not corta:
            continue
        if k > 2 and all(g.mem[0xCF5C + 18 * t] == 0x3F and g.mem[0xCF21 + 15 * t] == 0x10
                         and g.mem[0xCF22 + 15 * t] == 0 for t in range(3)):
            return cuadros, None, True
        h = hashlib.md5(bytes(g.mem[0xCF20 + 15 * t + o] for t in range(3)
                              for o in (1, 2, 3, 4, 0x0B, 0x0C, 0x0D, 0x0E))).digest()
        if h in vistos:
            return cuadros[:k], vistos[h], False
        vistos[h] = k
    return cuadros, None, False


def mide():
    g, gr = maquina()
    out = {}
    for n, f, es, en, donde in CANCIONES:
        cuadros, vuelta, parado = toca(g, gr, n)
        out["%02X" % n] = dict(cuadros=len(cuadros), vuelta=vuelta, parado=parado)
        print("%02X %-20s %5d cuadros (%6.1f s)  %s" % (n, es, len(cuadros), len(cuadros) / 60.0,
              ("vuelta en %d" % vuelta) if vuelta is not None else ("acaba" if parado else "sin vuelta")))
    json.dump(out, open(os.path.join(RAIZ, "work", "canciones.json"), "w"), indent=1)


def mp3(n, ruta, g=None, gr=None):
    import motor_musica as M
    if g is None:
        g, gr = maquina()
    cuadros, vuelta, parado = toca(g, gr, n, siembra=RAM_REAL)
    total, fundido = M.desarrolla(cuadros, vuelta)
    muestras = M.sintetiza(total, psg0={7: 0xBF})
    M.a_mp3(muestras, ruta, fundido)
    print(ruta, len(total), "cuadros")


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "mide":
        mide()
    elif len(sys.argv) > 3 and sys.argv[1] == "mp3":
        mp3(int(sys.argv[2], 16), sys.argv[3])
    elif len(sys.argv) > 2 and sys.argv[1] == "todas":
        os.makedirs(sys.argv[2], exist_ok=True)
        g, gr = maquina()
        for n, f, es, en, donde in CANCIONES:
            mp3(n, os.path.join(sys.argv[2], f + ".mp3"), g, gr)
    else:
        sys.exit(__doc__)
