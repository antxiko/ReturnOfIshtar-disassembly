"""Los textos de las paginas en castellano (en ingles, tools/contenido_paginas_en.py). Las marcas {{...}} las rellena
tools/paginas_web.py con los datos de la ROM. `rutina` (bNN:XXXX) es el nombre de una rutina del listado y donde esta."""
import contenido_web as W


def cifras(es):
    def mil(n):
        return f"{n:,}".replace(",", "." if es else ",")
    return dict(cod=mil(W.CODIGO), dat=mil(W.DATOS), ins=mil(W.INSTRUCCIONES), com=mil(W.COMENTARIOS),
                pct=W.densidad("es" if es else "en"), rut=mil(W.RUTINAS), sha=W.SHA1)


PREMIO = {0x40: ("sube la vida máxima de Gil a 100, si tenía menos", "raises Gil's maximum life to 100 if he had less"),
          0x41: ("sube la MP de Ki a 800, si tenía menos", "raises Ki's MP to 800 if she had less"),
          0x42: ("sube la vida máxima de Gil a 400, si tenía menos", "raises Gil's maximum life to 400 if he had less"),
          0x43: ("sube la MP de Ki a 2.500, si tenía menos", "raises Ki's MP to 2,500 if she had less")}

MENSAJES = [
    (3, 0x9D2D, "PRESENTA"), (3, 0xB124, "Elige el tipo de partida"), (3, 0xB143, "PARTIDA NUEVA"),
    (3, 0xB153, "SEGUIR LA ÚLTIMA PARTIDA"), (3, 0xB16D, "SEGUIR CON PALABRA DE PASO"), (3, 0xB1B1, "BORRAR LA SRAM"),
    (3, 0xB234, "¿BORRAR LA SRAM?"), (3, 0xB24A, "NO"), (3, 0xB254, "SÍ"), (3, 0xB18E, "CRÉDITOS 00"),
    (3, 0xB499, "Escribe tu nombre"), (3, 0xB64A, "Elige tu sexo"), (3, 0xB668, "HOMBRE   HOMBRE"),
    (3, 0xB682, "MUJER   MUJER"), (3, 0xB304, "Escribe la palabra de paso"), (3, 0xB72E, "Elige y pulsa el botón"),
    (2, 0xB24F, "Elige el piso donde empezar"), (2, 0xB329, "Escribe la clave del piso"), (2, 0xB521, "EL PISO SIGUIENTE ES"),
    (2, 0xB538, "Y SU CLAVE ES"), (2, 0xAB08, "DEMOSTRACIÓN"), (2, 0xAB35, "¡HALA!"), (2, 0xAB47, "¡UNA RAMPA!"),
    (2, 0xAB5D, "GRACIAS"), (2, 0xB671, "FIN DE LA PARTIDA"), (2, 0xB682, "TU ÚLTIMA PALABRA DE PASO ERA"),
    (2, 0xB0FE, "¡¡ENHORABUENA!!"), (2, 0xB117, "HAS VUELTO DE"), (2, 0xB130, "LA TORRE DE DRUAGA"),
    (2, 0xB14B, "CON LA VARA DE CRISTAL AZUL"), (2, 0xB16C, "EL JUEGO HA TERMINADO"), (2, 0xB184, "GRACIAS DE PARTE DE"),
    (2, 0xB19A, "CREADORES DE DIVERSIÓN"), (2, 0xAE5C, "en el papel de KI"), (2, 0xAE6F, "en el papel de GIL"),
    (2, 0xAE82, "MP de KI: 000000 puntos")]

HISTORIA = """GIL the Golden Knight went to the tower to defeat DRUAGA. There are many monsters waiting there, as well as
traps. But GIL overcoees the obstacles courageously. The Goddess ISHTAR saw GIL fighting and compassionately provides GIL with
powers to defeat DRUAGA. And GIL fights on with the help of the shinning Blue Crystal Rod to defeat DRUAGA and to seal DRUAGA's
magic power with The Ruby Mace.

Because DRUAGA's magic was dispelled, GIL's lover KI could return to human form. And the tower which was restored by DRUAGA's
magic power, returned ruins again, so the exit could not be found. The original resident of the tower, QUOX Dragon, went back to
his dwelling because DRUAGA's magic was dispelled. But other monsters lost the power that controlled them and became more fierce,
and kept on wanderring inside the tower.

Although they had defeated DRUAGA, the world was still sealed in darkness. To save the world, GIL and KI must take out the Blue
Crystal Rod, which is the center of the power of Goddess ISHTAR safely out of the tower. The world is waiting for " The Return
of ISHTAR "."""

