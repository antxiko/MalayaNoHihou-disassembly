"""Nuestro emulador contra openMSX (tests/datos/vuelca: volcados de tools/lanza_vuelca.ps1 en un Sony HB-F900): la
pagina que se ve en el titulo (cuadro 600) y la zona de juego de la primera pantalla tras START (cuadro 2600)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja_omsx  # noqa: E402


class OpenMSX(unittest.TestCase):
    def test_titulo_y_primera_pantalla(self):
        r = coteja_omsx.coteja(os.path.join(RAIZ, "tests", "datos", "vuelca"))
        self.assertEqual(r["partida"], 0)
        # el titulo: solo la flecha del menu (8 x 8 en (0x58, 0x50)), en otra fase de su parpadeo de 30 cuadros
        self.assertEqual(r["titulo"], 32)


if __name__ == "__main__":
    unittest.main()
