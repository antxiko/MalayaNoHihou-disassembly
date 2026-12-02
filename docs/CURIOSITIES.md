# Curiosities

## A hidden signature

Right before the world, at b1:AC2C, there are 19 bytes nobody reads: <code>*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*</code>, &ldquo;Yoshida Mariko&rdquo; in half-width katakana and a number. That name is not in the ending credits.

## Typos in the ROM

&ldquo;てにいれ<b>なけば</b>&rdquo; for なければ (message 0x14); &ldquo;まいど ありがとう <b>こざいます</b>&rdquo;, missing the dakuten of ございます (0x30 and 0x34); and &ldquo;10ゴ<b>-</b>ルド&rdquo;, with a hyphen where ー belongs (0x24), while message 0x28 gets it right.

## Editor headers

The packed screens start with 4 bytes the game never reads: b6:8000 says 370 screens ending at 0xBFF8 (exactly right); b7:B600 says 48 ending at 0x89A1: their end if they started at 0x8004, so they were assembled at another address. Past that end there are 95 bytes of old screens (b7:BFA1).

## Leftovers of another version

There is code behind conditions that never change: <code>ld a,1 / or a</code> and a jump never taken (b0:4215) guard an exit that hands the machine back to the BIOS and jumps to 0xC003 (b0:4004); two routines that would copy 0x1900 bytes between 0xC000 and page 0 with RAM instead of the BIOS (b0:451A, 452B) return straight away. It smells of a version that saved or loaded something, built with fixed flags.

## 1988, not 1989

TOSEC dates the cartridge 1989, but the game itself says &ldquo;(C) 1988 PONY CANYON INC.&rdquo; on the title and in the credits.

## 29 screens that cannot be built

29 of the 508 world entries carry object types above 0x6E, past the 111-routine table (b0:5E18): the routine for those types would be anything. In our emulator the game hangs when entering several of them; that is why types 0x16 and 0x21, which only appear in those entries, have no GIF on The enemies page. The map shows their background.

## The missing katakana

Text command 0xF7 switches to katakana by adding 0x60 to the letter (b0:54CA), but there the font has no katakana: it holds drawing pieces (the marker frame, icons, big digits and the word ネックレス, &ldquo;necklace&rdquo;, used in the ending). No message uses 0xF7.
