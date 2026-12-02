#!/usr/bin/env python3
"""Las imagenes de la web, pintadas EJECUTANDO el cartucho en tools/malaya_run.py: nada se dibuja a mano.

  pantallas   el fondo de cada entrada del mundo montado con las rutinas del juego (b0:5730 descomprime,
              b0:5688 pinta las 144 casillas, b0:5886 pone la paleta de su zona) y fotografiado del V9938:
              work/pantallas/NNN.png (256 x 144, la zona de juego). Sin los objetos. Ojo: la lista de F.mundo() junta
              los huecos `F0 00 nn` con la pantalla de detras; las de verdad son las de "posiciones".
  mapa        el mosaico de las 508 entradas, 10 por fila como las recorre el juego (b0:5627): work/mapa.png
  posiciones  lo mismo para cada una de las 605 posiciones que cuenta el juego al moverse (tools/mapa.py), con
              pantalla: work/posiciones/KKK.png

Uso:  imagenes.py pantallas | mapa | posiciones
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

SAL = os.path.join(RAIZ, "work", "pantallas")


def pantallas():
    from malaya_run import Malaya
    os.makedirs(SAL, exist_ok=True)
    g = Malaya()
    g.arranca()
    g.cuadros(300)
    g.botones = {0}
    g.cuadros(5)
    g.botones = set()
    g.cuadros(1500)                                 # ya en la partida: marcador y patrones cargados
    m = [e for e in F.mundo() if not e.get("fin")]
    for i, e in enumerate(m):
        g.mem[0xCC8E] = e["dir"] & 255
        g.mem[0xCC8F] = e["dir"] >> 8
        try:
            g.rutina_con_cuadros(0x5730)
            g.rutina_con_cuadros(0x5688)
            g.mem[0xCD04] = 0                       # sin oscuridad
            g.rutina_con_cuadros(0x5886)
        except Exception as ex:                    # noqa: BLE001
            print("b1:%04X %s" % (e["dir"], ex))
            continue
        g.foto(sprites=True).crop((0, 0, 256, 144)).save(os.path.join(SAL, "%03d.png" % i))
    print("%d pantallas" % len(m))


def posiciones():
    from malaya_run import Malaya
    import mapa as M
    sal = os.path.join(RAIZ, "work", "posiciones")
    os.makedirs(sal, exist_ok=True)
    g = Malaya()
    g.arranca()
    g.cuadros(300)
    g.botones = {0}
    g.cuadros(5)
    g.botones = set()
    g.cuadros(1500)
    n = 0
    for p in M.posiciones():
        if p["vacia"]:
            continue
        g.mem[0xCC8E] = p["dir"] & 255
        g.mem[0xCC8F] = p["dir"] >> 8
        try:
            g.rutina_con_cuadros(0x5730)
            g.rutina_con_cuadros(0x5688)
            g.mem[0xCD04] = 0
            g.rutina_con_cuadros(0x5886)
        except Exception as ex:                    # noqa: BLE001
            print("b1:%04X %s" % (p["dir"], ex))
            continue
        g.foto(sprites=True).crop((0, 0, 256, 144)).save(os.path.join(sal, "%03d.png" % p["k"]))
        n += 1
    print("%d posiciones" % n)


def mapa():
    from PIL import Image
    m = [e for e in F.mundo() if not e.get("fin")]
    filas = (len(m) + 9) // 10
    im = Image.new("RGB", (2560, filas * 144))
    for i in range(len(m)):
        ruta = os.path.join(SAL, "%03d.png" % i)
        if os.path.exists(ruta):
            im.paste(Image.open(ruta), ((i % 10) * 256, (i // 10) * 144))
    im.save(os.path.join(RAIZ, "work", "mapa.png"))
    im.resize((640, filas * 36)).save(os.path.join(RAIZ, "work", "mapa_peq.png"))


if __name__ == "__main__":
    {"pantallas": pantallas, "mapa": mapa, "posiciones": posiciones}.get(sys.argv[1] if len(sys.argv) > 1 else "", lambda: sys.exit(__doc__))()
