"""La web, comprobada contra el listado: las cifras de la portada y de Por dentro, y el barrido de
nombres de otros juegos de la serie."""

import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

TAM = 262144         # el cartucho: 256 KB
DOCS = os.path.join(RAIZ, "docs")
ASM = {b: os.path.join(RAIZ, "src", "returnofishtar_b%02X.asm" % b) for b in range(16)}
FILA = re.compile(r"^\s+def(b|w)\s+([^;]+?)\s*;\s*([0-9a-f]{4})")

OTROS_JUEGOS = (
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "F-1 Spirit", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra", "Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Hole in One",
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Soccer", "Football", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Penguin", "Bomber", "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth", "Metal Gear",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Pachinko", "Car Fighter", "Ice World", "Shindobaddo", "Sindbad", "Simbad",
    "Eagle Fighter", "Exoide", "Iga Ninpouchou", "Ninpouchou", "Mangetsu", "Koneko", "Moai", "Kenja", "Stone of Wisdom", "Seal of Hades", "Hadesu",
    "Alcazar", "Activision", "Lupin", "Cagliostro", "Babylon", "Malaya", "Higemaru", "Golvellius", "Snatcher",
    "Elevator", "Uranai", "Pony Canyon",
    "Bosconian", "Barunba", "Pac-Man", "Pacman", "Zukkoke", "Yajikita", "Ninja Kun", "Ashura", "Koronis", "Rambo",
    "Psycho World", "Kid Wiz", "Gorby", "Puyo", "Eggerland", "Vaxol", "Choro Q", "Trueno", "Crusader",
    "Tetris", "Mutan Zone", "Nuclear Bowls", "Nyancle", "Quinpl", "Uranai",
    "Dragon Buster", "Gilgamesh", "Warp & Warp", "Mini Golf", "Mappy", "Rally-X", "Tank Battalion", "Goro", "Dig Dug", "DigDug", "Pooka", "Fygar", "Galaga", "Galaxian", "King & Balloon", "King &amp; Balloon", "Balloon",
)


def lee_texto(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()


def bytes_de_datos(v):
    """Cuantos bytes salen en filas defb/defw del listado: los DATOS."""
    n = 0
    for ln in lee_texto(ASM[v]).splitlines():
        m = FILA.match(ln)
        if m:
            toks = [t for t in m.group(2).split(",") if t.strip()]
            n += len(toks) * (1 if m.group(1) == "b" else 2)
    return n


def densidad(v):
    return subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), ASM[v]],
                          capture_output=True, text=True, check=True).stdout


class LasCifras(unittest.TestCase):
    def setUp(self):
        import contenido_web
        self.w = contenido_web

    def test_la_suma_de_bytes_da_el_chip(self):
        self.assertEqual(self.w.CODIGO + self.w.DATOS, TAM)

    def test_los_datos_de_la_portada_son_los_de_los_listados(self):
        self.assertEqual(self.w.DATOS, sum(bytes_de_datos(v) for v in ASM))

    def test_la_densidad_de_la_portada_es_la_de_los_listados(self):
        n = [0, 0, 0]
        for v in (0, 1, 2, 3, 6, 7):                # los demas bancos no llevan codigo
            s = densidad(v)
            m = re.search(r"(\d+) instrucciones, (\d+) comentarios", s)
            n[0] += int(m.group(1))
            n[1] += int(m.group(2))
            n[2] += int(re.search(r"por debajo del 10 %, de (\d+)", s).group(1))
        self.assertEqual([self.w.INSTRUCCIONES, self.w.COMENTARIOS, self.w.RUTINAS], n)

    def test_por_dentro_dice_las_cifras(self):
        es = lee_texto(os.path.join(DOCS, "es", "POR-DENTRO.md"))
        en = lee_texto(os.path.join(DOCS, "UNDER-THE-HOOD.md"))
        for n in (self.w.CODIGO, self.w.DATOS, self.w.INSTRUCCIONES, self.w.COMENTARIOS, self.w.RUTINAS):
            self.assertIn(f"{n:,}".replace(",", "."), es)
            self.assertIn(f"{n:,}", en)
        self.assertIn(self.w.densidad("es") + " %", es)
        self.assertIn(self.w.densidad("en") + "%", en)

    def test_la_ficha_dice_el_volcado(self):
        for idioma in ("es", "en"):
            ficha = " ".join(self.w.PORTADA[idioma]["ficha"])
            self.assertIn(self.w.SHA1[:8], ficha)


