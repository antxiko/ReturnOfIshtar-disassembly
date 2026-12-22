#!/usr/bin/env python3
"""Escribe docs/*.md y docs/es/*.md. Las tablas de pisos, hechizos, enemigos, sonidos y textos salen de los datos de la ROM
(tools/formatos.py) con las traducciones de tools/nombres.py; la prosa, de tools/contenido_paginas.py.

Uso: paginas_web.py
"""
import collections
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import nombres as N  # noqa: E402

LLAVE_ES = "roja azul verde amarilla blanca morada naranja celeste".split()
LLAVE_EN = "red blue green yellow white purple orange sky-blue".split()
NOMBRE = b"AAAAAA\0\0"


def num(p):
    """El numero de piso que ensena el juego: b02:B2AF."""
    return 128 - p


def im(es):
    return "../imagenes/" if es else "imagenes/"


def enlace(p, es):
    return "[%d](#p%d)" % (num(p), num(p))


def pisos(es):
    L = LLAVE_ES if es else LLAVE_EN
    out = ["| Piso | Plano | Puertas | Enemigos y llaves |" if es else "| Floor | Map | Doors | Enemies and keys |", "|---|---|---|---|"]
    for p in range(128):
        ds = []
        for x, y, k, dx, dy, q in F.puertas(p):
            if q < 0:
                ds.append("una puerta sin destino" if es else "a door with nowhere to go")
            elif 0x18 <= k <= 0x1F:
                ds.append("%s: %s" % (L[k - 0x18], enlace(q, es)))
            else:
                ds.append("%s: %s" % ({0x20: ("sin cerradura", "no lock"), 0x3D: ("el hueco escondido", "the hidden hole"),
                                       0x45: ("la escalera", "the ladder")}[k][not es], enlace(q, es)))
        ob = collections.Counter(k for *_x, k in F.objetos(p))
        falsas = sum(n for k, n in ob.items() if 0x97 <= k <= 0x9F)
        if falsas:
            ds.append(("%d falsa%s" % (falsas, "s" * (falsas > 1))) if es else "%d fake" % falsas)
        en = collections.Counter(k for *_x, k in F.enemigos(p)[1])
        t = ", ".join("%d %s" % (n, F.nombre_clase(k)) for k, n in sorted(en.items())) or ("ninguno" if es else "none")
        ll = ["%d %s" % (ob[k], L[k - 0x22] + "s" * (es and ob[k] > 1)) for k in range(0x22, 0x2A) if ob[k]]
        esc = sum(ob[k] for k in (0x2B, 0x2D, 0x2E))
        if ob[0x21]:
            ll.append(("%d falsa%s" % (ob[0x21], "s" * (ob[0x21] > 1))) if es else "%d fake" % ob[0x21])
        if esc:
            ll.append("%d escondida%s en un muro" % (esc, "s" * (esc > 1)) if es else "%d hidden in a wall" % esc)
        t += "<br>" + ("Llaves: " if es else "Keys: ") + (", ".join(ll) or ("ninguna" if es else "none"))
        if ob[0x47]:
            t += "<br>" + ("**Hay un cofre**" if es else "**There is a chest**")
        if p < 0x7F:
            t += "<br>%s %s" % ("Clave de AAA y AAA:" if es else "Password for AAA and AAA:", F.clave(p, NOMBRE))
        out.append('| <a id="p%d"></a>**%d**<br>%s%s | [![%d](%spisos/m%02X.png)](%spisos/p%02X.png) | %s | %s |' % (
            num(p), num(p), F.nombre_piso(p), "<br>*%s*" % N.PISOS_ES[p] if es else "", num(p), im(es), p, im(es), p, "<br>".join(ds) or "-", t))
    return "\n".join(out)


LIBROS = [("Ataque", "Attack"), ("Defensa", "Defence"), ("Contra los monstruos", "Against the monsters"), ("Saber", "Knowing"),
          ("Curar", "Healing"), ("Los demás", "The rest")]


