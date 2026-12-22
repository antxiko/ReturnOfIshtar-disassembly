#!/usr/bin/env python3
"""El cartucho ejecutado: tools/ejecuta.py (Z80 por ciclos, la BIOS en Python) con el mapper ASCII de 16 KB, el V9938
(tools/msx2run.py), los dos mandos y, si se pide, un PAC de Panasonic en la ranura 2. Escribir n en 0x6000-0x67FF pone
el banco n en 0x4000, y en 0x7000-0x77FF, en 0x8000.

Uso (como modulo): g = Ishtar(); g.arranca(); g.cuadros(60); g.foto().save("x.png")
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from ejecuta import Partida  # noqa: E402
from msx2run import MaquinaMsx  # noqa: E402

NADA = 0x3F                     # un mando sin tocar (activo a nivel bajo)
BITS = {"arriba": 1, "abajo": 2, "izquierda": 4, "derecha": 8, "A": 16, "B": 32}


class Maq(MaquinaMsx):
    """El PSG a pelo: R15 elige el mando que se lee en R14."""
    def __init__(self):
        super().__init__(True)
        self.mandos = [NADA, NADA]
        self.al_psg = None

    def escribe(self, p, v):
        super().escribe(p, v)
        if p & 0xFF == 0xA1 and self.al_psg is not None:
            self.al_psg.append((self.psg_reg, v & 0xFF))

    def lee(self, p):
        if p & 0xFF == 0xA2 and self.psg_reg == 14:
            return 0xC0 | self.mandos[self.psg[15] >> 6 & 1]
        return super().lee(p)


class Ishtar(Partida):
    def __init__(self, pac=False):
        with open(os.path.join(RAIZ, "returnofishtar.rom"), "rb") as f:
            super().__init__(f.read(), msx2=True)
        self.maq = Maq()
        self.vdp = self.maq.vdp
        self.vdp.reloj = lambda: self.t_total
        self.vdp.unidad = 6.6
        self.vdp.tiempos = True
        self.ciclos_reales = True
        self.apunta = False
        self.otra = False               # en 0x4000 hay otra ranura
        self.pac = bytearray(0x2000) if pac else None
        self.ranura = 0
        self.trampas = {}               # (banco, direccion) -> funcion que se llama una vez al pasar por ahi
        del self.mando                  # el de msx2run es un numero; aqui es una funcion
        self.pon_banco(0x4000, 0)
        self.pon_banco(0x8000, 0)

    def paso(self):
        if self.trampas and 0x4000 <= self.pc < 0xC000:
            f = self.trampas.pop((self.bancos[self.pc & 0xC000], self.pc), None)
            if f:
                f(self)
        super().paso()

    def pon_banco(self, ventana, banco):
        """Bancos de 16 KB."""
        if ventana not in (0x4000, 0x8000):
            return
        self.bancos[ventana] = self.bancos[ventana + 0x2000] = banco & 15
        b = (banco & 15) * 0x4000
        if ventana == 0x8000 or not getattr(self, "otra", False):
            self.mem[ventana:ventana + 0x4000] = self.rom[b:b + 0x4000]

    def enaslt(self, slot, pagina):
        if pagina != 1:
            return
        self.otra, self.ranura = slot != 0, slot
        if self.otra:
            self.mem[0x4000:0x8000] = b"\xFF" * 0x4000
            self._pac_a_la_vista()
        else:
            self.pon_banco(0x4000, self.bancos[0x4000])

    def _pac_a_la_vista(self):
        if self.pac is not None and self.ranura == 2:
            abierta = self.pac[0x1FFE:0x2000] == b"\x4D\x69"
            self.mem[0x4000:0x6000] = bytes(self.pac) if abierta else b"\xFF" * 0x2000

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if 0x4000 <= d < 0xC000:
            if self.otra and d < 0x8000:
                if self.pac is not None and self.ranura == 2 and d < 0x6000:
                    if d >= 0x5FFE or self.pac[0x1FFE:0x2000] == b"\x4D\x69":
                        self.pac[d - 0x4000] = v
                        self._pac_a_la_vista()
            elif 0x6000 <= d < 0x6800:
                self.pon_banco(0x4000, v)
            elif 0x7000 <= d < 0x7800:
                self.pon_banco(0x8000, v)
            return
        self.mem[d] = v

    def bios(self, pc):
        if pc == 0x016B:                                  # BIGFIL: BC = 0 son 65.536, y la direccion sigue
            hl, n = self.hl, self.bc or 0x10000
            for k in range(hl, hl + n):
                self.vdp.vram[k & 0x1FFFF] = self.a
        elif pc == 0x0069:                                # CLRSPR
            for k in range(0x7600, 0x7680):
                self.vdp.vram[k] = 217 if k % 4 == 0 else 0
        elif pc == 0x0024:
            self.enaslt(self.a, self.h >> 6)
        elif pc in (0x005F, 0x015F):                      # CHGMOD y CHGMDP conservan el tamano de los sprites
            tam = self.mem[0xF3E0] & 3
            super().bios(pc)
            self.pon_registro(1, self.vdp.r[1] & 0xFC | tam)
        else:
            super().bios(pc)

    def arranca(self):
        self.arranca_cartucho(0x41A1)

    def mando(self, cual, *que):
        """El mando 0 (Ki) o 1 (Gil) con esos botones apretados, hasta que se diga otra cosa."""
        m = NADA
        for q in que:
            m &= ~BITS[q]
        self.maq.mandos[cual] = m

    def hasta(self, cond, tope=4000, cada=None):
        """Corre cuadros hasta que cond(self); si cond es una direccion o (banco, direccion), hasta que pase por ella."""
        if not callable(cond):
            b, d = cond if isinstance(cond, tuple) else (None, cond)
            visto, orig = [], self.paso

            def paso():
                if self.pc == d and (b is None or self.bancos[d & 0xC000] == b):
                    visto.append(1)
                orig()
            self.paso = paso
            try:
                return self.hasta(lambda g: visto, tope, cada)
            finally:
                del self.paso
        for _ in range(tope):
            if cada:
                cada(self)
            self.cuadros(1)
            if cond(self):
                return self.cuadro
        raise RuntimeError("no llega (pc %04X)" % self.pc)

    def pulsa(self, *que, cual=0, n=6):
        self.mando(cual, *que)
        self.cuadros(n)
        self.mando(cual)
        self.cuadros(4)

    def foto(self, sprites=True):
        """El color 0 deja ver el del borde (R#7), salvo con el bit TP de R#8."""
        v = self.vdp
        if v.r[8] & 0x20:
            return super().foto(sprites)
        antes, v.pal = v.pal, list(v.pal)
        v.pal[0] = v.pal[v.r[7] & 15]
        try:
            return super().foto(sprites)
        finally:
            v.pal = antes

    def pc16(self, a):
        return self.mem[a] | self.mem[a + 1] << 8


if __name__ == "__main__":
    g = Ishtar()
    g.arranca()
    for k in range(int(sys.argv[1]) if len(sys.argv) > 1 else 10):
        g.cuadros(60)
        print(k, "%04X" % g.pc, g.bancos, flush=True)
        g.foto().save("work/a%02d.png" % k)
