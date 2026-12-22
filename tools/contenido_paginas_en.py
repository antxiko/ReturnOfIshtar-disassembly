"""Los textos de las paginas en ingles (en castellano, tools/contenido_paginas.py)."""
from contenido_paginas import HISTORIA, HISTORIA_ES, cifras, cita

EN = {}

EN["THE-GAME"] = """# The game

[![The title](imagenes/titulo.png)](imagenes/titulo.png)

Gil has beaten Druaga and Ki is human again. Now they have to get down: they are at the top of a 128-floor tower, and the Blue Crystal
Rod must be taken out of it. Ki casts spells and Gil fights with his sword. Two people can play, or one with both sets of controls.

![Ki takes the rod and the way down begins](imagenes/juego/vara.gif)

## Controls

| | Ki | Gil |
|---|---|---|
| move | joystick 1, or the cursor keys | joystick 2, or W, X, A and D |
| cast the chosen spell | button 1, or the space bar | - |
| choose a spell | button 2, or M or N, and the directions | - |
| pause | F1 | F1 |

`mandos` (b02:AFC6) reads them. With button 2 held Ki stops and the menu comes up: up and down change the book, right and left the
spell. The spell is cast when button 1 is **let go**. Gil has no button: he draws his sword by himself when an enemy is about six
cells away (`espada`, b01:9390).

The screen always follows Ki. If Gil is left behind he cannot move, but nothing can happen to him either.

![Ki](imagenes/ki.gif)
![Gil](imagenes/gil.gif)
![Gil with his sword](imagenes/gil_espada.gif)

## How you die

- **Ki dies as soon as an enemy touches her**, unless she carries the Protection shield. She is the one to look after.
- **Gil has life.** When he bumps into an enemy he takes 12 from it and loses what the enemy had left minus 1, but never more than
  **12**. With Shield it is 6 at most; with Shield Redline, 4; with Shield Blueline, 3 (`toca_dano`, b01:9557).
- When Gil kills an enemy he **gets life back**: the "Gives Gil" column in [THE ENEMIES](THE-ENEMIES.html).
- Will 'O' Wisps and the Land Archin kill Gil just by touching him.

![Gil in the Colosseum](imagenes/juego/pelea.gif)

## Ki's MP

Ki starts with 7 MP. Every spell has a price, and it is **only on the menu while the MP left is at least twice** what it costs
(`aprendidos`, b02:AE9B): as MP is spent, the dearest ones vanish. Spent MP does not come back on the next floor; it comes back in
the next game.

Experience is useless until the game is over. Then, if you earned **four times Ki's MP**, her MP goes up by half (3,000 at most) and
Gil's maximum life by the same amount, up to 99 each time and 999 in all (`muertos`, b02:B5AE). If you did not, nothing goes up, but
the experience is kept for the next game. In other words: you have to die to get better.

And not every enemy gives experience: it only counts if it is **greater than Ki's MP divided by 256** (`gana_experiencia`, b01:8057).
With 6,000 MP, an enemy worth 23 or less gives nothing.

## Time

Every floor has 120 units of time, and each lasts 80 frames. See Status shows it. At 29 an alarm sounds, and at zero **Will 'O'
Wisps** start to appear: they go through walls and chase Ki (`fuegos`, b02:B1C6). On floor 25 they do not appear. When you leave, the
floor keeps the time it had left plus 10: coming back does not refill it.

## The doors

A door needs the key of its colour, and each player opens doors with their own keys. You change floors when **both** stand in the same
open door. On the way through, the game gives the name of the next floor and its password.

## Carrying on another day

- The ten-letter **password** keeps MP, experience and maximum life.
- The three-letter **room password** lets you start on that floor.
- Both depend on the name you type at the start. Also on each player's sex, which changes nothing else.
- If there is a **Panasonic PAC** in any slot, the game finds it by itself and keeps everything there: the last game and the floors you
  have already been to, which stop asking for a password (`pac_busca`, b02:BCD6).

![The menu](imagenes/juego/menu_juego.png)
![The names](imagenes/juego/menu_nombre.png)
![The sex](imagenes/juego/menu_sexo.png)
![The password](imagenes/juego/menu_palabra.png)
![The floor to start on](imagenes/juego/menu_piso.png)
![The room password](imagenes/juego/menu_clave.png)
![Game over](imagenes/juego/game_over.png)

## The ending

There is no key for the last door on floor 2: Gil gets it when the eight Akynd Knights are dead, or if Ki casts Duo Dimension. Outside
wait the drawbridge and the moat, and then the congratulations, a tour of 27 floors and the score, which is Ki's MP.

![The main gate](imagenes/juego/puerta_principal.png)
![The congratulations](imagenes/juego/final_texto.png)
![The tour of the floors](imagenes/juego/final_pisos.gif)
![The last screen](imagenes/juego/final_fin.png)

To film the ending we started on floor 2 and went through the last door by setting it in memory.
"""

