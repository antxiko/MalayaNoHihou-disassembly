#!/usr/bin/env python3
"""Los textos del cartucho, como los escribe b0:521F.

Los 92 mensajes estan en b7:A880 (0x00-0x5B, hasta b7:B5FE; detras un byte suelto, 0x98), cada uno acabado en 0 (b0:6358 los cuenta). Las letras: 0x20-0x5F son las de
siempre; 0xA1-0xDF son los kana de media anchura (como JIS X 0201): hiragana, o katakana tras la orden 0xF7
(b0:54CA suma 0x60 en la fuente; la pantalla de la intro lo confirma); 0xDE y 0xDF son el tenten y el maru de la letra de delante. Las ordenes
(b0:5227-528F): 0xFF letras de dibujo, 0xFE ventana fija, 0xFD x y w h ventana, 0xFC n la letra de detras n veces, 0xFB guarda
ventana, 0xFA borra ventana, 0xF8 espera, 0xF7 hiragana/katakana, 0xF6/0xF5 guarda/vuelve el cursor, 0xF4 pausa,
0xF3 letras con sombra, 0xF2 n velocidad, 0xF1 ruido, 0xF0 cortable, 0xEE ruido y espera, 0xED vuelve y borra,
0x0D linea nueva.

Uso:  textos.py            escribe textos/mensajes.txt (cada mensaje en kana, con sus ordenes entre corchetes)
"""
import os
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

MENSAJES = 0xA880
CUANTOS = 92

ORDENES = {0xFE: "ventana", 0xFB: "guarda", 0xFA: "borra", 0xF8: "espera", 0xF6: "cursor",
           0xF5: "vuelve", 0xF4: "pausa", 0xF3: "sombra", 0xF1: "ruido", 0xF0: "cortable", 0xEE: "ruido+espera",
           0xED: "vuelve+borra"}


# Las letras propias de la fuente (b5:A000) en la zona ASCII: katakana para escribir マラヤ, パスワード, ゴールド...
# (medido dibujando la fuente: tools/imagenes.py fuente)
PROPIAS = {0x22: "゛", 0x23: "カ", 0x24: "キ", 0x25: "マ", 0x26: "ラ", 0x27: "ヤ", 0x2A: "×", 0x2B: "◎",
           0x3A: "▼", 0x3B: "￣", 0x3C: "ハ", 0x3D: "ス", 0x3E: "ワ", 0x5B: "コ", 0x5C: "ー", 0x5D: "ル", 0x5E: "ト"}


def kana(c, hira):
    """La letra 0xA1-0xDF en kana de anchura completa (hiragana o katakana)."""
    k = unicodedata.normalize("NFKC", bytes([c]).decode("cp932"))
    if hira and "ァ" <= k <= "ヶ":
        k = chr(ord(k) - 0x60)
    return k


def mensajes():
    """[(direccion, bytes)] de los 92 mensajes."""
    out = []
    a = MENSAJES
    for _ in range(CUANTOS):
        ini = a
        while F.b(7, a) != 0:
            a += 1
        out.append((ini, F.tramo(7, ini, a - ini)))
        a += 1
    return out


def texto(bs):
    """El mensaje en Unicode, con las ordenes entre corchetes y las lineas nuevas como \\n."""
    s, hira, i, dibujo = [], True, 0, False
    while i < len(bs):
        c = bs[i]
        i += 1
        if c == 0xFF:
            dibujo = not dibujo
            s.append("[dibujo]" if dibujo else "[/dibujo]")
        elif c == 0xFC:
            s.append("[%dx]" % bs[i])
            i += 1
        elif dibujo:
            s.append("{%02X}" % c)                 # una pieza de la fuente de dibujo (b0:53F2)
        elif c == 0x0D:
            s.append("\n")
        elif c == 0xF7:
            hira = not hira
        elif c == 0xFD:
            s.append("[ventana %d,%d %dx%d]" % tuple(bs[i:i + 4]))
            i += 4
        elif c == 0xF2:
            s.append("[velocidad %d]" % bs[i])
            i += 1
        elif c in ORDENES:
            s.append("[%s]" % ORDENES[c])
        elif c in (0xDE, 0xDF) and s:
            s[-1] = unicodedata.normalize("NFC", s[-1] + ("゙" if c == 0xDE else "゚"))
        elif 0xA1 <= c <= 0xDD:
            s.append(kana(c, hira))
        elif c in PROPIAS:
            s.append(PROPIAS[c])
        elif 0x20 <= c < 0x7F:
            s.append(chr(c))
        else:
            s.append("[%02X]" % c)
    return "".join(s)


def final():
    """Las cadenas del texto del final (b7:A600-A87F, dos partes acabadas en 0xEF): [(direccion, texto)]."""
    t = F.tramo(7, 0xA600, 0x280)
    out, a = [], 0
    while a < len(t):
        j = t.index(0, a) if 0 in t[a:] else len(t)
        if j > a:
            out.append((0xA600 + a, texto(t[a:j].replace(bytes([0xEF]), b""))))
        a = j + 1
    return out


def main():
    os.makedirs(os.path.join(RAIZ, "textos"), exist_ok=True)
    with open(os.path.join(RAIZ, "textos", "mensajes.txt"), "w", encoding="utf-8", newline="\n") as f:
        for n, (a, bs) in enumerate(mensajes()):
            f.write("== 0x%02X  b7:%04X\n%s\n\n" % (n, a, texto(bs)))
        f.write("== el final  b7:A600\n")
        for a, s in final():
            f.write("%s\n" % s)
    print("%d mensajes y el final" % CUANTOS)


if __name__ == "__main__":
    main()
