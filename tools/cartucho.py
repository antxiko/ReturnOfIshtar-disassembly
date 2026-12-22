"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 16 KB, 256 KB, 16 bancos. Registros: 0x67FF -> ventana 0x4000 y 0x77FF -> ventana 0x8000. Cada banco es
un modulo con el org de la ventana donde se ejecuta o se lee.
"""
TAM = 0x4000
BANCOS = list(range(16))
ORG = {0: 0x4000, 1: 0x8000, 2: 0x8000, 3: 0x8000, 4: 0x8000, 5: 0x8000, 6: 0x8000, 7: 0x8000,
       8: 0x4000, 9: 0x4000, 10: 0x8000, 11: 0x8000, 12: 0x8000, 13: 0x8000, 14: 0x8000, 15: 0x8000}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
REGISTRO = {0x67FF: 0x4000, 0x77FF: 0x8000}

# El banco que hay en una ventana si la rutina que salta no lo pone ella: modulo -> {ventana: banco}.
CASA = {"b00": {0x8000: 2}}

# (modulo, pc de la llamada) -> banco, donde la busqueda hacia atras no vale.
BANCO_A_MANO = {
    # `xor a / ld (marca),a / inc a / di / ld (77FF),a`: el banco 1
    ("b00", 0x647D): 1, ("b00", 0x6494): 1, ("b00", 0x64A6): 1, ("b00", 0x64B8): 1, ("b00", 0x64CF): 1,
}

# Rutinas que ponen un banco y vuelven con el puesto: (modulo, destino) -> {ventana: banco}
PONEN = {}

# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = [
    ("b01", 0xB4C2, 64),   # b01:8E94, segun A (menos de 0x40)
    ("b01", 0x9C54, 64),   # b01:98FC, segun (ix+5)
    ("b01", 0xA4F1, 64),   # b01:A03D, segun (ix+5)
]

DESPACHA = {}

# Rutinas de texto: modulo -> {rutina: bytes de cabecera}. Detras del call van la cabecera y un texto hasta un 0xFF.
CADENAS = {"b02": {0xB84F: 4}, "b03": {0xAE85: 4}}

CIEGOS_SIN_DESTINO = {}


if __name__ == "__main__":
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % MODULOS["b" + sys.argv[2].upper()][2])
