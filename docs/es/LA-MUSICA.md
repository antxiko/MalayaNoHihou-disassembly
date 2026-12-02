# La m&uacute;sica

El motor de sonido est&aacute; en el banco 0 (b0:4634) y lo llama la interrupci&oacute;n cada cuadro: cuatro pistas, tres para la m&uacute;sica y una para los efectos, que escriben el PSG directamente por los puertos 0xA0/0xA1. Las 11 canciones (la 0 es silencio) y los 25 efectos se copian a la RAM al empezar (b0:4472, desde b5:8780 y b7:9F00). Cada pista es una lista de notas (con su duraci&oacute;n por el tempo) y &oacute;rdenes: subrutinas, repeticiones, envolventes de volumen y de tono, ruido y atenuaci&oacute;n (b0:4781).

Estos MP3 son el propio motor ejecutado en nuestro emulador (<code>tools/musica.py</code>), con una vuelta y un fundido. <b>Cotejo:</b> las 10 canciones, grabadas en openMSX (Sony HB-F900) con <code>tools/lanza_psg.ps1</code>, dan los mismos registros del PSG cuadro a cuadro: entre 3.294 y 4.193 cuadros cada una, <b>0 distintos</b> (<code>tests/test_musica.py</code>).

| n | cancion | donde suena | |
|---|---|---|---|
| 1 | La historia | b1:827F, la intro | [MP3](../musica/01-historia.mp3) |
| 2 | El campo | 26 pantallas del mundo (objeto tipo 6) | [MP3](../musica/02-campo.mp3) |
| 3 | Cancion 3 | 11 pantallas (objeto tipo 6) | [MP3](../musica/03-cancion3.mp3) |
| 4 | Cancion 4 | 10 pantallas (objeto tipo 6) | [MP3](../musica/04-cancion4.mp3) |
| 5 | Cancion 5 | 3 pantallas (objeto tipo 6) | [MP3](../musica/05-cancion5.mp3) |
| 6 | Cancion 6 | 3 pantallas (objeto tipo 6) | [MP3](../musica/06-cancion6.mp3) |
| 7 | Cancion 7 | 12 pantallas (objeto tipo 6) | [MP3](../musica/07-cancion7.mp3) |
| 8 | Fin de la partida | b0:439D | [MP3](../musica/08-fin-de-partida.mp3) |
| 9 | El final | b0:7A7A | [MP3](../musica/09-final.mp3) |
| 10 | Muerte | b0:6B2E | [MP3](../musica/0A-muerte.mp3) |
