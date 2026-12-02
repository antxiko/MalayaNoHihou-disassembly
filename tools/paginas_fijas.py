#!/usr/bin/env python3
"""Las paginas escritas a mano (el juego, secretos, curiosidades, por dentro), en castellano e ingles. Cada dato
lleva la rutina o el dato donde se ha medido; tools/paginas_web.py las escribe con las demas."""


def escribe_todas(escribe, img):
    escribe("THE-GAME.md", "EL-JUEGO.md", juego("en", img), juego("es", img))
    escribe("SECRETS.md", "SECRETOS.md", secretos("en", img), secretos("es", img))
    escribe("CURIOSITIES.md", "CURIOSIDADES.md", curiosidades("en", img), curiosidades("es", img))
    escribe("UNDER-THE-HOOD.md", "POR-DENTRO.md", por_dentro("en"), por_dentro("es"))


def juego(i, img):
    if i == "es":
        return "\n".join([
            "# El juego", "",
            "&laquo;El h&eacute;roe, en busca del tesoro de la leyenda, lleg&oacute; a un peque&ntilde;o pueblo. "
            "Pero lo que all&iacute; le esperaba...&raquo; (el mensaje 0x46, la intro). Un pueblo maldito lleno de "
            "monstruos, un jefe que te da una espada m&aacute;gica, pueblos con tiendas y vecinos que dan pistas, "
            "cuevas, un lago, tres estatuas de piedra que guardan un sello y, en lo alto de la monta&ntilde;a, el "
            "gran templo maldito donde duerme el tesoro de Malaya.", "",
            img("intro.gif", "es", "la intro"), "",
            "## El h&eacute;roe", "",
            "Anda, salta, se agacha, sube escaleras y golpea con el arma (b0:6BB8 elige qu&eacute; hace seg&uacute;n "
            "su estado: suelo, aire, escalera o muerte). Con arriba y la acci&oacute;n lanza una bomba (b0:70B4). "
            "Sus 14 posturas a cada lado est&aacute;n en b5:8000 y b5:9000; el juego copia las de cada cuadro "
            "con una orden YMMM del VDP desde la VRAM alta (b0:6C57).", "",
            img("protagonista.gif", "es", "el h&eacute;roe"), "", img("posturas.png", "es", "las posturas"), "",
            "## Los mandos", "",
            "Cursores o palanca; salto con ESPACIO, SHIFT o el bot&oacute;n 1 (b0:79C3); acci&oacute;n (golpear, "
            "hablar) con Z, GRAPH o el bot&oacute;n 2 (b0:79D4). SELECT solo sirve con el secreto (Secretos).", "",
            "## El marcador", "",
            "LIFE es la vida: de 5 trozos al empezar hasta 15 (b1:8000 la pinta y la cura). GOLD el oro, hasta "
            "8.191 (b1:80EE lo suma moneda a moneda). FIRE el nivel del arma, de 0 a 9: sube con lo que se recoge y "
            "baja un nivel con cada golpe (b1:807B). ITEM cuenta cuatro cosas: la magia (hasta 99), las llaves "
            "(hasta 15), las bombas (hasta 99) y los frascos (hasta 7). Un frasco rellena la vida entera cuando se "
            "acaba (b1:8056): una vida extra en el bolsillo.", "",
            "## Lo que se recoge", "",
            "Cada cosa tiene su rutina en la tabla de b0:765F: oro, un nivel de arma, 10 bombas, una llave, un "
            "frasco, un trozo m&aacute;s de vida (y 3 de cura), cura entera, una vida, magia (10 o 3), las magias "
            "1, 2 y 3 (cada una con 4 niveles, b0:71E6: m&aacute;s disparos y m&aacute;s grandes), las botas "
            "(saltan 9 en vez de 5, b0:6E8B) y la se&ntilde;al que abre la puerta grande.", "",
            "## Tiendas y vecinos", "",
            "Bombas: 10 por 20 de oro. Llaves hechas a mano: 30. Curarse: 40. Un vecino cuenta un secreto por 10. "
            "La hechicera del lago cobra 20 y solo acierta una vez de cada 32 (b0:613A usa el azar). Y las puertas "
            "con llave son 64 banderas en 0xCFA6 (b0:66B6).", "",
            "## La contrase&ntilde;a", "",
            "13 letras de un alfabeto de 32 (el espacio, &#9678;, 1-9 y A-U). Guarda la partida bit a bit (la "
            "lista de b0:7DCF), cada letra cifrada con su posici&oacute;n, y lleva dos sumas de control: si no "
            "cuadran, no vale (b0:7D26). Hay 3 intentos.", ""])
    return "\n".join([
        "# The game", "",
        "&ldquo;The hero, seeking the legendary treasure, arrived at a small town. But what awaited him "
        "there...&rdquo; (message 0x46, the intro). A cursed town full of monsters, an elder who gives you a magic "
        "sword, towns with shops and neighbours who give hints, caves, a lake, three stone statues guarding a seal "
        "and, on top of the mountain, the great cursed temple where the treasure of Malaya sleeps.", "",
        img("intro.gif", "en", "the intro"), "",
        "## The hero", "",
        "He walks, jumps, crouches, climbs ladders and strikes with his weapon (b0:6BB8 picks what he does by his "
        "state: ground, air, ladder or death). Up plus action throws a bomb (b0:70B4). His 14 poses each way are "
        "at b5:8000 and b5:9000; the game copies each frame's with a VDP YMMM command from the upper VRAM "
        "(b0:6C57).", "",
        img("protagonista.gif", "en", "the hero"), "", img("posturas.png", "en", "the poses"), "",
        "## Controls", "",
        "Cursors or joystick; jump with SPACE, SHIFT or button 1 (b0:79C3); action (strike, talk) with Z, GRAPH "
        "or button 2 (b0:79D4). SELECT only works with the secret (Secrets).", "",
        "## The marker", "",
        "LIFE is your life: 5 pieces at the start, up to 15 (b1:8000 draws and heals it). GOLD is gold, up to "
        "8,191 (b1:80EE adds it coin by coin). FIRE is the weapon level, 0 to 9: it rises with what you pick up and "
        "drops one level with every hit (b1:807B). ITEM counts four things: magic (up to 99), keys (up to 15), "
        "bombs (up to 99) and flasks (up to 7). A flask refills your whole life when it runs out (b1:8056): a "
        "spare life in your pocket.", "",
        "## Things to pick up", "",
        "Each has its routine in the table at b0:765F: gold, one weapon level, 10 bombs, a key, a flask, one more "
        "life piece (and 3 healing), full healing, a life, magic (10 or 3), magics 1, 2 and 3 (each with 4 "
        "levels, b0:71E6: more and bigger shots), the boots (jump 9 instead of 5, b0:6E8B) and the signal that "
        "opens the great door.", "",
        "## Shops and neighbours", "",
        "Bombs: 10 for 20 gold. Handmade keys: 30. Healing: 40. A neighbour tells you a secret for 10. The lake "
        "sorceress charges 20 and only succeeds once in 32 (b0:613A uses the random number). And the locked doors "
        "are 64 flags at 0xCFA6 (b0:66B6).", "",
        "## The password", "",
        "13 letters from a 32-letter alphabet (space, &#9678;, 1-9 and A-U). It stores the game bit by bit (the "
        "list at b0:7DCF), each letter scrambled with its position, and carries two checksums: if they don't add "
        "up, it fails (b0:7D26). You get 3 tries.", ""])


