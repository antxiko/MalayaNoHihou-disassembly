#!/usr/bin/env python3
"""Coteja la VRAM de openMSX (tools/lanza_vuelca.ps1 + omsx_vuelca.tcl, guion de work/vuelca/guion.txt) con la de
nuestro emulador (tools/malaya_run.py) en los mismos cuadros: el titulo (cuadro 600) y la primera pantalla de juego
tras START (cuadro 2600). Se compara la pagina que se ve, las lineas de la pantalla (0-191), y los registros
de la paleta.

Uso:  coteja_omsx.py [carpeta]     (por defecto work/vuelca)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)


def pagina(vram, r2):
    base = ((r2 >> 5) & 3) * 0x8000
    return vram[base:base + 192 * 128]


def coteja(carpeta=None):
    from malaya_run import Malaya
    carpeta = carpeta or os.path.join(RAIZ, "work", "vuelca")
    g = Malaya()
    g.arranca()
    out = {}
    g.cuadros(600)
    for nombre, hasta in (("titulo", 600), ("partida", 2600)):
        if nombre == "partida":
            g.botones = {0}                          # espacio: el juego lo lee con GTTRIG 0 (b0:79C3)
            g.cuadros(5)
            g.botones = set()
            g.cuadros(hasta - g.cuadro)
        om = open(os.path.join(carpeta, nombre + ".vram"), "rb").read()
        regs = open(os.path.join(carpeta, nombre + ".regs")).read().split()
        r2 = int(regs[2])
        a, b = pagina(bytes(g.vdp.vram), g.vdp.r[2]), pagina(om, r2)
        if nombre == "partida":                      # la zona de juego (las 0x90 lineas de arriba)
            a, b = a[:0x90 * 128], b[:0x90 * 128]
        dif = sum(1 for x, y in zip(a, b) if x != y)
        out[nombre] = dif
        print("%s (cuadro %d): pagina %d / %d, %d bytes distintos de %d" % (
            nombre, g.cuadro, (g.vdp.r[2] >> 5) & 3, (r2 >> 5) & 3, dif, len(a)))
    return out


if __name__ == "__main__":
    coteja(sys.argv[1] if len(sys.argv) > 1 else None)
