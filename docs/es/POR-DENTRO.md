# Por dentro

## Rehacer la ROM

La imagen del cartucho no se distribuye. Con la tuya en la raíz como `returnofishtar.rom` (sha1 `d17acc97bf2f853a5fff58da733e4cd53cdaa3ed`), `make` traza el código,
escribe los listados, los ensambla con pasmo y comprueba que los 16 bancos vuelven a dar el fichero **byte a byte**. `make test`
compara además los 128 planos, los dibujos de los enemigos y las claves con lo que hace el cartucho en un emulador propio.

| | |
|---|---|
| Código | 39.876 bytes, en seis de los 16 bancos |
| Datos | 222.268 bytes, todos con nombre |
| Instrucciones | 19.202, de ellas 10.045 comentadas (52,3 %) |
| Rutinas y etiquetas | 2.336 |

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
