# El mapa

El mundo de Malaya no es una rejilla de pantallas: es una lista (b1:AC3F) que el juego recorre contando cada byte 0xF0-0xFE (b0:5670). Salir por la derecha o la izquierda es una posici&oacute;n m&aacute;s o menos; por arriba o por abajo, diez (b0:5627). As&iacute; ve 605 posiciones, 484 con pantalla y 121 vac&iacute;as que separan unas zonas de otras. Por un borde se pasa si el choque de sus casillas lo deja (<code>tools/mapa.py</code>: paredes, suelo, escaleras, la altura del salto con y sin botas, los fosos); lo dem&aacute;s se cruza por puertas, que llevan a una etiqueta de la lista (b0:6572).

Las <b>puertas grandes</b> (tipo 5) marcan el avance: al cruzar una, el juego escribe &laquo;STAGE n CLEAR!&raquo;, da la contrase&ntilde;a y la vuelta siguiente es su destino (b0:63C9, b0:42FD). Son 5 fases. Una fase es lo que se alcanza desde su vuelta sin cruzar otra puerta grande. Desde la salida se llega a todas las pantallas menos la de la intro y 6 sin borde ni puerta de entrada (<code>tests/test_mapa.py</code>).

**C&oacute;mo leer los esquemas:** cada caja es una zona (sus pantallas a su sitio, unidas por los bordes); las flechas blancas son puertas (de dos puntas si hay otra de vuelta), las amarillas, puertas con llave, y la roja, la puerta grande que lleva a la fase siguiente. Las miniaturas bajo una caja son sus casas y tiendas (se sale por la puerta de vuelta, tipo 0x17). El c&iacute;rculo verde es donde se empieza la fase y donde se vuelve al morir. Los nombres salen de lo que dicen los vecinos de cada zona y, si no dicen nada, de lo que se ve. Las im&aacute;genes de la p&aacute;gina van reducidas; pinchando en cualquiera se abre a resoluci&oacute;n real (una pantalla, 256 x 144).

## Fase 1

98 pantallas. Se empieza en el pueblo (mensaje 0x01: &laquo;ve a ver al jefe del pueblo&raquo;). En una de sus casas est&aacute; el jefe (tipo 0x24, pantalla 13), que da la espada m&aacute;gica (mensaje 0x05). Por el bosque (0x06: &laquo;lleno de criaturas malvadas&raquo;) se llega al pueblo de al lado, donde el viejo habla del templo en la cima de la monta&ntilde;a m&aacute;s alta (0x0D). Al fondo, la cueva: dentro, en la pantalla 128, est&aacute; el cristal (la cosa 0x23, b0:7754) que abre la puerta de roca (0x0C), la puerta grande que acaba la fase.

[![fase 1](../imagenes/mapa/fase_1_es_peq.png)](../imagenes/mapa/fase_1_es.png)

*Pincha el esquema para verlo a tama&ntilde;o real.*

### Pueblo de la salida

7 pantallas (1-7). Puertas: Bosque (pantalla 7); Copas del bosque con llave (pantalla 7). Casas y tiendas: pantallas 9, 10, 11, 12, 13.

[![Pueblo de la salida](../imagenes/mapa/zona_01_peq.png)](../imagenes/mapa/zona_01.png)

### Bosque

7 pantallas (24-30). Puertas: Pueblo de la salida (pantalla 24).

[![Bosque](../imagenes/mapa/zona_06_peq.png)](../imagenes/mapa/zona_06.png)

### Copas del bosque

8 pantallas (32-39). Puertas: Pueblo de la salida (pantalla 32); El pueblo de al lado (pantalla 39).

[![Copas del bosque](../imagenes/mapa/zona_07_peq.png)](../imagenes/mapa/zona_07.png)

### El pueblo de al lado

