"""Los formatos de tools/formatos.py contra el propio juego ejecutado (tools/malaya_run.py)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402


class Mundo(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.m = [e for e in F.mundo() if not e.get("fin")]

    def test_firma(self):
        self.assertEqual(F.tramo(1, 0xAC2C, 19), b"*\xd6\xbc\xc0\xde \xcf\xd8\xba*No.43363*")

    def test_508_entradas_hasta_el_separador_final(self):
        self.assertEqual(len(self.m), 508)
        self.assertEqual(F.b(1, 0xBEE2), 0xF0)

    def test_cabeceras_de_las_pantallas(self):
        """b6:8000 = 370 pantallas y fin en 0xBFF8; b7:B600 = 48 y fin en 0x89A1 (contando desde 0x8004)."""
        self.assertEqual(F.tramo(6, 0x8000, 4), bytes([0x72, 0x01, 0xF8, 0xBF]))
        self.assertEqual(F.tramo(7, 0xB600, 4), bytes([0x30, 0x00, 0xA1, 0x89]))
        for bq, a, fin, n in ((6, 0x8004, 0xBFF8, 370), (7, 0xB604, 0xBFA1, 48)):
            k = 0
            while a < fin:
                while F.b(bq, a) != 0xFF:
                    a += 1
                a += 1
                k += 1
            self.assertEqual((a, k), (fin, n))

    def test_pantallas_y_objetos_como_el_juego(self):
        """Cada entrada: b0:5730 descomprime igual que formatos.descomprime y b0:5AF3 crea los objetos que dice
        formatos.lee_objeto (los que son ficha)."""
        from malaya_run import Malaya
        g = Malaya()
        g.arranca()
        g.cuadros(60)
        malas = []
        for e in self.m:
            g.mem[0xCC8E] = e["dir"] & 255
            g.mem[0xCC8F] = e["dir"] >> 8
            g.llama(0x5730)
            j, z, cas, n = F.descomprime(*F.dir_pantalla(e["mapa"], e["pantalla"]))
            if list(g.mem[0xCE00:0xCE90]) != cas or (g.mem[0xCD05], g.mem[0xCD06]) != (j, z):
                malas.append(("casillas", e["dir"]))
            g.llama(0x5AF3)
            tipos = [g.mem[0xD25B + 0x34 * i + 1] for i in range(12) if g.mem[0xD25B + 0x34 * i] & 0x80]
            esp = [o["tipo"] for o in e["objetos"] if o["tipo"] not in (0, 1, 6, 7, 9, 0x0B, 0x0C, 0x0D, 0x0E)]
            if tipos != esp[:12]:
                malas.append(("objetos", e["dir"]))
        self.assertEqual(malas, [])


if __name__ == "__main__":
    unittest.main()
