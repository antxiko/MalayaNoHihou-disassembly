# The graphics

Every graphic in the ROM, each with its real palette: the V9938's with the game running in our emulator (<code>tools/graficos.py</code>). The animated enemies and hero are played in GIF on their pages.

## The 64 tiles of set 0 (16 x 16, 4 bits)

b2:8000

![](imagenes/casillas_0.png)

## Set 1 (also the marker)

b2:A000

![](imagenes/casillas_1.png)

## Set 2

b3:8000

![](imagenes/casillas_2.png)

## Set 3 (with BOSS spelled in tiles)

b3:A000

![](imagenes/casillas_3.png)

## The hero's 14 poses each way, placed by b0:6C57

b5:8000 / b5:9000

![](imagenes/posturas.png)

## The font: 128 letters and 128 drawing pieces (8 x 8)

b5:A000

![](imagenes/fuente.png)

## The title logo, painted by b0:4C93

b7:8000

![](imagenes/rotulo.png)

## The ending picture, painted by b0:4C87

b7:9000

![](imagenes/dibujo_final.png)

## Sprite patterns 0x00-0x7F (no colour: each object sets it)

b4:8000

![](imagenes/patrones_0.png)

## Patterns 0x80-0xFF, set 0

b4:9000

![](imagenes/patrones_1.png)

## Set 1

b4:A000

![](imagenes/patrones_2.png)

## Set 2

b4:B000

![](imagenes/patrones_3.png)
