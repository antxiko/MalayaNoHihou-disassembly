#!/usr/bin/env python3
"""El mapa del mundo como lo recorre el juego: posiciones, pasos por los bordes, zonas y puertas.

LAS POSICIONES. Moverse de pantalla (b0:5627) es correr 0xCC8E por la lista de b1:AC3F con b0:5670/b0:567C, que
cuentan CADA byte 0xF0-0xFE (el 0xFF no cuenta): una a izquierda/derecha, diez arriba/abajo. Asi el juego ve 606
posiciones, no solo las entradas con objetos: las de relleno `F0 00 nn` (pantalla 0 del mapa 0, vacia: 0xFE en
b0:57A3) hacen a la vez de hueco en la rejilla y de etiqueta `00 nn` para las puertas, y `F0 F0`, `F0 F1`, `F0 F2`
son pantallas vacias tambien (la 0xF0-0xF2 del mapa 0).

LOS BORDES. El protagonista cambia de pantalla al llegar a X 0 / 0xF0 o Y 0 / 0x70. Un borde se puede cruzar si en
las dos pantallas hay hueco: de lado, dos filas seguidas sin el bit 6 (pared, b0:6875) en la columna del borde de
las dos; abajo, una columna de la fila de abajo sin suelo (0x48 ni plataforma bit 5, b0:68B9) y la de arriba de la
otra sin pared; arriba, igual al reves. El choque de cada casilla sale de b7:A300 + juego * 64 (b0:5761).

LAS PUERTAS. Tipos 2-5 (b0:5B79): su primer dato (+15) es la etiqueta de destino; b0:6572 busca en b1:AC3F el
primer 0 seguido de ese numero y deja HL detras: esa posicion es el destino (b0:64C9). Tipo 2 pide llave (su
bandera, b0:649D), tipo 5 es la puerta grande (se abre con la senal, b0:638C), tipo 0x17 vuelve a la posicion desde
la que se entro (0xCD0A, b0:64B4).

LAS VUELTAS: las 6 posiciones de b0:42F1 (la 1 es la salida de la partida nueva, b0:40F5).

Uso:  mapa.py             resumen
      mapa.py zonas       cada zona con sus posiciones y puertas
      mapa.py imagenes    work/mapa/zona_NN.png (mosaico de cada zona a su forma) y fase_N_xx.png (el esquema),
                          a resolucion real (1:1, una pantalla = 256 x 144); y _peq.png, la reducida que se
                          ensena en la pagina (1/2 las zonas, 1/4 los esquemas)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

DAT = F.tramo(1, F.MUNDO, F.MUNDO_FIN - F.MUNDO)
PUERTAS = {2: "llave", 3: "puerta", 4: "puerta", 5: "grande"}
VUELTAS = 0x42F1                    # b0: 6 palabras


def posiciones():
    """Cada byte 0xF0-0xFE de la lista es una posicion (b0:5670). [dict(k, dir, mapa, pantalla, objetos, vacia)]."""
    idx = [i for i, x in enumerate(DAT) if 0xF0 <= x < 0xFF]
    out = []
    for k, i in enumerate(idx):
        if i + 1 >= len(DAT):                              # el ultimo separador (b1:BEE2): sin pantalla
            break
        fin = idx[k + 1] if k + 1 < len(idx) else len(DAT)
        mapa, pant = DAT[i] & 0x0F, DAT[i + 1]
        banco, a = F.dir_pantalla(mapa, pant)
        objetos = []
        j, rep = i + 2, None
        while j < fin and DAT[j] < 0xF0:                    # b0:5B24: hasta un byte >= 0xF0
            try:
                o, j, rep = F.lee_objeto(DAT, j, rep)
            except IndexError:
                break
            o["en"] = F.MUNDO + j - o["n"]
            objetos.append(o)
        out.append(dict(k=k, dir=F.MUNDO + i, mapa=mapa, pantalla=pant, objetos=objetos,
                        vacia=F.b(banco, a) == 0xFE, comprimida=(banco, a)))
    return out


def choque(p):
    """Los 144 bytes de choque de la posicion (b0:5761)."""
    if p["vacia"]:
        return [0] * 144
    juego, _zona, cas, _n = F.descomprime(*p["comprimida"])
    return [F.b(7, 0xA300 + juego * 64 + (c & 0x3F)) for c in cas[:144]]


def salidas(c, objetos=()):
    """Por que bordes se sale de una pantalla con choque c y esos objetos. El juego solo mira la de salida (b0:5627
    cambia de pantalla al llegar al borde y deja al protagonista en el de enfrente aunque alli haya pared: asi se
    queda encerrado en las salas de los jefes).
    - derecha/izquierda: dos filas seguidas sin pared (0x42, b0:694A) en la columna del borde con algo donde pisar
      (suelo, plataforma o escalera) en las tres filas de debajo, en esa columna o la de al lado; y sin una puerta en
      esa columna (la puerta en X 0 / 0xF0 se cruza al llegar al borde, b0:658F: las salidas de las tiendas);
    - abajo: una columna de la fila de abajo sin suelo (0x48), plataforma (bit 5, b0:68B9) ni el bit 7, y la de encima
      sin pared ni el bit 7, salvo con el tipo 0x0E
      (0xCD0E: caer por abajo es un golpe 0xE2, b0:6F47: un foso);
    - arriba: una escalera (bit 4, b0:7065) en la fila de arriba, o saltando (sin el tipo 7, que pone 0xCD66 y deja
      la Y en 0, b0:6F07): el salto sube 5 * 4 + 16 = 36 puntos, 9 * 4 + 16 = 52 con las botas (0xCD78, b0:6E93, la
      tabla de b0:6EC1); de pie sobre la fila r la Y es r * 16 - 32, y sale si Y - subida < 0: un suelo (0x48 o
      bit 5) en la fila 4 o mas arriba con las casillas de encima libres; en la 5, solo con botas ("botas")."""
    tipos = {o["tipo"] for o in objetos}
    cols = {o["pos"] >> 4 for o in objetos if (2 <= o["tipo"] <= 5 or o["tipo"] == 0x17) and "pos" in o}

    def dos(col):
        if col in cols:
            return False
        dentro = 1 if col == 0 else 14
        libre = [not (c[f * 16 + col] & 0x42) for f in range(9)]
        suelo = [bool(c[f * 16 + col] & 0x78) or bool(c[f * 16 + dentro] & 0x78) for f in range(9)]
        return any(libre[f] and libre[f + 1] and any(suelo[f + 2:f + 5]) for f in range(8))
    return {"derecha": dos(15), "izquierda": dos(0),
            "abajo": 0x0E not in tipos and any(not (c[128 + x] & 0xE8) and not (c[112 + x] & 0xC2) for x in range(16)),
            "arriba": _arriba(c, tipos)}


def _arriba(c, tipos):
    if any(c[x] & 0x10 for x in range(16)):
        return True
    if 7 in tipos:
        return False
    mejor = None
    for x in range(16):
        for r in range(1, 9):
            if c[r * 16 + x] & 0x68:                       # el primer suelo de la columna
                if all(not (c[f * 16 + x] & 0x42) for f in range(r)):
                    if r <= 4:
                        return True
                    if r == 5:
                        mejor = "botas"
                break
    return mejor or False


PASO = {"derecha": 1, "izquierda": -1, "abajo": 10, "arriba": -10}


def piezas(p):
    """Las casillas (0-143, fila * 16 + columna) que tapan los tipos 0x15/0x18 al crearse (b1:A0EC: choque 0x42 o
    0x82) hasta que se quitan (b1:A117: vuelve el de antes y el efecto 8)."""
    return [c for o in p["objetos"] if o["tipo"] in (0x15, 0x18) for c, _x in o["piezas"] if c < 144]


def busca_destino(n):
    """b0:6572: el primer 0 de la lista seguido de n; HL queda detras. None si no esta (0xFF: fin)."""
    i = 0
    while i < len(DAT):
        while DAT[i] != 0:
            i += 1
        i += 1
        if i >= len(DAT):
            return None
        x = DAT[i]
        i += 1
        if x == 0xFF:
            return None
        if x == n:
            return F.MUNDO + i


def vueltas():
    t = F.tramo(0, VUELTAS, 12)
    return [t[i] | t[i + 1] << 8 for i in range(0, 12, 2)]


def grafo():
    """(pos, pasos, puertas). pasos: [(k1, k2, sentido)] con sentido 'lado'/'abajo'/'arriba' de k1 a k2.
    puertas: [dict(desde, tipo, clase, etiqueta, hacia, dir)]; hacia = k o None."""
    pos = posiciones()
    por_dir = {p["dir"]: p["k"] for p in pos}
    ch = {p["k"]: choque(p) for p in pos if not p["vacia"]}
    pasos = []
    escaleras = set()
    for p in pos:
        k = p["k"]
        if p["vacia"]:
            continue
        if any(ch[k][x] & 0x10 for x in range(16)):
            escaleras.add((k, k - 10))
        abierto = salidas(ch[k], p["objetos"])
        tapa = piezas(p)
        cerrado = abierto
        if tapa:
            c = list(ch[k])
            for x in tapa:
                c[x] |= 0x42
            cerrado = salidas(c, p["objetos"])
        for s, d in PASO.items():
            if abierto[s]:
                et = s if cerrado[s] else s + " (se abre)"
                if abierto[s] == "botas":
                    et += " (con botas)"
                pasos.append((k, k + d, et))
    caen = {(a, b) for a, b, et in pasos if et.startswith("abajo")}
    pasos = [(a, b, et) for a, b, et in pasos
             if not et.startswith("arriba") or (a, b) in escaleras or (b, a) in caen]
    return pos, pasos, _puertas(pos, por_dir)


def _puertas(pos, por_dir):
    puertas = []
    for p in pos:
        for o in p["objetos"]:
            t = o["tipo"]
            if t in PUERTAS and len(o.get("datos", [])) >= 1:
                d = busca_destino(o["datos"][0])
                puertas.append(dict(desde=p["k"], tipo=t, clase=PUERTAS[t], etiqueta=o["datos"][0],
                                    hacia=por_dir.get(d), dir=o["en"]))
            elif t == 0x17:
                puertas.append(dict(desde=p["k"], tipo=t, clase="vuelta", etiqueta=None, hacia=None,
                                    dir=o["en"]))
    return puertas


def a_la_nada(pos, pasos):
    """Los pasos que acabarian fuera de la lista o en una pantalla vacia/de relleno (el juego se perderia)."""
    return [(a, b, s) for a, b, s in pasos if not 0 <= b < len(pos) or pos[b]["vacia"]]


def pasos_buenos(pos, pasos):
    return [(a, b, s) for a, b, s in pasos if 0 <= b < len(pos) and not pos[b]["vacia"]]


def zonas(pos, pasos):
    """Componentes por los pasos de borde (sin sentido). {k: numero de zona}, zonas ordenadas por su primera k."""
    padre = {p["k"]: p["k"] for p in pos if not p["vacia"]}

    def raiz(x):
        while padre[x] != x:
            padre[x] = padre[padre[x]]
            x = padre[x]
        return x
    for a, b, _s in pasos:
        ra, rb = raiz(a), raiz(b)
        if ra != rb:
            padre[max(ra, rb)] = min(ra, rb)
    grupos = {}
    for k in sorted(padre):
        grupos.setdefault(raiz(k), []).append(k)
    zona = {}
    for n, r in enumerate(sorted(grupos)):
        for k in grupos[r]:
            zona[k] = n
    return zona


def salida(pos):
    por_dir = {p["dir"]: p["k"] for p in pos}
    return por_dir[vueltas()[1]]


def alcanzables(pos, pasos, puertas, desde):
    """Las posiciones a las que se llega desde `desde` por bordes y puertas (las 0x17 vuelven: no abren nada)."""
    sal = {}
    for a, b, _s in pasos:
        sal.setdefault(a, set()).add(b)
    for pu in puertas:
        if pu["hacia"] is not None:
            sal.setdefault(pu["desde"], set()).add(pu["hacia"])
    visto = {desde}
    pila = [desde]
    while pila:
        k = pila.pop()
        for n in sal.get(k, ()):
            if n not in visto:
                visto.add(n)
                pila.append(n)
    return visto


def fases(pos, pasos, puertas):
    """{k: fase 1-5}. Cada puerta grande (tipo 5) acaba una fase: al cruzarla b0:63C9 salta a fin_de_vida (b0:42FD:
    "STAGE n" "CLEAR!", la vuelta + 1 y la contrasena) y la vuelta siguiente es su destino. La fase n es lo que se
    alcanza desde la vuelta n sin cruzar una puerta grande, menos lo de las fases de antes."""
    por_dir = {p["dir"]: p["k"] for p in pos}
    sin_grandes = [pu for pu in puertas if pu["tipo"] != 5]
    f = {}
    for n, d in enumerate(vueltas()[1:], 1):
        for k in alcanzables(pos, pasos, sin_grandes, por_dir[d]):
            if not pos[k]["vacia"]:
                f.setdefault(k, n)
    return f


# Rotulo de cada zona grande, por una de sus pantallas: (es, en, de donde sale). "msg" = lo dice un vecino de esa
# zona o de sus casas (textos/traduccion.json); "se ve" = lo que se ve en sus pantallas (work/posiciones).
NOMBRES = {
    1: ("Pueblo de la salida", "Starting village", "msg 01, 05"),
    24: ("Bosque", "Forest", "msg 06, se ve"),
    32: ("Copas del bosque", "Forest treetops", "se ve"),
    41: ("El pueblo de al lado", "The next village", "msg 02, 0D"),
    54: ("Bosque y agua", "Forest and water", "se ve"),
    71: ("Bosque", "Forest", "se ve"),
    80: ("Montes y cascadas", "Hills and waterfalls", "se ve"),
    90: ("Bosque", "Forest", "se ve"),
    98: ("Cueva de la puerta de roca", "Cave of the rock door", "msg 03, 0C"),
    137: ("Bosque junto al agua", "Forest by the water", "se ve"),
    156: ("Campo rojo", "Red field", "se ve"),
    163: ("Montes y cascadas", "Hills and waterfalls", "se ve"),
    179: ("Bosque de noche", "Night forest", "se ve"),
    198: ("Bosque", "Forest", "se ve"),
    205: ("Pueblo", "Village", "msg 0A, 0E"),
    216: ("Pueblo del acantilado", "Cliff village", "msg 0F, 10"),
    236: ("Campo de noche", "Night field", "se ve"),
    244: ("Castillo", "Castle", "objetos.json 1C, se ve"),
    274: ("Montes de noche", "Night hills", "se ve"),
    280: ("Pueblo del lago", "Lake village", "msg 11, 12"),
    293: ("Ciudad en ruinas, bajo tierra", "Ruined town, underground", "msg 13, 16, 17"),
    312: ("Muralla roja", "Red wall", "se ve"),
    332: ("Montes y cascadas", "Hills and waterfalls", "se ve"),
    352: ("Cueva pequeña", "Small cave", "se ve"),
    354: ("El lago y la cueva de debajo", "The lake and the cave beneath", "msg 11, 1E, se ve"),
    408: ("La entrada del sello (3 estatuas)", "The sealed entrance (3 statues)", "msg 08"),
    424: ("Pueblo de la montaña", "Mountain village", "msg 14, 19"),
    435: ("Pueblo de la vieja", "The old woman's village", "msg 19, se ve"),
    454: ("Montaña", "Mountain", "msg 0D, se ve"),
    466: ("Montaña y subsuelo", "Mountain and underground", "se ve"),
    491: ("Montaña", "Mountain", "se ve"),
    500: ("Montaña y subsuelo", "Mountain and underground", "msg 1C, se ve"),
    525: ("Cima de la montaña", "Mountain top", "msg 0D, se ve"),
    537: ("La entrada del gran templo", "The great temple's entrance", "msg 1B, 1D, se ve"),
    541: ("El gran templo", "The great temple", "msg 0D, objetos.json 13/6C"),
}


def nombre_de_zona(ks, idioma=0):
    for k in sorted(ks):
        if k in NOMBRES:
            return NOMBRES[k][idioma]
    return None


# ------------------------------------------------------------------------------------------------ imagenes
POS = os.path.join(os.path.dirname(AQUI), "work", "posiciones")
SAL = os.path.join(os.path.dirname(AQUI), "work", "mapa")
COLOR = {"puerta": (255, 255, 255), "llave": (255, 210, 40), "grande": (255, 80, 80)}


def interiores(pos, zona):
    """Las zonas de una pantalla con la puerta de vuelta (0x17): casas, tiendas."""
    cuenta = {}
    for k, z in zona.items():
        cuenta[z] = cuenta.get(z, 0) + 1
    return {z for k, z in zona.items() if cuenta[z] <= 2 and any(o["tipo"] == 0x17 for o in pos[k]["objetos"])}


def sitios(ks, pasos):
    """La casilla (x, y) de cada pantalla de una zona siguiendo sus pasos (derecha x + 1, abajo y + 1): la lista
    es lineal, asi que salir por la derecha de la columna 9 lleva a la 0 de la fila siguiente (b0:5670) y en la
    rejilla de 10 la zona saldria partida."""
    ks = set(ks)
    vec = {}
    for a, b, s in pasos:
        if a in ks and b in ks:
            d = {"derecha": (1, 0), "izquierda": (-1, 0), "abajo": (0, 1), "arriba": (0, -1)}[s.split()[0]]
            vec.setdefault(a, []).append((b, d))
            vec.setdefault(b, []).append((a, (-d[0], -d[1])))
    sit, ocupado = {}, set()
    for k0 in sorted(ks):
        if k0 in sit:
            continue
        base = (0, (max(y for _x, y in sit.values()) + 2) if sit else 0)
        sit[k0] = base
        ocupado.add(base)
        cola = [k0]
        while cola:
            a = cola.pop(0)
            for b, (dx, dy) in sorted(vec.get(a, [])):
                if b not in sit:
                    c = (sit[a][0] + dx, sit[a][1] + dy)
                    if c in ocupado:
                        continue
                    sit[b] = c
                    ocupado.add(c)
                    cola.append(b)
    return sit


def mosaico(ks, lado, pasos=()):
    """Las pantallas ks a su sitio (sitios()), cada una de lado x lado * 9 / 16.
    Devuelve (imagen, {k: (x, y) del centro})."""
    from PIL import Image
    alto = lado * 9 // 16
    sit = sitios(ks, pasos)
    x0, y0 = min(x for x, _y in sit.values()), min(y for _x, y in sit.values())
    x1, y1 = max(x for x, _y in sit.values()), max(y for _x, y in sit.values())
    im = Image.new("RGB", ((x1 - x0 + 1) * lado, (y1 - y0 + 1) * alto), (24, 24, 32))
    centro = {}
    for k, (sx, sy) in sit.items():
        x, y = (sx - x0) * lado, (sy - y0) * alto
        ruta = os.path.join(POS, "%03d.png" % k)
        if os.path.exists(ruta):
            t = Image.open(ruta).convert("RGB")
            im.paste(t if t.size == (lado, alto) else t.resize((lado, alto), Image.NEAREST), (x, y))
        centro[k] = (x + lado // 2, y + alto // 2)
    return im, centro


def _flecha(d, a, b, color, dos=False, ancho=8):
    import math
    d.line([a, b], fill=color, width=ancho)
    for p, q in ((b, a), (a, b)) if dos else ((b, a),):
        ang = math.atan2(p[1] - q[1], p[0] - q[0])
        for da in (2.6, -2.6):
            d.line([p, (p[0] + 40 * math.cos(ang + da), p[1] + 40 * math.sin(ang + da))], fill=color, width=ancho)


def imagenes(idioma=0):
    from PIL import Image, ImageDraw, ImageFont
    os.makedirs(SAL, exist_ok=True)
    letra = ImageFont.truetype("arialbd.ttf", 48)
    pos, todos, puertas = grafo()
    pasos = pasos_buenos(pos, todos)
    zona = zonas(pos, pasos)
    fase = fases(pos, pasos, puertas)
    inter = interiores(pos, zona)
    por_zona = {}
    for k, z in zona.items():
        if k in fase:
            por_zona.setdefault(z, []).append(k)
    for z, ks in por_zona.items():                                 # cada zona, grande
        im, _c = mosaico(ks, 256, pasos)
        im.save(os.path.join(SAL, "zona_%02d.png" % z))
        im.resize((im.width // 2, im.height // 2), Image.BOX).save(os.path.join(SAL, "zona_%02d_peq.png" % z))
    for n in range(1, 6):                                          # el esquema de cada fase
        zs = sorted(z for z, ks in por_zona.items() if fase[ks[0]] == n)
        grandes = [z for z in zs if z not in inter]
        ini = zona[[p["k"] for p in pos if p["dir"] == vueltas()[n]][0]]
        hijos = {}
        for pu in puertas:
            if pu["hacia"] is None or pu["tipo"] == 5 or pu["desde"] not in zona:
                continue
            a, b = zona[pu["desde"]], zona[pu["hacia"]]
            if a in grandes and b in grandes and a != b:
                hijos.setdefault(a, []).append(b)
        nivel = {ini: 0}
        cola = [ini]
        while cola:
            a = cola.pop(0)
            for b in hijos.get(a, []):
                if b not in nivel:
                    nivel[b] = nivel[a] + 1
                    cola.append(b)
        for z in grandes:
            nivel.setdefault(z, max(nivel.values()) + 1)
        cajas = {z: mosaico(por_zona[z], 256, pasos) for z in grandes}
        casas = {}
        for pu in puertas:
            if pu["hacia"] is not None and pu["desde"] in zona and zona[pu["hacia"]] in inter \
                    and zona[pu["desde"]] in grandes:
                casas.setdefault(zona[pu["desde"]], []).append((pu["desde"], pu["hacia"]))
        sep, rot = 200, 64
        cols = {}
        for z in grandes:
            cols.setdefault(nivel[z], []).append(z)
        x, sitio = 60, {}
        alto_total = 0
        techo, ancho_max = 100, 0
        for c in sorted(cols):
            if x > 9000:
                ancho_max = max(ancho_max, x)
                x, techo = 60, alto_total + 40
            y = techo
            ancho = 0
            for z in cols[c]:
                im, _ = cajas[z]
                sitio[z] = (x, y + rot)
                extra = 144 + 40 if z in casas else 0
                y += rot + im.height + extra + sep
                ancho = max(ancho, im.width, 272 * len(casas.get(z, [])))
            alto_total = max(alto_total, y)
            x += ancho + sep + 120
        lienzo = Image.new("RGB", (max(x, ancho_max) + 400, alto_total + 40), (12, 12, 18))
        d = ImageDraw.Draw(lienzo)
        centros = {}
        for z in grandes:
            im, cen = cajas[z]
            sx, sy = sitio[z]
            lienzo.paste(im, (sx, sy))
            d.rectangle([sx - 4, sy - 4, sx + im.width + 3, sy + im.height + 3], outline=(120, 160, 255), width=4)
            d.text((sx, sy - rot + 2), nombre_de_zona(por_zona[z], idioma) or "", font=letra, fill=(150, 190, 255))
            for k, (cx, cy) in cen.items():
                centros[k] = (sx + cx, sy + cy)
            for i, (desde, k) in enumerate(casas.get(z, [])):
                t = Image.open(os.path.join(POS, "%03d.png" % k)).convert("RGB")
                tx, ty = sx + i * 272, sy + im.height + 40
                lienzo.paste(t, (tx, ty))
                d.line([centros[desde], (tx + 128, ty)], fill=(110, 110, 110), width=3)
                centros[k] = (tx + 128, ty + 72)
        hechas = set()
        for pu in puertas:
            a, b = pu["desde"], pu["hacia"]
            if b is None or a not in centros or zona[a] in inter or zona.get(b) in inter:
                continue
            if pu["tipo"] == 5:
                p = centros[a]
                q = (lienzo.width - 330, p[1])
                _flecha(d, p, q, COLOR["grande"])
                d.text((q[0] + 16, q[1] - 28), "→ %d" % (n + 1) if n < 5 else "", font=letra, fill=COLOR["grande"])
                continue
            if b not in centros or (b, a) in hechas:
                continue
            vuelta = any(q["desde"] == b and q["hacia"] == a for q in puertas)
            hechas.add((a, b))
            _flecha(d, centros[a], centros[b], COLOR[pu["clase"]], dos=vuelta)
        p = centros[[q["k"] for q in pos if q["dir"] == vueltas()[n]][0]]
        d.ellipse([p[0] - 30, p[1] - 30, p[0] + 30, p[1] + 30], outline=(80, 255, 120), width=10)
        if n == 5:
            p = centros[603]
            d.ellipse([p[0] - 30, p[1] - 30, p[0] + 30, p[1] + 30], outline=(255, 80, 80), width=10)
        d.text((20, 10), "STAGE %d" % n, font=letra, fill=(255, 255, 255))
        nom = "fase_%d_%s" % (n, "es en".split()[idioma])
        lienzo.save(os.path.join(SAL, nom + ".png"))                     # la real, 1:1
        lienzo.resize((lienzo.width // 4, lienzo.height // 4), Image.BOX).save(os.path.join(SAL, nom + "_peq.png"))
    print("imagenes en", SAL)


def main(argv):
    if argv[1:2] == ["imagenes"]:
        imagenes(0)
        return imagenes(1)
    pos, pasos, puertas = grafo()
    nada = a_la_nada(pos, pasos)
    print("pasos a la nada: %d" % len(nada))
    for a, b, s in nada[:40]:
        print("  %d -> %d %s" % (a, b, s))
    pasos = pasos_buenos(pos, pasos)
    zona = zonas(pos, pasos)
    nz = len(set(zona.values()))
    ini = salida(pos)
    alc = alcanzables(pos, pasos, puertas, ini)
    llenas = [p for p in pos if not p["vacia"]]
    print("%d posiciones (%d con pantalla, %d vacias), %d pasos de borde, %d puertas, %d zonas"
          % (len(pos), len(llenas), len(pos) - len(llenas), len(pasos), len(puertas), nz))
    print("salida: posicion %d (b1:%04X); se alcanzan %d de %d con pantalla"
          % (ini, pos[ini]["dir"], len(alc & {p["k"] for p in llenas}), len(llenas)))
    sin = [pu for pu in puertas if pu["clase"] != "vuelta" and pu["hacia"] is None]
    print("puertas sin destino: %d" % len(sin))
    for pu in sin:
        print("  b1:%04X tipo %d etiqueta %d" % (pu["dir"], pu["tipo"], pu["etiqueta"]))
    if argv[1:2] == ["zonas"]:
        por = {}
        for k, z in zona.items():
            por.setdefault(z, []).append(k)
        for z in sorted(por):
            ks = por[z]
            pz = [pu for pu in puertas if pu["desde"] in ks]
            print("zona %d: %d pantallas %s%s" % (z, len(ks), ks[:12], " ..." if len(ks) > 12 else ""))
            for pu in pz:
                print("   %s (tipo %d) en %d -> %s" % (pu["clase"], pu["tipo"], pu["desde"],
                                                     "zona %d (pos %d)" % (zona[pu["hacia"]], pu["hacia"])
                                                     if pu["hacia"] is not None and pu["hacia"] in zona else pu["hacia"]))


if __name__ == "__main__":
    main(sys.argv)
