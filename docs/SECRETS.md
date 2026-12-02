# Secrets

## The DEBUG password

The password screen compares the first 6 letters with b0:7E95 before checking it: <b>DEBUG</b> and a space. They don't start a game: the seventh letter picks a song (&#9678; song 1, 1 song 2... 9 song 10) and plays it (b0:7E7F). It is a <b>music test</b>. Played in our emulator: typing DEBUG, space and 1, song 2 plays and the flag at 0xCD46 is set.

![the DEBUG password](imagenes/debug.gif)

## The screen selector

That flag (0xCD46) opens something else: during play, SELECT brings up a window with a W and a three-digit number (b1:BEE3, called every frame from b0:421E). Up and down change the digit, left and right pick which, and action takes you to that label of the world, like a door (b1:BF26). In the GIF, 012: a cave.

![the screen selector](imagenes/selector.gif)
