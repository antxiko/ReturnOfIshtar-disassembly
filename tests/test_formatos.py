"""Lo leido de la ROM (tools/formatos.py) y lo que afirma la web, contra las rutinas del cartucho ejecutadas en
tools/ishtar_run.py. Tarda menos de un minuto."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
from ishtar_run import Ishtar  # noqa: E402


def maquina():
    g = Ishtar()
    g.arranca()
    g.cuadros(2)
    g.vdp.tiempos = False
    return g


def llama(g, banco, dst, **r):
    g.pon_banco(0x4000, 0)
    g.pon_banco(0x8000, banco)
    for k, v in r.items():
        setattr(g, k, v)
    g.sp, g.iff = 0xF300, False
    g._push(0xFFFE)
    g.pc = dst
    for _ in range(6000000):
        g.iff = False
        g.paso()
        if g.pc == 0xFFFE:
            return g
    raise AssertionError("no vuelve")


def pon16(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


class Cotejo(unittest.TestCase):
    def test_los_128_mapas(self):
        g = maquina()
        for p in range(128):
            g.mem[0xE300], g.mem[0xE716] = p, 0
            llama(g, 4, 0x4D10)
            self.assertEqual([list(g.mem[0xC000 + 128 * y:0xC080 + 128 * y]) for y in range(64)], F.mapa(p), "%02X" % p)

    def test_las_casillas_de_los_pisos_con_adorno(self):
        g = maquina()
        g.mem[0xE708] = 0
        for p in (0x01, 0x28, 0x4C, 0x50, 0x58, 0x76):
            g.mem[0xE300] = p
            llama(g, 4, 0x4B15)
            for n, c in enumerate(F.casillas(p, False)[:0xA0]):
                x0, y0 = 8 * (n % 32), 192 + 8 * (n // 32)
                self.assertEqual([[g.vdp.punto(x0 + x, y0 + y) for x in range(8)] for y in range(8)], F.puntos(c, 8), (p, n))

    def test_las_casillas_con_todo_a_la_vista(self):
        g = maquina()
        g.mem[0xE708], g.mem[0xE300], g.mem[0xEA0C] = 0, 0x2D, 1
        llama(g, 4, 0x4B15)
        for a in (0x929A, 0x92BF):
            llama(g, 1, a)
        for n, c in enumerate(F.casillas(0x2D)[:0x5F]):
            x0, y0 = 8 * (n % 32), 192 + 8 * (n // 32)
            self.assertEqual([[g.vdp.punto(x0 + x, y0 + y) for x in range(8)] for y in range(8)], F.puntos(c, 8), n)

    def test_los_dibujos_de_los_enemigos(self):
        g = maquina()
        for p in (0x31, 0x4C, 0x7E):
            g.mem[0xE300] = p
            llama(g, 1, 0x8079)
            for linea, k, _ in F.enemigos(p)[0]:
                for n in range(len(F.lista_dibujos(k))):
                    x0, y0 = 16 * (n % 16), linea + 16 * (n // 16)
                    self.assertEqual([[g.vdp.punto(x0 + x, y0 + y) for x in range(16)] for y in range(16)],
                                     F.dibujo_clase(k, n), (p, k, n))
            for i, (x, y, k) in enumerate(F.enemigos(p)[1]):
                a, c = 0xE466 + 32 * i, F.clase(k)
                self.assertEqual((g.mem[a + 1], g.mem[a + 2], g.mem[a + 11]), (x, y, k))
                self.assertEqual(F.bcd(g.mem[a + 8]) * 100 + F.bcd(g.mem[a + 9]), c["vida"])

    def test_la_clave_y_la_palabra_de_paso(self):
        g = maquina()
        for piso, nom, mp, ex, vida in ((0, b"AAAAAA\0\0", 7, 0, 0x0015), (0x31, b"NMCDMP\1\0", 5000, 1234, 0x0573),
                                        (0x7E, b"KI.GIL\0\1", 65535, 60000, 0x0999)):
            g.mem[0xE405:0xE40D] = nom
            g.mem[0xE300] = piso
            llama(g, 2, 0xB558)
            self.assertEqual(bytes(g.mem[0xEB51:0xEB54]).decode(), F.clave(piso, nom))
            pon16(g, 0xE42E, mp)
            pon16(g, 0xE43B, ex)
            g.mem[0xE44E], g.mem[0xE44F] = vida >> 8, vida & 255
            llama(g, 2, 0xB6BF)
            pal = bytes(g.mem[0xEB47:0xEB51])
            self.assertEqual(pal.decode(), F.palabra_de_paso(mp, ex, vida, nom))
            # y se descifra
            for a in (0xE42E, 0xE43B, 0xE44E):
                pon16(g, a, 0)
            g.mem[0xEB54:0xEB5E] = pal
            llama(g, 2, 0xB72B)
            self.assertEqual(g.f & 1, 0)
            self.assertEqual((g.pc16(0xE42E), g.pc16(0xE43B), g.mem[0xE44E] << 8 | g.mem[0xE44F]), (mp, ex, vida))


class LoQueDiceLaWeb(unittest.TestCase):
    def test_la_llave_falsa(self):
        """La casilla 0x4A se coge (0x6A21 la borra y la apunta) y al restar 0x4B no es ninguna llave."""
        g = maquina()
        for cel, idx in ((0x4A, None), (0x4B, 0), (0x52, 7)):
            g.mem[0xE300] = 1
            g.mem[0xE426:0xE446] = bytes(32)
            g.mem[0xE426], g.mem[0xE431], g.mem[0xE427], g.mem[0xE428] = 1, 0x41, 60, 20
            g.mem[0xE303], g.mem[0xE706], g.mem[0xE707] = 1, 45, 10
            g.mem[0xE717], g.mem[0xEB6F:0xEB80] = 0xFF, bytes(17)
            for k in range(0xC000, 0xE000):
                g.mem[k] = 0x0B
            g.mem[0xC000 + 22 * 128 + 60] = cel
            llama(g, 0, 0x6983, ix=0xE426)
            self.assertEqual(g.mem[0xC000 + 22 * 128 + 60], 0x0B)
            self.assertEqual([k for k in range(17) if g.mem[0xEB6F + k]], [] if idx is None else [idx])

    def test_una_palabra_de_paso_vale_para_otros_nombres(self):
        """Solo cuenta la suma del nombre modulo 4."""
        g = maquina()
        pal = F.palabra_de_paso(65535, 0, 0x0999, b"AAAAAA\0\0")
        for nom, vale in ((b"AAAAAA\0\0", 0), (b"ABAABB\1\0", 0), (b"AAAAAB\0\0", 1)):
            g.mem[0xE405:0xE40D] = nom
            g.mem[0xEB54:0xEB5E] = pal.encode()
            llama(g, 2, 0xB72B)
            self.assertEqual(g.f & 1, vale, nom)

    def test_tres_hechizos_no_hacen_nada(self):
        self.assertEqual([k for k in range(64) if F.palabra(1, 0xB4C2 + 2 * k) == 0xB474], [0x0F, 0x13, 0x2E])
        self.assertEqual(F.trozo(1, 0xB474, 5), b"\xAF\x32\xFF\x67\xC9")

    def test_el_humo_no_tuerce_a_nadie(self):
        """Un caballero en el humo: b07:AF18 le deja el rumbo que le han dado y le quita la marca."""
        g = maquina()
        g.mem[0xE466:0xE486] = bytes(32)
        g.mem[0xE471], g.mem[0xE47B] = 0x2C, 1          # clase Blue Knight, en el humo
        g.mem[0xEA08] = g.mem[0xEA10] = 0
        g.mem[0xE40E], g.mem[0xE41D] = 0x1B, 2          # Smoke Screen elegido: libro 2
        llama(g, 7, 0xAF18, a=3, ix=0xE466)
        self.assertEqual((g.mem[0xE46B], g.mem[0xE47B]), (3, 0))

    def test_el_enemigo_facil_no_da_experiencia(self):
        g = maquina()
        for mp, gana in ((7, 5), (0x4FF, 5), (0x500, 0)):
            pon16(g, 0xE42E, mp)
            pon16(g, 0xE43B, 0)
            llama(g, 1, 0x8057, a=3, d=0, e=5)
            self.assertEqual(g.pc16(0xE43B), gana, mp)

    def test_subir_al_morir(self):
        """Con experiencia de 4 veces la MP, la MP gana la mitad y Gil lo mismo de vida, hasta 99."""
        g = maquina()
        for mp, ex, sube in ((100, 399, 100), (100, 400, 150), (8000, 40000, 11000)):
            pon16(g, 0xE42E, mp)
            pon16(g, 0xE43B, ex)
            g.mem[0xE44E], g.mem[0xE44F], g.mem[0xF015], g.mem[0xF014] = 0, 0x15, 0xFF, 0
            g.pon_banco(0x8000, 2)
            llego = []
            g.trampas[(2, 0xB653)] = lambda g: llego.append(1)
            g.sp, g.pc = 0xF300, 0xB5CF
            while not llego:
                g.iff = False
                g.paso()
            self.assertEqual(g.pc16(0xE42E), sube)
            if sube > mp:
                self.assertEqual((g.mem[0xE44E], g.mem[0xE44F]), ((0, 0x65) if mp == 100 else (1, 0x14)))

    def test_la_puerta_sin_cerradura_gasta_la_llave_de_gil(self):
        """Clase 0x20: el indice 8 desde las llaves de Ki (0xEB6F) es la primera de Gil (0xEB77)."""
        g = maquina()
        p, (x, y, k, *_r) = next((p, d) for p in range(128) for d in F.puertas(p) if d[2] == 0x20)
        g.mem[0xE300] = p
        g.mem[0xEB6F:0xEB80] = bytes(17)
        g.mem[0xEB77] = 1
        g.mem[0xE427], g.mem[0xE428] = x + 1, y + 1
        g.mem[0xE447], g.mem[0xE448] = 0, 0
        g.mem[0xE706], g.mem[0xE707] = 0, 0
        llama(g, 0, 0x780B)
        self.assertEqual(g.mem[0xEB77], 0)

    def test_puertas(self):
        lleva = {q for p in range(128) for *_x, q in F.puertas(p)}
        self.assertLessEqual(set(range(128)), lleva)
        falsas = [(p, x, y) for p in range(128) for x, y, k in F.objetos(p) if 0x97 <= k <= 0x9F]
        reales = {(p, d[0], d[1]) for p in range(128) for d in F.puertas(p) if d[5] >= 0}
        self.assertEqual(len(falsas), 88)
        self.assertEqual(sum(f in reales for f in falsas), 1)

    def test_enemigos(self):
        self.assertEqual(sum(len(F.enemigos(p)[1]) for p in range(128)), 1638)
        self.assertEqual({k for p in range(128) for *_x, k in F.enemigos(p)[1]}, set(range(65)))

    def test_los_cofres_y_su_dibujo(self):
        con = [p for p in range(128) if any(k == 0x47 for *_x, k in F.objetos(p))]
        self.assertEqual([F.trozo(1, 0x8F49 + 5 * i, 1)[0] for i in range(10)], con)

    def test_marcas_que_nadie_lee(self):
        import re
        for dir_ in ("ea07", "ea25"):
            usos = []
            for b in (0, 1, 2, 3, 7):
                with open(os.path.join(RAIZ, "src", "returnofishtar_b%02X.asm" % b), encoding="utf-8") as f:
                    usos += re.findall(r"^\t([^;]*0%sh[^;]*?)\s*;" % dir_, f.read(), re.M)
            self.assertEqual(usos, ["ld (0%sh),a" % dir_])


if __name__ == "__main__":
    unittest.main()
