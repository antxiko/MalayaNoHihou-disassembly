# Malaya no Hihou - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Malaya no Hihou** (マラヤの秘宝, Pony Canyon, 1988) para MSX2: un MegaROM de 128 KB
con mapper ASCII de 16 KB.

- `src/malaya_b0.asm` ... `b7.asm`: los ocho bancos, comentados, que reensamblan byte a byte la ROM
  (`make verify`). Cada byte explicado: 24.727 bytes de código y 106.345 de datos, el 40,7 % de las instrucciones
  comentadas, ninguna rutina por debajo del 10 %.
- Las 484 pantallas del mundo montadas por las propias rutinas del juego; los enemigos y el héroe jugados en GIF;
  las 10 canciones de su motor, idénticas a openMSX cuadro a cuadro; los 92 mensajes y el final traducidos; todos
  los gráficos de la ROM.
- Los secretos sacados del código: la contraseña DEBUG, la prueba de músicas y un selector de pantallas
  escondido. Y una firma en la ROM que no está en los créditos.

La web: **https://antxiko.github.io/MalayaNoHihou-disassembly/es/**

## Volver a montarlo

La imagen del cartucho no se distribuye. Pon la tuya en la raíz como `malaya.rom` (el volcado `[!]` de GoodMSX,
sha1 `e6c01bd9...`) y ejecuta `make`. El detalle, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Pony Canyon y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los
comentarios, el análisis y la documentación de este repositorio. Ver [AVISO-LEGAL](AVISO-LEGAL.md).