EN["THE-TOWER"] = """# The tower

All 128 floors, from top to bottom, with the number the game gives them. Every map is **identical, cell by cell, to the one the
cartridge builds**, and clicking it opens it whole, at full size (1,024 x 512 pixels). Keys and locks are shown in their colour, as with
Detect Key and Identify Door; in the game, without those spells, they all look the same. Enemies are where they start; mages have no
fixed place, and are drawn in the corner.

The floor wraps around: leave on the right and you come back on the left, and the same from bottom to top.

- **Doors**: the colour of the key and the floor they lead to. Fake ones lead nowhere.
- **Fake keys**: you pick them up and hear the sound, but they open nothing. Hidden ones are inside a wall.
- **Password**: that floor's, for two players called AAA and AAA who choose MALE. Type it in "Password game continue".

{{PISOS}}
"""

EN["THE-SPELLS"] = """# The spells

There are 64, in six books. **Costs** is the MP each one takes and **From MP** is what you need for it to be on the menu. There can be
four shots at once at most. What they do has been read in each one's routine (the table `HECHIZOS`, b01:B4C2), not guessed from its name:
**three do nothing** and some do something else.

The GIFs are played on the cartridge, with the floor, the spell and the MP set in memory.

{{HECHIZOS}}
"""

EN["THE-ENEMIES"] = """# The enemies

All 65 kinds in the cartridge appear. There are 1,638 enemies on the 128 floors.

- **Vampires**: two steps towards Gil, a pause, and again.
- **Slimes**: they hop. The tougher ones, from Blue on, sometimes **spit** instead of hopping, with the same effect as a mage.
- **Bats**: Gil only hurts them while they rest. **Snakes** (the game spells them "Sneak"): only if Gil is standing still.
- **Oozes**: nearly still. They move one time in ten.
- **Mages**: they are nowhere until they show up next to Gil, facing him, fire and leave. What each shot does: Mage, 10 life; Sorcerer,
  10 and poison; Druid, 10 and it takes the shields away; Wizard, 10 and paralysis; Hyper Mage, 50 **maximum** life; Hyper Sorcerer, 50,
  poison and paralysis; Hyper Druid, 50 and the shields; Hyper Wizard, 250. The shots of the four Hypers go through walls (`disparo_da`,
  b01:9F5D).
- **Ropers**: asleep until Gil comes within eight cells. The three Super Ropers are awake from the start.
- **Knights and lizard men**: they block Gil's way. The fastest are the two Mirror Knights.
- **Land Archin**: still until Gil gets close. Only Big Burn and Death Spell kill it.
- **Will 'O' Wisps**: they come when time runs out, and are there from the start on floors 31, 24, 22 and 5.
- **Akynd Knight**: eight on floor 2, with 2,490 life. No attack spell kills them: it takes Gil's sword.

The experience is each one's own; when it counts is explained in [THE GAME](THE-GAME.html).

{{ENEMIGOS}}
"""

EN["THE-SOUND"] = """# The sound

Thirteen tunes and 23 effects, for the MSX's own sound chip. The MP3s come from **running the cartridge's sound engine** (bank 6) and
synthesising what it writes; the looping ones play twice and fade. There are **a tune and ten effects the game never asks for**.

{{SONIDOS}}
"""

