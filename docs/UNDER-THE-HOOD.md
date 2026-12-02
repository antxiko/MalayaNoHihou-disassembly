# Under the hood

## Rebuilding the ROM

Eight listings, one per bank (<code>src/malaya_b0.asm</code> ... <code>b7</code>), which <code>make verify</code> assembles with pasmo and checks byte by byte against the ROM. Every byte is traced code or lies in a named data range (<code>tools/presupuesto.py</code>: 0 unexplained). Hand-written notes live in <code>src/bN.mano</code>; <code>tools/anota.py</code> adds the ones that follow by themselves (routine names at each call, the object record fields, RAM variables and call parameters).

## The mapper

128 KB MegaROM with a 16 KB ASCII mapper (openMSX's database says so for this dump, and the code only writes to 0x7000, at b0:45A6). Bank 0 sits at 0x4000 all the time; the other seven take turns at 0x8000 (b0:453C), and bank 1, with the object routines, is the home one (b0:45D4). There is code only in banks 0 and 1; the rest is data.

## The objects

12 records of 0x34 bytes at 0xD25B. The type (+1) picks the routine at b0:5E18 (111 words) and b0:5D45 jumps to it with <code>push de / ret</code>: with NZ the first time (create) and Z afterwards. Their sprites are requested by pattern sets (b0:5A82) and their colours come from b5:9800.

## The formats

The world (b1:AC3F), the packed screens (b6:8004, b7:B604; b0:579F), the tiles (b2/b3), the patterns (b4), the poses and the font (b5), the messages (b7:A880), the palettes (b7:A400), the sound (b5:8780, b7:9F00): all in <code>tools/formatos.py</code> and <code>tools/textos.py</code>, checked against the running game (<code>tests/</code>: the world's 484 screens give the same tiles and objects as its routines).

## The check against openMSX

Our emulator's VRAM matches openMSX (Sony HB-F900, <code>tools/lanza_vuelca.ps1</code>): the play area of the first screen after START, <b>0 bytes different</b> out of 18,432; the title, only the 32 bytes of the menu arrow, in another phase of its blinking (<code>tests/test_omsx.py</code>). And the PSG of the 10 songs, frame by frame (The music).

## The tools

<code>tools/malaya_run.py</code> runs the cartridge (Z80, V9938, interrupt and BIOS in Python); it paints the pictures (<code>imagenes.py</code>, <code>graficos.py</code>), records the GIFs (<code>gif_juego.py</code>) and the music (<code>musica.py</code>), checked against openMSX (<code>lanza_psg.ps1</code>, <code>coteja_psg.py</code>).