def secretos(i, img):
    if i == "es":
        return "\n".join([
            "# Secretos", "",
            "## La contrase&ntilde;a DEBUG", "",
            "La pantalla de la contrase&ntilde;a compara las 6 primeras letras con b0:7E95 antes de "
            "comprobarla: <b>DEBUG</b> y un espacio. Con ellas no se juega: la s&eacute;ptima letra elige una "
            "canci&oacute;n (&#9678; la 1, 1 la 2... 9 la 10) y suena (b0:7E7F). Es una <b>prueba de "
            "m&uacute;sicas</b>. Jugado en nuestro emulador: escrito DEBUG, espacio y 1, suena la canci&oacute;n 2 "
            "y queda puesta la marca 0xCD46.", "",
            img("debug.gif", "es", "la contrase&ntilde;a DEBUG"), "",
            "## El selector de pantallas", "",
            "Esa marca (0xCD46) abre otra cosa: en plena partida, SELECT saca una ventana con una W y un "
            "n&uacute;mero de tres cifras (b1:BEE3, llamado en cada cuadro desde b0:421E). Arriba y abajo cambian la "
            "cifra, los lados eligen cu&aacute;l y la acci&oacute;n te lleva a esa etiqueta del mundo, como una "
            "puerta (b1:BF26). En el GIF, 012: una cueva.", "",
            img("selector.gif", "es", "el selector de pantallas"), "", ""])
    return "\n".join([
        "# Secrets", "",
        "## The DEBUG password", "",
        "The password screen compares the first 6 letters with b0:7E95 before checking it: <b>DEBUG</b> and a "
        "space. They don't start a game: the seventh letter picks a song (&#9678; song 1, 1 song 2... 9 song 10) "
        "and plays it (b0:7E7F). It is a <b>music test</b>. Played in our emulator: typing DEBUG, space and 1, "
        "song 2 plays and the flag at 0xCD46 is set.", "",
        img("debug.gif", "en", "the DEBUG password"), "",
        "## The screen selector", "",
        "That flag (0xCD46) opens something else: during play, SELECT brings up a window with a W and a "
        "three-digit number (b1:BEE3, called every frame from b0:421E). Up and down change the digit, left and "
        "right pick which, and action takes you to that label of the world, like a door (b1:BF26). In the GIF, "
        "012: a cave.", "",
        img("selector.gif", "en", "the screen selector"), "", ""])


