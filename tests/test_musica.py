"""El sonido: el motor ejecutado (tools/musica.py) contra lo que escribe el juego en openMSX (tests/datos/psg_NN.txt,
grabados con tools/lanza_psg.ps1 en un Sony HB-F900), y el recorrido de las pistas de tools/formatos.py."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja_psg  # noqa: E402
import formatos as F  # noqa: E402
import musica  # noqa: E402


class Sonido(unittest.TestCase):
    def test_once_canciones_y_25_efectos(self):
        self.assertEqual(F.b(5, 0x8780) | F.b(5, 0x8781) << 8, 0xC000 + 11 * 6)
        self.assertEqual(F.b(7, 0x9F00) | F.b(7, 0x9F01) << 8, 0xC880 + 25 * 2)

    def test_el_recorrido_no_se_sale(self):
        self.assertGreater(len(F.sonido(F.CANCIONES)), 2100)
        self.assertGreater(len(F.sonido(F.EFECTOS)), 800)

    def test_las_10_canciones_como_en_openmsx(self):
        maq = musica.maquina()
        for n in range(1, 11):
            num, cuadros, malos = coteja_psg.coteja(os.path.join(RAIZ, "tests", "datos", "psg_%02d.txt" % n), 600, maq)
            self.assertEqual((num, cuadros, malos), (n, 600, 0))


if __name__ == "__main__":
    unittest.main()
