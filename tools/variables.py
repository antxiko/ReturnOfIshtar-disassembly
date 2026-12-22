"""Los nombres de lo que se sabe de la RAM de The Return of Ishtar, de las fichas a las que apuntan IX/IY, de los
parametros de las rutinas y de los modismos que se repiten. Lo usa tools/anota.py. Cada nombre sale de leer el codigo que
lo escribe y lo lee (las rutinas se citan en src/bNN.mano)."""

# Ficha de 0x20 bytes: Ki en 0xE426, Gil en 0xE446 y 21 enemigos desde 0xE466.
FICHA = {0x00: "vive", 0x01: "X, en casillas (0 a 127)", 0x02: "Y, en casillas (0 a 63)", 0x03: "columna en la ventana",
         0x04: "fila en la ventana", 0x05: "rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)", 0x06: "paso del dibujo",
         0x07: "estado", 0x08: "vida, BCD alto", 0x09: "vida, BCD bajo", 0x0A: "ya pintado", 0x0B: "clase",
         0x0C: "lo que pisa", 0x0D: "turno (0 a 3)", 0x0E: "despierto", 0x0F: "fuera de la ventana",
         0x10: "vida que da a Gil, BCD alto", 0x11: "vida que da a Gil, BCD bajo", 0x12: "experiencia, bajo",
         0x13: "experiencia, alto", 0x14: "rumbo cerrado", 0x15: "en el humo", 0x1C: "X guardada", 0x1D: "Y guardada",
         0x1E: "cuadros que faltan", 0x1F: "paso del dibujo"}
# Ficha de 0x10 bytes: los ocho sprites de los hechizos, desde 0xE8D1.
HECHIZO = {0x00: "en marcha", 0x01: "Y", 0x02: "X", 0x03: "dibujo", 0x04: "rumbo", 0x05: "hechizo", 0x06: "que trozo es",
           0x07: "paso", 0x08: "cuenta", 0x09: "quieto en su sitio", 0x0A: "cuadros quieto", 0x0B: "rumbo guardado"}
# Ficha de 0x23 bytes de cada voz del sonido: 0xED0B, 0xED2E, 0xED51 (musica), 0xED74 y 0xED97 (efectos).
VOZ = {0x00: "lo que le queda a la nota", 0x02: "por donde va (bajo)", 0x03: "por donde va (alto)",
       0x04: "a donde vuelve (bajo)", 0x05: "a donde vuelve (alto)", 0x06: "volumen, y fase de la envolvente en los bits 4 a 7",
       0x07: "registro del volumen", 0x08: "registro del tono", 0x09: "desafinado (alto)", 0x0A: "desafinado (bajo)",
       0x0B: "nivel de la envolvente", 0x0C: "nivel inicial", 0x0D: "ataque", 0x0E: "caida", 0x0F: "nivel en que se queda",
       0x10: "bajada sostenida", 0x11: "bajada al soltar", 0x12: "cuando suelta la nota", 0x13: "vibrato: espera",
       0x14: "vibrato: espera que queda", 0x15: "vibrato: cuadros por paso", 0x16: "vibrato: cuadros que quedan",
       0x17: "vibrato: paso (bajo)", 0x18: "vibrato: paso (alto)", 0x19: "vibrato: paso en curso (bajo)",
       0x1A: "vibrato: paso en curso (alto)", 0x1B: "vibrato: pasos por lado", 0x1C: "vibrato: pasos que quedan",
       0x1D: "periodo (bajo)", 0x1E: "periodo (alto)", 0x1F: "voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato",
       0x20: "la nota anterior", 0x21: "cuenta del fundido", 0x22: "bit 7: envolvente del PSG"}

VARIABLES = {}
for _b, _q in ((0xE426, "Ki"), (0xE446, "Gil")):
    for _k, _t in FICHA.items():
        VARIABLES[_b + _k] = "%s: %s" % (_q, _t)
