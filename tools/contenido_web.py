"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui. Las cifras estan
medidas sobre los listados y tests/test_web.py comprueba que siguen siendo esas.
"""

NOMBRE = "The Return of Ishtar"
EDITOR = "Namcot"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/ReturnOfIshtar-disassembly"
SHA1 = "d17acc97bf2f853a5fff58da733e4cd53cdaa3ed"          # returnofishtar.rom

CODIGO = 39876
DATOS = 222268
RUTINAS = 2336
INSTRUCCIONES = 19202
COMENTARIOS = 10045


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>The Return of Ishtar</em> es una recreativa de Namco; esta versi&oacute;n para MSX2 la public&oacute; Namcot "
          "en 1988, en un cartucho de 256 KB. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo "
          "es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen de la ROM no se distribuye.",
    "en": "<em>The Return of Ishtar</em> is a Namco arcade game; this MSX2 version was published by Namcot in 1988 on a 256 KB "
          "cartridge. All rights in the game remain with their holders. This is preservation, study and documentation work, "
          "and the ROM image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="The Return of Ishtar - desensamblado comentado",
        claim="Ki y Gil bajan los 128 pisos de la torre con 64 hechizos en la mano. El cartucho entero, 256 KB, desmontado y "
              "comentado: los 128 planos con sus enemigos y a d&oacute;nde lleva cada puerta, qu&eacute; hace de verdad cada "
              "hechizo, los 65 enemigos, diez cofres escondidos, 122 llaves falsas y una palabra de paso que da 65.535 de MP. "
              "Todas las im&aacute;genes y los sonidos salen de leer la ROM o de ejecutarla.",
        ficha=["Namcot - <b>1988</b>", "MegaROM de <b>256 KB</b>", "<b>MSX2</b>", "Volcado <b>d17acc97...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada imagen sale de <b>leer la ROM</b> o de <b>ejecutarla</b> en un Z80 "
              "escrito en Python. Los 128 planos, montados desde los datos, son id&eacute;nticos a los que monta el cartucho en "
              "marcha.",
    ),
    "en": dict(
        titulo="The Return of Ishtar - commented disassembly",
        claim="Ki and Gil climb down the 128 floors of the tower with 64 spells at hand. The whole cartridge, 256 KB, taken "
              "apart and commented: all 128 maps with their enemies and where every door leads, what each spell really does, the "
              "65 enemies, ten hidden chests, 122 fake keys and a password worth 65,535 MP. Every picture and sound comes from "
              "reading the ROM or running it.",
        ficha=["Namcot - <b>1988</b>", "<b>256 KB</b> MegaROM", "<b>MSX2</b>", "Dump <b>d17acc97...</b>"],
        aviso="<b>There are no screenshots here.</b> Every picture comes from <b>reading the ROM</b> or <b>running it</b> on a "
              "Z80 written in Python. The 128 maps, put together from the data, are identical to the ones the running cartridge "
              "builds.",
    ),
}

PAGINAS = [
    [("THE-GAME.html", "LA-PARTIDA.html", "The game", "La partida",
      "controls for one or two players, life, MP, time, how Ki gets stronger, saving and the ending",
      "los mandos para uno o dos, la vida, la MP, el tiempo, c&oacute;mo se hace fuerte Ki, c&oacute;mo se guarda y el final"),
     ("THE-TOWER.html", "LA-TORRE.html", "The tower", "La torre",
      "the 128 floors, with their maps, their enemies and where every door leads",
      "los 128 pisos, con su plano, sus enemigos y a d&oacute;nde lleva cada puerta"),
     ("THE-SPELLS.html", "LOS-HECHIZOS.html", "The spells", "Los hechizos",
      "all 64: what they cost, when they are learned and what they really do",
      "los 64: lo que cuestan, cu&aacute;ndo se aprenden y lo que hacen de verdad"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "The enemies", "Los enemigos",
      "the 65 kinds, moving, with their life and what they are worth",
      "las 65 clases, en movimiento, con su vida y lo que dan"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "the story, the cast, the staff and every message, with their translation",
      "la historia, el reparto, el equipo y todos los mensajes, traducidos"),
     ("THE-SOUND.html", "EL-SONIDO.html", "The sound", "El sonido",
      "the 13 tunes and the 23 effects, in MP3", "las 13 m&uacute;sicas y los 23 efectos, en MP3")],
    [("SECRETS.html", "SECRETOS.html", "Secrets and leftovers", "Secretos y restos",
      "chests, fake keys and doors, the best password, spells that do nothing and bugs",
      "cofres, llaves y puertas falsas, la mejor palabra de paso, hechizos que no hacen nada y fallos")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the banks, how a floor fits in 64 bytes, the scrolling, the enemies and how to rebuild the ROM",
      "los bancos, c&oacute;mo cabe un piso en 64 bytes, el desplazamiento, los enemigos y c&oacute;mo rehacer la ROM")],
]

LOGOTIPO = "titulo.png"
VIEJAS = {}