HISTORIA_ES = """GIL, el Caballero Dorado, fue a la torre a derrotar a DRUAGA. Allí esperan muchos monstruos y muchas trampas,
pero GIL supera los obstáculos con valor. La diosa ISHTAR lo vio luchar y, compadecida, le da poderes para vencer a DRUAGA. Y GIL
sigue luchando, con la ayuda de la reluciente vara de cristal azul, para derrotar a DRUAGA y sellar su magia con la maza de rubí.

Al deshacerse la magia de DRUAGA, KI, la amada de GIL, pudo volver a su forma humana. Y la torre, que la magia de DRUAGA había
levantado de nuevo, volvió a ser una ruina, así que no había forma de encontrar la salida. El primer habitante de la torre, el
dragón QUOX, volvió a su guarida. Pero los demás monstruos perdieron el poder que los dominaba, se hicieron más feroces y
siguieron vagando por la torre.

Aunque habían derrotado a DRUAGA, el mundo seguía sumido en la oscuridad. Para salvarlo, GIL y KI tienen que sacar a salvo de la
torre la vara de cristal azul, que es el centro del poder de la diosa ISHTAR. El mundo espera "El regreso de ISHTAR"."""


def cita(t):
    return "\n".join("> " + ln if ln else ">" for ln in t.split("\n"))


ES = {}

ES["LA-PARTIDA"] = """# La partida

[![El título](../imagenes/titulo.png)](../imagenes/titulo.png)

Gil ha vencido a Druaga y Ki vuelve a tener forma humana. Falta bajar: están en lo alto de una torre de 128 pisos, y hay que sacar
de ella la vara de cristal azul. Ki lanza hechizos y Gil pelea con la espada. Pueden jugar dos, o uno solo con los dos mandos.

![Ki coge la vara y empieza la bajada](../imagenes/juego/vara.gif)

## Los mandos

| | Ki | Gil |
|---|---|---|
| moverse | mando 1, o los cursores | mando 2, o W, X, A y D |
| lanzar el hechizo elegido | botón 1, o la barra | - |
| elegir hechizo | botón 2, o M o N, y las direcciones | - |
| pausa | F1 | F1 |

Los lee `mandos` (b02:AFC6). Con el botón 2 apretado Ki se para y sale el menú: arriba y abajo cambian de libro, derecha e
izquierda de hechizo. El hechizo sale **al soltar** el botón 1. Gil no tiene botón: saca la espada solo cuando hay un enemigo a
unas seis casillas (`espada`, b01:9390).

La pantalla sigue siempre a Ki. Si Gil se queda fuera no puede andar, pero tampoco le puede pasar nada.

![Ki](../imagenes/ki.gif)
![Gil](../imagenes/gil.gif)
![Gil con la espada](../imagenes/gil_espada.gif)

## Cómo se muere

- **Ki muere en cuanto un enemigo la toca**, salvo que lleve el escudo de Protection. Es a quien hay que cuidar.
- **Gil tiene vida.** Al chocar con un enemigo le quita 12 y él pierde lo que al enemigo le quedaba menos 1, pero nunca más de
  **12**. Con Shield son 6 como mucho; con Shield Redline, 4; con Shield Blueline, 3 (`toca_dano`, b01:9557).
- Cuando Gil mata a un enemigo **recupera vida**: la columna "Da a Gil" de [LOS ENEMIGOS](LOS-ENEMIGOS.html).
- Los fuegos fatuos y el Land Archin matan a Gil con solo tocarlo.

![Gil en el coliseo](../imagenes/juego/pelea.gif)

## La MP de Ki

Ki empieza con 7 de MP. Cada hechizo tiene un precio, y **solo está en el menú si la MP que queda es al menos el doble** de lo que
cuesta (`aprendidos`, b02:AE9B): según se gasta, los más caros desaparecen. La MP gastada no vuelve al cambiar de piso; vuelve en
la partida siguiente.

La experiencia no sirve de nada hasta que se acaba la partida. Entonces, si la que se ha ganado llega a **cuatro veces la MP** de
Ki, su MP sube la mitad (3.000 como mucho) y la vida máxima de Gil sube lo mismo, con un tope de 99 cada vez y de 999 en total
(`muertos`, b02:B5AE). Si no llega, no sube nada, pero la experiencia se guarda para la siguiente. Es decir: hay que morir para
mejorar.

Y no todos los enemigos dan experiencia: la de uno solo cuenta si es **mayor que la MP de Ki dividida entre 256**
(`gana_experiencia`, b01:8057). Con 6.000 de MP, un enemigo de 23 o menos no da nada.

## El tiempo

Cada piso tiene 120 de tiempo, y cada unidad dura 80 cuadros. Con See Status se ve. Cuando quedan 29 suena un aviso, y al llegar a
cero empiezan a salir **fuegos fatuos**, que atraviesan los muros y van a por Ki (`fuegos`, b02:B1C6). En el piso 25 no salen. Al
irse, el piso guarda el tiempo que quedaba más 10: volver a él no lo repone.

## Las puertas

Para abrir una puerta hace falta la llave de su color, y cada uno abre con las suyas. Se cambia de piso cuando **los dos** están en
la misma puerta abierta. Al cruzar, el juego dice el nombre del piso siguiente y su clave.

## Seguir otro día

- La **palabra de paso** de diez letras guarda la MP, la experiencia y la vida máxima.
- La **clave** de tres letras de cada piso deja empezar en él.
- Las dos dependen del nombre que se escribe al empezar. También del sexo de cada jugador, que no cambia nada más.
- Si hay un **PAC de Panasonic** en cualquier ranura, el juego lo encuentra solo y lo guarda todo ahí: la última partida y los pisos
  en que ya se ha estado, que dejan de pedir clave (`pac_busca`, b02:BCD6).

![El menú](../imagenes/juego/menu_juego.png)
![Los nombres](../imagenes/juego/menu_nombre.png)
![El sexo](../imagenes/juego/menu_sexo.png)
![La palabra de paso](../imagenes/juego/menu_palabra.png)
![El piso donde empezar](../imagenes/juego/menu_piso.png)
![La clave del piso](../imagenes/juego/menu_clave.png)
![Fin de la partida](../imagenes/juego/game_over.png)

## El final

En el piso 2 no hay ninguna llave para la última puerta: Gil la recibe al morir los ocho Akynd Knight, o si Ki lanza Duo Dimension.
Fuera esperan el puente y el foso, y después la felicitación, un repaso de 27 pisos y la puntuación, que es la MP de Ki.

![La puerta principal](../imagenes/juego/puerta_principal.png)
![La felicitación](../imagenes/juego/final_texto.png)
![El repaso de los pisos](../imagenes/juego/final_pisos.gif)
![La pantalla final](../imagenes/juego/final_fin.png)

Para rodar el final se ha empezado en el piso 2 y se ha cruzado la última puerta desde la memoria.
"""

