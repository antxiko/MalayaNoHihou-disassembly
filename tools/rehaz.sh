#!/bin/sh
# anota + listado + verify + densidad de b0 y b1, en una orden
python tools/anota.py --escribe >/dev/null && /c/msys64/usr/bin/make listado verify 2>&1 | grep -E "DIFIERE|FALLO|Error|reensamblada"
for b in 0 1; do python tools/densidad.py src/malaya_b$b.asm | tail -1; done
