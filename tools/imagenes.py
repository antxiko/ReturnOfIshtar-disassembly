#!/usr/bin/env python3
"""Las imagenes de la web que salen de los datos de la ROM (tools/formatos.py y tools/dibujos.py), sin ejecutar nada: los
128 pisos, las 65 clases de enemigos, Ki, Gil, los 64 hechizos, los adornos, los cofres, las llaves, las puertas, el
titulo y los textos de la presentacion.

Uso: imagenes.py <carpeta> [grupos]
"""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dibujos as D  # noqa: E402
import formatos as F  # noqa: E402

PASO = 20                    # centesimas: un paso del juego son unos 12 cuadros de 60 Hz (medido en marcha)
GRANDE = 3


def x(im, n=GRANDE):
    return im.resize((im.width * n, im.height * n), 0)


def gif(ruta, ims, dur=PASO, n=GRANDE):
    ims = [x(i, n).convert("RGB") for i in ims]
    cs = sorted({c for i in ims for _, c in i.getcolors(1 << 16)})
    pal = Image.new("P", (1, 1))
    pal.putpalette([v for c in cs for v in c] + [0] * (768 - 3 * len(cs)))
    q = [i.quantize(palette=pal, dither=0) for i in ims]
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=dur * 10 if isinstance(dur, int) else [d * 10 for d in dur],
              loop=0, disposal=1)


def rgb(im):
    return im.convert("RGB")