class SinNombresDeOtroJuego(unittest.TestCase):
    def _revisa(self, ruta):
        texto = lee_texto(ruta)
        for juego in OTROS_JUEGOS:
            self.assertNotIn(juego, texto, "%s nombra a %s" % (ruta, juego))

    def test_el_encabezado_de_los_listados(self):
        for v in ASM:
            cabeza = "\n".join(lee_texto(ASM[v]).splitlines()[:30])
            self.assertIn("The Return of Ishtar", cabeza)
            for juego in OTROS_JUEGOS:
                self.assertNotIn(juego, cabeza)

    def test_la_licencia_los_avisos_y_los_readme(self):
        for fn in ("LICENSE", "README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md", ".recomp.json"):
            self._revisa(os.path.join(RAIZ, fn))
            self.assertIn("The Return of Ishtar", lee_texto(os.path.join(RAIZ, fn)), fn)

    def test_las_herramientas_no_apuntan_a_otra_rom(self):
        for fn in os.listdir(os.path.join(RAIZ, "tools")):
            if fn.endswith((".py", ".sh", ".tcl")):
                texto = lee_texto(os.path.join(RAIZ, "tools", fn)).lower()
                for rom in re.findall(r"['\"/ ](?!self\.)(\w+)\.rom\b(?!\()", texto):     # F.Rom(v) es la clase de formatos.py
                    self.assertIn(rom, ("returnofishtar", "x", "g", "reensamblada"), "%s: %s.rom" % (fn, rom))

    def test_la_web_no_nombra_otro_juego(self):
        for raiz, _, ficheros in os.walk(DOCS):
            if "_site" in raiz:
                continue
            for fn in ficheros:
                if fn.endswith((".md", ".html")):
                    self._revisa(os.path.join(raiz, fn))


IMG = re.compile(r"!\[[^\]]*\]\(([^)]+)\)|src=\"([^\"]+)\"")


def recursos(ruta):
    return {re.sub(r"^(\.\./)?imagenes/", "", a or b) for a, b in IMG.findall(lee_texto(ruta))
            if (a or b).endswith((".png", ".gif"))}


PARES = [("THE-GAME.md", "LA-PARTIDA.md"), ("THE-TOWER.md", "LA-TORRE.md"), ("THE-SPELLS.md", "LOS-HECHIZOS.md"),
         ("THE-ENEMIES.md", "LOS-ENEMIGOS.md"), ("THE-TEXTS.md", "LOS-TEXTOS.md"),
         ("THE-SOUND.md", "EL-SONIDO.md"),
         ("SECRETS.md", "SECRETOS.md"), ("UNDER-THE-HOOD.md", "POR-DENTRO.md")]


def enlazadas(ruta):
    """Las imagenes enlazadas (las de pinchar para verlas a tamano real)."""
    return {b for _, b in re.findall(r"\]\((\.\./)?imagenes/([^)]+)\)", lee_texto(ruta))}


