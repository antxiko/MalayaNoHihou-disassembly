# Characters and enemies

Each object is a 0x34-byte record (12 at 0xD25B) and its type picks the routine in the table at b0:5E18; each screen brings its object list after its world entry (b0:5AF3). Here they are grouped by what they are, as read in their routine. The GIFs are the game running in our emulator: it jumps to the first screen where each type appears, the way the secret selector does (b1:BF2F), and lets it play (the GIF shows the whole screen, with whatever else is in it).

## The bosses

### Type 0x0A: boss (BOSS bar), in a dark room

Routine b1:9ECA; appears in 1 screens.

![](imagenes/tipo_0A.gif)

### Type 0x0F: boss (BOSS bar): a green flying creature, in the dark

Routine b1:A353; appears in 4 screens.

![](imagenes/tipo_0F.gif)

### Type 0x10: boss (BOSS bar): a skeleton bird in the cave

Routine b1:A6A9; appears in 1 screens.

![](imagenes/tipo_10.gif)

### Type 0x11: boss (BOSS bar): a green winged demon

Routine b1:A701; appears in 2 screens.

![](imagenes/tipo_11.gif)

### Type 0x13: boss (the longest BOSS bar): the purple giant of the temple

Routine b1:A7EB; appears in 1 screens.

![](imagenes/tipo_13.gif)

### Type 0x1C: boss (BOSS bar): a purple flying dragon in the castle

Routine b1:A333; appears in 4 screens.

![](imagenes/tipo_1C.gif)

### Type 0x38: boss (BOSS bar): green flying dragon, in the dark

Routine b1:9A8E; appears in 8 screens.

![](imagenes/tipo_38.gif)

### Type 0x39: boss (BOSS bar): green flying dragon, in the dark

Routine b1:9AF4; appears in 4 screens.

![](imagenes/tipo_39.gif)

### Type 0x3A: boss (BOSS bar): green flying dragon, in the dark

Routine b1:A922; appears in 4 screens.

![](imagenes/tipo_3A.gif)

### Type 0x65: boss (BOSS bar): the purple flying dragon

Routine b1:8A3C; appears in 1 screens.

![](imagenes/tipo_65.gif)

### Type 0x6C: boss (the longest BOSS bar): the temple giant

Routine b1:A9F4; appears in 1 screens.

![](imagenes/tipo_6C.gif)

## The enemies

### Type 0x08: in a dark room

Routine b1:9DD8; appears in 2 screens.

![](imagenes/tipo_08.gif)

### Type 0x28: blue slimes

Routine b1:9021; appears in 10 screens.

![](imagenes/tipo_28.gif)

### Type 0x29: bat

Routine b1:91EC; appears in 7 screens.

![](imagenes/tipo_29.gif)

### Type 0x2A: snakes

Routine b1:9303; appears in 10 screens.

![](imagenes/tipo_2A.gif)

### Type 0x2B: skeletons

Routine b1:93C0; appears in 16 screens.

![](imagenes/tipo_2B.gif)

### Type 0x2C: white ghosts

Routine b1:941E; appears in 7 screens.

![](imagenes/tipo_2C.gif)

### Type 0x2D: pink man on the mountain

Routine b1:9512; appears in 4 screens.

![](imagenes/tipo_2D.gif)

### Type 0x2E: yellow birds

Routine b1:95A7; appears in 4 screens.

![](imagenes/tipo_2E.gif)

### Type 0x2F: stone statue

Routine b1:8C59; appears in 5 screens.

![](imagenes/tipo_2F.gif)

### Type 0x30: grey figure in the cave

Routine b1:965E; appears in 10 screens.

![](imagenes/tipo_30.gif)

### Type 0x31: red flower by the waterfall

Routine b1:9876; appears in 21 screens.

![](imagenes/tipo_31.gif)

### Type 0x32: in a dark room

Routine b1:974B; appears in 7 screens.

![](imagenes/tipo_32.gif)

### Type 0x33: red bat in the lake cave

Routine b1:8F64; appears in 9 screens.

![](imagenes/tipo_33.gif)

### Type 0x34: blue slimes

Routine b1:979C; appears in 14 screens.

![](imagenes/tipo_34.gif)

### Type 0x35: yellow creature on the mountain

Routine b1:98B7; appears in 5 screens.

![](imagenes/tipo_35.gif)

### Type 0x36: red men in the cave

Routine b1:9904; appears in 12 screens.

![](imagenes/tipo_36.gif)

### Type 0x37: orange warrior in the castle

Routine b1:995D; appears in 5 screens.

![](imagenes/tipo_37.gif)

### Type 0x3B: in a dark room

Routine b1:9B4D; appears in 2 screens.

![](imagenes/tipo_3B.gif)

### Type 0x3C: in a dark room

Routine b1:9BD9; appears in 15 screens.

![](imagenes/tipo_3C.gif)