7 pantallas (41-47). Puertas: Copas del bosque (pantalla 41); Bosque con llave (pantalla 47); Bosque y agua (pantalla 47). Casas y tiendas: pantallas 49, 50, 51, 52.

[![El pueblo de al lado](../imagenes/mapa/zona_08_peq.png)](../imagenes/mapa/zona_08.png)

### Bosque y agua

9 pantallas (54-69). Puertas: El pueblo de al lado (pantalla 54).

[![Bosque y agua](../imagenes/mapa/zona_13_peq.png)](../imagenes/mapa/zona_13.png)

### Bosque

8 pantallas (71-78). Puertas: El pueblo de al lado (pantalla 71); Montes y cascadas (pantalla 78).

[![Bosque](../imagenes/mapa/zona_14_peq.png)](../imagenes/mapa/zona_14.png)

### Montes y cascadas

9 pantallas (80-88). Puertas: Bosque (pantalla 80); Cueva de la puerta de roca (pantalla 86); Bosque (pantalla 88).

[![Montes y cascadas](../imagenes/mapa/zona_15_peq.png)](../imagenes/mapa/zona_15.png)

### Bosque

5 pantallas (90-94). Puertas: Montes y cascadas (pantalla 90). Casas y tiendas: pantallas 96.

[![Bosque](../imagenes/mapa/zona_16_peq.png)](../imagenes/mapa/zona_16.png)

### Cueva de la puerta de roca

27 pantallas (98-135). Puertas: Montes y cascadas (pantalla 98); puerta grande (pantalla 135) &rarr; fase 2.

[![Cueva de la puerta de roca](../imagenes/mapa/zona_18_peq.png)](../imagenes/mapa/zona_18.png)

## Fase 2

109 pantallas. Dos pueblos m&aacute;s (en el del acantilado, 0x0F: &laquo;tiene que haber un pasadizo escondido, prueba con una bomba&raquo;), bosques y montes, y el castillo, con los dragones verdes (0x38-0x3A) y el drag&oacute;n morado (0x1C) dentro. Su puerta grande lleva a la fase 3.

[![fase 2](../imagenes/mapa/fase_2_es_peq.png)](../imagenes/mapa/fase_2_es.png)

*Pincha el esquema para verlo a tama&ntilde;o real.*

### Bosque junto al agua

17 pantallas (137-154). Puertas: Pueblo (pantalla 145).

[![Bosque junto al agua](../imagenes/mapa/zona_19_peq.png)](../imagenes/mapa/zona_19.png)

### Campo rojo

6 pantallas (156-161). Puertas: Pueblo (pantalla 156); Bosque de noche (pantalla 161); Montes y cascadas (pantalla 161).

[![Campo rojo](../imagenes/mapa/zona_20_peq.png)](../imagenes/mapa/zona_20.png)

### Montes y cascadas

14 pantallas (163-177). Puertas: Campo de noche con llave (pantalla 167); Campo rojo (pantalla 169); Pueblo del acantilado (pantalla 177).

[![Montes y cascadas](../imagenes/mapa/zona_21_peq.png)](../imagenes/mapa/zona_21.png)

### Bosque de noche

12 pantallas (179-197). Puertas: Campo rojo (pantalla 179).

[![Bosque de noche](../imagenes/mapa/zona_22_peq.png)](../imagenes/mapa/zona_22.png)

### Bosque

7 pantallas (198-204). Puertas: Pueblo (pantalla 198).

[![Bosque](../imagenes/mapa/zona_23_peq.png)](../imagenes/mapa/zona_23.png)

### Pueblo

7 pantallas (205-211). Puertas: Bosque junto al agua (pantalla 205); Bosque (pantalla 211); Campo rojo con llave (pantalla 211). Casas y tiendas: pantallas 212, 213, 214, 215.

[![Pueblo](../imagenes/mapa/zona_24_peq.png)](../imagenes/mapa/zona_24.png)

### Pueblo del acantilado

