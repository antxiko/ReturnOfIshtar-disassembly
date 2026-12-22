# Under the hood

## Rebuilding the ROM

The cartridge image is not distributed. With yours in the root as `returnofishtar.rom` (sha1 `d17acc97bf2f853a5fff58da733e4cd53cdaa3ed`), `make` traces the code, writes the
listings, assembles them with pasmo and checks that the 16 banks give the file back **byte for byte**. `make test` also compares the 128
maps, the enemies' drawings and the passwords with what the cartridge does in our own emulator. The comments in the listings are in Spanish.

| | |
|---|---|
| Code | 39,876 bytes, in six of the 16 banks |
| Data | 222,268 bytes, all named |
| Instructions | 19,202, 10,045 of them commented (52.3%) |
| Routines and labels | 2,336 |

## The banks

A 16 KB ASCII MegaROM. Writing to 0x67FF changes what is seen at 0x4000, and to 0x77FF, what is at 0x8000. Bank 0 is always at 0x4000,
except while another bank brings data into that window.

| Bank | What it holds |
|---|---|
| 0 | start-up, interrupt, floor loop, scrolling, movement and drawing |
| 1 | spells, collisions, chests, shots and loading the drawings |
| 2 | each floor's enemies, password menus, passwords and PAC |
| 3 | the floors' objects, names, introduction, menu and the three demonstrations |
| 4 and 5 | the 128 maps, the tiles, the ornaments and the spell icons |
| 6 | the sound |
| 7 | the enemies' movement, and the drawings of the man on floor 40 |
| 8 and 9 | Ki, Gil and the map of the street |
| 10 | sprites, signs, doors and the last three enemies |
| 11 | the title, the ending and the letters |
| 12 to 15 | the other enemies |

## A floor in 64 bytes

A floor is 128 x 64 cells and its walls take **64 bytes**: one bit for each 4 x 4 block, 1 for wall. `monta_mapa` (b00:4D10) spreads it out
in memory and then adds the edges, the corners, the face of the walls and the shadows, comparing each block with its neighbours. The
objects follow, three bytes each: X, Y and kind.

The colour inside the walls changes every 32 floors, and it is the only thing in the palette that does (`color_muro`, b02:AA87).

![The four palettes](imagenes/paletas.png)

## The scrolling

The game keeps **two pages**: it copies the visible one onto the other shifted by eight pixels (`corre_pagina`, b00:55CD), paints the row or
column that comes in, repaints only the cells the figures have stepped on and flips the page. Moving the whole screen is expensive: each step
of the game takes about 12 frames at 60 Hz.

The figures are not sprites: they are copied to the screen in 16 x 16 pieces, and before painting the lower ones the game looks at the cells
below them so as not to paint what is **behind a wall** (`trozo_3`, b00:6D30). Spells, shots and signs are sprites.

## The enemies

The 65 kinds share their drawings. There is a single vampire or slime in the ROM, in 16 tones, and when the floor is loaded every pixel goes
through **the 16 colours of its kind** (`manda_dibujo_color`, b01:81BD).

## The sound

Three voices of music and two of effects, which take the chip away from the music while they last. Each score is a list of two-byte notes and
16 commands: instrument, volume, vibrato, loops, noise... The longest one takes 1,288 bytes.
