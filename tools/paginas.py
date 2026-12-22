"""Las cuatro paginas de SCREEN 5 en memoria y las ordenes del VDP que usa The Return of Ishtar, para montar sus pantallas con
las mismas copias que hace el cartucho (las rutinas se citan)."""
import formatos as F


class Paginas:
    def __init__(self):
        self.p = [[[0] * 256 for _ in range(256)] for _ in range(4)]

    def manda(self, pag, x, y, datos, ancho):
        """HMMC: un dibujo de la ROM."""
        for f, fila in enumerate(F.puntos(datos, ancho)):
            for c, v in enumerate(fila):
                self.p[pag][(y + f) & 255][(x + c) & 255] = v

    def copia(self, o, ox, oy, d, dx, dy, w, h):
        """HMMM."""
        t = [[self.p[o][(oy + f) & 255][(ox + c) & 255] for c in range(w)] for f in range(h)]
        for f in range(h):
            for c in range(w):
                if dx + c < 256:
                    self.p[d][(dy + f) & 255][dx + c] = t[f][c]

    def rellena(self, pag, x, y, w, h, b):
        """HMMV: un byte, dos puntos."""
        for f in range(h):
            for c in range(w):
                self.p[pag][(y + f) & 255][(x + c) & 255] = b >> 4 if c % 2 == 0 else b & 15

    def trozo(self, pag, x, y, w, h):
        return [self.p[pag][(y + f) & 255][x:x + w] for f in range(h)]


# ---------------------------------------------------------------- el castillo (b00:557A, 5601, 56ED)
def pagina2_castillo(deco):
    v = Paginas()
    v.manda(2, 0, 0, F.trozo(0x0B, 0x8000 + 0x600 * deco, 0x600), 128)       # b00:5ADC
    v.manda(2, 0, 0xC0, F.trozo(7, 0xB3F7, 192), 8)                         # b00:5B01
    return v


def pinta_sala(v, n, pag=0):
    s = F.sala(n)
    for f in range(20):
        for c in range(32):
            letra = F.casilla(s[f // 4 if f < 16 else 4][c // 4])[f % 4 if f < 16 else f - 16][c % 4]
            v.copia(2, (letra & 15) * 8, (letra >> 4) * 8, pag, c * 8, f * 8, 8, 8)


# ---------------------------------------------------------------- el mapa del mundo (b08:808F-81C7)
def mapa_mundo(n):
    v = Paginas()
    v.manda(2, 0x80, 0xD0, F.trozo(8, 0x90F1, 352), 0xD8 - 0x80)
    for k in range(40):
        for f, fila in enumerate(F.pieza(k)):
            for c, a in enumerate(fila):
                v.copia(2, (0x80 + a * 8) & 255, 0xD0, 3, (k % 8) * 32 + c * 8, (k // 8) * 32 + f * 8, 8, 8)
    for f, fila in enumerate(F.pantalla(n)):
        for c, a in enumerate(fila):
            v.copia(3, (a & 7) * 32, (a >> 3) * 32, 0, c * 32, f * 32, 32, 32)
    v.rellena(0, 0, 0x80, 256, 16, 0xEE)
    return v


# ---------------------------------------------------------------- la pelea (b0A:8081-8140)
def _mosaico(v, ix, x, y):
    w, h = F.trozo(10, ix, 2)
    t = F.trozo(10, ix + 2, w * h)
    for i, a in enumerate(t):
        v.copia(2, 0x80 + (a & 15) * 8, (a >> 4) * 8, 3, x + i % w * 8, y + i // w * 8, 8, 8)
    return ix + 2 + w * h


def prepara_pelea():
    v = Paginas()
    v.manda(2, 0x80, 0, F.trozo(9, 0xA85D, 128 * 56 // 2), 128)
    ix = 0x8EE7
    for y in (0, 0x40):
        for k in range(5):
            ix = _mosaico(v, ix, 0x30 * k, y)
    v.fin_mosaicos = ix
    _mosaico(v, 0x8F92, 0, 0x80)
    v.fin_suelo = _mosaico(v, 0x8F9C, 0x30, 0x80)
    for x in range(0, 256, 8):
        v.copia(2, 0xD0, 0x30, 3, x, 0xB0, 8, 8)
        v.copia(2, 0xD8, 0x30, 3, x, 0xB8, 8, 8)
    v.copia(2, 0x98, 0x18, 3, 0, 0x90, 8, 8)
    v.copia(2, 0xE0, 0x30, 3, 0, 0x98, 8, 8)
    v.rellena(3, 0xC0, 0x60, 0x20, 0x20, 0x11)
    v.rellena(0, 0, 0, 256, 0x80, 0x11)
    v.copia(3, 0, 0xB0, 0, 0, 0x80, 0xF0, 0x10)
    v.copia(3, 0, 0xB0, 0, 0xF0, 0x80, 0x10, 0x10)
    return v


def _pon(v, x, y, suma, ox, oy, w, h):
    s = ((x << 8 | y) + suma) & 0xFFFF
    v.copia(3, ox, oy, 0, s >> 8, s & 255, w, h)


def dragon(v, x=0x90, y=0x80, patas=1, cuerpo=1, cabeza=1):
    """Los cuatro trozos: patas (8556), cola (861B), cuerpo (857D) y cabeza (85CC)."""
    ox, oy = {1: (0xC0, 0), 2: (0, 0x40), 3: (0x30, 0x40)}[patas]
    _pon(v, x, y, 0xF7E8, ox, oy, 0x30, 0x18)
    v.copia(3, 0, 0, 0, x + 0x18, y - 0x40, 0x18, 0x28)
    if x + 0x28 < 256:
        v.copia(3, 0, 0x80, 0, x + 0x28, y - 0x10, 0x20, 0x10)
    ox = {1: 0x60, 2: 0x90, 3: 0xC0}[cuerpo]
    _pon(v, x, y, 0xEFD8, ox, 0x40, 0x28, 0x10)
    if cuerpo == 3:
        _pon(v, x, y, 0xFFE8, 0, 0x98 if patas == 2 else 0x90, 8, 8)
    if cabeza == 1:
        _pon(v, x, y, 0xEFB8, 0x60, 0, 0x28, 0x20)
        _pon(v, x, y, 0xD7D8, 0xC0, 0x60, 0x18, 0x10)
    else:
        _pon(v, x, y, 0xD7D8, 0x90, 0, 0x30, 0x10)
        _pon(v, x, y, 0xEFB8, 0x30, 0, 0x28, 0x20)
