# The map

Malaya's world is not a grid of screens: it is a list (b1:AC3F) the game walks counting every 0xF0-0xFE byte (b0:5670). Leaving right or left is one position more or less; up or down, ten (b0:5627). So it sees 605 positions, 484 with a screen and 121 empty ones keeping areas apart. An edge can be crossed if its tiles' collision allows it (<code>tools/mapa.py</code>: walls, floor, ladders, the jump height with and without boots, pits); everything else is crossed through doors, which lead to a label in the list (b0:6572).

The <b>great doors</b> (type 5) mark progress: crossing one, the game writes &ldquo;STAGE n CLEAR!&rdquo;, gives the password and the next restart point is its destination (b0:63C9, b0:42FD). There are 5 stages. A stage is what can be reached from its restart point without crossing another great door. From the start every screen can be reached except the intro and 6 with no edge or door leading in (<code>tests/test_mapa.py</code>).

**How to read the diagrams:** each box is an area (its screens in place, joined by their edges); white arrows are doors (two-headed when there is one back), yellow ones locked doors, and the red one the great door to the next stage. The thumbnails under a box are its houses and shops (left through the way-back door, type 0x17). The green circle is where the stage starts and where you return after dying. Names come from what each area's neighbours say and, when they say nothing, from what can be seen. The pictures on this page are scaled down; click any of them to open it at full resolution (one screen, 256 x 144).

## Stage 1

98 screens. You start in the village (message 0x01: &ldquo;go and see the village elder&rdquo;). In one of its houses is the elder (type 0x24, screen 13), who gives the magic sword (message 0x05). Through the forest (0x06: &ldquo;full of evil creatures&rdquo;) you reach the next village, where the old man speaks of the temple on top of the highest mountain (0x0D). At the end, the cave: inside, on screen 128, lies the crystal (item 0x23, b0:7754) that opens the rock door (0x0C), the great door that ends the stage.

[![stage 1](imagenes/mapa/fase_1_en_peq.png)](imagenes/mapa/fase_1_en.png)

*Click the diagram to see it at full size.*

### Starting village

7 screens (1-7). Doors: Forest (screen 7); Forest treetops, locked (screen 7). Houses and shops: screens 9, 10, 11, 12, 13.

[![Starting village](imagenes/mapa/zona_01_peq.png)](imagenes/mapa/zona_01.png)

### Forest

7 screens (24-30). Doors: Starting village (screen 24).

[![Forest](imagenes/mapa/zona_06_peq.png)](imagenes/mapa/zona_06.png)

### Forest treetops

8 screens (32-39). Doors: Starting village (screen 32); The next village (screen 39).

[![Forest treetops](imagenes/mapa/zona_07_peq.png)](imagenes/mapa/zona_07.png)

### The next village

7 screens (41-47). Doors: Forest treetops (screen 41); Forest, locked (screen 47); Forest and water (screen 47). Houses and shops: screens 49, 50, 51, 52.

[![The next village](imagenes/mapa/zona_08_peq.png)](imagenes/mapa/zona_08.png)

### Forest and water

9 screens (54-69). Doors: The next village (screen 54).

[![Forest and water](imagenes/mapa/zona_13_peq.png)](imagenes/mapa/zona_13.png)

### Forest

8 screens (71-78). Doors: The next village (screen 71); Hills and waterfalls (screen 78).

[![Forest](imagenes/mapa/zona_14_peq.png)](imagenes/mapa/zona_14.png)

### Hills and waterfalls

9 screens (80-88). Doors: Forest (screen 80); Cave of the rock door (screen 86); Forest (screen 88).

[![Hills and waterfalls](imagenes/mapa/zona_15_peq.png)](imagenes/mapa/zona_15.png)

### Forest

5 screens (90-94). Doors: Hills and waterfalls (screen 90). Houses and shops: screens 96.

[![Forest](imagenes/mapa/zona_16_peq.png)](imagenes/mapa/zona_16.png)

### Cave of the rock door

27 screens (98-135). Doors: Hills and waterfalls (screen 98); great door (screen 135) &rarr; stage 2.

