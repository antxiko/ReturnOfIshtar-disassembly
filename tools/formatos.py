"""Los formatos de los datos de The Return of Ishtar, leidos de la ROM: pisos, casillas, objetos, puertas, enemigos,
figuras, hechizos, letras, sprites y textos. Las direcciones son las del listado (bNN:XXXX). No dibuja: devuelve listas."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "returnofishtar.rom"), "rb") as _f:
    ROM = _f.read()


def trozo(b, a, n):
    """n bytes desde bNN:a; vale con la direccion de cualquiera de las dos ventanas."""
    o = b * 0x4000 + (a & 0x3FFF)
    return ROM[o:o + n]


def palabra(b, a):
    x = trozo(b, a, 2)
    return x[0] | x[1] << 8


def bcd(x):
    return int("%x" % x)


# ---------------------------------------------------------------- colores
def paleta(piso=None, donde=(2, 0xAAD0)):
    """Los 16 colores (azul, rojo, verde de 0 a 7) en RGB; el 10, el del tramo de 32 pisos (b02:AA87)."""
    x = trozo(*donde, 48)
    cs = [x[3 * i:3 * i + 3] for i in range(16)]
    if piso is not None:
        cs[10] = trozo(2, 0xAAA1 + 3 * (piso >> 5), 3)
    return [tuple(v * 255 // 7 for v in (c[1], c[2], c[0])) for c in cs]


PALETA_TITULO = (3, 0xB0A6)


def puntos(datos, ancho):
    """Bytes de dos puntos a filas de colores."""
    n = ancho // 2
    return [[v for b in datos[i:i + n] for v in (b >> 4, b & 15)] for i in range(0, len(datos), n)]


# ---------------------------------------------------------------- pisos
def bloques(piso):
    """16 filas de 32: True donde hay muro (b04:8000)."""
    x = trozo(4, 0x8000 + 64 * piso, 64)
    return [[bool(x[4 * f + c // 8] >> (7 - c % 8) & 1) for c in range(32)] for f in range(16)]


def objetos(piso):
    """[(x, y, clase)] en casillas (b03:80A0)."""
    a, out = palabra(3, 0x80A0 + 2 * piso), []
    while trozo(3, a, 1)[0] != 0x80:
        x, y, k = trozo(3, a, 3)                           # 4FA1: cada unidad son dos casillas
        out.append((2 * x, 2 * y, k))
        a += 3
    return out


def puertas(piso):
    """[(x, y, clase, x de llegada, y de llegada, piso de llegada)] (b0A:B320), en casillas."""
    a, out = palabra(10, 0xB320 + 2 * piso), []
    while trozo(10, a, 1)[0] != 0xFF:
        x, y, k, dx, dy, p = trozo(10, a, 6)
        out.append((2 * x, 2 * y, k, 2 * dx, 2 * dy, p - 1))
        a += 6
    return out


def enemigos(piso):
    """(grupos, lista): los grupos de dibujos que carga (linea de la VRAM, clase, lista) y los enemigos (x, y, clase)."""
    a, g, e = palabra(2, 0x8000 + 2 * piso), [], []
    while palabra(2, a) != 0xFFFF:
        g.append((palabra(2, a), trozo(2, a + 2, 1)[0], palabra(2, a + 3)))
        a += 5
    a += 2
    while palabra(2, a) != 0xFFFF:
        e.append(tuple(trozo(2, a, 3)))
        a += 3
    return g, e


def mapa(piso):
    """64 filas de 128 numeros de casilla, como los deja b00:4D10."""
    B = bloques(piso)
    M = [[0x0B] * 128 for _ in range(64)]

    def pon(f, c, y, x, v):
        M[4 * f + y][4 * c + x] = v
    for f in range(16):
        for c in range(32):
            if B[f][c]:
                for y in range(4):
                    for x in range(4):
                        pon(f, c, y, x, 0)
    for f in range(16):                                    # 53AB: el muro sin muro encima
        for c in range(32):
            if B[f][c] and not B[f - 1][c]:
                for x, v in enumerate((7, 10, 7, 10)):
                    pon(f, c, 0, x, v)
    for f in range(16):                                    # 535D: sin muro a la derecha
        for c in range(32):
            if B[f][c] and not B[f][(c + 1) % 32]:
                for y in range(4):
                    pon(f, c, y, 3, 1)
    for f in range(16):                                    # 530B: sin muro a la izquierda
        for c in range(32):
            if B[f][c] and not B[f][c - 1]:
                for y in range(4):
                    pon(f, c, y, 0, 4)

    def remate(col, aqui, arriba, nuevo):
        for f in range(16):
            for c in range(32):
                if M[4 * f][4 * c + col] == aqui and M[4 * f - 1][4 * c + col] == arriba:
                    M[4 * f][4 * c + col] = nuevo
    for r in ((0, 0, 4, 2), (3, 0, 1, 3), (3, 1, 0, 5), (0, 4, 0, 6), (3, 1, 11, 8), (0, 4, 11, 9)):
        remate(*r)
    for f in list(range(1, 16)) + [0]:                     # 520A: la cara del muro, en el suelo de debajo
        for c in range(32):
            if B[f - 1][c] and not B[f][c]:
                for y, fila in enumerate(((16, 13, 16, 13), (18, 15, 18, 15), (28, 33, 28, 33), (30, 35, 30, 35))):
                    for x, v in enumerate(fila):
                        pon(f, c, y, x, v)
    for col, aqui, arriba, vs in ((3, 0x0D, 1, (17, 19, 29, 31)), (0, 0x10, 4, (20, 21, 32, 34))):
        for f in range(16):
            for c in range(32):
                if M[4 * f][4 * c + col] == aqui and M[4 * f - 1][4 * c + col] == arriba:
                    for y, v in enumerate(vs):
                        pon(f, c, y, col, v)

    def sombra(aqui, izq, pon_):
        for f in range(16):
            for c in range(32):
                if M[4 * f][4 * c] == aqui and M[4 * f][4 * c - 1] == izq:
                    for (y, x), v in pon_.items():
                        pon(f, c, y, x, v)
    sombra(0x10, 5, {(0, 0): 12, (1, 0): 14, (2, 0): 24, (2, 1): 25, (3, 0): 26, (3, 1): 27})
    sombra(0x0B, 8, {(2, 0): 22, (2, 1): 22, (3, 0): 22, (3, 1): 22})
    sombra(0x0B, 1, {(y, x): 22 for y in range(4) for x in range(2)})
    sombra(0x0B, 0x11, {(0, 0): 22, (0, 1): 22, (1, 0): 22, (1, 1): 22, (2, 0): 22, (2, 1): 23, (3, 0): 23})
    formas, orden, primera = trozo(3, 0x8000, 160), trozo(0, 0x5040, 16), True
    for x0, y0, k in objetos(piso):                        # 4F51
        t = k & 0x7F
        if t < 0x21:
            q = [(y, x, formas[16 * (t - 0x17) + 4 * y + x]) for y in range(4) for x in range(4)]
        elif t < 0x2F:
            v = t - 0x21 + 0x4A
            q = [(1 if v >= 0x56 else 2, 2, v)]
        elif t == 0x47:
            q = [(i // 4, i % 4, v + 0x20) for i, v in enumerate(orden)]
        else:
            q = [(i // 4, i % 4, v + (0 if primera else 0x10)) for i, v in enumerate(orden)]
            primera = False
        for y, x, v in q:
            a = (y0 + y) * 128 + x0 + x
            if a < 0x2000:
                M[a // 128][a % 128] = v
    return M


def casillas(piso, destapa=True):
    """256 dibujos de 8 x 8 (32 bytes) del piso, como los carga b00:4B15; destapa: con las llaves, las cerraduras y los
    pasadizos a la vista (b01:91D7 a 929A)."""
    C = [bytes(32)] * 256

    def pon(n, b, a, cuantas):
        for k in range(cuantas):
            C[n + k] = trozo(b, a + 32 * k, 32)
    pon(0, 4, 0xA000, 32)
    n = 32
    for a, cuantas, veces in ((0xA400, 20, 1), (0xA540, 1, 8), (0xA780, 4, 1), (0xA800, 10, 1), (0xA940, 1, 9),
                              (0xAA60, 1, 2), (0xA000, 1, 3), (0xAB00, 7, 1)):
        for _ in range(veces):
            pon(n, 4, a, cuantas)
            n += cuantas
    esc = next((k & 0x7F for _, _, k in objetos(piso) if (k & 0x7F) >= 0x2F and (k & 0x7F) != 0x47), None)
    donde = (4, 0xAC00 + 512 * (esc - 0x2F)) if esc is not None and esc < 0x39 else (5, 0x8000 + 512 * ((esc or 0x39) - 0x39))
    if not destapa and piso in (0x50, 0x7D):
        for k in range(32):
            pon(0x5F + k, 4, 0xA160, 1)
    elif not destapa and piso == 0x70:
        for k in range(32):
            pon(0x5F + k, 4, palabra(0, 0x4C5D + 2 * (k % 16)), 1)
    else:
        pon(0x5F, *donde, 32)
    pon(0x7F, 5, 0x9C00, 32)
    C[0x9F] = trozo(4, 0xABE0, 32)
    if destapa:                                            # b01:929A y 92BF: de que color es cada cerradura y cada llave
        pon(0x34, 4, 0xA680, 8)
        pon(0x4B, 4, 0xA960, 13)
    return C


FORMA_PISO = (128, 64)


# ---------------------------------------------------------------- figuras
def nombre_clase(k):
    x = trozo(10, 0xAA80 + 32 * k, 32).decode("latin1")
    a, b = x[:16].strip(), x[16:].strip()
    return " ".join((a + " " + b).split())


def clase(k):
    """vida, vida que da a Gil y experiencia de la clase (b02:A816)."""
    x = trozo(2, 0xA816 + 6 * k, 6)
    return dict(vida=bcd(x[1]) * 100 + bcd(x[0]), da=bcd(x[3]) * 100 + bcd(x[2]), exp=x[4] | x[5] << 8)


def lista_dibujos(k):
    """[(banco, numero)] de los dibujos que se cargan para la clase, en orden."""
    lista = next(q for p in range(128) for _, c, q in enemigos(p)[0] if c == k)
    out = []
    while palabra(2, lista) != 0xFFFF:
        v = trozo(2, lista, 1)[0]
        if k < 0x2C:
            out.append((13, v - 0x80) if v >= 0x80 else (12, v))
        elif k < 0x3E:
            out.append((15, v - 0x80) if v >= 0x80 else (14, v))
        else:
            out.append((10, v))
        lista += 1
    return out


def dibujo_clase(k, n):
    """El dibujo n (de los cargados) de la clase, 16 filas de 16 colores, pasado por su paleta (b01:BBC8)."""
    b, v = lista_dibujos(k)[n]
    t = trozo(1, 0xBBC8 + 16 * k, 16)
    return [[t[c] for c in f] for f in puntos(trozo(b, 0x8000 + 128 * v, 128), 16)]


def figura(a):
    """Los cuatro trozos de una figura: arriba izquierda y derecha, abajo izquierda y derecha."""
    return tuple(trozo(2, a, 4))


BASE = {"vampiro": 0xA1DD, "slime": 0xA21D, "murcielago": 0xA27D, "serpiente": 0xA29D, "mago": 0xA2DD, "caballero": 0xA2FD}


def pasos_clase(k, rumbo=5):
    """[direcciones de figura] de un ciclo de la clase con ese rumbo, como lo hace b00:5745."""
    r = 16 * (rumbo >> 1)
    if k < 4:
        return [BASE["vampiro"] + r + 4 * p for p in range(4)]
    if k < 0x0C:
        return [BASE["slime"] + 4 * p for p in range(24)]
    if k < 0x10:
        return [BASE["murcielago"] + 4 * p for p in range(8)]
    if k < 0x14:
        return [BASE["serpiente"] + r + 4 * p for p in range(4)]
    if k < 0x1C:
        return [BASE["vampiro"]]                           # un solo dibujo: b00:57CC no lo avanza
    if k < 0x24:
        return [BASE["mago"] + 8 * (rumbo >> 1) + 4 * p for p in range(2)]
    if k < 0x2C:
        return [BASE["caballero"] + 4 * p for p in range(8 if k >= 0x29 else 4)]
    if k in (0x3B, 0x3C):
        return [BASE["caballero"] + 4 * p for p in range(2)]
    if k == 0x3D:
        return [BASE["caballero"] + 4 * p for p in range(4)]
    return [BASE["caballero"] + r + 4 * p for p in range(4)]


# ---------------------------------------------------------------- hechizos
LIBROS = (13, 11, 8, 9, 12, 11)


def nombre_hechizo(k):
    x = trozo(3, 0x94E2 + 32 * k, 32).decode("latin1")
    return " ".join((x[:16].strip() + " " + x[16:].strip()).split())


def gasto(k):
    return palabra(0, 0x4A4F + 2 * k)


def icono(k):
    """El dibujo del hechizo, 16 x 16 (b05:A000)."""
    return puntos(trozo(5, 0xA000 + 128 * k, 128), 16)


def nombre_piso(p):
    return " ".join(trozo(3, 0x8CE2 + 16 * p, 16).decode("latin1").split())


def musica_piso(p):
    return trozo(0, 0x49CF + p, 1)[0]


# ---------------------------------------------------------------- letras y textos
def letra(c):
    """8 filas de 8 bits (b0B:B280)."""
    return [[b >> (7 - x) & 1 for x in range(8)] for b in trozo(11, 0xB280 + 8 * c, 8)]


def textos(b):
    """[(direccion, columna, fila, color, fondo, bytes)] de los textos que van detras de un call."""
    rut = {2: 0xB84F, 3: 0xAE85}[b]
    x, out, i = trozo(b, 0x8000, 0x4000), [], 0
    while True:
        i = x.find(bytes([0xCD, rut & 255, rut >> 8]), i)
        if i < 0:
            return out
        z = x.index(b"\xFF", i + 7)
        out.append((0x8003 + i, x[i + 3], x[i + 4], x[i + 5], x[i + 6], x[i + 7:z]))
        i = z


def clave(piso, nombre):
    """Las tres letras de la clave de un piso para ese nombre (seis letras y las dos marcas de sexo): b02:B558."""
    t = trozo(2, 0xB82C, 32).decode()
    e, s = piso & 0x3F, sum(nombre) & 0xFF
    return t[e >> 2] + t[(e << 3 | s >> 5) & 31] + t[s & 31]


def palabra_de_paso(mp, experiencia, vida, nombre):
    """Las diez letras de la palabra de paso: b02:B6BF. vida, en BCD (centenas en el byte alto). De la suma
    de control solo entran los dos bits bajos: los otros cuatro los calcula (b02:B6F2) y no los guarda."""
    t = trozo(2, 0xB82C, 32).decode()
    s = sum(nombre) + mp % 256 + mp // 256 + experiencia % 256 + experiencia // 256
    hl = (vida << 4) & 0xFFFF
    l, h = hl >> 8, hl & 0xFF          # en la RAM va primero la parte alta
    s = (s + l + h) & 0xFF
    b = bytes([mp & 255, mp >> 8, experiencia & 255, experiencia >> 8, l, h, s << 6 & 0xC0])
    n = int.from_bytes(b, "big") >> 6
    return "".join(t[n >> (5 * (9 - k)) & 31] for k in range(10))
