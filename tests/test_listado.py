"""Lo que se afirma del cartucho, comprobado contra sus bytes y su listado."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402

SHA = "c5f9fb0e38f15478850e0ccfecfe68e4bc5ab3a67565c4a7d483ef1d80a8d71f"
_D = {}


def ins(b):
    """{direccion: instruccion} del listado del banco b."""
    if b not in _D:
        out = {}
        with open(os.path.join(RAIZ, "src", "returnofishtar_b%02X.asm" % b), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
                if g and not g.group(1).startswith("def"):
                    out[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
        _D[b] = out
    return _D[b]


class Cartucho(unittest.TestCase):
    def test_la_rom_y_la_reensamblada(self):
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), SHA)
        with open(os.path.join(RAIZ, "work", "reensamblada.rom"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA)

    def test_cabecera(self):
        self.assertEqual(F.trozo(0, 0x4000, 16), bytes([0x41, 0x42, 0xA1, 0x41] + [0] * 12))

    def test_ni_un_byte_sin_explicar(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py")], capture_output=True, text=True)
        self.assertIn("TOTAL sin explicar: 0 bytes", r.stdout)

    def test_ninguna_rutina_floja_y_cada_banco_al_45(self):
        for b in (0, 1, 2, 3, 6, 7):
            r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                                os.path.join(RAIZ, "src", "returnofishtar_b%02X.asm" % b)], capture_output=True, text=True)
            self.assertIn("---- 0 rutinas por debajo del 10 %", r.stdout, b)
            self.assertGreaterEqual(float(re.search(r"([\d.]+) %\s*$", r.stdout.strip()).group(1)), 45.0, b)


class LasReglas(unittest.TestCase):
    def test_los_golpes_a_gil(self):
        i = ins(1)
        self.assertEqual([i[a] for a in (0x9505, 0x957A, 0x9583, 0x958C, 0x9591)],
                         ["ld hl,00012h", "ld de,00300h", "ld de,00400h", "ld de,00600h", "ld de,01200h"])

    def test_el_tiempo(self):
        i = ins(0)
        self.assertEqual((i[0x4750], i[0x4866], i[0x79DE]), ("cp 050h", "cp 029h", "ld hl,00120h"))

    def test_la_suma_que_no_se_guarda(self):
        """b02:B6F2: `and 0Fh / or h / ld (C004),hl`: el resultado se queda en A."""
        i = ins(2)
        self.assertEqual([i[a] for a in (0xB6F2, 0xB6F4, 0xB6F5, 0xB6F8)], ["and 00fh", "or h", "ld (0c004h),hl", "ld a,b"])

    def test_el_volumen_que_no_se_guarda(self):
        i = ins(6)
        self.assertEqual([i[a] for a in (0x85AB, 0x85AC, 0x85AD, 0x85AE)], ["adc a,b", "sub c", "ld b,a", "ld (bc),a"])

    def test_el_libro_en_vez_del_hechizo(self):
        i = ins(7)
        self.assertEqual((i[0xAF71], i[0xAF74]), ("ld a,(0e41dh)", "cp 01bh"))

    def test_efectos_que_nadie_pide(self):
        """Los numeros que se escriben en 0xED02 o se pasan a pide_efecto y gana_experiencia."""
        pedidos = set()
        for b in (0, 1, 2, 3, 7):
            ant = []
            for _a, t in sorted(ins(b).items()):
                if t == "ld (0ed02h),a" or re.match(r"(call|jp) (pide_efecto|gana_experiencia)$", t):
                    v = [int(m[1], 16) for m in (re.match(r"ld a,0?([0-9a-f]+)h$", x) for x in ant[-1:]) if m]
                    pedidos.update(v)
                ant.append(t)
        self.assertEqual(sorted(set(range(1, 24)) - pedidos), [1, 2, 12, 14, 17, 18, 20, 21, 22, 23])


if __name__ == "__main__":
    unittest.main()
