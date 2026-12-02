# The game

&ldquo;The hero, seeking the legendary treasure, arrived at a small town. But what awaited him there...&rdquo; (message 0x46, the intro). A cursed town full of monsters, an elder who gives you a magic sword, towns with shops and neighbours who give hints, caves, a lake, three stone statues guarding a seal and, on top of the mountain, the great cursed temple where the treasure of Malaya sleeps.

![the intro](imagenes/intro.gif)

## The hero

He walks, jumps, crouches, climbs ladders and strikes with his weapon (b0:6BB8 picks what he does by his state: ground, air, ladder or death). Up plus action throws a bomb (b0:70B4). His 14 poses each way are at b5:8000 and b5:9000; the game copies each frame's with a VDP YMMM command from the upper VRAM (b0:6C57).

![the hero](imagenes/protagonista.gif)

![the poses](imagenes/posturas.png)

## Controls

Cursors or joystick; jump with SPACE, SHIFT or button 1 (b0:79C3); action (strike, talk) with Z, GRAPH or button 2 (b0:79D4). SELECT only works with the secret (Secrets).

## The marker

LIFE is your life: 5 pieces at the start, up to 15 (b1:8000 draws and heals it). GOLD is gold, up to 8,191 (b1:80EE adds it coin by coin). FIRE is the weapon level, 0 to 9: it rises with what you pick up and drops one level with every hit (b1:807B). ITEM counts four things: magic (up to 99), keys (up to 15), bombs (up to 99) and flasks (up to 7). A flask refills your whole life when it runs out (b1:8056): a spare life in your pocket.

## Things to pick up

Each has its routine in the table at b0:765F: gold, one weapon level, 10 bombs, a key, a flask, one more life piece (and 3 healing), full healing, a life, magic (10 or 3), magics 1, 2 and 3 (each with 4 levels, b0:71E6: more and bigger shots), the boots (jump 9 instead of 5, b0:6E8B) and the signal that opens the great door.

## Shops and neighbours

Bombs: 10 for 20 gold. Handmade keys: 30. Healing: 40. A neighbour tells you a secret for 10. The lake sorceress charges 20 and only succeeds once in 32 (b0:613A uses the random number). And the locked doors are 64 flags at 0xCFA6 (b0:66B6).

## The password

13 letters from a 32-letter alphabet (space, &#9678;, 1-9 and A-U). It stores the game bit by bit (the list at b0:7DCF), each letter scrambled with its position, and carries two checksums: if they don't add up, it fails (b0:7D26). You get 3 tries.
