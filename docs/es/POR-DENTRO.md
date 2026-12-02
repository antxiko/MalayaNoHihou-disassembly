# Por dentro

## Rehacer la ROM

Ocho listados, uno por banco (<code>src/malaya_b0.asm</code> ... <code>b7</code>), que <code>make verify</code> ensambla con pasmo y comprueba byte a byte contra la ROM. Cada byte es c&oacute;digo trazado o est&aacute; en un rango de datos con nombre (<code>tools/presupuesto.py</code>: 0 sin explicar). Las notas a mano est&aacute;n en <code>src/bN.mano</code>; <code>tools/anota.py</code> a&ntilde;ade las que se deducen solas (los nombres de las rutinas en cada llamada, los campos de la ficha del objeto, las variables de la RAM y los par&aacute;metros de las llamadas).

## El mapper

MegaROM de 128 KB con mapper ASCII de 16 KB (la base de openMSX lo dice para este volcado, y el c&oacute;digo solo escribe en 0x7000, en b0:45A6). El banco 0 est&aacute; siempre en 0x4000; los otros siete se turnan en 0x8000 (b0:453C), y el 1, el de las rutinas de los objetos, es el de casa (b0:45D4). Solo hay c&oacute;digo en los bancos 0 y 1; los dem&aacute;s son datos.

## Los objetos

12 fichas de 0x34 bytes en 0xD25B. El tipo (+1) elige la rutina en b0:5E18 (111 palabras) y b0:5D45 salta a ella con <code>push de / ret</code>: con NZ la primera vez (crear) y con Z las dem&aacute;s. Sus sprites se piden por juegos de patrones (b0:5A82) y sus colores salen de b5:9800.

## Los formatos

El mundo (b1:AC3F), las pantallas comprimidas (b6:8004, b7:B604; b0:579F), las casillas (b2/b3), los patrones (b4), las posturas y la fuente (b5), los mensajes (b7:A880), las paletas (b7:A400), el sonido (b5:8780, b7:9F00): todos en <code>tools/formatos.py</code> y <code>tools/textos.py</code>, cotejados con el juego ejecutado (<code>tests/</code>: las 484 pantallas del mundo dan las mismas casillas y objetos que sus rutinas).

## El cotejo con openMSX

La VRAM de nuestro emulador es la de openMSX (Sony HB-F900, <code>tools/lanza_vuelca.ps1</code>): la zona de juego de la primera pantalla tras START, <b>0 bytes distintos</b> de 18.432; el t&iacute;tulo, solo los 32 bytes de la flecha del men&uacute;, en otra fase de su parpadeo (<code>tests/test_omsx.py</code>). Y el PSG de las 10 canciones, cuadro a cuadro (La m&uacute;sica).

## Las herramientas

<code>tools/malaya_run.py</code> ejecuta el cartucho (Z80, V9938, interrupci&oacute;n y BIOS en Python); con &eacute;l se pintan las im&aacute;genes (<code>imagenes.py</code>, <code>graficos.py</code>), se graban los GIF (<code>gif_juego.py</code>) y la m&uacute;sica (<code>musica.py</code>), cotejada con openMSX (<code>lanza_psg.ps1</code>, <code>coteja_psg.py</code>).
