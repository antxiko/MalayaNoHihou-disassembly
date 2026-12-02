"""El mapa (tools/mapa.py): posiciones como las cuenta el juego, pasos de borde, puertas, zonas y fases."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import mapa as M  # noqa: E402


class Mapa(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pos, todos, cls.puertas = M.grafo()
        cls.nada = M.a_la_nada(cls.pos, todos)
        cls.pasos = M.pasos_buenos(cls.pos, todos)
        cls.ini = M.salida(cls.pos)
        cls.alc = M.alcanzables(cls.pos, cls.pasos, cls.puertas, cls.ini)

    def test_posiciones_como_b0_5670(self):
        """Cada byte 0xF0-0xFE de b1:AC3F-BEE2 es una posicion: 605 (la de b1:BEE2 no tiene pantalla)."""
        self.assertEqual(len(self.pos), 605)
        self.assertEqual(sum(not p["vacia"] for p in self.pos), 484)
        for p in self.pos:
            self.assertTrue(0xF0 <= M.DAT[p["dir"] - 0xAC3F] < 0xFF)

    def test_rellenos_son_etiquetas(self):
        """Las `F0 00 nn` son pantalla vacia y a la vez la etiqueta nn: la de las puertas grandes 50/100/150/200."""
        for n in (50, 100, 150, 200):
            d = M.busca_destino(n)
            self.assertEqual(M.DAT[d - 0xAC3F - 3:d - 0xAC3F], bytes([0xF0, 0x00, n]))

    def test_cada_puerta_tiene_destino(self):
        for pu in self.puertas:
            if pu["clase"] != "vuelta":
                self.assertIsNotNone(pu["hacia"], "b1:%04X" % pu["dir"])
                self.assertFalse(self.pos[pu["hacia"]]["vacia"])

    def test_vueltas_son_destinos_de_las_puertas_grandes(self):
        """b0:63C9: cruzar la puerta grande es acabar la fase (fin_de_vida); la vuelta siguiente es su destino."""
        por_dir = {p["dir"]: p["k"] for p in self.pos}
        v = [por_dir[d] for d in M.vueltas()]
        grandes = [pu["hacia"] for pu in self.puertas if pu["tipo"] == 5]
        self.assertEqual(v[2:], grandes)
        self.assertEqual(v[1], self.ini)

    def test_ningun_paso_a_la_nada_alcanzable(self):
        """Los bordes abiertos hacia una pantalla vacia o de relleno estan en pantallas a las que no se llega, o
        encima de una pared a la que no se sube (424: la columna 0 solo en las filas 0-1, sobre la pared)."""
        for a, b, s in self.nada:
            self.assertTrue(a not in self.alc or a == 424, (a, b, s))

    def test_todo_alcanzable_menos_lo_sellado(self):
        """Desde la salida se llega a todo salvo la intro (0, b1:81E4) y 6 pantallas sin borde ni puerta de
        entrada: 115 (una bolsa de cueva), 243, 413 y 261/262/272 (choque todo a 0, cielo sobre salas cerradas)."""
        llenas = {p["k"] for p in self.pos if not p["vacia"]}
        self.assertEqual(sorted(llenas - self.alc), [0, 115, 243, 261, 262, 272, 413])

    def test_fases(self):
        f = M.fases(self.pos, self.pasos, self.puertas)
        self.assertEqual(sorted(set(f.values())), [1, 2, 3, 4, 5])
        self.assertEqual(f[self.ini], 1)
        self.assertEqual(f[603], 5)                    # la sala del final (tipos 0x66/0x67)


if __name__ == "__main__":
    unittest.main()