VARIABLES.update({
    0xE300: "piso", 0xE301: "puntero del azar", 0xE302: "puntero del azar, alto", 0xE303: "la entrada ya ha acabado",
    0xE304: "tiempo de cada piso (128 x 2, BCD)", 0xE404: "See Status: se ve el tiempo", 0xE405: "nombre del jugador y sus dos marcas",
    0xE40B: "sexo del primer jugador", 0xE40C: "sexo del segundo", 0xE40D: "misma partida: no se repone la vida",
    0xE40E: "hechizo elegido", 0xE40F: "libros: hechizos aprendidos y elegido (6 x 2)", 0xE410: "libro 0: elegido",
    0xE411: "libro 1: aprendidos", 0xE413: "libro 2: aprendidos", 0xE415: "libro 3: aprendidos", 0xE417: "libro 4: aprendidos",
    0xE419: "libro 5: aprendidos", 0xE41B: "piso 0x7E sin enemigos", 0xE41C: "Duo Dimension: recargar el piso", 0xE41D: "libro abierto (0 a 5)",
    0xE41E: "piso de la demostracion", 0xE41F: "copia de la MP para la demostracion", 0xE421: "copia de la experiencia",
    0xE423: "copia de la vida maxima", 0xE425: "copia del piso",
    0xE426: "Ki: vive", 0xE427: "Ki: X, en casillas", 0xE428: "Ki: Y, en casillas", 0xE429: "Ki: columna en la ventana",
    0xE42A: "Ki: fila en la ventana", 0xE42B: "Ki: rumbo", 0xE42D: "Ki: el boton A", 0xE42E: "MP de Ki, la suya",
    0xE430: "ya pintado (Ki)", 0xE431: "clase de Ki (0x41)", 0xE433: "MP que le queda a Ki en el piso", 0xE435: "aguante del escudo (BCD alto)",
    0xE436: "aguante del escudo (BCD bajo)", 0xE437: "ficha del escudo", 0xE43B: "experiencia ganada en el piso",
    0xE444: "que ha pasado con Ki (9 sale, 0x0A muere)", 0xE445: "cuenta de la salida", 0xE44D: "Gil: espada en alto",
    0xE44E: "vida maxima de Gil (BCD)", 0xE451: "clase de Gil (0x42)", 0xE453: "vida de Gil (BCD, alto)", 0xE454: "vida de Gil (BCD, bajo)",
    0xE455: "Gil esta fuera de la ventana", 0xE464: "que ha pasado con Gil (0x0A muere)",
    0xE466: "los 21 enemigos (0x20 bytes cada uno)", 0xE467: "X del primer enemigo", 0xE4E6: "el quinto enemigo",
    0xE706: "ventana: X, en casillas", 0xE707: "ventana: Y, en casillas", 0xE708: "pagina que se ve (0 o 1)",
    0xE709: "orden del VDP: X de origen", 0xE70A: "X de origen, alto", 0xE70B: "Y de origen", 0xE70C: "Y de origen, alto",
    0xE70D: "X de destino", 0xE70F: "Y de destino", 0xE711: "ancho", 0xE713: "alto",
    0xE715: "rumbo que lleva Ki", 0xE716: "ya se ha puesto el primer adorno", 0xE717: "lo que da el mando: bit 4 A, bit 5 B",
    0xE718: "rumbo del mando de Ki", 0xE719: "rumbo del mando de Gil", 0xE71A: "hay cuadro nuevo que ensenar",
    0xE71B: "recorte a lo ancho", 0xE71C: "recorte a lo alto", 0xE71D: "las 8 casillas de debajo", 0xE721: "casilla 4 de debajo",
    0xE725: "la ventana se mueve", 0xE726: "X de destino guardada", 0xE728: "Y de destino guardada", 0xE72A: "se pinta un enemigo",
    0xE72B: "tabla de sprites del marcador", 0xE7AB: "el marcador, en letras", 0xE7AF: "el tiempo, en letras", 0xE7B1: "ultima cifra del tiempo",
    0xE7B2: "la vida, en letras", 0xE7B9: "menu de hechizos a la vista", 0xE7BA: "menu que pintar", 0xE7BB: "Y del cursor del menu",
    0xE7BC: "cuenta de cuadros", 0xE7BE: "color de la letra", 0xE7BF: "color del fondo", 0xE7C0: "color del fondo, a la derecha",
    0xE7C1: "un dibujo de 16 x 16 ya pasado a color", 0xE841: "la linea ya ha subido", 0xE842: "donde acaba el texto",
    0xE844: "Y de los dibujos de cada clase", 0xE8C6: "el dibujo es de un enemigo", 0xE8C7: "cuantos quedan por pintar", 0xE8C8: "saliendo del piso",
    0xE8C9: "puertas abiertas (8)", 0xE8D1: "los ocho sprites de los hechizos", 0xE9D1: "sprites de los hechizos, para la VRAM",
    0xE9F1: "el boton, antes", 0xE9F2: "el boton A", 0xE9F3: "banco puesto en 0x4000", 0xE9F5: "banco puesto en 0x8000",
    0xE9F7: "rumbo en que se mueve el fondo", 0xE9F8: "hay sprites de hechizos", 0xE9F9: "Thunder Bolt en marcha", 0xE9FA: "escudo en marcha",
    0xE9FB: "Big Burn: destello", 0xE9FC: "Heat Body: destello", 0xE9FD: "cuadros del segundo", 0xE9FE: "tiempo que queda (BCD, alto)",
    0xE9FF: "tiempo que queda (BCD, bajo)",
    0xEA00: "Shield", 0xEA01: "Reflect Spell I", 0xEA02: "Shield Redline", 0xEA03: "Reflect Spell II",
    0xEA04: "Shield Blueline", 0xEA05: "High Speed", 0xEA06: "Sleep", 0xEA07: "Silence: nadie la lee", 0xEA08: "Panic", 0xEA09: "Rock to Mud",
    0xEA0A: "Wizard Lock", 0xEA0B: "Identify Monster I", 0xEA0C: "Detect Monster", 0xEA0D: "Detect Monster ya hecho", 0xEA0E: "Detect Magic",
    0xEA0F: "Identify Monster II", 0xEA10: "Unseen servant", 0xEA11: "Time Stop",
    0xEA12: "disparo de un mago: Y", 0xEA13: "disparo de un mago: X", 0xEA14: "disparo de un mago: dibujo", 0xEA15: "disparo en marcha",
    0xEA16: "disparo: rumbo", 0xEA17: "disparo: de quien", 0xEA18: "disparo: paso", 0xEA19: "Identify Door", 0xEA1A: "Detect Key",
    0xEA1B: "Detect Key ya hecho", 0xEA1C: "Find Secret Passage", 0xEA1D: "Detect Magic Ladder", 0xEA1E: "cuadros del letrero", 0xEA1F: "Gil envenenado",
    0xEA20: "Gil paralizado", 0xEA21: "Rock Hold I", 0xEA22: "Rock Hold II", 0xEA23: "escudos anulados", 0xEA24: "Metamorphose", 0xEA25: "Blue Crystal Rod: nadie la lee",
    0xEA26: "cofre abierto", 0xEA27: "adorno cogido", 0xEA28: "el hombre del piso 0x58: paso", 0xEA29: "el: X, Y", 0xEA30: "su silla: X, Y",
    0xEA48: "el hombre del 0x58 se despierta", 0xEA49: "ya se ha sentado", 0xEA4A: "los cuatro bichos del piso 0x64",
    0xEACA: "rutina de texto en RAM, 1", 0xEAE9: "rutina de texto en RAM, 2", 0xEB08: "rutina de texto en RAM, 3", 0xEB27: "rutina de texto en RAM, 4",
    0xEAD1: "sus letras", 0xEAF0: "sus letras", 0xEAF6: "la palabra que se escribe", 0xEB0F: "el nombre del piso", 0xEB15: "la clave que se escribe",
    0xEB17: "las cifras de los puntos", 0xEB29: "puntos, BCD bajo",
    0xEB47: "palabra de paso de la partida (10 letras)", 0xEB51: "clave del piso (3 letras)", 0xEB54: "palabra de paso escrita", 0xEB5E: "clave escrita",
    0xEB61: "opcion del menu", 0xEB62: "teclado: fila", 0xEB63: "teclado: columna", 0xEB64: "letra del nombre", 0xEB65: "sexo elegido, izquierda",
    0xEB66: "sexo elegido, derecha", 0xEB67: "letra de la palabra", 0xEB68: "teclado: fila", 0xEB69: "teclado: columna", 0xEB6A: "piso elegido",
    0xEB6B: "letra de la clave", 0xEB6C: "teclado: fila", 0xEB6D: "teclado: columna", 0xEB6E: "Extrasensory Hearing", 0xEB6F: "llaves de Ki (8)", 0xEB70: "la segunda llave de Ki",
    0xEB77: "llaves de Gil (8)", 0xEB78: "la segunda llave de Gil", 0xEB7F: "marcas puestas", 0xEB80: "la barra", 0xEB81: "la barra, antes",
    0xEB82: "ultima opcion", 0xEB83: "ultima opcion", 0xEB84: "borrar la SRAM", 0xEB85: "no hay PAC", 0xEB86: "es el final",
    0xED00: "cuenta de la interrupcion", 0xED01: "velocidad del fundido", 0xED02: "efecto que se pide", 0xED03: "ya no hay efecto", 0xED04: "efecto en la segunda voz",
    0xED05: "efecto en la primera voz", 0xED08: "musica parada", 0xED09: "voz en curso, 0 los efectos", 0xED0A: "van los efectos", 0xED0B: "voz 1 de la musica",
    0xED2E: "voz 2 de la musica", 0xED51: "voz 3 de la musica", 0xED74: "voz 1 de los efectos", 0xED76: "por donde va", 0xED97: "voz 2 de los efectos", 0xED99: "por donde va",
    0xEDC2: "ruido de la musica", 0xEDC3: "mezclador", 0xEDC7: "voces ya apagadas", 0xEDBA: "lo que tapan los efectos", 0xEDBE: "registros de la musica", 0xEDC4: "volumenes de la musica",
    0xEDC8: "registros a cero", 0xEDD1: "instrumentos (6 bytes)", 0xEE19: "mezclador del efecto", 0xEE1A: "voz que se prepara", 0xEE1B: "musica", 0xEE1C: "periodos de las 12 notas",
    0xF012: "ya se ha jugado", 0xF013: "pantalla de la presentacion", 0xF014: "pasos que quedan de la demostracion", 0xF015: "ranura del PAC (0xFF: no hay)",
    0xF016: "ranura del cartucho", 0xF017: "ha caido por una trampa", 0xF018: "la interrupcion de arranque",
    0xFD9A: "H.KEYI", 0xFD9B: "a donde salta H.KEYI", 0xFD9F: "H.TIMI", 0xFDA0: "a donde salta H.TIMI", 0xFCC1: "EXPTBL", 0xFCAF: "SCRMOD",
    0xF3DB: "CLIKSW", 0xF3E0: "copia de R#1", 0xF3EB: "BDRCLR", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9", 0xFFF6: "copia de R#23",
    0x67FF: "mapper: ventana 0x4000", 0x77FF: "mapper: ventana 0x8000",
    0x4190: "PAC: la MP", 0x4192: "PAC: la experiencia", 0x4194: "PAC: la vida maxima", 0x4196: "PAC: el nombre", 0x4010: "PAC: las claves de los pisos",
})

