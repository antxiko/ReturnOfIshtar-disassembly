"""Las figuras montadas desde la ROM: enemigos (con su recorte de cuatro trozos de 16 x 16 y su paleta), Ki, Gil, la
entrada, los sprites de los hechizos y los pisos enteros. Devuelve imagenes de PIL."""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

FONDO = (54, 54, 72)


def bloque(filas, pal, im, x0, y0, cero=False):
    px = im.load()
    for y, f in enumerate(filas):
        for x, v in enumerate(f):
            if (v or cero) and 0 <= x0 + x < im.width and 0 <= y0 + y < im.height:
                px[x0 + x, y0 + y] = pal[v]


def cuatro(trozos, dibujo, pal, fondo=FONDO, margen=0):
    """Una figura de 32 x 32: trozos, los cuatro numeros; dibujo(n), sus 16 x 16 colores."""
    im = Image.new("RGB", (32 + 2 * margen, 32 + 2 * margen), fondo)
    for k, n in enumerate(trozos):
        bloque(dibujo(n), pal, im, margen + 16 * (k % 2), margen + 16 * (k // 2))
    return im


def enemigo(k, a, piso=None, **kw):
    """La clase k con la figura de b02:a."""
    return cuatro(F.figura(a), lambda n: F.dibujo_clase(k, n), F.paleta(piso), **kw)


def de_banco(b, a, n):
    return F.puntos(F.trozo(b, a + 128 * n, 128), 16)


def vram_figuras(n):
    """El dibujo n de los que se cargan desde la linea 0x200 (b01:8C6E): 80 de b08:5180, 16 de b08:7800 y 128 de b09."""
    if n < 0x50:
        return de_banco(8, 0x5180, n)
    if n < 0x60:
        return de_banco(8, 0x7800, n - 0x50)
    return de_banco(9, 0x4000, n - 0x60)


def ki(rumbo, paso, estado=0):
    """Ki: dos trozos, arriba y abajo (b02:A38D)."""
    im = Image.new("RGB", (16, 32), FONDO)
    a = 0xA38D + 64 * estado + 8 * (rumbo - 1) + 2 * paso
    for k, n in enumerate(F.trozo(2, a, 2)):
        bloque(vram_figuras(n), F.paleta(), im, 0, 16 * k)
    return im


def gil(rumbo, paso, espada=False):
    """Gil: sus dibujos van 0x50 lineas mas abajo. Sin espada, dos trozos (b02:A40D); con ella, cuatro (A44D)."""
    if espada:
        t = F.figura(0xA44D + 16 * (rumbo - 1) + 4 * paso)
        return cuatro(t, lambda n: vram_figuras(n + 0x50), F.paleta())
    im = Image.new("RGB", (16, 32), FONDO)
    for k, n in enumerate(F.trozo(2, 0xA40D + 8 * (rumbo - 1) + 2 * paso, 2)):
        bloque(vram_figuras(n + 0x50), F.paleta(), im, 0, 16 * k)
    return im


def entrada(paso):
    """La entrada en el piso 0 (b02:A34D), con los dibujos de b08:4000."""
    return cuatro(F.figura(0xA34D + 4 * paso), lambda n: de_banco(8, 0x4000, n), F.paleta())


def piso(p, destapa=True):
    """El piso entero, 1024 x 512, a 16 colores."""
    M = F.mapa(p)
    C = [F.puntos(c, 8) for c in F.casillas(p, destapa)]
    im = Image.new("P", (1024, 512))
    im.putpalette([v for c in F.paleta(p) for v in c])
    px = im.load()
    for y in range(64):
        for x in range(128):
            for j, f in enumerate(C[M[y][x]]):
                for i, v in enumerate(f):
                    px[8 * x + i, 8 * y + j] = v
    return im
