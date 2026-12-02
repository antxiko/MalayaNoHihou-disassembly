# El mapa

El mundo es una lista de 508 entradas (b1:AC3F): cada una, un separador con el mapa, el n&uacute;mero de pantalla y los objetos de esa pantalla. Ir a la derecha o a la izquierda es moverse una entrada; arriba o abajo, diez (b0:5627). As&iacute; que puesto de diez en diez, el mundo se ve como lo recorre el juego. Cada pantalla la monta aqu&iacute; la propia rutina del juego (b0:55C4) en nuestro emulador: descomprime sus 16 x 9 casillas (b0:579F), pone la paleta de su zona y se fotograf&iacute;a la VRAM. Las pantallas negras son las vac&iacute;as (0xFE) que separan zonas.

![el mundo](../imagenes/mapa.png)