6 pantallas (216-221). Puertas: Montes y cascadas (pantalla 216). Casas y tiendas: pantallas 223, 224, 225.

[![Pueblo del acantilado](../imagenes/mapa/zona_29_peq.png)](../imagenes/mapa/zona_29.png)

### Campo de noche

6 pantallas (236-241). Puertas: Montes y cascadas (pantalla 236); Castillo (pantalla 240).

[![Campo de noche](../imagenes/mapa/zona_33_peq.png)](../imagenes/mapa/zona_33.png)

### Castillo

26 pantallas (244-271). Puertas: Campo de noche (pantalla 263); puerta grande (pantalla 271) &rarr; fase 3.

[![Castillo](../imagenes/mapa/zona_34_peq.png)](../imagenes/mapa/zona_34.png)

## Fase 3

129 pantallas. El pueblo del lago (0x11: &laquo;debajo hay una cueva enorme&raquo;; 0x12: una hechicera mueve el lago). La puerta con llave del pueblo baja al lago y a la cueva de debajo, la zona m&aacute;s grande del juego, que lleva a la ciudad en ruinas bajo tierra (0x13, 0x17) y a la entrada del sello: &laquo;lo guardan 3 estatuas de piedra&raquo; (0x08).

[![fase 3](../imagenes/mapa/fase_3_es_peq.png)](../imagenes/mapa/fase_3_es.png)

*Pincha el esquema para verlo a tama&ntilde;o real.*

### Pueblo del lago

8 pantallas (280-287). Puertas: Montes de noche (pantalla 280); El lago y la cueva de debajo con llave (pantalla 287); Muralla roja (pantalla 287). Casas y tiendas: pantallas 288, 289, 290, 291, 292.

[![Pueblo del lago](../imagenes/mapa/zona_35_peq.png)](../imagenes/mapa/zona_35.png)

### Montes de noche

6 pantallas (274-279). Puertas: Pueblo del lago (pantalla 279).

[![Montes de noche](../imagenes/mapa/zona_36_peq.png)](../imagenes/mapa/zona_36.png)

### Ciudad en ruinas, bajo tierra

9 pantallas (293-308). Puertas: El lago y la cueva de debajo (pantalla 293). Casas y tiendas: pantallas 310, 311.

[![Ciudad en ruinas, bajo tierra](../imagenes/mapa/zona_42_peq.png)](../imagenes/mapa/zona_42.png)

### Muralla roja

9 pantallas (312-320). Puertas: Pueblo del lago (pantalla 312). Casas y tiendas: pantallas 321.

[![Muralla roja](../imagenes/mapa/zona_45_peq.png)](../imagenes/mapa/zona_45.png)

### Montes y cascadas

19 pantallas (332-350). Puertas: Cueva pequeña (pantalla 339); El lago y la cueva de debajo (pantalla 341).

[![Montes y cascadas](../imagenes/mapa/zona_47_peq.png)](../imagenes/mapa/zona_47.png)

### Cueva pequeña

2 pantallas (352-353). Puertas: Montes y cascadas (pantalla 352).

[![Cueva pequeña](../imagenes/mapa/zona_48_peq.png)](../imagenes/mapa/zona_48.png)

### El lago y la cueva de debajo

59 pantallas (354-417). Puertas: Pueblo del lago (pantalla 354); Ciudad en ruinas, bajo tierra (pantalla 361); Montes y cascadas con llave (pantalla 361); de la 374 a la 398; La entrada del sello (3 estatuas) (pantalla 378); de la 382 a la 407; de la 398 a la 374; de la 407 a la 382.

[![El lago y la cueva de debajo](../imagenes/mapa/zona_49_peq.png)](../imagenes/mapa/zona_49.png)

### La entrada del sello (3 estatuas)

8 pantallas (408-422). Puertas: El lago y la cueva de debajo (pantalla 410); puerta grande (pantalla 422) &rarr; fase 4.