ES["LA-TORRE"] = """# La torre

Los 128 pisos, de arriba abajo, con el número que les da el juego. Cada plano es **idéntico, casilla a casilla, al que monta el
cartucho**, y al pulsarlo se abre entero, a su tamaño (1.024 x 512 puntos). Las llaves y las cerraduras se ven con su color, como
con Detect Key e Identify Door; en el juego, sin esos hechizos, son todas iguales. Los enemigos están donde empiezan; los magos no
tienen sitio fijo, y salen dibujados en la esquina.

El piso da la vuelta: por la derecha se sale a la izquierda, y por abajo, arriba.

- **Puertas**: el color de la llave y a qué piso llevan. Las falsas no llevan a ninguno.
- **Llaves falsas**: se cogen y suenan, pero no abren nada. Las escondidas están dentro de un muro.
- **Clave**: la de ese piso para dos jugadores que se llamen AAA y AAA y elijan MALE. Se escribe en "Password game continue".

{{PISOS}}
"""

ES["LOS-HECHIZOS"] = """# Los hechizos

Son 64, en seis libros. **Gasta** es la MP que cuesta cada uno y **Con MP**, la que hay que tener para que salga en el menú. Como
mucho puede haber cuatro disparos a la vez. Lo que hacen está leído en la rutina de cada uno (la tabla `HECHIZOS`, b01:B4C2), no en
su nombre: **tres no hacen nada** y alguno hace otra cosa.

Los GIF están jugados en el cartucho, con el piso, el hechizo y la MP puestos en la memoria.

{{HECHIZOS}}
"""

