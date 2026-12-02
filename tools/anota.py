#!/usr/bin/env python3
"""Anota lo que ya esta identificado, en todas las instrucciones donde aparece:

- RUTINAS: cada `call`/`jp` a una rutina con nombre (directiva L de las notas) lleva su nombre y la primera
  frase de lo que hace. Las del banco 0 a la ventana de 0x8000, con el banco que dice tools/bancos.py.
- BANCO: `ld a,n` + `call pon_banco` -> "banco n en 0x8000".
- SONIDO: `ld a,n` + `call sonido` (b0:6677) -> "sonido 0xNN".
- VDP: `ld bc,VVRRh` + `call vdp_reg` -> "R#RR = 0xVV".
- FICHA: cada `(ix+n)` / `(iy+n)` con el nombre del campo de la ficha de objeto (FICHA, abajo).
- RAM: cada direccion de VARIABLES que aparece como operando.
- MODISMOS: secuencias que se repiten igual y hacen siempre lo mismo.

Lo escrito a mano va en src/bN.mano; --escribe compone src/bN.notes = src/bN.mano + una seccion con los
automaticos. Donde ya hay un comentario a mano (una C en el .mano) no pone nada.

Uso:  anota.py           cuenta los que pondria en cada banco
      anota.py --escribe  y los escribe
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402
import ver  # noqa: E402

INI = "# --- AUTO (tools/anota.py): no tocar a mano, se reescribe ---"

# La ficha de un objeto (0x34 bytes en 0xD25B + n * 0x34; 12 objetos). Cada campo con donde se ve.
FICHA = {
}

# RAM: cada una con la rutina donde se ve que es.
VARIABLES = {
}

MODISMOS = [
    [(r"ld a,\(00006h\)", "el puerto de lectura del VDP (0x98)"), (r"ld c,a", "en C")],
    [(r"ld a,\(00007h\)", "el puerto de escritura del VDP (0x98)"), (r"ld c,a", "en C")],
    [(r"ld a,\(hl\)", "HL = la palabra de (HL)"), (r"inc hl", None), (r"ld h,\(hl\)", None), (r"ld l,a", None)],
    [(r"ld e,\(hl\)", "DE = la palabra de (HL)"), (r"inc hl", None), (r"ld d,\(hl\)", None)],
    [(r"ld e,a", "DE = A"), (r"ld d,000h", None)],
    [(r"ld l,a", "HL = A"), (r"ld h,000h", None)],
    [(r"rrca", "los 4 bits altos abajo (/ 16)"), (r"rrca", None), (r"rrca", None), (r"rrca", None)],
    [(r"rlca", "los 4 bits bajos arriba (* 16)"), (r"rlca", None), (r"rlca", None), (r"rlca", None)],
    [(r"add a,a", "* 16"), (r"add a,a", None), (r"add a,a", None), (r"add a,a", None)],
    [(r"add a,a", "* 8"), (r"add a,a", None), (r"add a,a", None)],
    [(r"add a,a", "* 4"), (r"add a,a", None)],
    [(r"add hl,hl", "* 32"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "* 16"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "* 8"), (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "* 4"), (r"add hl,hl", None)],
    [(r"push ix", "HL = IX"), (r"pop hl", None)],
    [(r"push hl", "IY = HL"), (r"pop iy", None)],
    [(r"push hl", "IX = HL"), (r"pop ix", None)],
    [(r"push de", "IX = DE"), (r"pop ix", None)],
    [(r"or a", "sin acarreo"), (r"sbc hl,de", "HL - DE")],
    [(r"or a", "sin acarreo"), (r"sbc hl,bc", "HL - BC")],
    [(r"ld a,h", "HL = 0?"), (r"or l", None)],
    [(r"ld a,d", "DE = 0?"), (r"or e", None)],
    [(r"ld a,b", "BC = 0?"), (r"or c", None)],
    [(r"scf", "acarreo: si"), (r"ret", None)],
    [(r"ld a,\(ix\+000h\)", "el tipo"), (r"or a", "libre?")],
]

CANAL = {
}

SIN_FICHA = set()

RE_IX = re.compile(r"\((i[xy])\+0?([0-9a-f]+)h\)")
RE_LDA = re.compile(r"^ld a,0?([0-9a-f]{1,2})h$")
RE_LDBC = re.compile(r"^ld bc,0?([0-9a-f]{4})h$")
RE_DIR = re.compile(r"\b0?([0-9a-f]{4})h\b")


def notas(b):
    """Lo escrito a mano esta en src/bN.mano; src/bN.notes = eso + los automaticos (lo escribe --escribe)."""
    mano = os.path.join(RAIZ, "src", "b%d.mano" % b)
    lineas = open(mano, encoding="utf-8").read().splitlines() if os.path.exists(mano) else []
    return os.path.join(RAIZ, "src", "b%d.notes" % b), lineas


def nombres():
    """{(banco, dir): (nombre, primera frase)} de todas las L a mano."""
    out = {}
    for b in range(C.N):
        for ln in notas(b)[1]:
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                desc = p[3] if len(p) > 3 else ""
                out[(b, int(p[1], 0))] = (p[2], re.split(r"[:;(]", desc)[0].strip()[:70])
    return out


def modismos(b, hechos, out):
    lin = [x for x in ver.lineas(b)]
    i = 0
    while i < len(lin):
        for pat in MODISMOS:
            if i + len(pat) > len(lin):
                continue
            ok = True
            for k, (rx, _) in enumerate(pat):
                ad, ins, _c = lin[i + k]
                if ad is None or not re.fullmatch(rx, ins):
                    ok = False
                    break
            if ok:
                for k, (_, com) in enumerate(pat):
                    ad = lin[i + k][0]
                    if com and ad not in hechos and ad not in out:
                        out[ad] = com
                i += len(pat) - 1
                break
        i += 1


def propuestas(b, nom, ventana):
    por_nombre = {(bb, n): a for (bb, a), (n, _) in nom.items()}
    ruta, lineas = notas(b)
    hechos = set()
    for ln in lineas:
        p = ln.split(None, 2)
        if len(p) >= 2 and p[0] == "C":
            hechos.add(int(p[1], 0))
    out = {}
    prev = None
    for ad, ins, c in ver.lineas(b):
        if ad is None:
            continue
        if ad in hechos:
            prev = (ad, ins)
            continue
        txt = None
        mm = re.match(r"(call|jp)\s+(?:(?:n?z|n?c|p[oe]?|m),)?(\w+)$", ins)
        dst = None
        if mm:
            t = mm.group(2)
            if re.match(r"^L_[0-9A-F]{4}$", t):
                dst = int(t[2:], 16)
            elif re.match(r"^0?[0-9a-f]{4}h$", t):
                dst = int(t.rstrip("h"), 16)
            else:
                dst = por_nombre.get((b, t), por_nombre.get((0, t)))
        if dst is not None:
            lda = RE_LDA.match(prev[1]) if prev else None
            ldbc = RE_LDBC.match(prev[1]) if prev else None
            if dst == C.PON_BANCO and lda:
                txt = "banco %d en 0x8000" % int(lda.group(1), 16)
            else:
                if dst < 0x8000:
                    bd = 0
                elif b == 0:
                    bd = ventana.get(ad)
                else:
                    bd = b
                nm = nom.get((bd, dst))
                if nm:
                    txt = nm[0] + (": " + nm[1] if nm[1] else "")
                    if b == 0 and bd and bd != 0:
                        txt = "b%d " % bd + txt
        if txt is None and b in SIN_FICHA:
            m = RE_IX.search(ins)
            if m and m.group(1) == "iy" and int(m.group(2), 16) in CANAL:
                txt = "canal +0x%02X %s" % (int(m.group(2), 16), CANAL[int(m.group(2), 16)])
        if txt is None and b not in SIN_FICHA:
            m = RE_IX.search(ins)
            if m and m.group(1) == "ix" and int(m.group(2), 16) in FICHA:
                txt = "+0x%02X %s" % (int(m.group(2), 16), FICHA[int(m.group(2), 16)])
        if txt is None:
            for m in RE_DIR.finditer(ins):
                v = int(m.group(1), 16)
                if v in VARIABLES:
                    txt = "0x%04X %s" % (v, VARIABLES[v])
                    break
        if txt:
            out[ad] = txt
        prev = (ad, ins)
    modismos(b, hechos, out)
    return ruta, lineas, out


def main(argv):
    d, ts, extra, datos = B.todo()
    ventana = {}
    for pc, dst in ts["b0"].externos:
        if 0x8000 <= dst < 0xC000:
            ventana[pc] = B.banco_de("b0", ts["b0"], pc)[0]
    nom = nombres()
    for b in range(C.N):
        ruta, lineas, out = propuestas(b, nom, ventana)
        print("b%d: %d comentarios automaticos" % (b, len(out)))
        if "--escribe" in argv:
            with open(ruta, "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(lineas + [INI] + ["C %#06x %s" % (a, t) for a, t in sorted(out.items())]) + "\n")


if __name__ == "__main__":
    main(sys.argv)