class LasImagenesYElSonido(unittest.TestCase):
    def test_estan_todas_las_imagenes_que_se_nombran(self):
        for en, es in PARES:
            for ruta in (os.path.join(DOCS, en), os.path.join(DOCS, "es", es)):
                for img in recursos(ruta) | enlazadas(ruta):
                    self.assertTrue(os.path.exists(os.path.join(DOCS, "imagenes", img)), "%s: %s" % (ruta, img))

    def test_los_dos_idiomas_tienen_las_mismas_imagenes(self):
        for en, es in PARES:
            self.assertEqual(recursos(os.path.join(DOCS, en)), recursos(os.path.join(DOCS, "es", es)), en)

    def test_los_mp3_estan_y_se_nombran_en_los_dos_idiomas(self):
        mp3 = sorted(f for f in os.listdir(os.path.join(DOCS, "audio")) if f.endswith(".mp3"))
        self.assertEqual(len(mp3), 36)
        for f in mp3:
            self.assertGreater(os.path.getsize(os.path.join(DOCS, "audio", f)), 1000, f)
            for p in (os.path.join(DOCS, "THE-SOUND.md"), os.path.join(DOCS, "es", "EL-SONIDO.md")):
                self.assertIn(f, lee_texto(p), (p, f))


class LosTextos(unittest.TestCase):
    def test_cada_mensaje_de_la_rom_esta_traducido(self):
        import formatos as F
        from contenido_paginas import MENSAJES
        hay = {(b, a) for b, a, _ in MENSAJES}
        for b in (2, 3):
            for a, _c, _f, _i, _g, t in F.textos(b):
                if b == 3 and 0x9E00 < a < 0xAE50:              # la historia, el reparto, el equipo y los derechos: en imagen
                    continue
                txt = "".join(chr(c) if 32 <= c < 127 else "~" for c in t)
                if not re.search("[a-zA-Z]", txt) or re.match("^(. )+.$", txt):    # huecos, el logotipo y los teclados
                    continue
                if (b, a) == (2, 0xBA13):                       # repetido de b03:B72E
                    continue
                self.assertIn((b, a), hay, txt)

    def test_cada_mensaje_lleva_su_original(self):
        import formatos as F
        ts = {(b, t[0]): "".join(chr(c) for c in t[5]).strip() for b in (2, 3) for t in F.textos(b)}
        for p in (os.path.join(DOCS, "THE-TEXTS.md"), os.path.join(DOCS, "es", "LOS-TEXTOS.md")):
            filas = re.findall(r"^\| b(0[23]):([0-9A-F]{4}) \| (.*?) \| (.+?) \|$", lee_texto(p), re.M)
            self.assertEqual(len(filas), 36)
            for b, a, o, tr in filas:
                self.assertEqual(o, ts[(int(b), int(a, 16))])

    def test_las_traducciones_estan_enteras(self):
        import nombres as N
        self.assertTrue(all(len(h) == 3 and all(h) for h in N.HECHIZOS))
        self.assertTrue(all(N.PISOS_ES) and all(N.ENEMIGOS_ES))


ETIQUETA = re.compile(r"`([a-z][a-z0-9_]*)`,?\s\(?b([0-9A-F]{2}):([0-9A-F]{4})")


def etiquetas():
    """(banco, nombre) -> direccion de cada etiqueta de los listados (la de la primera instruccion de debajo)."""
    out = {}
    for b, ruta in ASM.items():
        filas = lee_texto(ruta).splitlines()
        for i, fila in enumerate(filas):
            m = re.match(r"^([a-z][a-z0-9_]*):", fila)
            if m:
                for sig in filas[i + 1:i + 6]:
                    d = re.search(r";([0-9a-f]{4})\b", sig)
                    if d and not sig.startswith(";"):
                        out[(b, m.group(1))] = int(d.group(1), 16)
                        break
    return out


class LasDirecciones(unittest.TestCase):
    def test_cada_rutina_nombrada_esta_donde_dice_la_web(self):
        et = etiquetas()
        vistas = 0
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith(".md"):
                    for nombre, banco, dire in ETIQUETA.findall(lee_texto(os.path.join(raiz, fn))):
                        self.assertEqual(et.get((int(banco, 16), nombre)), int(dire, 16), "%s: %s b%s:%s" % (fn, nombre, banco, dire))
                        vistas += 1
        self.assertGreater(vistas, 40)


if __name__ == "__main__":
    unittest.main()