### Type 0x40: purple bat in the forest

Routine b1:9DB3; appears in 36 screens.

![](imagenes/tipo_40.gif)

### Type 0x41: bat in the lake cave

Routine b1:8F80; appears in 12 screens.

![](imagenes/tipo_41.gif)

### Type 0x43: red climbing plant in the castle

Routine b1:8E43; appears in 4 screens.

![](imagenes/tipo_43.gif)

### Type 0x44: rocks on the mountain

Routine b1:8D40; appears in 13 screens.

![](imagenes/tipo_44.gif)

### Type 0x45: blue slimes

Routine b1:8C7D; appears in 3 screens.

![](imagenes/tipo_45.gif)

### Type 0x46: in the forest, at night

Routine b1:8C7D; appears in 7 screens.

![](imagenes/tipo_46.gif)

### Type 0x49: yellow wraiths in the forest

Routine b1:941E; appears in 1 screens.

![](imagenes/tipo_49.gif)

### Type 0x4A: yellow birds

Routine b1:91EC; appears in 12 screens.

![](imagenes/tipo_4A.gif)

### Type 0x4D: orange creatures in the forest

Routine b1:9021; appears in 2 screens.

![](imagenes/tipo_4D.gif)

### Type 0x51: yellow creature in the castle

Routine b1:9021; appears in 5 screens.

![](imagenes/tipo_51.gif)

### Type 0x52: in the castle

Routine b1:8B4A; appears in 6 screens.

![](imagenes/tipo_52.gif)

### Type 0x53: red bat in the lake cave

Routine b1:913F; appears in 23 screens.

![](imagenes/tipo_53.gif)

### Type 0x55: red men at night

Routine b1:93C0; appears in 9 screens.

![](imagenes/tipo_55.gif)

### Type 0x56: blue slimes

Routine b1:9512; appears in 4 screens.

![](imagenes/tipo_56.gif)

### Type 0x57: shadow in the cave

Routine b1:965E; appears in 8 screens.

![](imagenes/tipo_57.gif)

### Type 0x58: yellow creature on the mountain

Routine b1:98B7; appears in 4 screens.

![](imagenes/tipo_58.gif)

### Type 0x59: yellow flower up high

Routine b1:979C; appears in 8 screens.

![](imagenes/tipo_59.gif)

### Type 0x5A: in a dark room

Routine b1:9A46; appears in 5 screens.

![](imagenes/tipo_5A.gif)

### Type 0x5B: blue swordsman in the castle

Routine b1:995D; appears in 1 screens.

![](imagenes/tipo_5B.gif)

### Type 0x5C: purple knight in the castle

Routine b1:9A8E; appears in 4 screens.

![](imagenes/tipo_5C.gif)

### Type 0x5D: red man in the castle

Routine b1:9AF4; appears in 2 screens.

![](imagenes/tipo_5D.gif)

### Type 0x5E: yellow creature on the mountain

Routine b1:9B4D; appears in 4 screens.

![](imagenes/tipo_5E.gif)

## Neighbours, shops and helpers

### Type 0x19: the lake sorceress: 20 gold, succeeds 1 in 32 (b0:611C)

Routine b0:6109; appears in 3 screens.

![](imagenes/tipo_19.gif)

### Type 0x1E: neighbour who gives 10 bombs (b0:5FF2)

Routine b0:5FF2; appears in 1 screens.

![](imagenes/tipo_1E.gif)

### Type 0x1F: neighbour (b0:6070)

Routine b0:6070; appears in 1 screens.

![](imagenes/tipo_1F.gif)

### Type 0x22: neighbour (b0:6243)

Routine b0:6243; appears in 6 screens.

![](imagenes/tipo_22.gif)

### Type 0x23: walker (b0:6264): walks and talks

Routine b0:6264; appears in 7 screens.

![](imagenes/tipo_23.gif)

### Type 0x24: the village elder: gives the magic sword (b0:62AD)

Routine b0:629B; appears in 1 screens.

![](imagenes/tipo_24.gif)

### Type 0x25: healer: 40 gold (b0:61E4)

Routine b0:61D1; appears in 5 screens.

![](imagenes/tipo_25.gif)

### Type 0x26: key shop: 30 gold (b0:61AA)

Routine b0:6197; appears in 12 screens.

![](imagenes/tipo_26.gif)

### Type 0x27: bomb shop: 10 for 20 gold (b0:6166)

Routine b0:6153; appears in 4 screens.

![](imagenes/tipo_27.gif)

### Type 0x3F: neighbour (b0:62D4: message 0x15 or 0x1A)

Routine b0:62D4; appears in 1 screens.

![](imagenes/tipo_3F.gif)

### Type 0x4C: the seal wizard: breaks the underground seal (messages 0x1E-0x21, b0:6022)

Routine b0:600F; appears in 1 screens.

![](imagenes/tipo_4C.gif)

