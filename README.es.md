# The Return of Ishtar - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **The Return of Ishtar** (Namcot, 1988) para MSX2: un MegaROM de 256 KB con mapper ASCII de 16 KB.

- **100 %** del binario explicado: 39.876 bytes de código y 222.268 de datos con nombre; ni un byte sin asignar.
- **52,3 %** de las instrucciones comentadas, 2.336 rutinas y etiquetas.
- Los 16 bancos vuelven a dar el volcado **byte a byte** (`make verify`).
- Los 128 pisos con sus enemigos y a dónde lleva cada puerta: [LA TORRE](docs/es/LA-TORRE.md). Lo que hace de verdad cada uno de los 64 hechizos: [LOS HECHIZOS](docs/es/LOS-HECHIZOS.md).
- Todas las imágenes y los sonidos salen de leer la ROM o de ejecutarla en un Z80 escrito en Python (`make imagenes`, `make gif`, `make musica`).
- Cofres escondidos, 122 llaves falsas, un hombre dormido, una palabra de paso que da 65.535 de MP y unos cuantos fallos, en [SECRETOS](docs/es/SECRETOS.md).

La web: <https://antxiko.github.io/ReturnOfIshtar-disassembly/es/>
(en inglés: <https://antxiko.github.io/ReturnOfIshtar-disassembly/>).

## Rehacerlo

La ROM no se distribuye. Pon la tuya en la raíz como `returnofishtar.rom` (sha1 `d17acc97...`) y ejecuta `make`. Los detalles, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Aviso legal

El juego es de Namco (Bandai Namco) y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación de aquí. Ver [AVISO-LEGAL.md](AVISO-LEGAL.md).