[![Cave of the rock door](imagenes/mapa/zona_18_peq.png)](imagenes/mapa/zona_18.png)

## Stage 2

109 screens. Two more villages (in the cliff one, 0x0F: &ldquo;there must be a hidden passage, try a bomb&rdquo;), forests and hills, and the castle, with the green dragons (0x38-0x3A) and the purple dragon (0x1C) inside. Its great door leads to stage 3.

[![stage 2](imagenes/mapa/fase_2_en_peq.png)](imagenes/mapa/fase_2_en.png)

*Click the diagram to see it at full size.*

### Forest by the water

17 screens (137-154). Doors: Village (screen 145).

[![Forest by the water](imagenes/mapa/zona_19_peq.png)](imagenes/mapa/zona_19.png)

### Red field

6 screens (156-161). Doors: Village (screen 156); Night forest (screen 161); Hills and waterfalls (screen 161).

[![Red field](imagenes/mapa/zona_20_peq.png)](imagenes/mapa/zona_20.png)

### Hills and waterfalls

14 screens (163-177). Doors: Night field, locked (screen 167); Red field (screen 169); Cliff village (screen 177).

[![Hills and waterfalls](imagenes/mapa/zona_21_peq.png)](imagenes/mapa/zona_21.png)

### Night forest

12 screens (179-197). Doors: Red field (screen 179).

[![Night forest](imagenes/mapa/zona_22_peq.png)](imagenes/mapa/zona_22.png)

### Forest

7 screens (198-204). Doors: Village (screen 198).

[![Forest](imagenes/mapa/zona_23_peq.png)](imagenes/mapa/zona_23.png)

### Village

7 screens (205-211). Doors: Forest by the water (screen 205); Forest (screen 211); Red field, locked (screen 211). Houses and shops: screens 212, 213, 214, 215.

[![Village](imagenes/mapa/zona_24_peq.png)](imagenes/mapa/zona_24.png)

### Cliff village

6 screens (216-221). Doors: Hills and waterfalls (screen 216). Houses and shops: screens 223, 224, 225.

[![Cliff village](imagenes/mapa/zona_29_peq.png)](imagenes/mapa/zona_29.png)

### Night field

6 screens (236-241). Doors: Hills and waterfalls (screen 236); Castle (screen 240).

[![Night field](imagenes/mapa/zona_33_peq.png)](imagenes/mapa/zona_33.png)

### Castle

26 screens (244-271). Doors: Night field (screen 263); great door (screen 271) &rarr; stage 3.

[![Castle](imagenes/mapa/zona_34_peq.png)](imagenes/mapa/zona_34.png)

## Stage 3

129 screens. The lake village (0x11: &ldquo;beneath it there is a huge cave&rdquo;; 0x12: a witch moves the lake). The village's locked door goes down to the lake and the cave beneath, the biggest area in the game, which leads to the ruined town underground (0x13, 0x17) and to the sealed entrance: &ldquo;3 stone statues guard it&rdquo; (0x08).

[![stage 3](imagenes/mapa/fase_3_en_peq.png)](imagenes/mapa/fase_3_en.png)

*Click the diagram to see it at full size.*

### Lake village

8 screens (280-287). Doors: Night hills (screen 280); The lake and the cave beneath, locked (screen 287); Red wall (screen 287). Houses and shops: screens 288, 289, 290, 291, 292.

[![Lake village](imagenes/mapa/zona_35_peq.png)](imagenes/mapa/zona_35.png)

### Night hills

6 screens (274-279). Doors: Lake village (screen 279).

[![Night hills](imagenes/mapa/zona_36_peq.png)](imagenes/mapa/zona_36.png)

### Ruined town, underground

9 screens (293-308). Doors: The lake and the cave beneath (screen 293). Houses and shops: screens 310, 311.

[![Ruined town, underground](imagenes/mapa/zona_42_peq.png)](imagenes/mapa/zona_42.png)

### Red wall

9 screens (312-320). Doors: Lake village (screen 312). Houses and shops: screens 321.

[![Red wall](imagenes/mapa/zona_45_peq.png)](imagenes/mapa/zona_45.png)

### Hills and waterfalls

