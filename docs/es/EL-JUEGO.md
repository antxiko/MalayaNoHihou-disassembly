# El juego

&laquo;El h&eacute;roe, en busca del tesoro de la leyenda, lleg&oacute; a un peque&ntilde;o pueblo. Pero lo que all&iacute; le esperaba...&raquo; (el mensaje 0x46, la intro). Un pueblo maldito lleno de monstruos, un jefe que te da una espada m&aacute;gica, pueblos con tiendas y vecinos que dan pistas, cuevas, un lago, tres estatuas de piedra que guardan un sello y, en lo alto de la monta&ntilde;a, el gran templo maldito donde duerme el tesoro de Malaya.

![la intro](../imagenes/intro.gif)

## El h&eacute;roe

Anda, salta, se agacha, sube escaleras y golpea con el arma (b0:6BB8 elige qu&eacute; hace seg&uacute;n su estado: suelo, aire, escalera o muerte). Con arriba y la acci&oacute;n lanza una bomba (b0:70B4). Sus 14 posturas a cada lado est&aacute;n en b5:8000 y b5:9000; el juego copia las de cada cuadro con una orden YMMM del VDP desde la VRAM alta (b0:6C57).

![el h&eacute;roe](../imagenes/protagonista.gif)

![las posturas](../imagenes/posturas.png)

## Los mandos

Cursores o palanca; salto con ESPACIO, SHIFT o el bot&oacute;n 1 (b0:79C3); acci&oacute;n (golpear, hablar) con Z, GRAPH o el bot&oacute;n 2 (b0:79D4). SELECT solo sirve con el secreto (Secretos).

## El marcador

LIFE es la vida: de 5 trozos al empezar hasta 15 (b1:8000 la pinta y la cura). GOLD el oro, hasta 8.191 (b1:80EE lo suma moneda a moneda). FIRE el nivel del arma, de 0 a 9: sube con lo que se recoge y baja un nivel con cada golpe (b1:807B). ITEM cuenta cuatro cosas: la magia (hasta 99), las llaves (hasta 15), las bombas (hasta 99) y los frascos (hasta 7). Un frasco rellena la vida entera cuando se acaba (b1:8056): una vida extra en el bolsillo.

## Lo que se recoge

Cada cosa tiene su rutina en la tabla de b0:765F: oro, un nivel de arma, 10 bombas, una llave, un frasco, un trozo m&aacute;s de vida (y 3 de cura), cura entera, una vida, magia (10 o 3), las magias 1, 2 y 3 (cada una con 4 niveles, b0:71E6: m&aacute;s disparos y m&aacute;s grandes), las botas (saltan 9 en vez de 5, b0:6E8B) y la se&ntilde;al que abre la puerta grande.

## Tiendas y vecinos

Bombas: 10 por 20 de oro. Llaves hechas a mano: 30. Curarse: 40. Un vecino cuenta un secreto por 10. La hechicera del lago cobra 20 y solo acierta una vez de cada 32 (b0:613A usa el azar). Y las puertas con llave son 64 banderas en 0xCFA6 (b0:66B6).

## La contrase&ntilde;a

13 letras de un alfabeto de 32 (el espacio, &#9678;, 1-9 y A-U). Guarda la partida bit a bit (la lista de b0:7DCF), cada letra cifrada con su posici&oacute;n, y lleva dos sumas de control: si no cuadran, no vale (b0:7D26). Hay 3 intentos.