def curiosidades(i, img):
    if i == "es":
        return "\n".join([
            "# Curiosidades", "",
            "## Una firma escondida", "",
            "Justo antes del mundo, en b1:AC2C, hay 19 bytes que nadie lee: <code>*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*</code>, "
            "&laquo;Yoshida Mariko&raquo; en katakana de media anchura y un n&uacute;mero. Ese nombre no sale en "
            "los cr&eacute;ditos del final.", "",
            "## Erratas en la ROM", "",
            "&laquo;てにいれ<b>なけば</b>&raquo; por なければ (mensaje 0x14); &laquo;まいど ありがとう "
            "<b>こざいます</b>&raquo;, sin el tenten de ございます (0x30 y 0x34); y &laquo;10ゴ<b>-</b>"
            "ルド&raquo;, con un guion donde va ー (0x24), que en el mensaje 0x28 s&iacute; est&aacute; bien.", "",
            "## Cabeceras del editor", "",
            "Las pantallas comprimidas empiezan con 4 bytes que el juego no lee: b6:8000 dice 370 pantallas que "
            "acaban en 0xBFF8 (y es exacto); b7:B600 dice 48 que acaban en 0x89A1: su final si empezaran en "
            "0x8004, as&iacute; que se montaron en otra direcci&oacute;n. Detr&aacute;s de ese final quedan 95 "
            "bytes de pantallas viejas (b7:BFA1).", "",
            "## Restos de otra versi&oacute;n", "",
            "Hay c&oacute;digo detr&aacute;s de condiciones que nunca cambian: <code>ld a,1 / or a</code> y un "
            "salto que nunca se toma (b0:4215) protege una salida que devuelve la m&aacute;quina a la BIOS y salta "
            "a 0xC003 (b0:4004); dos rutinas que copiar&iacute;an 0x1900 bytes entre 0xC000 y la p&aacute;gina 0 "
            "con la RAM puesta en lugar de la BIOS (b0:451A, 452B) salen nada m&aacute;s entrar. Huele a una "
            "versi&oacute;n que guardaba o cargaba algo, compilada con banderas fijas.", "",
            "## ESC para salir, desactivado", "",
            "En el bucle, detr&aacute;s de <code>ld a,1 / or a</code>, hay un <code>call z</code> a la lectura de "
            "ESC (b0:4218) y un <code>jp c</code> a la salida de b0:4004: con ESC se habr&iacute;a salido del juego. "
            "OR deja Z y CF a cero, as&iacute; que ni se lee la tecla ni se sale.", "",
            "## C&oacute;digo que nadie llama", "",
            "Barridos los 128 KB (ni <code>call</code>, ni <code>jp</code>, ni la direcci&oacute;n como palabra) "
            "y medido jugando: una orden del VDP escrita a mano registro a registro (b0:4F73), escribir y leer "
            "bloques de la VRAM (b0:5098, 50DF), tres entradas de teclas (b0:7A0B), dos esperas de bot&oacute;n "
            "(b0:796E, 7975), varias entradas de la biblioteca de &oacute;rdenes del VDP (b0:4EFF-4F10) y, en el "
            "banco 1, buscar un objeto libre (b1:8576), mirar hacia d&oacute;nde va el h&eacute;roe (b1:8606) y "
            "un paso de recorrido en Y (b1:865C). Est&aacute;n en el listado con su porqu&eacute; "
            "(<code>src/b0.entries</code>, <code>b1.entries</code>).", "",
            "## 1988, no 1989", "",
            "TOSEC fecha el cartucho en 1989, pero el propio juego dice &laquo;(C) 1988 PONY CANYON INC.&raquo; en "
            "el t&iacute;tulo y en los cr&eacute;ditos.", "",
            "## Huecos que son etiquetas", "",
            "Moverse de pantalla es correr por la lista del mundo contando cada byte 0xF0-0xFE (b0:5670): as&iacute; el "
            "juego ve 605 posiciones en una rejilla de 10 de ancho, 121 de ellas vac&iacute;as. Muchas son "
            "<code>F0 00 nn</code>: la pantalla 0 del mapa 0 (vac&iacute;a, 0xFE) que hace de hueco en la rejilla y, a "
            "la vez, de etiqueta <code>00 nn</code> para las puertas (b0:6572 busca el primer 0 seguido de nn). Las "
            "cuatro puertas grandes llevan a las etiquetas 50, 100, 150 y 200, todas de este tipo. Leyendo uno de "
            "esos huecos como si fuera una pantalla, nn parecer&iacute;a un objeto, y en 11 de ellos un tipo mayor que "
            "0x6E, fuera de la tabla de 111 rutinas (b0:5E18). El juego no entra nunca: ning&uacute;n borde abierto "
            "ni puerta lleva a una posici&oacute;n vac&iacute;a (<code>tests/test_mapa.py</code>). Forzando la "
            "entrada en openMSX como el selector secreto (Sony HB-F900, <code>tools/lanza_salta.ps1</code>, 29 "
            "direcciones de la primera lectura del mundo, 300 cuadros): 15 siguen jugando, 12 se descarrilan dentro "
            "de la BIOS o de las variables de la RAM y 2 (b1:B495, BA3B) se quedan esperando el cuadro. Una primera "
            "versi&oacute;n de esta web los tom&oacute; por 29 pantallas con objetos rotos: eran estos huecos. El "
            "tipo 0x16 no sale en ninguna pantalla de verdad; el 0x21 s&iacute;, en la 305 (el vecino escondido "
            "bajo la ciudad en ruinas).", "",
            "## El katakana que no est&aacute;", "",
            "La orden 0xF7 del texto cambia a katakana sumando 0x60 a la letra (b0:54CA), pero ah&iacute; la "
            "fuente no tiene katakana: tiene piezas de dibujo (el marco del marcador, iconos, cifras grandes y la "
            "palabra ネックレス, &laquo;collar&raquo;, que sale en el final). Ning&uacute;n mensaje usa 0xF7.", ""])
    return "\n".join([
        "# Curiosities", "",
        "## A hidden signature", "",
        "Right before the world, at b1:AC2C, there are 19 bytes nobody reads: <code>*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*</code>, "
        "&ldquo;Yoshida Mariko&rdquo; in half-width katakana and a number. That name is not in the ending credits.", "",
        "## Typos in the ROM", "",
        "&ldquo;てにいれ<b>なけば</b>&rdquo; for なければ (message 0x14); &ldquo;まいど ありがとう <b>こざいます"
        "</b>&rdquo;, missing the dakuten of ございます (0x30 and 0x34); and &ldquo;10ゴ<b>-</b>ルド&rdquo;, with a "
        "hyphen where ー belongs (0x24), while message 0x28 gets it right.", "",
        "## Editor headers", "",
        "The packed screens start with 4 bytes the game never reads: b6:8000 says 370 screens ending at 0xBFF8 "
        "(exactly right); b7:B600 says 48 ending at 0x89A1: their end if they started at 0x8004, so they were "
        "assembled at another address. Past that end there are 95 bytes of old screens (b7:BFA1).", "",
        "## Leftovers of another version", "",
        "There is code behind conditions that never change: <code>ld a,1 / or a</code> and a jump never taken "
        "(b0:4215) guard an exit that hands the machine back to the BIOS and jumps to 0xC003 (b0:4004); two "
        "routines that would copy 0x1900 bytes between 0xC000 and page 0 with RAM instead of the BIOS (b0:451A, "
        "452B) return straight away. It smells of a version that saved or loaded something, built with fixed "
        "flags.", "",
        "## ESC to quit, disabled", "",
        "In the main loop, behind <code>ld a,1 / or a</code>, there is a <code>call z</code> to the ESC check "
        "(b0:4218) and a <code>jp c</code> to the exit at b0:4004: ESC would have quit the game. OR clears both Z "
        "and CF, so the key is never read and the game never quits.", "",
        "## Code nobody calls", "",
        "Sweeping the 128 KB (no <code>call</code>, no <code>jp</code>, no address as a word) and measured by "
        "playing: a VDP command written register by register (b0:4F73), writing and reading VRAM blocks "
        "(b0:5098, 50DF), three key entries (b0:7A0B), two button waits (b0:796E, 7975), several entries of the "
        "VDP command library (b0:4EFF-4F10) and, in bank 1, finding a free object (b1:8576), checking which way the "
        "hero is heading (b1:8606) and a Y path step (b1:865C). They are in the listing with the reason "
        "(<code>src/b0.entries</code>, <code>b1.entries</code>).", "",
        "## 1988, not 1989", "",
        "TOSEC dates the cartridge 1989, but the game itself says &ldquo;(C) 1988 PONY CANYON INC.&rdquo; on the "
        "title and in the credits.", "",
        "## Gaps that are labels", "",
        "Changing screen means walking the world list counting every 0xF0-0xFE byte (b0:5670): so the game sees "
        "605 positions on a 10-wide grid, 121 of them empty. Many are <code>F0 00 nn</code>: screen 0 of map 0 "
        "(empty, 0xFE) acting as a gap in the grid and, at the same time, as the label <code>00 nn</code> for the "
        "doors (b0:6572 looks for the first 0 followed by nn). The four great doors lead to labels 50, 100, 150 and "
        "200, all of this kind. Reading one of those gaps as if it were a screen, nn would look like an object, and "
        "in 11 of them a type above 0x6E, past the 111-routine table (b0:5E18). The game never goes in: no open "
        "edge or door leads to an empty position (<code>tests/test_mapa.py</code>). Forcing the way in on openMSX "
        "like the secret selector (Sony HB-F900, <code>tools/lanza_salta.ps1</code>, 29 addresses from the first "
        "reading of the world, 300 frames): 15 keep playing, 12 derail inside the BIOS or the RAM variables and 2 "
        "(b1:B495, BA3B) stall waiting for the frame. A first version of this site took them for 29 screens with "
        "broken objects: they were these gaps. Type 0x16 appears on no real screen; 0x21 does, on 305 (the "
        "neighbour hiding under the ruined town).", "",
        "## The missing katakana", "",
        "Text command 0xF7 switches to katakana by adding 0x60 to the letter (b0:54CA), but there the font has no "
        "katakana: it holds drawing pieces (the marker frame, icons, big digits and the word ネックレス, "
        "&ldquo;necklace&rdquo;, used in the ending). No message uses 0xF7.", ""])


