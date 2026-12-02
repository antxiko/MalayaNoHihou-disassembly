#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas sobre este cartucho: CODIGO y DATOS son los bloques del trazado (work/bN.trace.json, que
suman los 131.072 bytes; tools/presupuesto.py comprueba que cada byte de datos esta explicado), RUTINAS las
etiquetas del listado, INSTRUCCIONES y COMENTARIOS los de los 8 bancos. tests/test_web.py las vuelve a medir.
"""

NOMBRE = "Malaya no Hihou"
EMPRESA = "Pony Canyon"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/MalayaNoHihou-disassembly"

CODIGO = 24727
DATOS = 106345
RUTINAS = 1618
INSTRUCCIONES = 11899
COMENTARIOS = 4846


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Malaya no Hihou</em> (マラヤの秘宝, &laquo;El tesoro de Malaya&raquo;) lo public&oacute; Pony Canyon "
          "para MSX2 en 1988: un MegaROM de 128 KB. Todos los derechos sobre el juego siguen siendo de sus "
          "titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del "
          "cartucho no se distribuye.",
    "en": "<em>Malaya no Hihou</em> (マラヤの秘宝, &ldquo;The Treasure of Malaya&rdquo;) was published by Pony Canyon "
          "for the MSX2 in 1988: a 128 KB MegaROM. All rights in the game remain with their holders. This is "
          "preservation, study and documentation work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Malaya no Hihou - desensamblado comentado",
        claim="El tesoro de Malaya: un aventurero, una espada m&aacute;gica y un templo maldito en lo alto de la "
              "monta&ntilde;a. Las 484 pantallas del mundo montadas por las propias rutinas del juego, los "
              "enemigos jugados en GIF, sus 10 canciones id&eacute;nticas a openMSX cuadro a cuadro, los 92 "
              "mensajes y el final traducidos, todos los gr&aacute;ficos de la ROM y los secretos: la "
              "contrase&ntilde;a <b>DEBUG</b>, la prueba de m&uacute;sicas y un selector de pantallas escondido.",
        ficha=["Pony Canyon - <b>(c) 1988 Pony Canyon</b>", "MegaROM de <b>128 KB</b> (mapper ASCII de 16 KB)",
               "<b>MSX2</b>", "Volcado <b>e6c01bd9...</b> [FERPECT]"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes y los GIF son el cartucho "
              "<b>ejecutado por un emulador propio</b> (<code>tools/malaya_run.py</code>) y fotografiado desde "
              "su VRAM; las pantallas las monta la propia rutina del juego y la m&uacute;sica es la de su motor, "
              "cotejada con openMSX (ver Por dentro).",
    ),
    "en": dict(
        titulo="Malaya no Hihou - commented disassembly",
        claim="The Treasure of Malaya: an adventurer, a magic sword and a cursed temple on top of the mountain. "
              "The 484 screens of the world built by the game's own routines, the enemies played in GIF, its 10 "
              "songs identical to openMSX frame by frame, the 92 messages and the ending translated, every "
              "graphic in the ROM and the secrets: the <b>DEBUG</b> password, the music test and a hidden "
              "screen selector.",
        ficha=["Pony Canyon - <b>(c) 1988 Pony Canyon</b>", "<b>128 KB</b> MegaROM (16 KB ASCII mapper)",
               "<b>MSX2</b>", "Dump <b>e6c01bd9...</b> [FERPECT]"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures and GIFs are the cartridge "
              "<b>run by our own emulator</b> (<code>tools/malaya_run.py</code>) and photographed from its VRAM; "
              "the screens are built by the game's own routine and the music is its engine's, checked against "
              "openMSX (see Under the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
# (en, es, titulo en, titulo es, que hay en, que hay es)
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the story, the hero and his moves, the items, the shops and the marker",
      "la historia, el h&eacute;roe y sus movimientos, los objetos, las tiendas y el marcador"),
     ("THE-MAP.html", "EL-MAPA.html", "The map", "El mapa",
      "the 484 screens of the world in 5 stages: areas, doors and how you move on",
      "las 484 pantallas del mundo en 5 fases: zonas, puertas y c&oacute;mo se avanza"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "Characters and enemies", "Personajes y enemigos",
      "the bosses, the enemies, the neighbours and shops, the doors and the mechanisms, played in GIF",
      "los jefes, los enemigos, los vecinos y tiendas, las puertas y los mecanismos, jugados en GIF"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "the 92 messages in Japanese and translated, the ending and the credits",
      "los 92 mensajes en japon&eacute;s y traducidos, el final y los cr&eacute;ditos"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the 10 songs from its own sound engine, identical to openMSX",
      "las 10 canciones de su propio motor, id&eacute;nticas a openMSX"),
     ("THE-GRAPHICS.html", "LOS-GRAFICOS.html", "The graphics", "Los gr&aacute;ficos",
      "every graphic in the ROM: tiles, sprites, the hero's poses, the font, the title and the ending",
      "todos los gr&aacute;ficos de la ROM: casillas, sprites, posturas del h&eacute;roe, la fuente, el "
      "t&iacute;tulo y el final")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "the DEBUG password, the music test and the hidden screen selector",
      "la contrase&ntilde;a DEBUG, la prueba de m&uacute;sicas y el selector de pantallas escondido"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "a hidden signature, typos in the ROM, editor headers, leftovers of another version",
      "una firma escondida, erratas en la ROM, cabeceras del editor, restos de otra versi&oacute;n")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM, the mapper, the objects, the formats, the tools",
      "rehacer la ROM, el mapper, los objetos, los formatos, las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