19 screens (332-350). Doors: Small cave (screen 339); The lake and the cave beneath (screen 341).

[![Hills and waterfalls](imagenes/mapa/zona_47_peq.png)](imagenes/mapa/zona_47.png)

### Small cave

2 screens (352-353). Doors: Hills and waterfalls (screen 352).

[![Small cave](imagenes/mapa/zona_48_peq.png)](imagenes/mapa/zona_48.png)

### The lake and the cave beneath

59 screens (354-417). Doors: Lake village (screen 354); Ruined town, underground (screen 361); Hills and waterfalls, locked (screen 361); from 374 to 398; The sealed entrance (3 statues) (screen 378); from 382 to 407; from 398 to 374; from 407 to 382.

[![The lake and the cave beneath](imagenes/mapa/zona_49_peq.png)](imagenes/mapa/zona_49.png)

### The sealed entrance (3 statues)

8 screens (408-422). Doors: The lake and the cave beneath (screen 410); great door (screen 422) &rarr; stage 4.

[![The sealed entrance (3 statues)](imagenes/mapa/zona_50_peq.png)](imagenes/mapa/zona_50.png)

## Stage 4

87 screens. In the mountain village: &ldquo;to reach the great temple you must break the seal and get the door's crystal&rdquo; (0x14), and &ldquo;the old woman in the next village has the crystal&rdquo; (0x19). And so it is: in a house of that village (screen 453) lies item 0x23. The seal's statues sleep underground (0x1C). The mountain top ends at the great door.

[![stage 4](imagenes/mapa/fase_4_en_peq.png)](imagenes/mapa/fase_4_en.png)

*Click the diagram to see it at full size.*

### Mountain village

6 screens (424-429). Doors: Mountain (screen 429). Houses and shops: screens 431, 432, 433, 434.

[![Mountain village](imagenes/mapa/zona_52_peq.png)](imagenes/mapa/zona_52.png)

### The old woman's village

5 screens (435-439). Doors: Mountain (screen 435). Houses and shops: screens 441, 442, 443.

[![The old woman's village](imagenes/mapa/zona_57_peq.png)](imagenes/mapa/zona_57.png)

### Mountain

10 screens (454-464). Doors: Mountain and underground (screen 457); Mountain (screen 457); Mountain village (screen 459).

[![Mountain](imagenes/mapa/zona_61_peq.png)](imagenes/mapa/zona_61.png)

### Mountain and underground

16 screens (466-489). Doors: Mountain and underground, locked (screen 469); Mountain top (screen 469); Mountain (screen 473).

[![Mountain and underground](imagenes/mapa/zona_62_peq.png)](imagenes/mapa/zona_62.png)

### Mountain

9 screens (491-499). Doors: Mountain (screen 491); The old woman's village (screen 499).

[![Mountain](imagenes/mapa/zona_63_peq.png)](imagenes/mapa/zona_63.png)

### Mountain and underground

22 screens (500-523). Doors: Mountain and underground (screen 504).

[![Mountain and underground](imagenes/mapa/zona_64_peq.png)](imagenes/mapa/zona_64.png)

### Mountain top

11 screens (525-535). Doors: Mountain and underground (screen 525); great door (screen 535) &rarr; stage 5.

[![Mountain top](imagenes/mapa/zona_65_peq.png)](imagenes/mapa/zona_65.png)

## Stage 5

54 screens. The great temple's entrance (0x1B, 0x1D: &ldquo;it has finally opened&rdquo;) and the temple: three stone floors and the cave below, with the temple giant (0x13, 0x6C). The last screen (603, red circle) carries types 0x66 and 0x67: the ending (b1:89BC, 89F6).

[![stage 5](imagenes/mapa/fase_5_en_peq.png)](imagenes/mapa/fase_5_en.png)

*Click the diagram to see it at full size.*

### The great temple's entrance

3 screens (537-539). Doors: The great temple (screen 538).

[![The great temple's entrance](imagenes/mapa/zona_66_peq.png)](imagenes/mapa/zona_66.png)

### The great temple

51 screens (541-603).

[![The great temple](imagenes/mapa/zona_67_peq.png)](imagenes/mapa/zona_67.png)
