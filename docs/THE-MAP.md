# The map

The world is a list of 508 entries (b1:AC3F): each one a separator with the map, the screen number and the objects of that screen. Going right or left moves one entry; up or down, ten (b0:5627). So laid out ten per row, the world looks the way the game walks it. Each screen here is built by the game's own routine (b0:55C4) in our emulator: it unpacks its 16 x 9 tiles (b0:579F), sets its zone palette and the VRAM is photographed. Black screens are the empty ones (0xFE) between areas.

![the world](imagenes/mapa.png)