def por_dentro(i):
    if i == "es":
        return "\n".join([
            "# Por dentro", "",
            "## Rehacer la ROM", "",
            "Ocho listados, uno por banco (<code>src/malaya_b0.asm</code> ... <code>b7</code>), que "
            "<code>make verify</code> ensambla con pasmo y comprueba byte a byte contra la ROM. Cada byte es "
            "c&oacute;digo trazado o est&aacute; en un rango de datos con nombre (<code>tools/presupuesto.py</code>: "
            "0 sin explicar). Las notas a mano est&aacute;n en <code>src/bN.mano</code>; "
            "<code>tools/anota.py</code> a&ntilde;ade las que se deducen solas (los nombres de las rutinas en "
            "cada llamada, los campos de la ficha del objeto, las variables de la RAM y los par&aacute;metros de "
            "las llamadas).", "",
            "## El mapper", "",
            "MegaROM de 128 KB con mapper ASCII de 16 KB (la base de openMSX lo dice para este volcado, y el "
            "c&oacute;digo solo escribe en 0x7000, en b0:45A6). El banco 0 est&aacute; siempre en 0x4000; los "
            "otros siete se turnan en 0x8000 (b0:453C), y el 1, el de las rutinas de los objetos, es el de casa "
            "(b0:45D4). Solo hay c&oacute;digo en los bancos 0 y 1; los dem&aacute;s son datos.", "",
            "## Los objetos", "",
            "12 fichas de 0x34 bytes en 0xD25B. El tipo (+1) elige la rutina en b0:5E18 (111 palabras) y "
            "b0:5D45 salta a ella con <code>push de / ret</code>: con NZ la primera vez (crear) y con Z las "
            "dem&aacute;s. Sus sprites se piden por juegos de patrones (b0:5A82) y sus colores salen de b5:9800.", "",
            "## Los formatos", "",
            "El mundo (b1:AC3F), las pantallas comprimidas (b6:8004, b7:B604; b0:579F), las casillas (b2/b3), "
            "los patrones (b4), las posturas y la fuente (b5), los mensajes (b7:A880), las paletas (b7:A400), "
            "el sonido (b5:8780, b7:9F00): todos en <code>tools/formatos.py</code> y <code>tools/textos.py</code>, "
            "cotejados con el juego ejecutado (<code>tests/</code>: las 484 pantallas del mundo dan las mismas "
            "casillas y objetos que sus rutinas).", "",
            "## El cotejo con openMSX", "",
            "La VRAM de nuestro emulador es la de openMSX (Sony HB-F900, <code>tools/lanza_vuelca.ps1</code>): "
            "la zona de juego de la primera pantalla tras START, <b>0 bytes distintos</b> de 18.432; el "
            "t&iacute;tulo, solo los 32 bytes de la flecha del men&uacute;, en otra fase de su parpadeo "
            "(<code>tests/test_omsx.py</code>). Y el PSG de las 10 canciones, cuadro a cuadro (La m&uacute;sica).", "",
            "## Las herramientas", "",
            "<code>tools/malaya_run.py</code> ejecuta el cartucho (Z80, V9938, interrupci&oacute;n y BIOS en "
            "Python); con &eacute;l se pintan las im&aacute;genes (<code>imagenes.py</code>, "
            "<code>graficos.py</code>), se graban los GIF (<code>gif_juego.py</code>) y la m&uacute;sica "
            "(<code>musica.py</code>), cotejada con openMSX (<code>lanza_psg.ps1</code>, "
            "<code>coteja_psg.py</code>).", ""])
    return "\n".join([
        "# Under the hood", "",
        "## Rebuilding the ROM", "",
        "Eight listings, one per bank (<code>src/malaya_b0.asm</code> ... <code>b7</code>), which <code>make "
        "verify</code> assembles with pasmo and checks byte by byte against the ROM. Every byte is traced code or "
        "lies in a named data range (<code>tools/presupuesto.py</code>: 0 unexplained). Hand-written notes live in "
        "<code>src/bN.mano</code>; <code>tools/anota.py</code> adds the ones that follow by themselves (routine "
        "names at each call, the object record fields, RAM variables and call parameters).", "",
        "## The mapper", "",
        "128 KB MegaROM with a 16 KB ASCII mapper (openMSX's database says so for this dump, and the code only "
        "writes to 0x7000, at b0:45A6). Bank 0 sits at 0x4000 all the time; the other seven take turns at 0x8000 "
        "(b0:453C), and bank 1, with the object routines, is the home one (b0:45D4). There is code only in banks "
        "0 and 1; the rest is data.", "",
        "## The objects", "",
        "12 records of 0x34 bytes at 0xD25B. The type (+1) picks the routine at b0:5E18 (111 words) and b0:5D45 "
        "jumps to it with <code>push de / ret</code>: with NZ the first time (create) and Z afterwards. Their "
        "sprites are requested by pattern sets (b0:5A82) and their colours come from b5:9800.", "",
        "## The formats", "",
        "The world (b1:AC3F), the packed screens (b6:8004, b7:B604; b0:579F), the tiles (b2/b3), the patterns "
        "(b4), the poses and the font (b5), the messages (b7:A880), the palettes (b7:A400), the sound (b5:8780, "
        "b7:9F00): all in <code>tools/formatos.py</code> and <code>tools/textos.py</code>, checked against the "
        "running game (<code>tests/</code>: the world's 484 screens give the same tiles and objects as its "
        "routines).", "",
        "## The check against openMSX", "",
        "Our emulator's VRAM matches openMSX (Sony HB-F900, <code>tools/lanza_vuelca.ps1</code>): the play area of "
        "the first screen after START, <b>0 bytes different</b> out of 18,432; the title, only the 32 bytes of the "
        "menu arrow, in another phase of its blinking (<code>tests/test_omsx.py</code>). And the PSG of the 10 "
        "songs, frame by frame (The music).", "",
        "## The tools", "",
        "<code>tools/malaya_run.py</code> runs the cartridge (Z80, V9938, interrupt and BIOS in Python); it paints "
        "the pictures (<code>imagenes.py</code>, <code>graficos.py</code>), records the GIFs "
        "(<code>gif_juego.py</code>) and the music (<code>musica.py</code>), checked against openMSX "
        "(<code>lanza_psg.ps1</code>, <code>coteja_psg.py</code>).", ""])
