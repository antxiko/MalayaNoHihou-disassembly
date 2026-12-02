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
    0x00: "banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)", 0x01: "tipo (b0:5E18)",
    0x02: "Y", 0x03: "X", 0x04: "primer sprite", 0x05: "primer patron (dibujo base)",
    0x06: "atributos (baja)", 0x07: "atributos (alta)", 0x08: "sentido en X (1 / -1)",
    0x09: "sentido en Y (1 / -1)", 0x0A: "ancho de la puerta", 0x0C: "recorrido (bajo)", 0x0D: "recorrido (alto)",
    0x0E: "cuenta del paso", 0x10: "dato (mensaje, bandera o cuenta)", 0x11: "lo que deja (b0:7636)",
    0x12: "tabla de recorridos / destino (bajo)", 0x13: "tabla de recorridos / destino (alto)", 0x14: "vida",
    0x15: "recorrido elegido / vida pintada", 0x16: "colores en la VRAM (bajo)", 0x17: "colores en la VRAM (alto)",
    0x18: "colores en la RAM (bajo)", 0x19: "colores en la RAM (alto)",
    0x1A: "golpes (7 empujado, 6 no muere, 5 marcado)", 0x1B: "cuadros de parpadeo (tocado)", 0x1C: "ancho",
    0x1D: "alto", 0x1E: "contador de dibujos", 0x1F: "cuenta del dibujo", 0x20: "cuadros por dibujo",
    0x21: "desplazamiento del dibujo mirando a la derecha", 0x22: "paso entre dibujos",
    0x23: "media caja en X", 0x24: "media caja en Y", 0x25: "banderas de choque (7 barra de vida, 6 dana parpadeando)",
    0x26: "cuadros por paso", 0x27: "va y viene", 0x28: "estado", 0x29: "espera", 0x2A: "Y de salida",
    0x2B: "X de salida", 0x2C: "cuenta del ritmo", 0x2D: "recarga del ritmo", 0x2E: "mascara del ritmo",
    0x2F: "segundo recorrido (bajo)", 0x30: "segundo recorrido (alto)", 0x31: "mascara de velocidad Y",
    0x32: "mascara de velocidad X", 0x33: "empuje",
}

# RAM: cada una con la rutina donde se ve que es.
VARIABLES = {
    0xCC82: "pila del bucle", 0xCC84: "tamano de la orden del VDP", 0xCC86: "pagina que se ve",
    0xCC87: "Y de origen de la orden", 0xCC89: "Y de destino de la orden", 0xCC8B: "orden del VDP",
    0xCC8C: "ARG de la orden", 0xCC8D: "S#0 del cuadro", 0xCC8E: "entrada del mapa", 0xCC90: "color del texto",
    0xCC9C: "ha llegado el cuadro", 0xCC9D: "reloj de cuadros", 0xCC9E: "juego de casillas en el banco",
    0xCC9F: "zona", 0xCCA1: "Y del protagonista", 0xCCA2: "X del protagonista", 0xCCA3: "Y que quiere tomar",
    0xCCA4: "X que quiere tomar", 0xCCA5: "agachado", 0xCCA6: "direccion (0 der, 1 izq, 2 abajo, 3 arriba)",
    0xCCA7: "salto el cuadro de antes", 0xCCA8: "accion el cuadro de antes", 0xCCA9: "salto pulsado",
    0xCCAA: "salto mantenido", 0xCCAB: "accion pulsada", 0xCCAC: "accion mantenida",
    0xCCAD: "a donde mira (1 der, 2 izq)", 0xCCAF: "impulso", 0xCCB0: "estado (0 suelo, 1 aire, 2 escalera, FF muerte)",
    0xCCB2: "paso del salto", 0xCCB4: "subida que queda", 0xCCB5: "muelle", 0xCCB8: "postura",
    0xCCB9: "paso de andar", 0xCCBB: "golpe o cura pendiente", 0xCCBC: "vidas", 0xCCBD: "cuadros sin golpes",
    0xCCC0: "sprites usados", 0xCCBF: "patrones usados", 0xCCD2: "vida maxima", 0xCCD3: "vida", 0xCCD4: "oro",
    0xCCD6: "oro pendiente", 0xCCEE: "cambio de pantalla", 0xCCF6: "modo de dibujos", 0xCCF8: "arma",
    0xCCF9: "golpe (1 prepara, 2 golpea)", 0xCCFF: "arma fuerte", 0xCD04: "oscuridad", 0xCD05: "juego de casillas",
    0xCD06: "zona nueva", 0xCD10: "cancion", 0xCD11: "efecto", 0xCD13: "fuerza del golpe recibido",
    0xCD1B: "entrada del mapa de la vuelta", 0xCD1D: "vuelta", 0xCD1F: "juego de patrones altos",
    0xCD23: "magia", 0xCD24: "nivel de magia", 0xCD25: "nivel del arma", 0xCD38: "vuelta actual",
    0xCD39: "semilla del azar", 0xCD44: "mandos automaticos", 0xCD45: "direccion automatica",
    0xCD53: "contrasena", 0xCD74: "magia (cuenta)", 0xCD75: "llaves", 0xCD76: "bombas", 0xCD77: "frascos",
    0xCD78: "botas", 0xCFA6: "banderas de las puertas", 0xD1D8: "caja del golpe", 0xD1E8: "bomba",
    0xD25B: "fichas de los objetos", 0xCE00: "casillas de la pantalla", 0xCE90: "choque de las casillas",
    0xCD80: "atributos de los sprites",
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
    [(r"add hl,hl", "* 128"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None),
     (r"add hl,hl", None), (r"add hl,hl", None)],
    [(r"add hl,hl", "* 64"), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None), (r"add hl,hl", None),
     (r"add hl,hl", None)],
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