ES["LOS-ENEMIGOS"] = """# Los enemigos

Las 65 clases que lleva el cartucho salen todas. En los 128 pisos hay 1.638 enemigos.

- **Vampiros**: dan dos pasos hacia Gil, se paran y vuelven a empezar.
- **Slimes**: a saltos. Los de más vida, del Blue en adelante, a veces **escupen** en vez de saltar, con el mismo efecto que un mago.
- **Murciélagos**: Gil solo los hiere cuando están posados. **Serpientes** (el juego escribe "Sneak"): solo si Gil está quieto.
- **Oozes**: casi quietos. Se mueven una de cada diez veces.
- **Magos**: no están en ningún sitio hasta que aparecen al lado de Gil, mirándolo, disparan y se van. Lo que hace cada disparo:
  Mage, 10 de vida; Sorcerer, 10 y veneno; Druid, 10 y se lleva los escudos; Wizard, 10 y parálisis; Hyper Mage, 50 de vida
  **máxima**; Hyper Sorcerer, 50, veneno y parálisis; Hyper Druid, 50 y los escudos; Hyper Wizard, 250. Los disparos de los cuatro
  Hyper atraviesan los muros (`disparo_da`, b01:9F5D).
- **Ropers**: dormidos hasta que Gil pasa a menos de ocho casillas. Los tres Super Roper están despiertos desde el principio.
- **Caballeros y hombres lagarto**: cierran el paso a Gil. Los más rápidos son los dos Mirror Knight.
- **Land Archin**: quieto hasta que Gil se acerca. Solo lo matan Big Burn y Death Spell.
- **Fuegos fatuos**: salen cuando se acaba el tiempo, y ya están desde el principio en los pisos 31, 24, 22 y 5.
- **Akynd Knight**: ocho en el piso 2, con 2.490 de vida. Ningún hechizo de ataque los mata: hace falta la espada de Gil.

La experiencia es la de cada uno; cuándo cuenta, en [LA PARTIDA](LA-PARTIDA.html).

{{ENEMIGOS}}
"""

ES["EL-SONIDO"] = """# El sonido

Trece músicas y 23 efectos, para el chip de sonido del propio MSX. Los MP3 salen de **ejecutar el motor del cartucho** (banco 6) y
sintetizar lo que escribe; las que dan vueltas llevan dos y se apagan. Hay **una música y diez efectos que el juego no pide
nunca**.

{{SONIDOS}}
"""

