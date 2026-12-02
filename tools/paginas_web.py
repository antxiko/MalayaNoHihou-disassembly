#!/usr/bin/env python3
"""Las paginas de la web (docs/*.md en ingles, docs/es/*.md en castellano) y sus imagenes, desde lo medido:
tools/formatos.py (el mundo), imagenes.py (las pantallas, en work/pantallas), gif_juego.py (GIF jugados, en
work/gif), graficos.py (work/graficos), musica.py (MP3 en docs/musica, cotejo en tests/datos), textos.py (mensajes)
y textos/traduccion.json.

Uso:  paginas_web.py imagenes      copia y prepara las imagenes en docs/imagenes
      paginas_web.py paginas       escribe las paginas .md
"""
import json
import os
import shutil
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import musica  # noqa: E402
import textos  # noqa: E402

DOCS = os.path.join(RAIZ, "docs")
IMG = os.path.join(DOCS, "imagenes")
TRAD = json.load(open(os.path.join(RAIZ, "textos", "traduccion.json"), encoding="utf-8"))
# Lo que es cada tipo de objeto (mirado en su GIF jugado y en su rutina): tipo -> (es, en)
NOMBRES = json.load(open(os.path.join(RAIZ, "textos", "objetos.json"), encoding="utf-8")) \
    if os.path.exists(os.path.join(RAIZ, "textos", "objetos.json")) else {}


