#!/usr/bin/env python3
"""Todos los graficos de la ROM, cada uno con su paleta de verdad (la del V9938 con el juego corriendo en
tools/malaya_run.py), en work/graficos/:

  casillas_J.png     las 64 casillas del juego J (b2/b3, 16 x 16 a 4 bits), con la paleta de la primera pantalla
                     del mundo que usa ese juego
  posturas.png       las 14 posturas del protagonista a cada lado, puestas por su propia rutina (b0:6C57) en
                     el emulador y fotografiadas
  fuente.png         las 256 letras y piezas de b5:A000 (8 x 8), con la paleta del marcador
  rotulo.png         el rotulo del titulo (b7:8000, 202 x 40) pintado por b0:4C93
  dibujo_final.png   el dibujo del final (b7:9000, 96 x 80) pintado por b0:4C87
  patrones_N.png     los 512 patrones de sprite de b4 (16 x 16, 1 bit): sin color, el color lo pone cada objeto

Uso:  graficos.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

SAL = os.path.join(RAIZ, "work", "graficos")


def rgb(pal, c):
    r, g, b = pal[c]
    return (r * 255 // 7, g * 255 // 7, b * 255 // 7)


def partida():
    from malaya_run import Malaya
    g = Malaya()
    g.arranca()
    g.cuadros(300)
    g.botones = {0}
    g.cuadros(5)
    g.botones = set()
    g.cuadros(1600)
    return g


def casillas(g):
    from PIL import Image
    m = [e for e in F.mundo() if not e.get("fin")]
    for j in range(4):
        e = next(e for e in m if F.descomprime(*F.dir_pantalla(e["mapa"], e["pantalla"]))[0] == j)
        g.mem[0xCC8E], g.mem[0xCC8F] = e["dir"] & 255, e["dir"] >> 8
        g.rutina_con_cuadros(0x55C4)
        g.rutina_con_cuadros(0x594F)
        pal = list(g.vdp.pal)
        bq, base = (2 if j < 2 else 3), (0x8000 if j % 2 == 0 else 0xA000)
        im = Image.new("RGB", (8 * 17, 8 * 17), (40, 40, 40))
        for t in range(64):
            d = F.tramo(bq, base + t * 128, 128)
            for y in range(16):
                for x in range(16):
                    v = d[y * 8 + x // 2]
                    v = v >> 4 if x % 2 == 0 else v & 15
                    im.putpixel(((t % 8) * 17 + x, (t // 8) * 17 + y), rgb(pal, v))
        im.save(os.path.join(SAL, "casillas_%d.png" % j))


def posturas(g):
    from PIL import Image
    tira = Image.new("RGB", (14 * 24, 2 * 40), (0, 0, 0))
    g.mem[0xCCA1], g.mem[0xCCA2] = 0x40, 0x40
    g.rutina(0x56C2)                                 # fondo negro
    for lado in (1, 2):
        for p in range(14):
            g.mem[0xCCAD] = lado
            g.mem[0xCCB8] = p
            g.mem[0xCCBD] = 0
            g.mem[0xCCF8] = 0
            g.rutina(0x6C57)
            for k in range(2):                       # el arma (sprites 0-1): Y = 0xD8 acabaria la lista
                g.mem[0xCD80 + 4 * k] = 0xEF
            g.rutina_con_cuadros(0x4C5A)
            im = g.foto().crop((0x40 - 4, 0x40 - 4, 0x40 + 20, 0x40 + 36))
            tira.paste(im, (p * 24, (lado - 1) * 40))
    tira.save(os.path.join(SAL, "posturas.png"))


def fuente(g):
    from PIL import Image
    pal = list(g.vdp.pal)
    im = Image.new("RGB", (16 * 9, 16 * 9), (40, 40, 40))
    for c in range(256):
        d = F.tramo(5, 0xA000 + c * 32, 32)
        for y in range(8):
            for x in range(8):
                v = d[y * 4 + x // 2]
                v = v >> 4 if x % 2 == 0 else v & 15
                im.putpixel(((c % 16) * 9 + x, (c // 16) * 9 + y), rgb(pal, v))
    im.save(os.path.join(SAL, "fuente.png"))


def pintado(g, rutina, caja, nombre, zona):
    g.mem[0xCC9F] = zona
    g.rutina(0x5886)                                 # la paleta de la zona sin fundido
    g.rutina(0x56C2)                                 # borra la pantalla
    g.rutina_con_cuadros(rutina)
    g.rutina_con_cuadros(0x5173)
    g.foto(sprites=False).crop(caja).save(os.path.join(SAL, nombre))


def patrones():
    from PIL import Image
    for n, base in enumerate((0x8000, 0x9000, 0xA000, 0xB000)):
        im = Image.new("L", (16 * 17, 8 * 17), 40)
        for p in range(128):
            d = F.tramo(4, base + p * 32, 32)
            for y in range(16):
                for x in range(16):
                    byte = d[y + (16 if x >= 8 else 0)]
                    if byte & (0x80 >> (x % 8)):
                        im.putpixel(((p % 16) * 17 + x, (p // 16) * 17 + y), 255)
                    else:
                        im.putpixel(((p % 16) * 17 + x, (p // 16) * 17 + y), 0)
        im.save(os.path.join(SAL, "patrones_%d.png" % n))


def main():
    os.makedirs(SAL, exist_ok=True)
    g = partida()
    if len(sys.argv) > 1 and sys.argv[1] == "posturas":
        posturas(g)
        return
    fuente(g)
    casillas(g)
    posturas(g)
    pintado(g, 0x4C93, (0x18, 0x18, 0x18 + 202, 0x18 + 40), "rotulo.png", 0)
    pintado(g, 0x4C87, (0x50, 0x10, 0x50 + 96, 0x10 + 80), "dibujo_final.png", 0x14)
    patrones()
    print("hecho")


if __name__ == "__main__":
    main()
