# Secretos y restos

## Diez cofres escondidos

![El cofre del piso 125](../imagenes/juego/cofre.gif)

Hay un cofre en diez pisos. Para abrirlo, Ki tiene que ponerse debajo **con la Blue Crystal Rod elegida en el menú y el botón 1
apretado** (`abre_cofre`, b01:8E00). No gasta MP, y se puede abrir cada vez que se entra en el piso.

![Un cofre](../imagenes/objetos/o47.png)
![Abierto](../imagenes/objetos/cofre_abierto.png)

| Piso | Lo que da |
|---|---|
| [125](LA-TORRE.html#p125), TREASURE STORAGE | Protection Large |
| [122](LA-TORRE.html#p122), EMPTY GALLERY | Detect Monster |
| [120](LA-TORRE.html#p120), SHUNNED CAVERN | Detect Monster |
| [115](LA-TORRE.html#p115), SECRET CHAMBER | Detect Monster |
| [103](LA-TORRE.html#p103), LARGE HALL | Big Burn |
| [98](LA-TORRE.html#p98), TRAINING YARD | sube la vida máxima de Gil a 100, si tenía menos |
| [83](LA-TORRE.html#p83), HOLY OF HOLIES | sube la MP de Ki a 800, si tenía menos |
| [76](LA-TORRE.html#p76), FORGOTTEN ROOM | Super Antidote y Heal IV |
| [65](LA-TORRE.html#p65), QUOX'S LABYRINTH | sube la vida máxima de Gil a 400, si tenía menos |
| [49](LA-TORRE.html#p49), SECRET CORRIDOR | sube la MP de Ki a 2.500, si tenía menos |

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

| | Adorno | Piso |
|---|---|---|
| ![](../imagenes/objetos/o2F.png) | La lápida de Druaga | [127](LA-TORRE.html#p127), DRUAGA'S GRAVE |
| ![](../imagenes/objetos/o30.png) | "No entres, fuera de aquí" | [126](LA-TORRE.html#p126), OBSERVATORY |
| ![](../imagenes/objetos/o31.png) | Una cuchara | [114](LA-TORRE.html#p114), KITCHEN |
| ![](../imagenes/objetos/o32.png) | Mr. Knight | [94](LA-TORRE.html#p94), KNIGHTS' CHAMBER |
| ![](../imagenes/objetos/o33.png) | Un espejo | [88](LA-TORRE.html#p88), SHRINE OF EVIL |
| ![](../imagenes/objetos/o34.png) | Una estatua | [76](LA-TORRE.html#p76), FORGOTTEN ROOM<br>[2](LA-TORRE.html#p2), ENTRANT HALL |
| ![](../imagenes/objetos/o35.png) | Un cetro | [75](LA-TORRE.html#p75), TROPHY ROOM |
| ![](../imagenes/objetos/o36.png) | Un agujero en el muro | [73](LA-TORRE.html#p73), THIEF'S HIDEOUT |
| ![](../imagenes/objetos/o37.png) | Una estatuilla | [71](LA-TORRE.html#p71), ALCHEMIST'S ROOM |
| ![](../imagenes/objetos/o38.png) | TERRAZI | [69](LA-TORRE.html#p69), MUSEUM |
| ![](../imagenes/objetos/o39.png) | Un libro | [68](LA-TORRE.html#p68), LIBRARY |
| ![](../imagenes/objetos/o3A.png) | Una salida que no se abre | [61](LA-TORRE.html#p61), FIRE ESCAPE |
| ![](../imagenes/objetos/o3B.png) | Un dragón dormido | [52](LA-TORRE.html#p52), DRAGON'S LAIR |
| ![](../imagenes/objetos/o3D.png) | El hueco por el que se cae a otro piso | [48](LA-TORRE.html#p48), FORBIDDEN HALL<br>[3](LA-TORRE.html#p3), WATER DUCT |
| ![](../imagenes/objetos/o3E.png) | "¡Bébeme!" | [47](LA-TORRE.html#p47), LABORATORY |
| ![](../imagenes/objetos/o3F.png) | Una espada | [45](LA-TORRE.html#p45), WEAPON STORAGE |
| ![](../imagenes/objetos/o40.png) | Una armadura | [44](LA-TORRE.html#p44), ARMOR STORAGE |
| ![](../imagenes/objetos/o41.png) | Un escudo | [43](LA-TORRE.html#p43), SHIELD STORAGE |
| ![](../imagenes/objetos/o42.png) | Un yelmo | [42](LA-TORRE.html#p42), HELM STORAGE |
| ![](../imagenes/objetos/o43.png) | El ordenador del hombre dormido | [40](LA-TORRE.html#p40), DEAD END |
| ![](../imagenes/objetos/o44.png) | Los ganchos de la cámara de tortura | [20](LA-TORRE.html#p20), TORTURE CHAMBER |
| ![](../imagenes/objetos/o45.png) | La escalera | [16](LA-TORRE.html#p16), THIRD CELL |
| ![](../imagenes/objetos/o46.png) | Una valla | [10](LA-TORRE.html#p10), STABLE |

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