BIOS = {0x0006: "RDVDP", 0x0024: "ENASLT", 0x005F: "CHGMOD", 0x0069: "CLRSPR", 0x00D5: "GTSTCK", 0x0138: "RSLREG", 0x0141: "SNSMAT", 0x015F: "EXTROM",
        0x016B: "BIGFIL"}

FICHA_IX = {0: FICHA, 1: HECHIZO, 6: VOZ, 7: FICHA}
FICHA_IY = {0: FICHA, 1: FICHA, 7: FICHA}
_CAS = {k: "casilla %d de debajo" % k for k in range(8)}
_PISO = {0: "X / 2", 1: "Y / 2", 2: "clase de puerta", 3: "a donde lleva: X", 4: "a donde lleva: Y", 5: "a que piso, mas 1"}
_TRIO = {0: "X", 1: "Y", 2: "clase"}
# (banco, desde, hasta, ficha de IX, ficha de IY)
RANGOS = [
    (0, 0x4406, 0x4447, _PISO, None), (0, 0x4947, 0x4965, _PISO, None), (0, 0x4B15, 0x4C5D, None, None), (0, 0x4D10, 0x4F6B, None, None),
    (0, 0x4F6B, 0x5050, _TRIO, None), (0, 0x5050, 0x53D9, None, None), (0, 0x5FF1, 0x6025, HECHIZO, None), (0, 0x6A21, 0x6B3B, FICHA, _CAS),
    (0, 0x6D30, 0x7156, FICHA, _CAS), (0, 0x7363, 0x74F1, None, None), (0, 0x75C5, 0x7680, None, None), (0, 0x767B, 0x7800, None, None), (0, 0x5B67, 0x5BE4, FICHA, None),
    (0, 0x7A48, 0x7A6A, _PISO, FICHA), (0, 0x780B, 0x7A48, _PISO, FICHA),
    (0, 0x7ABD, 0x7C06, {0: "piso", 1: "X de Ki", 2: "Y de Ki", 3: "X de Gil", 4: "Y de Gil", 5: "rumbo de los dos"}, None), (0, 0x7C06, 0x7D0F, None, None),
    (1, 0x8079, 0x80A4, None, None), (1, 0x80A4, 0x811D, _TRIO, FICHA), (1, 0x811D, 0x822E, {0: "Y de sus dibujos (bajo)", 1: "Y de sus dibujos (alto)", 2: "clase", 3: "lista de dibujos (bajo)", 4: "lista de dibujos (alto)"}, None),
    (1, 0x8250, 0x8902, FICHA, _CAS), (1, 0x8902, 0x8C09, FICHA, None), (1, 0x8FBE, 0x9002, None, FICHA), (1, 0x9038, 0x9089, None, None), (1, 0x90B0, 0x9176, FICHA, None),
    (1, 0x93DE, 0x970C, FICHA, HECHIZO), (1, 0x970C, 0x9C54, HECHIZO, FICHA), (1, 0x9EC1, 0x9F06, None, None), (1, 0xA6CC, 0xAA83, FICHA, None),
    (1, 0xACDE, 0xAD59, FICHA, None), (1, 0xAFFB, 0xB061, FICHA, None), (1, 0xB30A, 0xB33E, FICHA, None), (1, 0xB35E, 0xB3C7, _TRIO, None), (1, 0xB542, 0xB592, None, None),
    (2, 0xAA41, 0xAA87, FICHA, None), (2, 0xB1C6, 0xB239, FICHA, None),
]

