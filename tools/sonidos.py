#!/usr/bin/env python3
"""Las musicas y los efectos, sacados ejecutando el motor del cartucho (banco 6): b06:8003 empieza la musica de 0xEE1B y
b06:8000 es un cuadro. Un efecto se pide en 0xED02, con la musica 0x0D (silencio) puesta. Lo que escribe al PSG va a
tools/psg_sintesis.py. La vuelta es el cuadro en que se repite el estado entero del motor (0xED01 a 0xEE1B); una musica
que da vueltas se corta tras la segunda, con fundido.

Uso: sonidos.py <carpeta_mp3> [nombres]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402



def motor():
    from ishtar_run import Ishtar
    g = Ishtar()
    g.pon_banco(0x8000, 6)
    g.mem[0xED00:0xEF00] = F.trozo(6, 0x801E, 0x200)
    g.maq.al_psg = []
    return g


def llama(g, a):
    g.sp = 0xF300
    g._push(0xFFFE)
    g.pc = a
    while g.pc != 0xFFFE:
        g.paso()


def captura(musica=0x0D, efecto=0, vueltas=2, tope=60 * 400):
    """(cuadros de escrituras al PSG, cuadro donde empieza la vuelta o None)."""
    g = motor()
    g.mem[0xEE1B] = musica
    llama(g, 0x8003)
    if efecto:
        for _ in range(4):
            llama(g, 0x8000)
        g.maq.al_psg.clear()
        g.mem[0xED02] = efecto
    out, visto, vol, suena = [list(g.maq.al_psg)], {}, [0] * 3, [False]
    for n in range(1, tope):
        g.maq.al_psg.clear()
        llama(g, 0x8000)
        w = list(g.maq.al_psg)
        for r, v in w:
            if 8 <= r <= 10:
                vol[r - 8] = v & 31
        out.append(w)
        suena.append(any(vol))
        e = bytes(g.mem[0xED01:0xEE1C])
        if e in visto:
            i = visto[e]
            if not any(suena[i + 1:]):                  # callada: se acabo donde dejo de sonar
                fin = max((k for k, s in enumerate(suena) if s), default=0)
                return out[:fin + 2] + [[]] * 10, None
            return out + out[i + 1:] * (vueltas - 1), i
        visto[e] = n
    raise RuntimeError("no acaba")


def mp3s(carpeta, solo=None):
    import psg_sintesis as ps
    os.makedirs(carpeta, exist_ok=True)
    lista = [("musica_%02X" % k, dict(musica=k)) for k in range(14)] + [("fx_%02X" % k, dict(efecto=k)) for k in range(1, 24)]
    for nombre, kw in lista:
        if solo and nombre not in solo:
            continue
        cuadros, vuelta = captura(**kw)
        if ps.sonido_mudo(cuadros):
            print("%-12s MUDA" % nombre)
            continue
        n = len(cuadros)
        fund = 0
        if vuelta is not None:
            fund = 180
            cuadros = cuadros + (cuadros[vuelta + 1:] * 9)[:fund]
        ps.a_mp3(ps.sintetiza(cuadros, 60, {7: 0xB8}), os.path.join(carpeta, nombre + ".mp3"), fund)
        print("%-12s %5d cuadros %5.1f s %s" % (nombre, n, n / 60, "vuelta en %d" % vuelta if vuelta is not None else "acaba"), flush=True)


if __name__ == "__main__":
    mp3s(sys.argv[1] if len(sys.argv) > 1 else "docs/audio", sys.argv[2:])
