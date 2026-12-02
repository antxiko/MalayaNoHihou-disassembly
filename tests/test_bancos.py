"""El reparto del cartucho y el trazado: lo medido en los bytes y lo que se ve ejecutandolo."""
import hashlib
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos  # noqa: E402
import cartucho as C  # noqa: E402

ROM = open(os.path.join(RAIZ, "malaya.rom"), "rb").read()
SHA = "c43f5cfc180393a15063655855cbf81b2fdc4c0b6b14a51b592979b0f3c084e4"


def b0(a):
    return ROM[a - 0x4000]


def palabra0(a):
    return b0(a) | b0(a + 1) << 8


class Reparto(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.d, cls.ts, cls.extra, cls.datos = bancos.todo()

    def test_la_rom(self):
        self.assertEqual(hashlib.sha256(ROM).hexdigest(), SHA)
        self.assertEqual(len(ROM), 131072)

    def test_la_cabecera_entra_en_0x4026(self):
        self.assertEqual(ROM[:2], b"AB")
        self.assertEqual(ROM[2] | ROM[3] << 8, 0x4026)

    def test_solo_b0_45A6_escribe_en_el_mapper(self):
        """En el codigo trazado, el unico `ld (nn),a` a 0x6000-0x7FFF es el de b0:45A6 (a 0x7000)."""
        vistos = []
        for m, t in self.ts.items():
            for a in t.starts:
                if t.byte(a) == 0x32 and 0x6000 <= t.word(a + 1) < 0x8000:
                    vistos.append((m, a, t.word(a + 1)))
        self.assertEqual(vistos, [("b0", 0x45A6, 0x7000)])

    def test_pon_banco_salta_a_45A6(self):
        self.assertEqual((b0(0x453C), 0x453E + b0(0x453D) - 0x100 * (b0(0x453D) > 127)), (0x18, 0x45A6))

    def test_pon_casa_es_el_banco_1(self):
        self.assertEqual(bytes(ROM[0x05D4:0x05DC]), bytes([0xF5, 0x3E, 0x01, 0xCD, 0x3C, 0x45, 0xF1, 0xC9]))

    def test_la_tabla_de_objetos(self):
        """111 palabras en b0:5E18, todas rutinas trazadas; acaba en la primera de ellas (5EF6)."""
        ws = [palabra0(0x5E18 + 2 * i) for i in range(111)]
        self.assertEqual(min(ws), 0x5E18 + 222)
        for w in ws:
            m = bancos.dueno(w, 1)
            self.assertIn(w, self.ts[m].starts, "%04X" % w)

    def test_la_tabla_de_tres_bytes(self):
        ws = [palabra0(0x765F + 3 * i + 1) for i in range(18)]
        self.assertEqual(0x765F + 18 * 3, 0x7695)
        for w in ws:
            self.assertIn(w, self.ts["b0"].starts, "%04X" % w)

    def test_toda_llamada_a_la_ventana_tiene_banco(self):
        t = self.ts["b0"]
        for pc, dst in t.externos:
            if 0x8000 <= dst < 0xC000:
                bb, como = bancos.banco_de("b0", t, pc)
                self.assertIsNotNone(bb, "b0:%04X %s" % (pc, como))

    def test_ningun_salto_ciego_sin_explicar(self):
        for m, t in self.ts.items():
            for a, k in t.blind:
                self.assertIn((m, a), C.CIEGOS_SIN_DESTINO, "%s:%04X %s" % (m, a, k))

    def test_los_bancos_2_a_7_son_datos(self):
        for b in range(2, 8):
            self.assertEqual(self.ts["b%d" % b].report()["code_bytes"], 0)

    def test_las_copias_en_ram_no_se_ejecutan(self):
        """b0:4472 copia b5:8780 a C000 y b7:9F00 a C880; el unico salto a 0xC000-0xCC7F es b0:4023."""
        saltos = [(m, pc, dst) for m, t in self.ts.items() for pc, dst in t.externos if 0xC000 <= dst < 0xCC80]
        self.assertEqual(saltos, [("b0", 0x4023, 0xC003)])

    def test_el_jp_c_que_nunca_se_toma(self):
        """b0:4215 `ld a,1 / or a / call z / jp c,4004`: OR deja CF a 0, asi que 4004-4025 no se ejecuta."""
        self.assertEqual(bytes(ROM[0x0215:0x021E]), bytes([0x3E, 0x01, 0xB7, 0xCC, 0xED, 0x79, 0xDA, 0x04, 0x40]))


class Ejecutado(unittest.TestCase):
    """El cartucho corriendo en tools/malaya_run.py: titulo, partida nueva y la intro."""

    @classmethod
    def setUpClass(cls):
        from malaya_run import Malaya
        g = Malaya()
        g.arranca()
        g.cuadros(300)
        g.botones = {0}
        g.cuadros(5)
        g.botones = set()
        g.cuadros(600)
        cls.g = g
        cls.d, cls.ts, _, _ = bancos.todo()

    def test_solo_corren_los_bancos_0_y_1(self):
        bs = {self.g.banco16(k)[0] for k in self.g.ejecutado if k[0] is not None}
        self.assertEqual(bs, {0, 1})

    def test_lo_ejecutado_esta_en_el_trazado(self):
        fuera = []
        for k in self.g.ejecutado:
            b, pc = self.g.banco16(k)
            if b is not None and pc not in self.ts["b%d" % b].starts:
                fuera.append("b%d:%04X" % (b, pc))
        self.assertEqual(sorted(fuera), [])

    def test_screen_5(self):
        v = self.g.vdp
        self.assertEqual(((v.r[0] >> 1) & 7, (v.r[1] >> 3) & 3), (3, 0))


if __name__ == "__main__":
    unittest.main()