EN["SECRETS"] = """# Secrets and leftovers

## Ten hidden chests

![The chest on floor 125](imagenes/juego/cofre.gif)

There is a chest on ten floors. To open it, Ki has to stand below it **with the Blue Crystal Rod chosen on the menu and button 1 held
down** (`abre_cofre`, b01:8E00). It costs no MP, and it can be opened every time you enter the floor.

![A chest](imagenes/objetos/o47.png)
![Open](imagenes/objetos/cofre_abierto.png)

{{COFRES}}

## The best password

With the names **AAA** and **AAA** and both **MALE**, the password **ZZZ455892Q** gives 65,535 MP and 999 life, the most there is room
for. And with the room password **IS3** you start on floor 2, ENTRANT HALL, the last one before the way out.

A room password only depends on the floor number **modulo 64**: the one for 128 also opens 64, and the one for 66 opens 2 (`clave_piso`,
b02:B558). Whoever reaches DORMITORY already holds the one for ENTRANT HALL.

## A bug that loosens the password

The password carries a checksum so that someone else's will not do. The game works out six bits, but **does not store** four of them: it
leaves them in a register and moves on (`cifra`, b02:B6BF; it happens at b02:B6F4). Only two remain, so the password of a game works for
**one name in four**.

## 122 fake keys and five hidden ones

There are 122 keys that you pick up, make a sound and open nothing (`coge_llave`, b00:6A21). They look just like the real ones; with
**Detect Key** the real ones show their colour and the fake ones do not change.

![A fake key](imagenes/objetos/o21.png)
![A real one, with Detect Key](imagenes/objetos/o23.png)

Five more are **inside a wall**, on floors 117, 83 (two), 49 and 5. Detect Monster brings them out, and Detect Key the one on 5.

## 88 fake doors

They lead nowhere. **Find Trap Door** gives them away:

![A door](imagenes/objetos/o18.png)
![A fake door, found out](imagenes/objetos/puerta_falsa.png)

The door on floor 40 also shows up as fake, although it leads to 50.

## The sleeping man

![DEAD END](imagenes/juego/hombre58.gif)

On floor 40, **DEAD END**, there is no way on, just a man asleep in a chair next to a computer. If Ki comes close with the Blue Crystal
Rod chosen and presses the button, he wakes up, sits down at the machine, the game says THANK YOU and the two of them appear on floor 38
(`hombre58`, b01:82BD). The man and his chair have 84 drawings to themselves.

## What Gil picks up

If Gil gets close to six of the ornaments in the tower, they disappear (`coge_adorno`, b01:8CE0). Three are costly:

| Floor | What it is | What happens |
|---|---|---|
| 114, KITCHEN | a spoon | nothing |
| 75, TROPHY ROOM | a sceptre | paralysis |
| 71, ALCHEMIST'S ROOM | a figurine | poison and paralysis |
| 68, LIBRARY | a book | nothing |
| 47, LABORATORY | a bottle, "DRINK ME!" | **400 less maximum life** (if he has less, he is left with 15) |
| 10, STABLE | a fence | nothing |

![DRINK ME!](imagenes/juego/bebe.gif)

## Spells that do nothing

- **Neutralize Spell I**, **Neutralize Spell II** and **First Aid** point to the routine that just returns (`sin_efecto`, b01:B474). They
  cost their MP all the same: 9, 142 and 96.
- **Smoke Screen** marks the knights it touches so that they get confused, but the routine that confuses them checks that the chosen
  spell is that one by looking at **the number of the book**, 0 to 5, instead of the number of the spell, which is 27. They never match:
  it removes the mark and that is all (`pon_rumbo_humo`, b07:AF6C).
- **Silence** sets a flag nobody reads. All it does is undo Wizard Lock.

## The unlocked door that costs a key

On floor 110 and in the cells on floors 18 to 15 there are doors with no lock, which ask for no key. But if Ki walks into one while Gil
carries the red key, **Gil loses it**: the game looks for Ki's key number 9, which does not exist, and lands on Gil's first one
(`abre_puerta`, b00:781C).

## The ornaments

{{ADORNOS}}

The dragon on floor 52 sleeps and never wakes up: it is part of the floor. In the harness storage (floor 28) four bugs move about on the
wall:

![The bugs](imagenes/juego/figuras64.gif)

## Leftovers

- **CREDIT 00**, at the foot of the menu: a memory of the arcade. There are no coins.
- A tune and ten effects nobody asks for, in [THE SOUND](THE-SOUND.html).
- A routine that asked for an effect **with a priority**, so that they did not cut each other off, and which nobody calls (b06:8152).
- A bug in the sound engine: when an effect ends, the three voices are left at volume 13 for one frame, because a piece of an address is
  stored instead of the volume (b06:85AE).
- The table of letters for the passwords ends in "JN<", three that are not used.
- The game misspells several words: JEWELY, ALTER, VESTIBLUE, CHARIOT HANGER and, in the story, "overcoees", "shinning" and "wanderring".
- There is another dump, marked [a], which is this very one with 17 bytes changed: if the computer is an **MSX turbo R**, it turns on its
  fast processor before starting.
"""

EN["THE-TEXTS"] = """# The texts

The cartridge is in English. This is everything it says, with its Spanish translation; the names of the floors, the spells and the
enemies are in [THE TOWER](THE-TOWER.html), [THE SPELLS](THE-SPELLS.html) and [THE ENEMIES](THE-ENEMIES.html).

## The introduction

![The introduction](imagenes/juego/presenta.gif)

While nothing is pressed, the story, the cast and the staff scroll up line by line, with a demonstration after each. The first is played on
the floor where the last game ended; the other two, on 76 and 52.

## The story

As the game writes it, misspellings included:

""" + cita(HISTORIA) + """

In Spanish:

""" + cita(HISTORIA_ES) + """

[![The story](imagenes/historia.png)](imagenes/historia.png)

## The cast and the staff

The cast names every enemy. There are two staffs: the arcade's and that of this MSX version, where TIPPER HIRAKAWA signs the program and
YK-2 the music program. The Akynd Knight, the last enemy, bears the nickname of whoever programmed the arcade game, THOMAS AKYND KNIGHT.

[![The cast](imagenes/reparto.png)](imagenes/reparto.png)
[![The staff](imagenes/equipo.png)](imagenes/equipo.png)

## The messages

{{MENSAJES}}
"""

EN["UNDER-THE-HOOD"] = """# Under the hood

## Rebuilding the ROM

The cartridge image is not distributed. With yours in the root as `returnofishtar.rom` (sha1 `%(sha)s`), `make` traces the code, writes the
listings, assembles them with pasmo and checks that the 16 banks give the file back **byte for byte**. `make test` also compares the 128
maps, the enemies' drawings and the passwords with what the cartridge does in our own emulator. The comments in the listings are in Spanish.

| | |
|---|---|
| Code | %(cod)s bytes, in six of the 16 banks |
| Data | %(dat)s bytes, all named |
| Instructions | %(ins)s, %(com)s of them commented (%(pct)s%%) |
| Routines and labels | %(rut)s |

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
""" % cifras(False)