### Type 0x63: the one who restores your strength before the final battle (messages 0x22-0x23, b0:60BE)

Routine b0:60AB; appears in 3 screens.

![](imagenes/tipo_63.gif)

### Type 0x64: neighbour (b0:6087)

Routine b0:6087; appears in 3 screens.

![](imagenes/tipo_64.gif)

### Type 0x67: the other treasure hunter: walks, says message 0x5B and jumps to the ending (b1:89F6)

Routine b1:89F6; appears in 1 screens.

![](imagenes/tipo_67.gif)

### Type 0x6D: neighbour (b1:8A6A)

Routine b1:8A6A; appears in 2 screens.

![](imagenes/tipo_6D.gif)

### Type 0x6E: neighbour (b1:8A81)

Routine b1:8A81; appears in 3 screens.

![](imagenes/tipo_6E.gif)

## The doors

### Type 0x02: locked door (b0:6453): asks for a key (messages 0x3A/0x3B)

Routine b0:6453; appears in 12 screens.

![](imagenes/tipo_02.gif)

### Type 0x03: wide door (b0:6453)

Routine b0:6453; appears in 17 screens.

![](imagenes/tipo_03.gif)

### Type 0x04: door (b0:6453)

Routine b0:6453; appears in 52 screens.

![](imagenes/tipo_04.gif)

### Type 0x05: great door (b0:6373): opens with the signal (0xCD21) and its music

Routine b0:6373; appears in 12 screens.

![](imagenes/tipo_05.gif)

### Type 0x17: the way-back door (b0:6453): returns where you came in

Routine b0:6453; appears in 23 screens.

![](imagenes/tipo_17.gif)

## Scenery and mechanisms

### Type 0x12: the wall lamps (the lights you switch off, message 0x1A)

Routine b1:9FEE; appears in 9 screens.

![](imagenes/tipo_12.gif)

### Type 0x14: position only (b1:A27A)

Routine b1:A27A; appears in 18 screens.

![](imagenes/tipo_14.gif)

### Type 0x15: background pieces that change (b1:A0EC, list at 0xCFC2)

Routine b1:A0EC; appears in 61 screens.

![](imagenes/tipo_15.gif)

### Type 0x18: jars on blocks (pieces, b1:A0EC)

Routine b1:A0EC; appears in 6 screens.

![](imagenes/tipo_18.gif)

### Type 0x1A: the waterfall (b1:A1CC)

Routine b1:A1CC; appears in 15 screens.

![](imagenes/tipo_1A.gif)

### Type 0x1B: the floor fire (b1:A263)

Routine b1:A263; appears in 22 screens.

![](imagenes/tipo_1B.gif)

### Type 0x3D: jars floating over spikes

Routine b1:9C4E; appears in 3 screens.

![](imagenes/tipo_3D.gif)

### Type 0x3E: flames in the cave

Routine b1:9D69; appears in 4 screens.

![](imagenes/tipo_3E.gif)

### Type 0x42: position and one value only (b1:8F38)

Routine b1:8F38; appears in 33 screens.

![](imagenes/tipo_42.gif)

### Type 0x47: invisible marker: opens the way (0xCD65 = 2) once flags 0x32-0x34 are clear (b1:8C2A)

Routine b1:8C2A; appears in 3 screens.

![](imagenes/tipo_47.gif)

### Type 0x48: invisible marker: opens the way once flags 0x35 and 0x36 are clear (b1:8C43)

Routine b1:8C43; appears in 2 screens.

![](imagenes/tipo_48.gif)

### Type 0x4B: invisible marker: opens the way once flag 0x1E is clear (b1:8C1D)

Routine b1:8C1D; appears in 2 screens.

![](imagenes/tipo_4B.gif)

### Type 0x4E: the floor fire

Routine b1:8A98; appears in 13 screens.

![](imagenes/tipo_4E.gif)

### Type 0x50: invisible marker: opens the way when no object of its given type is left (b1:8BE3)

Routine b1:8BE3; appears in 6 screens.

![](imagenes/tipo_50.gif)

### Type 0x54: invisible marker: opens the way once flag 0x37 is clear (b1:8C10)

Routine b1:8C10; appears in 2 screens.

![](imagenes/tipo_54.gif)

### Type 0x66: the ending: the treasure chest; automatic controls (b1:89BC)

Routine b1:89BC; appears in 1 screens.

![](imagenes/tipo_66.gif)

### Type 0x69: (b0:5F17): message 0x59 if the hero stands on it

Routine b0:5F17; appears in 1 screens.

![](imagenes/tipo_69.gif)

### Type 0x6A: (b0:5EF7): message 0x5A on reaching its X

Routine b0:5EF7; appears in 1 screens.

![](imagenes/tipo_6A.gif)

### Type 0x6B: on the bridge over the red water

Routine b1:8F38; appears in 1 screens.

![](imagenes/tipo_6B.gif)
