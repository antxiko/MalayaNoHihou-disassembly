#!/usr/bin/env python3
"""Los formatos de los datos, byte a byte, tal como los leen las rutinas del cartucho.

EL MUNDO (b1:AC3F, hasta b1:BEE3): una lista de entradas. Cada una empieza con un separador 0xF0-0xFE cuyo nibble
bajo es el mapa, y un byte con el numero de pantalla dentro del mapa (b0:5730); detras, los objetos de esa pantalla
hasta el siguiente separador (b0:5AF3). Cambiar de pantalla es moverse una entrada (izquierda/derecha) o diez
(arriba/abajo) por la lista (b0:5627). La pareja `00 nn` es una etiqueta: el destino nn de las puertas (b0:6572).

LAS PANTALLAS: mapas 0 y 1 en b6:8004, mapas 2 en adelante en b7:B604 (con el mapa - 2); cada pantalla comprimida
acaba en 0xFF y se salta por su numero (b0:5792). Se descomprimen a 16 x 9 casillas (b0:579F).

Uso:  formatos.py mundo        resumen del mundo
      formatos.py pantalla M N las casillas de la pantalla N del mapa M
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROM = open(os.path.join(RAIZ, "malaya.rom"), "rb").read()

MUNDO = 0xAC3F          # b1
MUNDO_FIN = 0xBEE3      # la primera instruccion de detras (b1:BEE3)


def b(banco, a):
    return ROM[banco * 0x4000 + a - (0x4000 if banco == 0 else 0x8000)]


def tramo(banco, a, n):
    o = banco * 0x4000 + a - (0x4000 if banco == 0 else 0x8000)
    return ROM[o:o + n]


# --------------------------------------------------------------------------- objetos de la lista (b0:5B1C)
def lee_objeto(dat, i, repetido):
    """Un objeto de la lista desde dat[i]. Devuelve (objeto, i nuevo, sigue_repetido).
    objeto = dict(tipo, pos, datos, bytes)."""
    if repetido is not None:                       # b0:5CEE: solo la posicion, mismo tipo
        p = dat[i]
        return dict(tipo=repetido, pos=p, datos=[], n=1), i + 1, (repetido if p & 8 else None)
    t = dat[i]
    j = i + 1
    if t == 0:                                     # etiqueta de destino
        return dict(tipo=0, etiqueta=dat[j], n=2), j + 1, None
    if t == 1:                                     # la zona e usa la paleta n
        return dict(tipo=1, zona=dat[j], paleta=dat[j + 1], n=3), j + 2, None
    if t in (0x6D, 0x6E) or 0x1F <= t < 0x24:
        return dict(tipo=t, pos=dat[j], datos=[dat[j + 1]], n=3), j + 2, None
    if t == 0x0E or t == 0x0B or t == 0x0C or t == 0x0D or t == 0x07 or t == 0x09:
        return dict(tipo=t, n=1), j, None
    if 2 <= t <= 5:
        k = 4 if t in (2, 5) else 3
        return dict(tipo=t, pos=dat[j], datos=list(dat[j + 1:j + k]), n=1 + k), j + k, None
    if t in (0x15, 0x18):
        piezas = []
        k = j
        for _ in range(12):
            piezas.append((dat[k], dat[k + 1] & 0x3F))
            fin = dat[k + 1] & 0x80
            k += 2
            if fin:
                break
        return dict(tipo=t, piezas=piezas, n=k - i), k, None
    if t == 6:
        return dict(tipo=6, cancion=dat[j], n=2), j + 1, None
    if t in (0x40, 0x6B, 0x42):
        return dict(tipo=t, pos=dat[j], datos=[dat[j + 1]], n=3), j + 2, None
    if t in (0x41, 0x33):
        return dict(tipo=t, pos=dat[j], datos=list(dat[j + 1:j + 4]), n=5), j + 4, None
    if t in (0x4E, 0x52, 0x16, 0x43):
        return dict(tipo=t, pos=dat[j], datos=list(dat[j + 1:j + 3]), n=4), j + 3, None
    if t == 0x14:
        return dict(tipo=t, pos=dat[j], datos=[], n=2), j + 1, None
    if t == 0x2F:
        return dict(tipo=t, pos=dat[j], datos=list(dat[j + 1:j + 3]), n=4), j + 3, None
    if t == 0x50:
        return dict(tipo=t, datos=[dat[j]], n=2), j + 1, None
    p = dat[j]                                     # el resto: la posicion (3 bits de Y; el bit 3, repetido)
    return dict(tipo=t, pos=p, datos=[], n=2), j + 1, (t if p & 8 else None)


def mundo():
    """Las entradas del mundo: [dict(dir, mapa, pantalla, objetos)]."""
    dat = tramo(1, MUNDO, MUNDO_FIN - MUNDO)
    out = []
    i = 0
    while i < len(dat):
        s = dat[i]
        if s == 0xFF:
            out.append(dict(dir=MUNDO + i, fin=True))
            i += 1
            continue
        assert 0xF0 <= s < 0xFF, "b1:%04X 0x%02X no es un separador" % (MUNDO + i, s)
        if i + 1 >= len(dat):                      # el separador del final (b1:BEE2)
            out.append(dict(dir=MUNDO + i, fin=True))
            break
        e = dict(dir=MUNDO + i, mapa=s & 0x0F, pantalla=dat[i + 1], objetos=[])
        i += 2
        rep = None
        while i < len(dat) and dat[i] < 0xF0:      # tambien las posiciones repetidas (b0:5B24)
            o, i, rep = lee_objeto(dat, i, rep)
            e["objetos"].append(o)
        out.append(e)
    return out


# --------------------------------------------------------------------------- pantallas (b0:5730, b0:579F)
def dir_pantalla(mapa, n):
    """(banco, direccion) de la pantalla comprimida n del mapa (b0:5730 + b0:5792)."""
    if mapa < 2:
        banco, a, salta = 6, 0x8004, n + mapa * 0  # el mapa 1 sigue al 0: se cuenta en el numero de pantalla
        salta = n
    else:
        banco, a, salta = 7, 0xB604, n
    # b0:5730: D = mapa (mapas 0/1) o mapa - 2; DE = D * 256 + E pantallas a saltar
    d = mapa if mapa < 2 else mapa - 2
    salta = d * 256 + n
    while salta:
        while b(banco, a) != 0xFF:
            a += 1
        a += 1
        salta -= 1
    return banco, a


def descomprime(banco, a):
    """b0:579F: (juego, zona, 144 casillas, bytes leidos)."""
    ini = a
    if b(banco, a) == 0xFE:
        return 0, 0, [0] * 144, 1
    cab = b(banco, a)
    juego, zona = cab & 7, (cab >> 3) & 0x1F
    a += 1
    cas = []
    while True:
        x = b(banco, a)
        if x == 0xFF:
            a += 1
            break
        k = x & 0xC0
        if k == 0:
            cas.append(x)
            a += 1
        elif k == 0x40:
            c = x & 0x3F
            n = b(banco, a + 1)
            a += 2
            if n & 0x7F == 0:
                continue
            if n & 0x80:
                c2 = b(banco, a) & 0x3F
                a += 1
                for k2 in range(n & 0x7F):
                    cas.append(c if k2 % 2 == 0 else c2)
            else:
                cas += [c] * n
        elif k == 0x80:
            cas += [x & 0x3F] * 2
            a += 1
        else:
            c = x & 0x3F
            n = b(banco, a + 1)
            a += 2
            while n:
                y = b(banco, a)
                a += 1
                for _ in range(4):
                    y = ((y << 2) | (y >> 6)) & 0xFF
                    cas.append(c + (y & 3))
                    n -= 1
                    if not n:
                        break
    return juego, zona, cas, a - ini


# --------------------------------------------------------------------------- sonido (b0:4634-4A68)
# Las canciones: b5:8780-8FFF copiado a 0xC000 (b0:4472): 11 canciones de 3 pistas (6 bytes cada una). Los efectos:
# b7:9F00-A2FF copiado a 0xC880: 25 efectos, una pista cada uno (palabra). Todo lo que apuntan es RAM: 0xC000 +
# (direccion - origen de la copia).
CANCIONES = (5, 0x8780, 0xC000, 0x880, 11)
EFECTOS = (7, 0x9F00, 0xC880, 0x400, 25)


def _byte_ram(copia, d):
    bq, a, ram, n, _ = copia
    assert ram <= d < ram + n, "0x%04X fuera de la copia" % d
    return b(bq, a + d - ram)


def _palabra_ram(copia, d):
    return _byte_ram(copia, d) | _byte_ram(copia, d + 1) << 8


def lee_pista(copia, ini, usados, en_sub=False, vistos=None):
    """Recorre una pista desde ini (RAM) como b0:4701-487C; apunta en usados {direccion RAM: que es}. Devuelve las
    envolventes y secuencias de ruido que nombra. 0xEC solo vuelve dentro de una subrutina (b0:47DE: fuera no hace
    nada) y una 0xFF dentro de una subrutina se salta (b0:47C1)."""
    env = set()
    vistos = set() if vistos is None else vistos
    d = ini
    while (d, en_sub) not in vistos:
        vistos.add((d, en_sub))
        x = _byte_ram(copia, d)
        usados[d] = "pista"
        if x >= 0xEC:
            o = 0x100 - x
            if o == 0x14:                               # 0xEC: vuelve (solo en una subrutina)
                if en_sub:
                    return env
                d += 1
                continue
            if o == 1:                                  # 0xFF nn: subrutina
                usados[d + 1] = usados[d + 2] = "pista"
                if not en_sub:
                    env |= lee_pista(copia, _palabra_ram(copia, d + 1), usados, True, vistos)
                d += 3
                continue
            if o == 2:                                  # 0xFE n nn: repite n veces; n = 0, salto para siempre
                usados[d + 1] = usados[d + 2] = usados[d + 3] = "pista"
                w = _palabra_ram(copia, d + 2)
                if _byte_ram(copia, d + 1) == 0:
                    d = w
                    continue
                env |= lee_pista(copia, w, usados, en_sub, vistos)
                d += 4
                continue
            if o in (3, 4, 7):                          # envolventes y ruido
                usados[d + 1] = usados[d + 2] = "pista"
                env.add(({3: "volumen", 4: "tono", 7: "ruido"}[o], _palabra_ram(copia, d + 1)))
                d += 3
                continue
            if o in (5, 6, 9):                          # duracion, tempo, atenuacion
                usados[d + 1] = "pista"
                d += 2
                continue
            if o in (8, 10, 11):
                d += 1
                continue
            return env                                  # 0xED-0xF4: fin de la pista
        if x & 0x80:                                    # nota con la duracion por defecto
            d += 1
            continue
        dur = _byte_ram(copia, d + 1)
        usados[d + 1] = "pista"
        if dur & 0x80:
            usados[d + 2] = "pista"
            d += 3
        else:
            d += 2
    return env


def lee_envolvente(copia, tipo, d, usados):
    """b0:4942 (volumen), b0:48F8 (tono) y b0:48BF (ruido): hasta su fin."""
    vistos = set()
    while d not in vistos:
        vistos.add(d)
        x = _byte_ram(copia, d)
        usados[d] = tipo
        if tipo == "volumen":
            if x & 0x80:
                if x == 0xFF:
                    return
                usados[d + 1] = usados[d + 2] = tipo
                d = _palabra_ram(copia, d + 1)
                continue
            if x >= 0x10:
                usados[d + 1] = tipo
                d += 2
            else:
                d += 1
        elif tipo == "tono":
            if x == 0x80:
                return
            if x == 0x81:
                usados[d + 1] = usados[d + 2] = tipo
                d = _palabra_ram(copia, d + 1)
                continue
            if x == 0x82:
                usados[d + 1] = tipo
                d += 2
                continue
            d += 1
        else:
            if x == 0xFF:
                return
            d += 1


def sonido(copia):
    """{direccion RAM: que es} de todo lo que leen las canciones (o los efectos) de la copia."""
    bq, a, ram, n, cuantas = copia
    usados = {}
    pistas = []
    if copia is CANCIONES:
        for c in range(cuantas):
            for k in range(3):
                usados[ram + 6 * c + 2 * k] = usados[ram + 6 * c + 2 * k + 1] = "tabla"
                pistas.append(_palabra_ram(copia, ram + 6 * c + 2 * k))
    else:
        for c in range(cuantas):
            usados[ram + 2 * c] = usados[ram + 2 * c + 1] = "tabla"
            pistas.append(_palabra_ram(copia, ram + 2 * c))
    env = set()
    for p in pistas:
        env |= lee_pista(copia, p, usados)
    for tipo, d in env:
        lee_envolvente(copia, tipo, d, usados)
    return usados


def main(argv):
    if len(argv) > 1 and argv[1] == "mundo":
        m = [e for e in mundo() if not e.get("fin")]
        print("%d entradas, %d objetos" % (len(m), sum(len(e["objetos"]) for e in m)))
        for e in m[:30]:
            print("b1:%04X mapa %d pantalla %3d  %s" % (e["dir"], e["mapa"], e["pantalla"],
                  " ".join("%02X" % o["tipo"] for o in e["objetos"])))
    elif len(argv) > 1 and argv[1] == "sonido":
        for copia in (CANCIONES, EFECTOS):
            u = sonido(copia)
            bq, a, ram, n, c = copia
            print("b%d:%04X: %d de %d bytes leidos; el ultimo 0x%04X" % (bq, a, len(u), n, max(u)))
    elif len(argv) > 3 and argv[1] == "pantalla":
        bq, a = dir_pantalla(int(argv[2]), int(argv[3]))
        j, z, cas, n = descomprime(bq, a)
        print("b%d:%04X juego %d zona %d (%d bytes, %d casillas)" % (bq, a, j, z, n, len(cas)))
        for f in range(9):
            print(" ".join("%02X" % c for c in cas[f * 16:(f + 1) * 16]))
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
