# Secretos

## La contrase&ntilde;a DEBUG

La pantalla de la contrase&ntilde;a compara las 6 primeras letras con b0:7E95 antes de comprobarla: <b>DEBUG</b> y un espacio. Con ellas no se juega: la s&eacute;ptima letra elige una canci&oacute;n (&#9678; la 1, 1 la 2... 9 la 10) y suena (b0:7E7F). Es una <b>prueba de m&uacute;sicas</b>. Jugado en nuestro emulador: escrito DEBUG, espacio y 1, suena la canci&oacute;n 2 y queda puesta la marca 0xCD46.

![la contrase&ntilde;a DEBUG](../imagenes/debug.gif)

## El selector de pantallas

Esa marca (0xCD46) abre otra cosa: en plena partida, SELECT saca una ventana con una W y un n&uacute;mero de tres cifras (b1:BEE3, llamado en cada cuadro desde b0:421E). Arriba y abajo cambian la cifra, los lados eligen cu&aacute;l y la acci&oacute;n te lleva a esa etiqueta del mundo, como una puerta (b1:BF26). En el GIF, 012: una cueva.

![el selector de pantallas](../imagenes/selector.gif)
