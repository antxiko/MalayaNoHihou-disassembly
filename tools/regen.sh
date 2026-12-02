#!/bin/sh
# Rehace los comentarios automaticos (tools/anota.py), los listados y la verificacion byte a byte.
export PATH=/c/msys64/usr/bin:$PATH
cd "$(dirname "$0")/.."
make -s listado >/dev/null 2>&1 || { echo "FALLA el listado"; exit 1; }
python3 tools/anota.py --escribe
make -s listado >/dev/null 2>&1 || { echo "FALLA el listado"; exit 1; }
make -s verify 2>&1 | tail -1
for b in 0 1 2; do echo "b$b $(python3 tools/densidad.py src/higemaru_b$b.asm | tail -1)"; done