ES["SECRETOS"] = """# Secretos y restos

## Diez cofres escondidos

![El cofre del piso 125](../imagenes/juego/cofre.gif)

Hay un cofre en diez pisos. Para abrirlo, Ki tiene que ponerse debajo **con la Blue Crystal Rod elegida en el menú y el botón 1
apretado** (`abre_cofre`, b01:8E00). No gasta MP, y se puede abrir cada vez que se entra en el piso.

![Un cofre](../imagenes/objetos/o47.png)
![Abierto](../imagenes/objetos/cofre_abierto.png)

{{COFRES}}

## La mejor palabra de paso

Con los nombres **AAA** y **AAA** y los dos **MALE**, la palabra **ZZZ455892Q** da 65.535 de MP y 999 de vida, lo más que cabe. Y con
la clave **IS3** se empieza en el piso 2, ENTRANT HALL, el último antes de la salida.

La clave de cada piso depende solo del número de piso **módulo 64**: la del 128 abre también el 64, y la del 66 abre el 2
(`clave_piso`, b02:B558). Quien llega a DORMITORY ya tiene la de ENTRANT HALL.

## Un fallo que afloja la palabra de paso

La palabra lleva una suma de control para que no valga la de otro. El juego calcula seis bits, pero cuatro **no los guarda**: los deja
en un registro y sigue (`cifra`, b02:B6BF; pasa en b02:B6F4). Solo quedan dos, y por eso la palabra de una partida vale para **uno de
cada cuatro nombres**.

## 122 llaves falsas y cinco escondidas

Hay 122 llaves que se cogen, suenan y no abren nada (`coge_llave`, b00:6A21). A la vista son iguales que las buenas; con **Detect
Key** las buenas enseñan su color y las falsas no cambian.

![Una llave falsa](../imagenes/objetos/o21.png)
![Una buena, con Detect Key](../imagenes/objetos/o23.png)

Y otras cinco están **dentro de un muro**, en los pisos 117, 83 (dos), 49 y 5. Salen con Detect Monster, y la del 5, con Detect Key.

## 88 puertas falsas

No llevan a ningún sitio. **Find Trap Door** las delata:

![Una puerta](../imagenes/objetos/o18.png)
![Una puerta falsa, descubierta](../imagenes/objetos/puerta_falsa.png)

La puerta del piso 40 sale también como falsa, aunque lleva al 50.

## El hombre dormido

![DEAD END](../imagenes/juego/hombre58.gif)

En el piso 40, **DEAD END**, no hay ninguna salida por delante, solo un hombre dormido en una silla junto a un ordenador. Si Ki se le
acerca con la Blue Crystal Rod elegida y aprieta el botón, se despierta, se sienta a la máquina, el juego dice THANK YOU y los dos
aparecen en el piso 38 (`hombre58`, b01:82BD). El hombre y su silla ocupan ellos solos 84 dibujos.

## Lo que coge Gil

Si Gil se acerca a seis de los adornos de la torre, desaparecen (`coge_adorno`, b01:8CE0). Tres salen caros:

| Piso | Qué es | Qué pasa |
|---|---|---|
| 114, KITCHEN | una cuchara | nada |
| 75, TROPHY ROOM | un cetro | parálisis |
| 71, ALCHEMIST'S ROOM | una estatuilla | veneno y parálisis |
| 68, LIBRARY | un libro | nada |
| 47, LABORATORY | una botella, "DRINK ME!" | **400 menos de vida máxima** (si no los tiene, se queda en 15) |
| 10, STABLE | una valla | nada |

![DRINK ME!](../imagenes/juego/bebe.gif)

## Hechizos que no hacen nada

- **Neutralize Spell I**, **Neutralize Spell II** y **First Aid** apuntan a la rutina que solo vuelve (`sin_efecto`, b01:B474).
  Gastan la MP igual: 9, 142 y 96.
- **Smoke Screen** marca a los caballeros que toca para que se confundan, pero la rutina que los confunde comprueba que el hechizo
  elegido sea ese mirando **el número del libro**, que va de 0 a 5, en vez del número del hechizo, que es el 27. No coincide nunca:
  les quita la marca y ya está (`pon_rumbo_humo`, b07:AF6C).
- **Silence** pone una marca que no lee nadie. Lo único que hace es deshacer el Wizard Lock.

## La puerta sin cerradura que gasta una llave

En el piso 110 y en las celdas de los pisos 18 a 15 hay puertas sin cerradura, que no piden llave. Pero si Ki entra en una mientras Gil
lleva la llave roja, **Gil la pierde**: el juego busca la llave número 9 de Ki, que no existe, y cae en la primera de Gil
(`abre_puerta`, b00:781C).

## Los adornos

{{ADORNOS}}

El dragón del piso 52 duerme y no se despierta nunca: es parte del suelo. En el almacén de arneses (piso 28) hay cuatro bichos que
se mueven en la pared:

![Los bichos](../imagenes/juego/figuras64.gif)

## Restos

- **CREDIT 00**, al pie del menú: un recuerdo del recreativo. No hay monedas.
- Una música y diez efectos que nadie pide, en [EL SONIDO](EL-SONIDO.html).
- Una rutina que pedía un efecto **con prioridad**, para que no se pisaran, y a la que no llama nadie (b06:8152).
- Un fallo del motor de sonido: al acabar un efecto, las tres voces quedan un cuadro a volumen 13, porque en vez del volumen se guarda
  un trozo de una dirección (b06:85AE).
- La tabla de letras de las claves acaba en "JN<", tres que no se usan.
- El juego escribe mal varias palabras: JEWELY, ALTER, VESTIBLUE, CHARIOT HANGER y, en la historia, "overcoees", "shinning" y
  "wanderring".
- Hay otro volcado, marcado [a], que es este mismo con 17 bytes cambiados: si el ordenador es un **MSX turbo R**, pone en marcha su
  procesador rápido antes de empezar.
"""

ES["LOS-TEXTOS"] = """# Los textos

El cartucho está en inglés. Aquí está todo lo que dice, con su traducción; los nombres de los pisos, los hechizos y los enemigos están
traducidos en [LA TORRE](LA-TORRE.html), [LOS HECHIZOS](LOS-HECHIZOS.html) y [LOS ENEMIGOS](LOS-ENEMIGOS.html).

## La presentación

![La presentación](../imagenes/juego/presenta.gif)

Mientras no se pulsa nada pasan, subiendo línea a línea, la historia, el reparto y el equipo, con una demostración detrás de cada uno.
La primera se juega en el piso donde se quedó la partida; las otras dos, en el 76 y en el 52.

## La historia

""" + cita(HISTORIA_ES) + """

El original:

""" + cita(HISTORIA) + """

[![La historia](../imagenes/historia.png)](../imagenes/historia.png)

## El reparto y el equipo

El reparto nombra a todos los enemigos. En el equipo hay dos: el del recreativo y el de esta versión para MSX, donde TIPPER HIRAKAWA
firma el programa e YK-2 el de la música. El Akynd Knight, el último enemigo, lleva el apodo de quien programó el recreativo, THOMAS
AKYND KNIGHT.

[![El reparto](../imagenes/reparto.png)](../imagenes/reparto.png)
[![El equipo](../imagenes/equipo.png)](../imagenes/equipo.png)

## Los mensajes

{{MENSAJES}}
"""