# Donde IX/IY no son la ficha de un objeto: (banco, desde, hasta, campos de IX, campos de IY). None = sin comentar.
PISTA = {0x00: "tempo", 0x01: "cuenta de la nota (baja)", 0x02: "cuenta de la nota (alta)", 0x03: "pista (baja)",
         0x04: "pista (alta)", 0x05: "envolvente de volumen (baja)", 0x06: "envolvente de volumen (alta)",
         0x07: "envolvente de tono (baja)", 0x08: "envolvente de tono (alta)", 0x09: "duracion por defecto (baja)",
         0x0A: "duracion por defecto (alta)", 0x0B: "en subrutina (bit 7)", 0x0C: "vuelta (baja)",
         0x0D: "vuelta (alta)", 0x0E: "cuenta de repeticion"}
CANAL = {0x00: "mezclador (0x38 tono, 0x3F callado)", 0x01: "periodo (bajo)", 0x02: "periodo (alto)",
         0x03: "volumen: puntero (bajo)", 0x04: "volumen: puntero (alto)", 0x05: "tono: puntero (bajo)",
         0x06: "tono: puntero (alto)", 0x07: "volumen", 0x08: "cuenta del volumen", 0x09: "periodo de la nota (bajo)",
         0x0A: "periodo de la nota (alto)", 0x0B: "cuenta del tono", 0x0C: "ruido en marcha (bit 7)",
         0x0D: "ruido: puntero (bajo)", 0x0E: "ruido: puntero (alto)", 0x0F: "ruido: principio (bajo)",
         0x10: "ruido: principio (alto)", 0x11: "atenuacion"}
DISPARO = {0x00: "estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)", 0x01: "caja: Y", 0x02: "caja: X",
           0x03: "lo que hace (0 magia, 1 bomba, 2 punto)", 0x04: "Y", 0x05: "X", 0x06: "sentido / fuerza",
           0x07: "atributo (bajo)", 0x08: "atributo (alto)", 0x09: "patron", 0x0A: "cuadros", 0x0C: "recorrido (bajo)",
           0x0D: "recorrido (alto)", 0x0E: "caja: Y de abajo", 0x0F: "caja: X de la derecha"}
RANGOS = [
    (0, 0x4634, 0x4B2A, PISTA, CANAL),
    (0, 0x6CCA, 0x6D1A, None, None),
    (0, 0x7367, 0x75DF, DISPARO, DISPARO),
    (0, 0x75DF, 0x7636, FICHA, DISPARO),
    (0, 0x7D3F, 0x7E25, None, None),
    (1, 0x8386, 0x840B, DISPARO, None),
    (1, 0xAC00, 0xAC2C, None, None),
    (1, 0xAAFC, 0xAB21, None, None),
]
SIN_FICHA = set()


