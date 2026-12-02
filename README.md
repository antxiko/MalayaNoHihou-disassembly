# Malaya no Hihou - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **Malaya no Hihou** (マラヤの秘宝, "The Treasure of Malaya", Pony Canyon, 1988) for the
MSX2: a 128 KB MegaROM with a 16 KB ASCII mapper.

- `src/malaya_b0.asm` ... `b7.asm`: the eight banks, commented, rebuilding the ROM byte for byte (`make verify`).
  Every byte explained: 24,727 bytes of code and 106,345 of data, 40.7 % of the instructions commented, no routine
  below 10 %.
- The 484 screens of the world built by the game's own routines; the enemies and the hero played in GIF; the 10
  songs from its engine, identical to openMSX frame by frame; the 92 messages and the ending translated; every
  graphic in the ROM.
- The secrets taken from the code: the DEBUG password, the music test and a hidden screen selector. And a
  signature in the ROM that is not in the credits.

The website: **https://antxiko.github.io/MalayaNoHihou-disassembly/**

## Building it again

The cartridge image is not distributed. Put yours in the root as `malaya.rom` (the GoodMSX `[!]` dump, sha1
`e6c01bd9...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Pony Canyon and its rights holders. The licence in `LICENSE` covers only the tools, comments,
analysis and documentation in this repository. See [LEGAL-NOTICE](LEGAL-NOTICE.md).