def hechizos(es):
    out, k = [], 0
    con_gif = {int(f[1:3], 16) for f in os.listdir("docs/imagenes/juego") if re.match(r"h[0-9A-F]{2}\.gif", f)}
    for lib, n in enumerate(F.LIBROS):
        out.append("## %s %d: %s\n" % ("Libro" if es else "Book", lib + 1, LIBROS[lib][not es]))
        out.append("| | Hechizo | Gasta | Con MP | Lo que hace |" if es else "| | Spell | Costs | From MP | What it does |")
        out.append("|---|---|---|---|---|")
        gifs = []
        for _ in range(n):
            nom, te, ti = N.HECHIZOS[k]
            out.append("| ![](%shechizos/i%02X.png) | **%s**%s | %d | %d | %s |" % (
                im(es), k, F.nombre_hechizo(k), "<br>*%s*" % nom if es else "", F.gasto(k), 2 * F.gasto(k), te if es else ti))
            if k in con_gif:
                gifs.append(k)
            k += 1
        out.append("")
        for g in gifs:
            out.append("**%s**\n\n![%s](%sjuego/h%02X.gif)\n" % (F.nombre_hechizo(g), F.nombre_hechizo(g), im(es), g))
    return "\n".join(out)


def enemigos(es):
    pisos_ = collections.defaultdict(set)
    for p in range(128):
        for *_x, k in F.enemigos(p)[1]:
            pisos_[k].add(num(p))
    out = ["| | Clase | Vida | Da a Gil | Experiencia | Pisos |" if es else "| | Kind | Life | Gives Gil | Experience | Floors |",
           "|---|---|---|---|---|---|"]
    for k in range(65):
        c = F.clase(k)
        v = sorted(pisos_[k], reverse=True)
        out.append("| ![](%senemigos/e%02X.gif) | **%s**%s | %s | %d | %d | %d (%s) |" % (
            im(es), k, F.nombre_clase(k), "<br>*%s*" % N.ENEMIGOS_ES[k] if es else "", f"{c['vida']:,}".replace(",", "." if es else ","),
            c["da"], c["exp"], len(v), "%d a %d" % (v[0], v[-1]) if es else "%d to %d" % (v[0], v[-1])))
    return "\n".join(out)


MUS = {0: ("La mayoría de los pisos (97)", "Most floors (97)"), 1: ("24 pisos", "24 floors"), 2: ("El piso 127, DRUAGA'S GRAVE", "Floor 127, DRUAGA'S GRAVE"),
       3: ("Los pisos 65 y 52: el laberinto de Quox y la guarida del dragón", "Floors 65 and 52: Quox's Labyrinth and the Dragon's Lair"),
       4: ("El piso 76, FORGOTTEN ROOM", "Floor 76, FORGOTTEN ROOM"), 5: ("Los pisos 40 y 2", "Floors 40 and 2"), 6: ("El repaso de los pisos, en el final", "The tour of the floors, in the ending"),
       7: ("**Una que el juego no toca nunca**", "**One the game never plays**"), 8: ("Al empezar, mientras Ki coge la vara, y al principio del final", "At the start, while Ki takes the rod, and as the ending begins"),
       9: ("Entrar por una puerta", "Going through a door"), 10: ("Salir al piso nuevo", "Coming out on the new floor"), 11: ("CONGRATULATION", "CONGRATULATION"), 12: ("GAME OVER", "GAME OVER")}
FX = {3: ("Un enemigo muere por un hechizo o contra el escudo", "An enemy dies by a spell or against the shield"), 4: ("Thunder Bolt y Big Burn", "Thunder Bolt and Big Burn"),
      5: ("Lanzar los demás hechizos de ataque", "Casting the other attack spells"), 6: ("Quedan 29 de tiempo", "29 of time left"), 7: ("Gil devuelve un disparo", "Gil sends a shot back"),
      8: ("Coger una llave", "Picking up a key"), 9: ("Abrir una puerta", "Opening a door"), 10: ("Press", "Press"), 11: ("Gil mata a un enemigo", "Gil kills an enemy"),
      13: ("El disparo de un mago", "A mage's shot"), 15: ("Morir", "Dying"), 16: ("Gil saca la espada", "Gil draws his sword"), 19: ("Abrir un cofre o coger un objeto", "Opening a chest or taking an object")}


def sonidos(es):
    au = "../audio/" if es else "audio/"
    out = ["| Música | Dónde suena | Grabación |" if es else "| Tune | Where it plays | Recording |", "|---|---|---|"]
    for k in range(13):
        out.append('| %d | %s | <audio controls src="%smusica_%02X.mp3"></audio> |' % (k, MUS[k][not es], au, k))
    out += ["", "| Efecto | Cuándo | Grabación |" if es else "| Effect | When | Recording |", "|---|---|---|"]
    for k in range(1, 24):
        q = FX.get(k, ("**No lo pide nadie**", "**Nobody asks for it**"))
        out.append('| %d | %s | <audio controls src="%sfx_%02X.mp3"></audio> |' % (k, q[not es], au, k))
    return "\n".join(out)