PARAMS = {
    "wrtvdp": [("b", "R#%d")], "espera": [("hl", "%d.%d vueltas")], "toca_musica": [("a", "musica %d")], "pon_vram": [("de", "VRAM 0x1%02X%02X")],
}

MODISMOS = [
    [(r"rla", "sale un bit de A..."), (r"rl ([a-l])", "... y entra en {0}")],
    [(r"rl ([dehl])", "sale un bit de {0}..."), (r"rl ([dehl])", "... y entra en {0}")],
    [(r"srl ([hl])", "HL un bit a la derecha..."), (r"rr ([hl])", None)],
    [(r"sla ([hl])", "HL un bit a la izquierda..."), (r"rl ([hl])", None)],
    [(r"xor a", "0"), (r"sbc hl,(?:de|bc)", None)], [(r"or a", "sin acarreo"), (r"sbc hl,(?:de|bc)", None)],
    [(r"inc ix", "al siguiente"), (r"inc ix", None)],
    [(r"ld a,(?:0d8h|0c8h)", "Y por debajo de la pantalla"), (r"out \\(c\\),a", "a la VRAM")],
    [(r"ld a,0?0?([0-9a-f])h", "banco {0}"), (r"di", None), (r"ld \(077ffh\),a", "mapper: ventana 0x8000"), (r"ld \(0e9f5h\),a", "y lo que repone la interrupcion"), (r"ei", None)],
    [(r"ld a,0?0?([0-9a-f])h", "banco {0}"), (r"di", None), (r"ld \(077ffh\),a", "mapper: ventana 0x8000")],
    [(r"ld a,0?0?([0-9a-f])h", "banco {0}"), (r"ld \(077ffh\),a", "mapper: ventana 0x8000")],
    [(r"ld a,0?0?([0-9a-f])h", "banco {0}"), (r"ld \(067ffh\),a", "mapper: ventana 0x4000")],
    [(r"xor a", "banco 0"), (r"ld \(067ffh\),a", "vuelve a la ventana 0x4000")],
    [(r"ld a,0?0?([0-9a-f]+)h", "efecto 0x{0}"), (r"ld \(0ed02h\),a", "se pide")],
    [(r"ld a,0?0?([0-9a-f]+)h", "efecto 0x{0}"), (r"call pide_efecto", None)],
    [(r"ld a,0c9h", "un `ret`: sin interrupcion"), (r"ld \(0fd9fh\),a", "en H.TIMI")],
    [(r"ld a,0c3h", "un `jp`: vuelve la interrupcion"), (r"ld \(0fd9fh\),a", "en H.TIMI")],
    [(r"cp 00bh", "menos de 0x0B: muro"), (r"(?:ret|jr|jp) n?c.*", None)],
    [(r"cp 00bh", "menos de 0x0B: muro")],
    [(r"ld a,r", "el registro R: azar")],
    [(r"ld a,002h", "S#2"), (r"out \(099h\),a", None), (r"ld a,08fh", "R#15"), (r"out \(099h\),a", None), (r"in a,\(099h\)", "el estado")],
    [(r"xor a", "S#0"), (r"out \(09bh\),a", "R#44: 0"), (r"out \(09bh\),a", "R#45: a la derecha y abajo"), (r"ld a,098h", "LMMM con TIMP: el color 0 no se copia"), (r"out \(09bh\),a", "en marcha")],
    [(r"xor a", "0"), (r"out \(09bh\),a", "R#44: 0"), (r"out \(09bh\),a", "R#45: a la derecha y abajo"), (r"ld a,0d0h", "HMMM: copia rapida"), (r"out \(09bh\),a", "en marcha")],
    [(r"xor a", "0"), (r"out \(09bh\),a", "R#45: a la derecha y abajo"), (r"ld a,0f0h", "HMMC: del Z80 a la VRAM"), (r"out \(09bh\),a", "en marcha"), (r"ld a,0ach", "R#17 = 44, sin avanzar")],
    [(r"ld c,099h", "el puerto de control del VDP"), (r"ld a,d", "los dos bits altos de la direccion"), (r"rlca", None), (r"rlca", None), (r"and 003h", None), (r"out \(099h\),a", None), (r"ld a,08eh", "R#14"), (r"out \(099h\),a", None), (r"out \(c\),e", "la baja"), (r"res 7,d", None), (r"set 6,d", "para escribir"), (r"out \(c\),d", "y la alta"), (r"dec c", "queda el puerto de datos")],
    [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8"), (r"add a,a", "x16")],
    [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8: puntos")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16"), (r"add hl,hl", "x32")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8")],
    [(r"add a,a", "x2"), (r"add a,a", "x4")],
    [(r"add hl,hl", "x2")],
    [(r"add a,a", "x2")],
    [(r"srl h", "Y x 128..."), (r"rr l", None), (r"add hl,(bc|de)", "... + X"), (r"ld (?:bc|de),0c000h", "el mapa del piso"), (r"add hl,(bc|de)", None)],
    [(r"rra", "la cifra alta"), (r"rra", None), (r"rra", None), (r"rra", None), (r"and 00fh", None)],
    [(r"add a,030h", "a ASCII")],
    [(r"ld a,0d8h", "Y = 0xD8: fuera de la vista")],
    [(r"ld \(i[xy]\+0?([0-9a-f]+)h\),0d8h", "Y = 0xD8: fuera de la vista")],
    [(r"(?:sub|sbc a),(?:[a-z]|\S+)", None), (r"daa", "en BCD")],
    [(r"daa", "en BCD")],
    [(r"ld a,00fh", "R15 del PSG"), (r"out \(0a0h\),a", None), (r"ld a,08fh", "mando 1"), (r"out \(0a1h\),a", None), (r"ld a,00eh", "R14"), (r"out \(0a0h\),a", None), (r"in a,\(0a2h\)", "el mando")],
    [(r"ld a,0cfh", "mando 2"), (r"out \(0a1h\),a", None), (r"ld a,00eh", "R14"), (r"out \(0a0h\),a", None), (r"in a,\(0a2h\)", "el mando")],
    [(r"in a,\(0aah\)", "PPI, puerto C"), (r"and 0f0h", "sin la fila"), (r"add a,(\S+)", "la fila del teclado"), (r"out \(0aah\),a", None), (r"in a,\(0a9h\)", "sus ocho teclas")],
    [(r"ld a,l", "¿HL = 0?"), (r"or h", None)], [(r"ld a,h", "¿HL = 0?"), (r"or l", None)], [(r"ld a,b", "¿BC = 0?"), (r"or c", None)], [(r"ld a,d", "¿DE = 0?"), (r"or e", None)],
    [(r"ex de,hl", None), (r"ld de,0e8d1h", "los ocho sprites de los hechizos"), (r"or a", None), (r"sbc hl,de", "su desplazamiento"), (r"ld de,07550h", "la tabla de colores de los sprites"), (r"add hl,de", None), (r"ex de,hl", None)],
    [(r"ld a,0?([0-9a-f]+)h", "color {0}"), (r"ld b,010h", "16 lineas")],
    [(r"cp 040h", "¿pasa del borde?"), (r"(?:ret|jr) c.*", None), (r"(?:sub 040h|ld [ha],000h|xor a)", "da la vuelta: 64 casillas de alto")],
    [(r"cp 080h", "¿pasa del borde?"), (r"(?:ret|jr) c.*", None), (r"(?:sub 080h|ld l,000h|xor a)", "da la vuelta: 128 casillas de ancho")],
    [(r"and 00fh", "0 a 15")],
]
VARIABLES_TRAMO = []
BITS = {0xE717: (None, None, None, None, "el boton A", "el boton B"), 0xE9F1: (None, None, None, None, "el boton, antes")}
VDP_ORDEN = {32: "X de origen", 33: "su bit alto", 34: "Y de origen", 35: "la pagina de origen", 36: "X de destino",
             37: "su bit alto", 38: "Y de destino", 39: "la pagina de destino", 40: "ancho", 41: "su bit alto", 42: "alto",
             43: "su bit alto", 44: "el color o el primer dato", 45: "hacia la derecha y abajo", 46: "la orden"}