# ---------------------------------------------------------------- pisos
def con_enemigos(p):
    """El piso con sus enemigos donde empiezan, por orden de Y, y las figuras enteras (sin lo que tapan los muros)."""
    im = rgb(D.piso(p))
    pal = F.paleta(p)
    for ex, ey, k in sorted(F.enemigos(p)[1], key=lambda e: e[1]):
        a = F.pasos_clase(k)[1 if k < 0x0C and k >= 4 else 0]
        for q, n in enumerate(F.figura(a)):
            filas = F.dibujo_clase(k, n)
            for dx in (0, -1024):                                  # el piso da la vuelta
                for dy in (0, -512):
                    D.bloque(filas, pal, im, 8 * ex + 16 * (q % 2) + dx, 8 * ey + 16 * (q // 2) + dy)
    return im


def pisos(c):
    os.makedirs(c + "/pisos", exist_ok=True)
    for p in range(128):
        im = con_enemigos(p)
        im.quantize(64, dither=0).save("%s/pisos/p%02X.png" % (c, p), optimize=True)
        im.resize((320, 160), Image.LANCZOS).save("%s/pisos/m%02X.png" % (c, p), optimize=True)


# ---------------------------------------------------------------- figuras
def ropers(k):
    """Dormido, brota, sale y se mete dos veces y anda (b00:57FB)."""
    B = F.BASE["caballero"]
    s = lambda a, ps: [a + 4 * p for p in ps]
    ida = [0, 1, 2, 3, 2, 1, 0, 1, 2, 3]
    if k == 0x24:
        return s(B, range(5)) + s(0xA311, ida) + s(0xA321, list(range(8)) * 2)
    if k == 0x25:
        return s(B, list(range(8))) + s(0xA31D, ida) + s(0xA32D, list(range(8)) * 2)
    if k < 0x29:
        return s(B, list(range(5)) * 2) + s(0xA311, ida) + s(0xA321, list(range(8)) * 2)
    return s(B, range(8))


def enemigos(c):
    os.makedirs(c + "/enemigos", exist_ok=True)
    for k in range(65):
        if 0x24 <= k < 0x2C:
            sec = ropers(k)
        elif k < 0x04 or 0x10 <= k < 0x14 or k >= 0x2C and k not in (0x3B, 0x3C, 0x3D):
            sec = [a for r in (5, 7, 1, 3) for a in F.pasos_clase(k, r) * 2]
        elif 0x1C <= k < 0x24:
            sec = [a for r in (5, 7, 1, 3) for a in F.pasos_clase(k, r)[:1] * 2 + F.pasos_clase(k, r)[1:] * 2]
        else:
            sec = F.pasos_clase(k)
        gif("%s/enemigos/e%02X.gif" % (c, k), [D.enemigo(k, a) for a in sec])


def personajes(c):
    vuelta = (5, 6, 7, 8, 1, 2, 3, 4)
    gif(c + "/ki.gif", [D.ki(r, p) for r in vuelta for p in range(4)])
    gif(c + "/gil.gif", [D.gil(r, p) for r in vuelta for p in range(4)])
    gif(c + "/gil_espada.gif", [D.gil(r, p, True) for r in vuelta for p in range(4)])
    gif(c + "/ki_vara.gif", [D.entrada(p) for p in range(16)], [PASO] * 15 + [100])


# ---------------------------------------------------------------- hechizos y objetos
def hechizos(c):
    os.makedirs(c + "/hechizos", exist_ok=True)
    for k in range(64):
        im = Image.new("RGB", (16, 16), D.FONDO)
        D.bloque(F.icono(k), F.paleta(), im, 0, 0)
        x(im).save("%s/hechizos/i%02X.png" % (c, k), optimize=True)


def objetos(c):
    os.makedirs(c + "/objetos", exist_ok=True)
    visto = {}
    for p in range(128):
        for ox, oy, k in F.objetos(p):
            visto.setdefault(k & 0x7F, (p, ox, oy))
    for k, (p, ox, oy) in visto.items():
        im = rgb(D.piso(p))
        ancho = 64 if k == 0x3B else 32
        if k == 0x3C:
            continue
        rec = (8 * ox - 8, 8 * oy - 8, 8 * ox + ancho + 8, 8 * oy + 40)
        x(im.crop(rec)).save("%s/objetos/o%02X.png" % (c, k), optimize=True)
    # el cofre abierto (b01:8F39)
    C = [F.puntos(q, 8) for q in F.casillas(3)]
    ab, falsa = F.trozo(1, 0x8F39, 16), F.trozo(1, 0xB3C7, 16)
    for nom, t in (("cofre_abierto", ab), ("puerta_falsa", falsa), ("puerta_abierta", bytes(
            (0x3C, 0x3D, 0x3F, 0x40, 0x3E, 0x5E, 0x5E, 0x41, 0x42, 0x43, 0x46, 0x47, 0x44, 0x45, 0x48, 0x49)))):
        im = Image.new("RGB", (32, 32))
        for i, n in enumerate(t):
            D.bloque(C[n], F.paleta(3), im, 8 * (i % 4), 8 * (i // 4), True)
        x(im).save("%s/objetos/%s.png" % (c, nom), optimize=True)


# ---------------------------------------------------------------- titulo y textos
def titulo(c):
    im, m, n = Image.new("RGB", (256, 192)), F.trozo(3, 0xB051, 57), 0
    pal = F.paleta(donde=F.PALETA_TITULO)
    im.paste(pal[6], (0, 0, 256, 192))
    for f in range(19):
        for q in range(24):
            if m[3 * f + q // 8] >> (7 - q % 8) & 1:
                D.bloque(F.puntos(F.trozo(11, 0x8000 + 32 * n, 32), 8), pal, im, 32 + 8 * q, 8 + 8 * f, True)
                n += 1
    escribe(im, [t for t in F.textos(3) if 0xAE06 <= t[0] < 0xAE50], pal)
    im.save(c + "/titulo.png", optimize=True)
    return im


def escribe(im, ts, pal):
    for _, col, fila, tinta, fondo, letras in ts:
        for i, ch in enumerate(letras):
            D.bloque([[(tinta if v else fondo) & 15 for v in f] for f in F.letra(ch)], pal, im, 8 * (col + i), 8 * fila, True)


def presentacion(c):
    pal = F.paleta(donde=F.PALETA_TITULO)
    for nom, a, z, filas in (("historia", 0x9EF9, 0xA4FF, 85), ("reparto", 0xA4FF, 0xAA29, 77), ("equipo", 0xAA29, 0xAD80, 85)):
        im = Image.new("RGB", (256, 8 * filas), pal[6])
        escribe(im, [t for t in F.textos(3) if a <= t[0] < z], pal)
        im.save("%s/%s.png" % (c, nom), optimize=True)


def paletas(c):
    im = Image.new("RGB", (16 * 24, 4 * 24))
    for t in range(4):
        for i, q in enumerate(F.paleta(32 * t)):
            im.paste(q, (24 * i, 24 * t, 24 * i + 23, 24 * t + 23))
    im.save(c + "/paletas.png", optimize=True)


GRUPOS = dict(pisos=pisos, enemigos=enemigos, personajes=personajes, hechizos=hechizos, objetos=objetos, titulo=titulo,
              presentacion=presentacion, paletas=paletas)

if __name__ == "__main__":
    car = sys.argv[1]
    os.makedirs(car, exist_ok=True)
    for g in sys.argv[2:] or GRUPOS:
        GRUPOS[g](car)
        print(g, flush=True)