def cofres(es):
    from contenido_paginas import PREMIO
    out = ["| Piso | Lo que da |" if es else "| Floor | What it gives |", "|---|---|"]
    for i in range(10):
        p, _x, _y, a, b = F.trozo(1, 0x8F49 + 5 * i, 5)
        t = [PREMIO[v][not es] if v >= 0x40 else F.nombre_hechizo(v) for v in (a, b) if v != 0xFF]
        out.append("| [%d](%s#p%d), %s | %s |" % (num(p), "LA-TORRE.html" if es else "THE-TOWER.html", num(p), F.nombre_piso(p),
                                                  (" y " if es else " and ").join(t)))
    return "\n".join(out)


ADORNOS = """La lápida de Druaga|Druaga's gravestone
"No entres, fuera de aquí"|"Don't enter, begone"
Una cuchara|A spoon
Mr. Knight|Mr. Knight
Un espejo|A mirror
Una estatua|A statue
Un cetro|A sceptre
Un agujero en el muro|A hole in the wall
Una estatuilla|A figurine
TERRAZI|TERRAZI
Un libro|A book
Una salida que no se abre|An exit that does not open
Un dragón dormido|A sleeping dragon

El hueco por el que se cae a otro piso|The hole that drops to another floor
"¡Bébeme!"|"Drink me!"
Una espada|A sword
Una armadura|A suit of armour
Un escudo|A shield
Un yelmo|A helmet
El ordenador del hombre dormido|The sleeping man's computer
Los ganchos de la cámara de tortura|The hooks in the torture chamber
La escalera|The ladder
Una valla|A fence""".split("\n")


def adornos(es):
    out = ["| | Adorno | Piso |" if es else "| | Ornament | Floor |", "|---|---|---|"]
    for i, t in enumerate(ADORNOS):
        if t:
            ps = [p for p in range(128) if any(k == 0x2F + i for *_x, k in F.objetos(p))]
            out.append("| ![](%sobjetos/o%02X.png) | %s | %s |" % (im(es), 0x2F + i, t.split("|")[not es], "<br>".join(
                "[%d](%s#p%d), %s" % (num(p), "LA-TORRE.html" if es else "THE-TOWER.html", num(p), F.nombre_piso(p)) for p in ps)))
    return "\n".join(out)


def mensajes(es):
    from contenido_paginas import MENSAJES
    ts = {(b, a): "".join(chr(c) for c in t).strip() for b in (2, 3) for a, _c, _f, _i, _g, t in F.textos(b)}
    cab = "| Dirección | Original | Castellano |" if es else "| Address | Original | Spanish |"
    out = [cab, "|---|---|---|"]
    for b, a, tr in MENSAJES:
        out.append("| b%02X:%04X | %s | %s |" % (b, a, ts[(b, a)], tr))
    for k, tr in ((0x41, "Sin identificar"), (0x42, "ENVENENADO"), (0x43, "PARALIZADO"), (0x44, "ENVENENADO Y PARALIZADO")):
        out.append("| b0A:%04X | %s | %s |" % (0xAA80 + 32 * k, F.nombre_clase(k), tr))
    return "\n".join(out)


def main():
    from contenido_paginas import ES
    from contenido_paginas_en import EN
    for d, T, es in (("docs/es", ES, True), ("docs", EN, False)):
        os.makedirs(d, exist_ok=True)
        for n, t in T.items():
            for m, f in (("PISOS", pisos), ("HECHIZOS", hechizos), ("ENEMIGOS", enemigos), ("SONIDOS", sonidos), ("COFRES", cofres), ("MENSAJES", mensajes), ("ADORNOS", adornos)):
                if "{{%s}}" % m in t:
                    t = t.replace("{{%s}}" % m, f(es))
            assert "{{" not in t, n
            with open(os.path.join(d, n + ".md"), "w", encoding="utf-8", newline="\n") as fh:
                fh.write(t)
    print("paginas escritas")


if __name__ == "__main__":
    main()
