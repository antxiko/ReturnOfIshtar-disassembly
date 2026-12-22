"""Partidas del cartucho en marcha (tools/ishtar_run.py) para los GIF y los tests."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from ishtar_run import Ishtar  # noqa: E402

VISTO = 0x4171, 0x416D


class Rodaje(Ishtar):
    """Guarda una foto cada vez que la pantalla cambia, con los cuadros de 60 Hz que dura."""
    def __init__(self, **kw):
        super().__init__(**kw)
        self.tomas = None

    def foto(self, sprites=True):
        im = super().foto(sprites)
        return im if self.vdp.r[9] & 0x80 else im.crop((0, 0, 256, 192))

    def rueda(self, n, cada=1):
        """n cuadros, con foto cada `cada`: [(imagen, cuadros)], juntando las iguales."""
        out, ant = [], None
        for _ in range(0, n, cada):
            self.cuadros(cada)
            im = self.foto()
            b = im.tobytes()
            if b == ant:
                out[-1][1] += cada
            else:
                out.append([im, cada])
                ant = b
        return out


def al_menu(pac=False):
    """Hasta el menu del principio: se pulsa en la presentacion (b03:AD80)."""
    g = Rodaje(pac=pac)
    g.arranca()
    g.cuadros(60)
    g.mando(0, "A")
    g.hasta((3, 0xB1C8))
    g.mando(0)
    g.cuadros(20)
    return g


def nueva(g):
    """NEW GAME, tres letras A para cada uno y los dos MALE."""
    g.mando(0, "arriba")                          # de LAST GAME a NEW GAME, un paso cada 16 cuadros (b03:B1ED)
    g.hasta(lambda g: g.mem[0xEB61] == 0, 60)
    g.mando(0)
    g.cuadros(4)
    pulsa_hasta(g, (3, 0xB534))
    pulsa_hasta(g, (3, 0xB69E))                   # seis letras: la A es la primera del teclado
    pulsa_hasta(g, 0x436C)                        # los dos sexos


def pulsa_hasta(g, donde, veces=20):
    """Boton A, apretar y soltar (los menus cuentan al soltar, b02:B9A8), hasta que el programa pase por ahi."""
    fase = [0]

    def aprieta(g):
        fase[0] += 1
        g.mando(0, *(("A",) if fase[0] % 20 < 8 else ()))
    try:
        g.hasta(donde, 20 * veces, aprieta)
    finally:
        g.mando(0)


def partida(piso=None, mp=None, vida=None, tocar=None):
    """Una partida nueva. piso, mp y vida se ponen en la RAM en b00:436C, donde el menu deja el piso elegido."""
    g = al_menu()

    def pon(g):
        if piso is not None:
            g.a = piso
        if mp is not None:
            for d in (0xE42E, 0xE433):
                g.mem[d], g.mem[d + 1] = mp & 255, mp >> 8
        if vida is not None:                      # en BCD, primero la parte alta
            for d in (0xE44E, 0xE453):
                g.mem[d], g.mem[d + 1] = vida >> 8, vida & 255
        if tocar:
            tocar(g)
    g.trampas[(0, 0x436C)] = pon
    nueva(g)
    g.hasta(0x4651, 3000)
    return g


# ---------------------------------------------------------------- el rodaje
def en_sitio(x, y):
    """Ki en esa casilla al empezar el piso, y Gil a su lado: se pone en la RAM antes de pintar (b00:44FA)."""
    def f(g):
        def pon(g):
            for a, v in ((0xE427, x), (0xE428, y), (0xE447, x + 2), (0xE448, y), (0xE706, (x - 15) % 128), (0xE707, (y - 10) % 64)):
                g.mem[a] = v
            g.mem[0xF017] = 1                     # como si cayeran por una trampa: sin puerta detras
        g.trampas[(0, 0x44B1)] = pon
    return f


def elige(g, k):
    """El hechizo k: su libro y su sitio, y abrir y cerrar el menu para que el juego cargue nombre y sprites (b00:75C5)."""
    import formatos as F
    lib = 0
    while k >= F.LIBROS[lib]:
        k -= F.LIBROS[lib]
        lib += 1
    fin = sum(F.LIBROS[:lib]) + k
    g.mem[0xE41D], g.mem[0xE410 + 2 * lib] = lib, k - 1 if k else 1
    g.mem[0xE40F + 2 * lib] = F.LIBROS[lib]
    g.mando(0, "B", "derecha" if k else "izquierda")
    g.hasta(lambda g: g.mem[0xE40E] == fin, 120)
    g.mando(0, "B")
    g.cuadros(14)
    g.mando(0)
    g.hasta(lambda g: g.mem[0xE7B9] == 0)
    g.cuadros(4)


def boton(g, n=8):
    g.mando(0, "A")
    out = g.rueda(n, 2)
    g.mando(0)
    return out


def gif(ruta, tomas, doble=True):
    """[(imagen, cuadros)] a un GIF al ritmo de 60 Hz."""
    from PIL import Image
    ims = [im.resize((im.width * 2, im.height * 2), 0) if doble else im for im, _ in tomas]
    cs = sorted({c for i in ims for _, c in i.getcolors(1 << 16)})[:256]
    pal = Image.new("P", (1, 1))
    pal.putpalette([v for c in cs for v in c] + [0] * (768 - 3 * len(cs)))
    q = [i.quantize(palette=pal, dither=0) for i in ims]
    dur, t, t0 = [], 0, 0
    for _, n in tomas:
        t += n
        c = round(t * 100 / 60)
        dur.append(max(2, c - t0) * 10)
        t0 = c
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=dur, loop=0, disposal=1)


COLISEO, SLIMES = (0x1D, 78, 10), (0x03, 62, 42)
# hechizo: (piso, X, Y), cuadros, y a cuanto se deja andar el piso antes
DE_ATAQUE = {0x00: (SLIMES, 150, 0), 0x01: (SLIMES, 150, 0), 0x02: (SLIMES, 150, 0), 0x03: (SLIMES, 240, 0), 0x04: (SLIMES, 160, 0),
             0x05: (COLISEO, 150, 0), 0x06: (COLISEO, 150, 0), 0x07: (COLISEO, 100, 0), 0x08: (COLISEO, 150, 0),
             0x09: (COLISEO, 160, 60), 0x0A: (COLISEO, 220, 0), 0x0B: (COLISEO, 150, 0), 0x0C: (COLISEO, 100, 60),
             0x0E: (COLISEO, 170, 60), 0x19: (SLIMES, 260, 0), 0x1B: (COLISEO, 160, 0), 0x1D: (COLISEO, 200, 60),
             0x3C: (COLISEO, 200, 60), 0x3E: (COLISEO, 240, 60)}


def hechizo(k):
    (piso, x, y), n, antes = DE_ATAQUE[k]
    g = partida(piso, mp=60000, vida=0x0999, tocar=en_sitio(x, y))
    elige(g, k)
    g.mem[0xE42B] = 7                             # Ki mira a la izquierda, hacia ellos
    g.cuadros(antes)
    return g.rueda(24, 2) + boton(g) + g.rueda(n, 2)


def quieto(k, piso, x, y, n=130, antes=None):
    """Un hechizo que cambia el fondo, delante de donde lo cambia."""
    g = partida(piso, mp=60000, vida=0x0999, tocar=en_sitio(x, y))
    if antes:
        antes(g)
    elige(g, k)
    return g.rueda(40, 2) + boton(g) + g.rueda(n, 2)


def presenta():
    g = Rodaje()
    g.arranca()
    return g.rueda(1100, 4)


def vara():
    g = al_menu()
    nueva(g)
    g.hasta(0x45DC)
    return g.rueda(420, 3)


def pelea():
    """Gil baja a por los caballeros del coliseo con la espada."""
    g = partida(0x1D, mp=60000, vida=0x0999, tocar=en_sitio(78, 10))
    g.mando(1, "abajo")
    t = g.rueda(70, 3)
    g.mando(1, "abajo", "izquierda")
    t += g.rueda(110, 3)
    g.mando(1, "izquierda")
    return t + g.rueda(90, 3)


def cofre():
    """El cofre del piso 0x03 con la Blue Crystal Rod: Protection Large, y el escudo alrededor de Ki."""
    g = partida(0x03, mp=60000, vida=0x0999, tocar=en_sitio(42, 17))
    elige(g, 0x35)
    t = g.rueda(30, 2)
    g.mando(0, "A")
    t += g.rueda(30, 2)
    g.mando(0)
    return t + g.rueda(150, 2)


def bebe():
    """Gil se bebe la botella del piso 0x51: la vida maxima baja 400."""
    import formatos as F
    x, y = next((x, y) for x, y, k in F.objetos(0x51) if k == 0x3E)
    g = partida(0x51, mp=60000, vida=0x0999, tocar=en_sitio(x - 7, y + 2))
    t = g.rueda(40, 3)
    g.mando(1, "derecha")
    t += g.rueda(40, 3)
    g.mando(1)
    return t + g.rueda(60, 3)


def hombre58():
    g = partida(0x58, mp=60000, vida=0x0999, tocar=en_sitio(22, 30))
    elige(g, 0x35)
    t = g.rueda(30, 3)
    g.mando(0, "A")
    t += g.rueda(20, 3)
    g.mando(0)
    return t + g.rueda(420, 3)


def figuras64():
    import formatos as F
    g = partida(0x64, mp=60000, vida=0x0999, tocar=en_sitio(18, 13))
    return g.rueda(260, 3)


def quietas(car):
    """Las pantallas que no se mueven: los menus, la clave, la palabra de paso, el fin de la partida y el final."""
    def saca(g, nom):
        im = g.foto()
        im.resize((512, 384), 0).save("%s/%s.png" % (car, nom), optimize=True)
        print(nom, flush=True)
    g = al_menu(pac=True)
    saca(g, "menu_juego")
    g.mando(0, "arriba")
    g.hasta(lambda g: g.mem[0xEB61] == 0, 60)
    g.mando(0)
    g.cuadros(4)
    pulsa_hasta(g, (3, 0xB534))
    g.cuadros(20)
    saca(g, "menu_nombre")
    pulsa_hasta(g, (3, 0xB69E))
    g.cuadros(20)
    saca(g, "menu_sexo")
    # palabra de paso y piso: opcion 2
    import formatos as F
    g = al_menu()
    g.mando(0, "abajo")
    g.hasta(lambda g: g.mem[0xEB61] == 2, 60)
    g.mando(0)
    g.cuadros(4)
    pulsa_hasta(g, (3, 0xB534))
    pulsa_hasta(g, (3, 0xB69E))
    pulsa_hasta(g, (3, 0xB3A7))
    g.cuadros(20)
    saca(g, "menu_palabra")
    nom = b"AAAAAA\0\0"
    g.trampas[(3, 0xB482)] = lambda g: g.mem.__setitem__(slice(0xEAF6, 0xEB00), F.palabra_de_paso(65535, 0, 0x0999, nom).encode())
    pulsa_hasta(g, (2, 0xB285), 40)
    g.mem[0xEB6A] = 0x4C
    g.cuadros(30)
    saca(g, "menu_piso")
    pulsa_hasta(g, (2, 0xB3CF))
    g.cuadros(20)
    saca(g, "menu_clave")
    # una puerta: la clave del piso siguiente
    g = partida(0x1D, mp=60000, vida=0x0999)
    g.mem[0xE464] = 0x0A
    g.hasta((2, 0xB656), 2000)
    saca(g, "game_over")


def final():
    """Cruza la puerta del piso 0x7E que lleva al 0x7F (b00:4406, con IX en su ficha de b0A) y aprieta en la clave."""
    import formatos as F
    n = next(i for i, d in enumerate(F.puertas(0x7E)) if d[5] == 0x7F)
    g = partida(0x7E, mp=60000, vida=0x0999)

    def cruza(g):
        g.pon_banco(0x8000, 10)
        g.ix, g.sp, g.pc = F.palabra(10, 0xB320 + 2 * 0x7E) + 6 * n, 0xF010, 0x4406
    g.trampas[(0, 0x4744)] = cruza
    g.hasta((0, 0x44DE), 600)
    g.cuadros(40)
    g.mando(0, "A")
    g.hasta((0, 0x44FA), 600)
    g.mando(0)
    return g


def final_texto(car):
    g = final()
    g.hasta((0, 0x4511), 3000)
    g.foto().resize((512, 384), 0).save(car + "/final_texto.png", optimize=True)
    print("final_texto", flush=True)
    t = []
    g.hasta((0, 0x7A6A), 3000)
    g.foto().resize((512, 384), 0).save(car + "/puerta_principal.png", optimize=True)
    g.hasta((0, 0x7AC1), 3000)
    fin = []
    g.trampas[(0, 0x7BAD)] = lambda g: fin.append(1)
    # de cada piso, una foto cada 12 cuadros mientras se ve
    while not fin:
        t += g.rueda(24, 24)
    gif(car + "/final_pisos.gif", [[im, min(n, 60)] for im, n in t], False)
    print("final_pisos", len(t), flush=True)
    g.hasta((0, 0x7C50), 3000)
    g.cuadros(3)
    ult = g.foto()
    ult.resize((512, 384), 0).save(car + "/final_fin.png", optimize=True)
    print("final_fin", flush=True)


ESCENAS = dict(presenta=presenta, vara=vara, pelea=pelea, cofre=cofre, bebe=bebe, hombre58=hombre58, figuras64=figuras64)
for _k in DE_ATAQUE:
    ESCENAS["h%02X" % _k] = lambda k=_k: hechizo(k)

if __name__ == "__main__":
    car = sys.argv[1]
    os.makedirs(car, exist_ok=True)
    pide = sys.argv[2:] or ["quietas", "final"] + list(ESCENAS)
    for nom, f in (("quietas", quietas), ("final", final_texto)):
        if nom in pide:
            pide.remove(nom)
            f(car)
    for nom in pide:
        try:
            t = ESCENAS[nom]()
            gif("%s/%s.gif" % (car, nom), t)
            t[len(t) // 2][0].save("work/v_%s.png" % nom)
            print(nom, len(t), os.path.getsize("%s/%s.gif" % (car, nom)) // 1024, "KB", flush=True)
        except Exception as e:  # noqa: BLE001
            print(nom, "FALLO", e, flush=True)
