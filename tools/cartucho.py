"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho. Todo medido en los bytes de la ROM.

MegaROM de 128 KB, mapper ASCII de 16 KB (la base de juegos de openMSX lo da asi para este sha1, y el cartucho
solo escribe en 0x7000, en b0:45A6):
  - El banco 0 va en 0x4000-0x7FFF y no se cambia nunca (nadie escribe en 0x6000 desde el codigo).
  - La ventana 0x8000-0xBFFF lleva el banco que se escribe en 0x7000. Una sola rutina: b0:453C (`jr 45A6`,
    A = banco).
  - b0:45D4 pone el banco 1, el "de casa": va delante de cada tanda de llamadas del bucle a la ventana.
  - b0:4472-4492 copia b5:8780-8FFF a 0xC000 y b7:9F00-A2FF a 0xC880: son DATOS (tablas de palabras que apuntan
    dentro de la propia copia); nadie salta ahi salvo b0:4023 `jp C003`, que esta detras de un `jp c` que nunca
    se toma (`ld a,1 / or a` delante: b0:4215-421B), resto de otra version.
"""
TAM = 0x4000
N = 8
PON_BANCO = 0x453C        # A = banco

# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {"b%d" % b: (b * TAM, TAM, 0x4000 if b == 0 else 0x8000) for b in range(N)}
PON_CASA = 0x45D4         # banco 1
CASA = 1
COPIAS_RAM = {}
for _n, (_b, _a, _l, _o) in COPIAS_RAM.items():
    MODULOS[_n] = (_b * TAM + _a - 0x8000, _l, _o)
ORDEN = ["b%d" % b for b in range(N)]

# Llamadas a la ventana de 0x8000 cuyo banco no sale de la busqueda hacia atras: (modulo, pc) -> banco.
BANCO_A_MANO = {}

# Despachadores con la tabla pegada detras del call: modulo -> {destino}.
DESPACHA = {}

# Tablas de saltos: (modulo, pc del salto, tabla, entradas, banco de la ventana, bytes por entrada, desplazamiento
# de la palabra dentro de la entrada).
TABLAS = [
    # b0:5D45-5D9D: los 12 objetos de 0xD25B; el tipo (ix+1) elige la rutina en b0:5E18 (111 palabras, hasta la
    # primera rutina, 5EF6) y se salta con `push de / ret`, con la vuelta (5D9E) empujada antes. b0:5D4B pone el
    # banco 1.
    ("b0", 0x5D9D, 0x5E18, 111, 1, 2, 0),
    # b0:7636: ix+11 (fuera de 0x13-0x24, 0x13) - 0x13 elige una de las 18 entradas de 3 bytes de b0:765F (un byte
    # que vuelve en C y la rutina en HL); b0:7698 salta con `jp (hl)`. La tabla acaba en la llamada, 7695.
    ("b0", 0x7698, 0x765F, 18, 1, 3, 1),
]

CIEGOS_SIN_DESTINO = {
    ("b0", 0x7698): "la tabla de 3 bytes de b0:765F (TABLAS)",
}