[![La entrada del sello (3 estatuas)](../imagenes/mapa/zona_50_peq.png)](../imagenes/mapa/zona_50.png)

## Fase 4

87 pantallas. En el pueblo de la monta&ntilde;a: &laquo;para llegar al gran templo hay que romper el sello y conseguir el cristal de la puerta&raquo; (0x14), y &laquo;el cristal lo tiene la vieja del pueblo de al lado&raquo; (0x19). Y as&iacute; es: en una casa de ese pueblo (pantalla 453) est&aacute; la cosa 0x23. Las estatuas del sello duermen en el subsuelo (0x1C). La cima de la monta&ntilde;a acaba en la puerta grande.

[![fase 4](../imagenes/mapa/fase_4_es_peq.png)](../imagenes/mapa/fase_4_es.png)

*Pincha el esquema para verlo a tama&ntilde;o real.*

### Pueblo de la montaña

6 pantallas (424-429). Puertas: Montaña (pantalla 429). Casas y tiendas: pantallas 431, 432, 433, 434.

[![Pueblo de la montaña](../imagenes/mapa/zona_52_peq.png)](../imagenes/mapa/zona_52.png)

### Pueblo de la vieja

5 pantallas (435-439). Puertas: Montaña (pantalla 435). Casas y tiendas: pantallas 441, 442, 443.

[![Pueblo de la vieja](../imagenes/mapa/zona_57_peq.png)](../imagenes/mapa/zona_57.png)

### Montaña

10 pantallas (454-464). Puertas: Montaña y subsuelo (pantalla 457); Montaña (pantalla 457); Pueblo de la montaña (pantalla 459).

[![Montaña](../imagenes/mapa/zona_61_peq.png)](../imagenes/mapa/zona_61.png)

### Montaña y subsuelo

16 pantallas (466-489). Puertas: Montaña y subsuelo con llave (pantalla 469); Cima de la montaña (pantalla 469); Montaña (pantalla 473).

[![Montaña y subsuelo](../imagenes/mapa/zona_62_peq.png)](../imagenes/mapa/zona_62.png)

### Montaña

9 pantallas (491-499). Puertas: Montaña (pantalla 491); Pueblo de la vieja (pantalla 499).

[![Montaña](../imagenes/mapa/zona_63_peq.png)](../imagenes/mapa/zona_63.png)

### Montaña y subsuelo

22 pantallas (500-523). Puertas: Montaña y subsuelo (pantalla 504).

[![Montaña y subsuelo](../imagenes/mapa/zona_64_peq.png)](../imagenes/mapa/zona_64.png)

### Cima de la montaña

11 pantallas (525-535). Puertas: Montaña y subsuelo (pantalla 525); puerta grande (pantalla 535) &rarr; fase 5.

[![Cima de la montaña](../imagenes/mapa/zona_65_peq.png)](../imagenes/mapa/zona_65.png)

## Fase 5

54 pantallas. La entrada del gran templo (0x1B, 0x1D: &laquo;por fin se ha abierto&raquo;) y el templo: tres pisos de piedra y la cueva de abajo, con el gigante del templo (0x13, 0x6C). La &uacute;ltima pantalla (603, c&iacute;rculo rojo) lleva los tipos 0x66 y 0x67: el final (b1:89BC, 89F6).

[![fase 5](../imagenes/mapa/fase_5_es_peq.png)](../imagenes/mapa/fase_5_es.png)

*Pincha el esquema para verlo a tama&ntilde;o real.*

### La entrada del gran templo

3 pantallas (537-539). Puertas: El gran templo (pantalla 538).

[![La entrada del gran templo](../imagenes/mapa/zona_66_peq.png)](../imagenes/mapa/zona_66.png)

### El gran templo

51 pantallas (541-603).

[![El gran templo](../imagenes/mapa/zona_67_peq.png)](../imagenes/mapa/zona_67.png)
