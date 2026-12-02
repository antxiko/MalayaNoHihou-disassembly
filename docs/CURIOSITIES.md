# Curiosities

## A hidden signature

Right before the world, at b1:AC2C, there are 19 bytes nobody reads: <code>*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*</code>, &ldquo;Yoshida Mariko&rdquo; in half-width katakana and a number. That name is not in the ending credits.

## Typos in the ROM

&ldquo;てにいれ<b>なけば</b>&rdquo; for なければ (message 0x14); &ldquo;まいど ありがとう <b>こざいます</b>&rdquo;, missing the dakuten of ございます (0x30 and 0x34); and &ldquo;10ゴ<b>-</b>ルド&rdquo;, with a hyphen where ー belongs (0x24), while message 0x28 gets it right.

## Editor headers

The packed screens start with 4 bytes the game never reads: b6:8000 says 370 screens ending at 0xBFF8 (exactly right); b7:B600 says 48 ending at 0x89A1: their end if they started at 0x8004, so they were assembled at another address. Past that end there are 95 bytes of old screens (b7:BFA1).

## Leftovers of another version

There is code behind conditions that never change: <code>ld a,1 / or a</code> and a jump never taken (b0:4215) guard an exit that hands the machine back to the BIOS and jumps to 0xC003 (b0:4004); two routines that would copy 0x1900 bytes between 0xC000 and page 0 with RAM instead of the BIOS (b0:451A, 452B) return straight away. It smells of a version that saved or loaded something, built with fixed flags.

## ESC to quit, disabled

In the main loop, behind <code>ld a,1 / or a</code>, there is a <code>call z</code> to the ESC check (b0:4218) and a <code>jp c</code> to the exit at b0:4004: ESC would have quit the game. OR clears both Z and CF, so the key is never read and the game never quits.

## Code nobody calls

Sweeping the 128 KB (no <code>call</code>, no <code>jp</code>, no address as a word) and measured by playing: a VDP command written register by register (b0:4F73), writing and reading VRAM blocks (b0:5098, 50DF), three key entries (b0:7A0B), two button waits (b0:796E, 7975), several entries of the VDP command library (b0:4EFF-4F10) and, in bank 1, finding a free object (b1:8576), checking which way the hero is heading (b1:8606) and a Y path step (b1:865C). They are in the listing with the reason (<code>src/b0.entries</code>, <code>b1.entries</code>).

## 1988, not 1989

TOSEC dates the cartridge 1989, but the game itself says &ldquo;(C) 1988 PONY CANYON INC.&rdquo; on the title and in the credits.

## Gaps that are labels

Changing screen means walking the world list counting every 0xF0-0xFE byte (b0:5670): so the game sees 605 positions on a 10-wide grid, 121 of them empty. Many are <code>F0 00 nn</code>: screen 0 of map 0 (empty, 0xFE) acting as a gap in the grid and, at the same time, as the label <code>00 nn</code> for the doors (b0:6572 looks for the first 0 followed by nn). The four great doors lead to labels 50, 100, 150 and 200, all of this kind. Reading one of those gaps as if it were a screen, nn would look like an object, and in 11 of them a type above 0x6E, past the 111-routine table (b0:5E18). The game never goes in: no open edge or door leads to an empty position (<code>tests/test_mapa.py</code>). Forcing the way in on openMSX like the secret selector (Sony HB-F900, <code>tools/lanza_salta.ps1</code>, 29 addresses from the first reading of the world, 300 frames): 15 keep playing, 12 derail inside the BIOS or the RAM variables and 2 (b1:B495, BA3B) stall waiting for the frame. A first version of this site took them for 29 screens with broken objects: they were these gaps. Type 0x16 appears on no real screen; 0x21 does, on 305 (the neighbour hiding under the ruined town).

## The missing katakana

Text command 0xF7 switches to katakana by adding 0x60 to the letter (b0:54CA), but there the font has no katakana: it holds drawing pieces (the marker frame, icons, big digits and the word ネックレス, &ldquo;necklace&rdquo;, used in the ending). No message uses 0xF7.
