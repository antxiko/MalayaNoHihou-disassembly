"""La web (docs/): las cifras de la portada son las medidas, cada pagina tiene su pareja, lo enlazado existe, no hay
nombres de otros juegos de la serie, y lo que cuentan Secretos y Curiosidades lo dice la ROM."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def paginas():
    out = []
    for base in (DOCS, os.path.join(DOCS, "es")):
        for f in sorted(os.listdir(base)):
            if f.endswith(".md"):
                out.append(os.path.join(base, f))
    return out


class LaWeb(unittest.TestCase):
    def test_las_cifras_son_las_medidas(self):
        import contenido_web as W
        code = data = 0
        for b in range(8):
            with open(os.path.join(RAIZ, "work", "b%d.trace.json" % b)) as f:
                t = json.load(f)
            for k, a, z in t["blocks"]:
                if k == "c":
                    code += z - a
                else:
                    data += z - a
        self.assertEqual((W.CODIGO, W.DATOS), (code, data))
        self.assertEqual(code + data, 131072)
        ins = com = rut = 0
        for b in range(8):
            for ln in open(os.path.join(RAIZ, "src", "malaya_b%d.asm" % b), encoding="utf-8"):
                if re.match(r"^[A-Za-z_]\w*:", ln) and not ln.startswith("DATA_"):
                    rut += 1
                m = re.match(r"^\t.*;([0-9a-f]{4})(.*)$", ln)
                if m and not ln.startswith(("\tdefb", "\tdefw")):
                    ins += 1
                    com += ";" in m.group(2)
        self.assertEqual((W.RUTINAS, W.INSTRUCCIONES, W.COMENTARIOS), (rut, ins, com))
        self.assertGreaterEqual(100.0 * com / ins, 40.0)

    def test_cada_pagina_tiene_pareja(self):
        import contenido_web as W
        for bloque in W.PAGINAS:
            for en, es, *_ in bloque:
                self.assertTrue(os.path.exists(os.path.join(DOCS, en.replace(".html", ".md"))), en)
                self.assertTrue(os.path.exists(os.path.join(DOCS, "es", es.replace(".html", ".md"))), es)

    def test_lo_enlazado_existe(self):
        for ruta in paginas():
            texto = open(ruta, encoding="utf-8").read()
            for m in re.finditer(r"\]\(([^)#]+\.(?:png|gif|mp3))\)", texto):
                destino = os.path.normpath(os.path.join(os.path.dirname(ruta), m.group(1)))
                self.assertTrue(os.path.exists(destino), "%s -> %s" % (ruta, m.group(1)))

    def test_sin_nombres_de_otros_juegos(self):
        prohibidos = ("Konami", "Higemaru", "Capcom", "Golvellius", "Alcazar", "Snatcher", "consola", "console")
        extra = [os.path.join(RAIZ, f) for f in ("README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md")]
        for ruta in paginas() + [x for x in extra if os.path.exists(x)]:
            texto = open(ruta, encoding="utf-8").read()
            for p in prohibidos:
                self.assertNotIn(p, texto, "%s: %s" % (ruta, p))

    def test_lo_que_dicen_secretos_y_curiosidades(self):
        import formatos as F
        import textos as T
        alfabeto = T.texto(T.mensajes()[0x49][1]).replace("[ruido+espera]", "")
        self.assertEqual("".join(alfabeto[v] for v in F.tramo(0, 0x7E95, 6)), "DEBUG ")
        # el selector: b0:421E llama a b1:BEE3, que mira 0xCD46 y SELECT (b0:7A05)
        self.assertEqual(F.tramo(0, 0x421E, 3), bytes([0xCD, 0xE3, 0xBE]))
        self.assertEqual(F.tramo(1, 0xBEE3, 3), bytes([0x3A, 0x46, 0xCD]))
        self.assertEqual(F.tramo(1, 0xAC2C, 19), b"*\xd6\xbc\xc0\xde \xcf\xd8\xba*No.43363*")
        self.assertIn("(C) 1988 PONY CANYON INC.", T.texto(T.mensajes()[0x45][1]))


if __name__ == "__main__":
    unittest.main()