ES["POR-DENTRO"] = """# Por dentro

## Rehacer la ROM

La imagen del cartucho no se distribuye. Con la tuya en la raíz como `returnofishtar.rom` (sha1 `%(sha)s`), `make` traza el código,
escribe los listados, los ensambla con pasmo y comprueba que los 16 bancos vuelven a dar el fichero **byte a byte**. `make test`
compara además los 128 planos, los dibujos de los enemigos y las claves con lo que hace el cartucho en un emulador propio.

| | |
|---|---|
| Código | %(cod)s bytes, en seis de los 16 bancos |
| Datos | %(dat)s bytes, todos con nombre |
| Instrucciones | %(ins)s, de ellas %(com)s comentadas (%(pct)s %%) |
| Rutinas y etiquetas | %(rut)s |

## Los bancos

MegaROM ASCII de 16 KB. Escribir en 0x67FF cambia lo que se ve en 0x4000, y en 0x77FF, lo de 0x8000. El banco 0 está siempre en
0x4000, salvo mientras otro banco trae datos a esa ventana.

| Banco | Qué lleva |
|---|---|
| 0 | arranque, interrupción, bucle del piso, desplazamiento, movimiento y dibujo |
| 1 | hechizos, choques, cofres, disparos y carga de los dibujos |
| 2 | enemigos de cada piso, menús de clave, palabras de paso y PAC |
| 3 | objetos de los pisos, nombres, presentación, menú y las tres demostraciones |
| 4 y 5 | los 128 planos, las casillas, los adornos y los dibujos de los hechizos |
| 6 | el sonido |
| 7 | el movimiento de los enemigos, y los dibujos del hombre del piso 40 |
| 8 y 9 | Ki, Gil y el plano de la calle |
| 10 | sprites, letreros, puertas y los tres últimos enemigos |
| 11 | el título, el final y las letras |
| 12 a 15 | los demás enemigos |

## Un piso en 64 bytes

Un piso mide 128 x 64 casillas y sus muros ocupan **64 bytes**: un bit por cada bloque de 4 x 4, 1 si es muro. `monta_mapa`
(b00:4D10) lo extiende en la memoria y le va poniendo encima los cantos, los remates, la cara de los muros y las sombras, comparando
cada bloque con sus vecinos. Detrás van los objetos, tres bytes cada uno: X, Y y clase.

El color del interior de los muros cambia cada 32 pisos, y es lo único que cambia de la paleta (`color_muro`, b02:AA87).

![Las cuatro paletas](../imagenes/paletas.png)

## El desplazamiento

El juego lleva **dos páginas**: copia la que se ve a la otra corrida ocho puntos (`corre_pagina`, b00:55CD), pinta la fila o la
columna que entra, repinta solo las casillas que han pisado las figuras y cambia de página. Mover toda la pantalla cuesta: cada paso
del juego son unos 12 cuadros de 60 Hz.

Las figuras no son sprites: se copian a la pantalla en trozos de 16 x 16, y antes de pintar los de abajo se mira qué casillas tienen
debajo para no pintar lo que queda **detrás de un muro** (`trozo_3`, b00:6D30). Son sprites los hechizos, los disparos y los letreros.

## Los enemigos

Las 65 clases comparten dibujos. En la ROM hay una sola silueta de vampiro o de slime, a 16 tonos, y al cargar el piso cada punto
pasa por **los 16 colores de su clase** (`manda_dibujo_color`, b01:81BD).

## El sonido

Tres voces de música y dos de efectos, que le quitan el chip a la música mientras duran. Cada partitura es una lista de notas de dos
bytes y 16 órdenes: instrumento, volumen, vibrato, bucles, ruido... La más larga ocupa 1.288 bytes.
""" % cifras(True)