def campos(b, ad):
    for bb, a, z, dix, diy in RANGOS:
        if bb == b and a <= ad < z:
            return dix, diy
    return FICHA, None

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


# Los parametros de las llamadas conocidas: rutina -> [(registro, como se dice)]. El `ld` del registro, en las 4
# instrucciones de delante de la llamada, lleva el valor dicho asi.
PARAMS = {
    "efecto": [("a", "efecto 0x%02X")], "efecto_ya": [("a", "efecto 0x%02X")],
    "efecto_si_otro": [("a", "efecto 0x%02X")], "pon_cancion": [("a", "cancion 0x%02X")],
    "mensaje": [("l", "mensaje 0x%02X"), ("de", "en la casilla (0x%02X, 0x%02X)")],
    "mensaje_color": [("l", "mensaje 0x%02X"), ("de", "en la casilla (0x%02X, 0x%02X)"), ("c", "color %d")],
    "dice": [("l", "mensaje 0x%02X")], "dice_y_espera": [("l", "mensaje 0x%02X")],
    "habla_y_pregunta": [("l", "mensaje 0x%02X")],
    "espera_cuadros": [("b", "%d cuadros")], "espera_o_tecla": [("b", "%d cuadros")],
    "espera_reloj": [("c", "hasta %d cuadros")],
    "crea_objeto": [("hl", "el descriptor")], "crea_objeto_0": [("hl", "el descriptor")],
    "copia_a_d258": [("hl", "los colores")],
    "pon_registro": [("a", "registro %d"), ("d", "valor 0x%02X")],
    "rellena": [("a", "con 0x%02X"), ("b", "%d bytes")], "rellena_vram": [("a", "con 0x%02X"), ("b", "%d bytes")],
    "carga_patrones": [("a", "al patron 0x%02X"), ("c", "desde el 0x%02X"), ("b", "%d patrones")],
    "carga_patrones_espejo": [("a", "al patron 0x%02X"), ("c", "desde el 0x%02X"), ("b", "%d patrones")],
    "colores_sprites": [("a", "al sprite %d"), ("c", "desde los colores %d"), ("b", "%d sprites")],
    "rellena_hmmv": [("b", "con el byte 0x%02X")], "pinta_numero_2": [("e", "en la Y 0x%02X")],
    "menu": [("c", "%d opciones")], "menu_con_salida": [("c", "%d opciones")],
}
RE_LDP = re.compile(r"^ld (a|b|c|d|e|l|hl|de),0?([0-9a-f]{1,4})h$")


def parametros(b, hechos, out):
    lin = [x for x in ver.lineas(b) if x[0] is not None]
    for i, (ad, ins, _c) in enumerate(lin):
        m = re.match(r"^call (?:(?:n?z|n?c),)?(\w+)$", ins)
        if not m:
            continue
        nom = m.group(1)
        nom = nom[3:] if nom.startswith("b1 ") else nom
        for reg, fmt in PARAMS.get(nom, ()):
            for k in range(i - 1, max(-1, i - 5), -1):
                a2, ins2, _ = lin[k]
                if re.match(r"^(call|jp|jr|ret|djnz)", ins2):
                    break
                mm = RE_LDP.match(ins2)
                if mm and mm.group(1) == reg:
                    v = int(mm.group(2), 16)
                    if a2 not in hechos and a2 not in out:
                        n = fmt.count("%")
                        out[a2] = fmt % (v >> 8, v & 0xFF) if n == 2 else (fmt % v if n else fmt)
                    break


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
        if txt is None:
            m = RE_IX.search(ins)
            dix, diy = campos(b, ad)
            dd = dix if m and m.group(1) == "ix" else diy
            if m and dd and int(m.group(2), 16) in dd:
                txt = "+0x%02X %s" % (int(m.group(2), 16), dd[int(m.group(2), 16)])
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
    parametros(b, hechos, out)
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
