# Los gr&aacute;ficos

Todos los gr&aacute;ficos de la ROM, cada uno con su paleta de verdad: la del V9938 con el juego corriendo en nuestro emulador (<code>tools/graficos.py</code>). Los enemigos y el h&eacute;roe animados est&aacute;n jugados en GIF en sus p&aacute;ginas.

## Las 64 casillas del juego 0 (16 x 16, 4 bits)

b2:8000

![](../imagenes/casillas_0.png)

## Las del juego 1 (tambien el marcador)

b2:A000

![](../imagenes/casillas_1.png)

## Las del juego 2

b3:8000

![](../imagenes/casillas_2.png)

## Las del juego 3 (con BOSS escrito en casillas)

b3:A000

![](../imagenes/casillas_3.png)

## Las 14 posturas del h&eacute;roe a cada lado, puestas por b0:6C57

b5:8000 / b5:9000

![](../imagenes/posturas.png)

## La fuente: 128 letras y 128 piezas de dibujo (8 x 8)

b5:A000

![](../imagenes/fuente.png)

## El r&oacute;tulo del t&iacute;tulo, pintado por b0:4C93

b7:8000

![](../imagenes/rotulo.png)

## El dibujo del final, pintado por b0:4C87

b7:9000

![](../imagenes/dibujo_final.png)

## Los patrones de sprite 0x00-0x7F (sin color: lo pone cada objeto)

b4:8000

![](../imagenes/patrones_0.png)

## Los patrones 0x80-0xFF del juego 0

b4:9000

![](../imagenes/patrones_1.png)

## Los del juego 1

b4:A000

![](../imagenes/patrones_2.png)

## Los del juego 2

b4:B000

![](../imagenes/patrones_3.png)
