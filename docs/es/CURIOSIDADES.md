# Curiosidades

## Una firma escondida

Justo antes del mundo, en b1:AC2C, hay 19 bytes que nadie lee: <code>*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*</code>, &laquo;Yoshida Mariko&raquo; en katakana de media anchura y un n&uacute;mero. Ese nombre no sale en los cr&eacute;ditos del final.

## Erratas en la ROM

&laquo;てにいれ<b>なけば</b>&raquo; por なければ (mensaje 0x14); &laquo;まいど ありがとう <b>こざいます</b>&raquo;, sin el tenten de ございます (0x30 y 0x34); y &laquo;10ゴ<b>-</b>ルド&raquo;, con un guion donde va ー (0x24), que en el mensaje 0x28 s&iacute; est&aacute; bien.

## Cabeceras del editor

Las pantallas comprimidas empiezan con 4 bytes que el juego no lee: b6:8000 dice 370 pantallas que acaban en 0xBFF8 (y es exacto); b7:B600 dice 48 que acaban en 0x89A1: su final si empezaran en 0x8004, as&iacute; que se montaron en otra direcci&oacute;n. Detr&aacute;s de ese final quedan 95 bytes de pantallas viejas (b7:BFA1).

## Restos de otra versi&oacute;n

Hay c&oacute;digo detr&aacute;s de condiciones que nunca cambian: <code>ld a,1 / or a</code> y un salto que nunca se toma (b0:4215) protege una salida que devuelve la m&aacute;quina a la BIOS y salta a 0xC003 (b0:4004); dos rutinas que copiar&iacute;an 0x1900 bytes entre 0xC000 y la p&aacute;gina 0 con la RAM puesta en lugar de la BIOS (b0:451A, 452B) salen nada m&aacute;s entrar. Huele a una versi&oacute;n que guardaba o cargaba algo, compilada con banderas fijas.

## ESC para salir, desactivado

En el bucle, detr&aacute;s de <code>ld a,1 / or a</code>, hay un <code>call z</code> a la lectura de ESC (b0:4218) y un <code>jp c</code> a la salida de b0:4004: con ESC se habr&iacute;a salido del juego. OR deja Z y CF a cero, as&iacute; que ni se lee la tecla ni se sale.

## C&oacute;digo que nadie llama

Barridos los 128 KB (ni <code>call</code>, ni <code>jp</code>, ni la direcci&oacute;n como palabra) y medido jugando: una orden del VDP escrita a mano registro a registro (b0:4F73), escribir y leer bloques de la VRAM (b0:5098, 50DF), tres entradas de teclas (b0:7A0B), dos esperas de bot&oacute;n (b0:796E, 7975), varias entradas de la biblioteca de &oacute;rdenes del VDP (b0:4EFF-4F10) y, en el banco 1, buscar un objeto libre (b1:8576), mirar hacia d&oacute;nde va el h&eacute;roe (b1:8606) y un paso de recorrido en Y (b1:865C). Est&aacute;n en el listado con su porqu&eacute; (<code>src/b0.entries</code>, <code>b1.entries</code>).

## 1988, no 1989

TOSEC fecha el cartucho en 1989, pero el propio juego dice &laquo;(C) 1988 PONY CANYON INC.&raquo; en el t&iacute;tulo y en los cr&eacute;ditos.

## Huecos que son etiquetas

Moverse de pantalla es correr por la lista del mundo contando cada byte 0xF0-0xFE (b0:5670): as&iacute; el juego ve 605 posiciones en una rejilla de 10 de ancho, 121 de ellas vac&iacute;as. Muchas son <code>F0 00 nn</code>: la pantalla 0 del mapa 0 (vac&iacute;a, 0xFE) que hace de hueco en la rejilla y, a la vez, de etiqueta <code>00 nn</code> para las puertas (b0:6572 busca el primer 0 seguido de nn). Las cuatro puertas grandes llevan a las etiquetas 50, 100, 150 y 200, todas de este tipo. Leyendo uno de esos huecos como si fuera una pantalla, nn parecer&iacute;a un objeto, y en 11 de ellos un tipo mayor que 0x6E, fuera de la tabla de 111 rutinas (b0:5E18). El juego no entra nunca: ning&uacute;n borde abierto ni puerta lleva a una posici&oacute;n vac&iacute;a (<code>tests/test_mapa.py</code>). Forzando la entrada en openMSX como el selector secreto (Sony HB-F900, <code>tools/lanza_salta.ps1</code>, 29 direcciones de la primera lectura del mundo, 300 cuadros): 15 siguen jugando, 12 se descarrilan dentro de la BIOS o de las variables de la RAM y 2 (b1:B495, BA3B) se quedan esperando el cuadro. Una primera versi&oacute;n de esta web los tom&oacute; por 29 pantallas con objetos rotos: eran estos huecos. El tipo 0x16 no sale en ninguna pantalla de verdad; el 0x21 s&iacute;, en la 305 (el vecino escondido bajo la ciudad en ruinas).

## El katakana que no est&aacute;

La orden 0xF7 del texto cambia a katakana sumando 0x60 a la letra (b0:54CA), pero ah&iacute; la fuente no tiene katakana: tiene piezas de dibujo (el marco del marcador, iconos, cifras grandes y la palabra ネックレス, &laquo;collar&raquo;, que sale en el final). Ning&uacute;n mensaje usa 0xF7.
