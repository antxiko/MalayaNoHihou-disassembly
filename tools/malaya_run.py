#!/usr/bin/env python3
"""El cartucho ejecutado: tools/ejecuta.py (Z80, interrupcion por cuadro, la BIOS en Python, lo que se apunta)
con el mapper ASCII de 16 KB y el V9938 del MSX2 (tools/msx2run.py).

El mapper: escribir n en 0x7000-0x77FF pone el banco n de 16 KB en 0x8000-0xBFFF (el cartucho solo lo hace en
b0:45A6; el banco 0 se queda en 0x4000). La maquinaria cuenta en ventanas de 8 KB: el banco n de 16 KB son sus
mitades 2n y 2n+1; banco16() lo devuelve.

Uso:  malaya_run.py cobertura N [salida.json]   corre N cuadros sin tocar nada y apunta cada (banco, pc)
                                                ejecutado y cada byte leido como dato
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from ejecuta import Partida  # noqa: E402


class Malaya(Partida):
    def __init__(self, rom=None):
        if rom is None:
            rom = open(os.path.join(RAIZ, "malaya.rom"), "rb").read()
        super().__init__(rom, msx2=True)
        self.pon16(0x4000, 0)
        self.pon16(0x8000, 0)

    def pon16(self, ventana, n):
        self.pon_banco(ventana, 2 * n)
        self.pon_banco(ventana + 0x2000, 2 * n + 1)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if 0x6000 <= d < 0x6800:
            self.pon16(0x4000, v & 7)
            return
        if 0x7000 <= d < 0x7800:
            self.pon16(0x8000, v & 7)
            return
        if 0x4000 <= d < 0xC000:
            return                                  # escribir en la ROM no hace nada
        self.mem[d] = v

    def bios(self, pc):
        """CHGMOD tambien borra la pantalla con el color de fondo (BAKCLR, 0xF3EA), como la BIOS de verdad: el
        juego lo pone a 1 antes (b0:403A) y en openMSX las lineas que nunca pinta quedan con 0x11."""
        if pc == 0x005F:
            c = self.mem[0xF3EA] & 15
            self.vdp.vram[0:212 * 128] = bytes([c * 17]) * (212 * 128)
        super().bios(pc)

    @staticmethod
    def banco16(k):
        b, pc = k
        return (None if b is None else b // 2, pc)

    def arranca(self):
        self.arranca_cartucho(0x4026)

    def rutina(self, pc, **regs):
        """Llama a una rutina del cartucho y vuelve al juego donde estaba (PC, SP e interrupciones), para seguir
        corriendo cuadros despues."""
        guarda = (self.pc, self.sp, self.iff)
        self.iff = False
        self.llama(pc, **regs)
        self.pc, self.sp, self.iff = guarda

    VUELTA = 0xE700            # `jr $` en RAM libre (la pila del juego empieza en 0xE470 y baja)

    def rutina_con_cuadros(self, pc, tope=3000, **regs):
        """Llama a una rutina dejando correr los cuadros y la interrupcion (las que esperan al cuadro, b0:44B4):
        vuelve a un `jr $` en 0xE700 y se para ahi; despues el juego sigue donde estaba."""
        guarda = (self.pc, self.sp, self.iff)
        self.mem[self.VUELTA] = 0x18
        self.mem[self.VUELTA + 1] = 0xFE
        for k, x in regs.items():
            setattr(self, k, x)
        self.sp = (self.sp - 2) & 0xFFFF
        self._escribir16(self.sp, self.VUELTA)
        self.pc = pc
        self.iff = True
        for _ in range(tope):
            self.cuadros(1)
            if self.pc == self.VUELTA:
                break
        else:
            raise RuntimeError("la rutina 0x%04X no vuelve en %d cuadros" % (pc, tope))
        self.pc, self.sp, self.iff = guarda


def cobertura(n, salida=None):
    import time
    t0 = time.time()
    g = Malaya()
    g.arranca()
    g.cuadros(n)
    print("%.0f s" % (time.time() - t0))
    ej = sorted({g.banco16(k) for k in g.ejecutado if k[0] is not None}, key=lambda k: (k[0], k[1]))
    le = sorted({g.banco16(k) for k in g.leido}, key=lambda k: (k[0], k[1]))
    por = {}
    for b, pc in ej:
        por[b] = por.get(b, 0) + 1
    print("cuadros %d, pc %04X; instrucciones distintas por banco: %s" % (g.cuadro, g.pc, por))
    if salida:
        json.dump(dict(ejecutado=ej, leido=le), open(salida, "w"))
    return g


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "cobertura":
        cobertura(int(sys.argv[2]), sys.argv[3] if len(sys.argv) > 3 else None)
    else:
        sys.exit(__doc__)