def h(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


# ------------------------------------------------------------------------------------------------ imagenes
def imagenes():
    from PIL import Image
    os.makedirs(IMG, exist_ok=True)
    g = os.path.join(RAIZ, "work", "graficos")
    for n in os.listdir(g):
        im = Image.open(os.path.join(g, n))
        im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(IMG, n))
    shutil.copy(os.path.join(IMG, "rotulo.png"), os.path.join(IMG, "logotipo.png"))
    mapa = Image.open(os.path.join(RAIZ, "work", "mapa.png"))
    mapa.resize((mapa.width // 2, mapa.height // 2), Image.LANCZOS).save(os.path.join(IMG, "mapa.png"))
    for n in os.listdir(os.path.join(RAIZ, "work", "gif")):
        if n.endswith(".gif"):
            shutil.copy(os.path.join(RAIZ, "work", "gif", n), os.path.join(IMG, n))
    print("imagenes en", IMG)


# ------------------------------------------------------------------------------------------------ paginas
def escribe(nombre_en, nombre_es, en, es):
    os.makedirs(os.path.join(DOCS, "es"), exist_ok=True)
    for ruta, txt in ((os.path.join(DOCS, nombre_en), en), (os.path.join(DOCS, "es", nombre_es), es)):
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            f.write(txt.strip() + "\n")


def img(n, idioma, alt=""):
    return "![%s](%simagenes/%s)" % (alt, "../" if idioma == "es" else "", n)


def mundo():
    return [e for e in F.mundo() if not e.get("fin")]


def pagina_textos():
    out = {"es": ["# Los textos", "",
                  "Los 92 mensajes est&aacute;n en b7:A880, acabados en 0 (b0:6358 los cuenta). Se escriben en "
                  "hiragana con los kana de media anchura; las palabras en katakana (マラヤ, パスワード, ゴールド, "
                  "カギ) usan letras propias que la fuente guarda en la zona del ASCII (Los gr&aacute;ficos). Las "
                  "&oacute;rdenes del texto (ventanas, pausas, repeticiones) las lee b0:521F. Aqu&iacute; van los "
                  "que se leen, con su traducci&oacute;n; los que solo dibujan el marcador no.", ""],
           "en": ["# The texts", "",
                  "The 92 messages are at b7:A880, each ending in 0 (b0:6358 counts them). They are written in "
                  "hiragana using the half-width kana codes; katakana words (マラヤ, パスワード, ゴールド, カギ) "
                  "use the font's own letters kept in the ASCII area (The graphics). The text commands (windows, "
                  "pauses, repeats) are read by b0:521F. Here are the readable ones with their translation; the "
                  "ones that only draw the marker are left out.", ""]}
    import re
    for n, (a, bs) in enumerate(textos.mensajes()):
        k = "%02X" % n
        if k not in TRAD:
            continue
        jp = re.sub(r"\[[^\]]*\]", "", textos.texto(bs))
        jp = re.sub(r"\{[0-9A-F]{2}\}", "", jp).replace("\n", " ").strip()
        for i, idi in enumerate(("es", "en")):
            out[idi] += ["**0x%s** (b7:%04X) &nbsp; %s  " % (k, a, h(jp)), "&rarr; %s" % TRAD[k][i], ""]
    fin = " ".join(re.sub(r"\[[^\]]*\]", "", s) for d, s in textos.final()[:13])
    out["es"] += ["## El final", "", "El texto del final (b7:A600, b0:7A25 lo escribe subiendo sobre el agua):", "",
                  "> " + h(fin), "", TRAD["final"][0], "", "## Los cr&eacute;ditos", "",
                  "Detr&aacute;s, en b7:A733: " + TRAD["creditos"][0] + ".", ""]
    out["en"] += ["## The ending", "", "The ending text (b7:A600, written by b0:7A25 scrolling over the water):", "",
                  "> " + h(fin), "", TRAD["final"][1], "", "## The credits", "",
                  "Right after it, at b7:A733: " + TRAD["creditos"][1] + ".", ""]
    escribe("THE-TEXTS.md", "LOS-TEXTOS.md", "\n".join(out["en"]), "\n".join(out["es"]))


def pagina_musica():
    filas_es, filas_en = [], []
    for n, f, es, en, donde in musica.CANCIONES:
        filas_es.append("| %d | %s | %s | [MP3](../musica/%s.mp3) |" % (n, es, donde, f))
        filas_en.append("| %d | %s | %s | [MP3](musica/%s.mp3) |" % (n, en, donde, f))
    es = ["# La m&uacute;sica", "",
          "El motor de sonido est&aacute; en el banco 0 (b0:4634) y lo llama la interrupci&oacute;n cada cuadro: "
          "cuatro pistas, tres para la m&uacute;sica y una para los efectos, que escriben el PSG directamente "
          "por los puertos 0xA0/0xA1. Las 11 canciones (la 0 es silencio) y los 25 efectos se copian a la RAM al "
          "empezar (b0:4472, desde b5:8780 y b7:9F00). Cada pista es una lista de notas (con su duraci&oacute;n "
          "por el tempo) y &oacute;rdenes: subrutinas, repeticiones, envolventes de volumen y de tono, ruido y "
          "atenuaci&oacute;n (b0:4781).", "",
          "Estos MP3 son el propio motor ejecutado en nuestro emulador (<code>tools/musica.py</code>), con una "
          "vuelta y un fundido. <b>Cotejo:</b> las 10 canciones, grabadas en openMSX (Sony HB-F900) con "
          "<code>tools/lanza_psg.ps1</code>, dan los mismos registros del PSG cuadro a cuadro: entre 3.294 y "
          "4.193 cuadros cada una, <b>0 distintos</b> (<code>tests/test_musica.py</code>).", "",
          "| n | cancion | donde suena | |", "|---|---|---|---|"] + filas_es
    en = ["# The music", "",
          "The sound engine lives in bank 0 (b0:4634) and the interrupt calls it every frame: four tracks, three "
          "for the music and one for the effects, writing the PSG directly through ports 0xA0/0xA1. The 11 songs "
          "(number 0 is silence) and the 25 effects are copied to RAM at start-up (b0:4472, from b5:8780 and "
          "b7:9F00). Each track is a list of notes (with their length times the tempo) and commands: subroutines, "
          "repeats, volume and pitch envelopes, noise and attenuation (b0:4781).", "",
          "These MP3s are the engine itself run in our emulator (<code>tools/musica.py</code>), one loop plus a "
          "fade. <b>Check:</b> the 10 songs, recorded in openMSX (Sony HB-F900) with <code>tools/lanza_psg.ps1"
          "</code>, give the same PSG registers frame by frame: between 3,294 and 4,193 frames each, <b>0 "
          "different</b> (<code>tests/test_musica.py</code>).", "",
          "| n | song | where it plays | |", "|---|---|---|---|"] + filas_en
    escribe("THE-MUSIC.md", "LA-MUSICA.md", "\n".join(en), "\n".join(es))


def pagina_mapa():
    m = mundo()
    es = ["# El mapa", "",
          "El mundo es una lista de %d entradas (b1:AC3F): cada una, un separador con el mapa, el n&uacute;mero de "
          "pantalla y los objetos de esa pantalla. Ir a la derecha o a la izquierda es moverse una entrada; "
          "arriba o abajo, diez (b0:5627). As&iacute; que puesto de diez en diez, el mundo se ve como lo recorre "
          "el juego. Cada pantalla la monta aqu&iacute; la propia rutina del juego (b0:55C4) en nuestro "
          "emulador: descomprime sus 16 x 9 casillas (b0:579F), pone la paleta de su zona y se fotograf&iacute;a "
          "la VRAM. Las pantallas negras son las vac&iacute;as (0xFE) que separan zonas." % len(m), "",
          img("mapa.png", "es", "el mundo"), ""]
    en = ["# The map", "",
          "The world is a list of %d entries (b1:AC3F): each one a separator with the map, the screen number and "
          "the objects of that screen. Going right or left moves one entry; up or down, ten (b0:5627). So laid "
          "out ten per row, the world looks the way the game walks it. Each screen here is built by the game's own "
          "routine (b0:55C4) in our emulator: it unpacks its 16 x 9 tiles (b0:579F), sets its zone palette and "
          "the VRAM is photographed. Black screens are the empty ones (0xFE) between areas." % len(m), "",
          img("mapa.png", "en", "the world"), ""]
    escribe("THE-MAP.md", "EL-MAPA.md", "\n".join(en), "\n".join(es))


# Que es cada tipo, para la pagina: mirado en su rutina y en su GIF jugado.
CLASES = [
    ("jefes", "Los jefes", "The bosses", "0A 0F 10 11 13 1C 38 39 3A 65 6C"),
    ("enemigos", "Los enemigos", "The enemies", None),
    ("vecinos", "Vecinos, tiendas y quien ayuda", "Neighbours, shops and helpers",
     "19 1E 1F 21 22 23 24 25 26 27 3F 4C 63 64 67 6D 6E"),
    ("puertas", "Las puertas", "The doors", "02 03 04 05 17"),
    ("decorado", "Decorado y mecanismos", "Scenery and mechanisms",
     "12 14 15 18 1A 1B 3D 3E 42 47 48 4B 4E 50 54 66 69 6A 6B"),
]


def clase_de(t):
    for k, _, _, tipos in CLASES:
        if tipos and "%02X" % t in tipos.split():
            return k
    return "enemigos"


def pagina_enemigos():
    m = mundo()
    tabla = F.tramo(0, 0x5E18, 222)
    es = ["# Personajes y enemigos", "",
          "Cada objeto es una ficha de 0x34 bytes (12 en 0xD25B) y su tipo elige la rutina en la tabla de "
          "b0:5E18; cada pantalla trae su lista de objetos detr&aacute;s de su entrada del mundo (b0:5AF3). Aqu&iacute; "
          "van separados por lo que son, mirado en su rutina. Los GIF son el juego corriendo en nuestro emulador: se "
          "salta a la primera pantalla donde sale cada tipo como salta el selector secreto (b1:BF2F) y se deja jugar "
          "(en el GIF sale toda la pantalla, con lo dem&aacute;s que haya en ella).", ""]
    en = ["# Characters and enemies", "",
          "Each object is a 0x34-byte record (12 at 0xD25B) and its type picks the routine in the table at b0:5E18; "
          "each screen brings its object list after its world entry (b0:5AF3). Here they are grouped by what they "
          "are, as read in their routine. The GIFs are the game running in our emulator: it jumps to the first "
          "screen where each type appears, the way the secret selector does (b1:BF2F), and lets it play (the GIF "
          "shows the whole screen, with whatever else is in it).", ""]
    gifs = sorted(n for n in os.listdir(os.path.join(RAIZ, "work", "gif")) if n.startswith("tipo_"))
    for k, tes, ten, _ in CLASES:
        es += ["## " + tes, ""]
        en += ["## " + ten, ""]
        for n in gifs:
            t = int(n[5:7], 16)
            if clase_de(t) != k:
                continue
            r = tabla[2 * t] | tabla[2 * t + 1] << 8
            cuantas = sum(1 for e in m if any(o["tipo"] == t for o in e["objetos"]))
            nom = NOMBRES.get("%02X" % t, ["", ""])
            quien = "b%d:%04X" % (0 if r < 0x8000 else 1, r)
            es += ["### Tipo 0x%02X%s" % (t, (": " + nom[0]) if nom[0] else ""), "",
                   "Rutina %s; sale en %d pantallas." % (quien, cuantas), "", img(n, "es"), ""]
            en += ["### Type 0x%02X%s" % (t, (": " + nom[1]) if nom[1] else ""), "",
                   "Routine %s; appears in %d screens." % (quien, cuantas), "", img(n, "en"), ""]
    escribe("THE-ENEMIES.md", "LOS-ENEMIGOS.md", "\n".join(en), "\n".join(es))


def pagina_graficos():
    def bloque(idi):
        es = idi == "es"
        t = []
        filas = [
            ("casillas_0.png", "b2:8000", "Las 64 casillas del juego 0 (16 x 16, 4 bits)", "The 64 tiles of set 0 (16 x 16, 4 bits)"),
            ("casillas_1.png", "b2:A000", "Las del juego 1 (tambien el marcador)", "Set 1 (also the marker)"),
            ("casillas_2.png", "b3:8000", "Las del juego 2", "Set 2"),
            ("casillas_3.png", "b3:A000", "Las del juego 3 (con BOSS escrito en casillas)", "Set 3 (with BOSS spelled in tiles)"),
            ("posturas.png", "b5:8000 / b5:9000", "Las 14 posturas del h&eacute;roe a cada lado, puestas por b0:6C57",
             "The hero's 14 poses each way, placed by b0:6C57"),
            ("fuente.png", "b5:A000", "La fuente: 128 letras y 128 piezas de dibujo (8 x 8)", "The font: 128 letters and 128 drawing pieces (8 x 8)"),
            ("rotulo.png", "b7:8000", "El r&oacute;tulo del t&iacute;tulo, pintado por b0:4C93", "The title logo, painted by b0:4C93"),
            ("dibujo_final.png", "b7:9000", "El dibujo del final, pintado por b0:4C87", "The ending picture, painted by b0:4C87"),
            ("patrones_0.png", "b4:8000", "Los patrones de sprite 0x00-0x7F (sin color: lo pone cada objeto)",
             "Sprite patterns 0x00-0x7F (no colour: each object sets it)"),
            ("patrones_1.png", "b4:9000", "Los patrones 0x80-0xFF del juego 0", "Patterns 0x80-0xFF, set 0"),
            ("patrones_2.png", "b4:A000", "Los del juego 1", "Set 1"),
            ("patrones_3.png", "b4:B000", "Los del juego 2", "Set 2"),
        ]
        for f, d, tes, ten in filas:
            t += ["## %s" % (tes if es else ten), "", "%s" % d, "", img(f, idi), ""]
        return t
    es = ["# Los gr&aacute;ficos", "",
          "Todos los gr&aacute;ficos de la ROM, cada uno con su paleta de verdad: la del V9938 con el juego "
          "corriendo en nuestro emulador (<code>tools/graficos.py</code>). Los enemigos y el h&eacute;roe "
          "animados est&aacute;n jugados en GIF en sus p&aacute;ginas.", ""] + bloque("es")
    en = ["# The graphics", "",
          "Every graphic in the ROM, each with its real palette: the V9938's with the game running in our "
          "emulator (<code>tools/graficos.py</code>). The animated enemies and hero are played in GIF on their "
          "pages.", ""] + bloque("en")
    escribe("THE-GRAPHICS.md", "LOS-GRAFICOS.md", "\n".join(en), "\n".join(es))


def paginas():
    pagina_textos()
    pagina_musica()
    pagina_mapa()
    pagina_enemigos()
    pagina_graficos()
    import paginas_fijas
    paginas_fijas.escribe_todas(escribe, img)
    print("paginas escritas")


if __name__ == "__main__":
    {"imagenes": imagenes, "paginas": paginas}.get(sys.argv[1] if len(sys.argv) > 1 else "",
                                                     lambda: sys.exit(__doc__))()
