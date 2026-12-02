# The music

The sound engine lives in bank 0 (b0:4634) and the interrupt calls it every frame: four tracks, three for the music and one for the effects, writing the PSG directly through ports 0xA0/0xA1. The 11 songs (number 0 is silence) and the 25 effects are copied to RAM at start-up (b0:4472, from b5:8780 and b7:9F00). Each track is a list of notes (with their length times the tempo) and commands: subroutines, repeats, volume and pitch envelopes, noise and attenuation (b0:4781).

These MP3s are the engine itself run in our emulator (<code>tools/musica.py</code>), one loop plus a fade. <b>Check:</b> the 10 songs, recorded in openMSX (Sony HB-F900) with <code>tools/lanza_psg.ps1</code>, give the same PSG registers frame by frame: between 3,294 and 4,193 frames each, <b>0 different</b> (<code>tests/test_musica.py</code>).

| n | song | where it plays | |
|---|---|---|---|
| 1 | The story | b1:827F, la intro | [MP3](musica/01-historia.mp3) |
| 2 | The fields | 26 pantallas del mundo (objeto tipo 6) | [MP3](musica/02-campo.mp3) |
| 3 | Song 3 | 11 pantallas (objeto tipo 6) | [MP3](musica/03-cancion3.mp3) |
| 4 | Song 4 | 10 pantallas (objeto tipo 6) | [MP3](musica/04-cancion4.mp3) |
| 5 | Song 5 | 3 pantallas (objeto tipo 6) | [MP3](musica/05-cancion5.mp3) |
| 6 | Song 6 | 3 pantallas (objeto tipo 6) | [MP3](musica/06-cancion6.mp3) |
| 7 | Song 7 | 12 pantallas (objeto tipo 6) | [MP3](musica/07-cancion7.mp3) |
| 8 | Game over | b0:439D | [MP3](musica/08-fin-de-partida.mp3) |
| 9 | The ending | b0:7A7A | [MP3](musica/09-final.mp3) |
| 10 | Death | b0:6B2E | [MP3](musica/0A-muerte.mp3) |
