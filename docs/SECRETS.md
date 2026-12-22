# Secrets and leftovers

## Ten hidden chests

![The chest on floor 125](imagenes/juego/cofre.gif)

There is a chest on ten floors. To open it, Ki has to stand below it **with the Blue Crystal Rod chosen on the menu and button 1 held
down** (`abre_cofre`, b01:8E00). It costs no MP, and it can be opened every time you enter the floor.

![A chest](imagenes/objetos/o47.png)
![Open](imagenes/objetos/cofre_abierto.png)

| Floor | What it gives |
|---|---|
| [125](THE-TOWER.html#p125), TREASURE STORAGE | Protection Large |
| [122](THE-TOWER.html#p122), EMPTY GALLERY | Detect Monster |
| [120](THE-TOWER.html#p120), SHUNNED CAVERN | Detect Monster |
| [115](THE-TOWER.html#p115), SECRET CHAMBER | Detect Monster |
| [103](THE-TOWER.html#p103), LARGE HALL | Big Burn |
| [98](THE-TOWER.html#p98), TRAINING YARD | raises Gil's maximum life to 100 if he had less |
| [83](THE-TOWER.html#p83), HOLY OF HOLIES | raises Ki's MP to 800 if she had less |
| [76](THE-TOWER.html#p76), FORGOTTEN ROOM | Super Antidote and Heal IV |
| [65](THE-TOWER.html#p65), QUOX'S LABYRINTH | raises Gil's maximum life to 400 if he had less |
| [49](THE-TOWER.html#p49), SECRET CORRIDOR | raises Ki's MP to 2,500 if she had less |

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

| | Ornament | Floor |
|---|---|---|
| ![](imagenes/objetos/o2F.png) | Druaga's gravestone | [127](THE-TOWER.html#p127), DRUAGA'S GRAVE |
| ![](imagenes/objetos/o30.png) | "Don't enter, begone" | [126](THE-TOWER.html#p126), OBSERVATORY |
| ![](imagenes/objetos/o31.png) | A spoon | [114](THE-TOWER.html#p114), KITCHEN |
| ![](imagenes/objetos/o32.png) | Mr. Knight | [94](THE-TOWER.html#p94), KNIGHTS' CHAMBER |
| ![](imagenes/objetos/o33.png) | A mirror | [88](THE-TOWER.html#p88), SHRINE OF EVIL |
| ![](imagenes/objetos/o34.png) | A statue | [76](THE-TOWER.html#p76), FORGOTTEN ROOM<br>[2](THE-TOWER.html#p2), ENTRANT HALL |
| ![](imagenes/objetos/o35.png) | A sceptre | [75](THE-TOWER.html#p75), TROPHY ROOM |
| ![](imagenes/objetos/o36.png) | A hole in the wall | [73](THE-TOWER.html#p73), THIEF'S HIDEOUT |
| ![](imagenes/objetos/o37.png) | A figurine | [71](THE-TOWER.html#p71), ALCHEMIST'S ROOM |
| ![](imagenes/objetos/o38.png) | TERRAZI | [69](THE-TOWER.html#p69), MUSEUM |
| ![](imagenes/objetos/o39.png) | A book | [68](THE-TOWER.html#p68), LIBRARY |
| ![](imagenes/objetos/o3A.png) | An exit that does not open | [61](THE-TOWER.html#p61), FIRE ESCAPE |
| ![](imagenes/objetos/o3B.png) | A sleeping dragon | [52](THE-TOWER.html#p52), DRAGON'S LAIR |
| ![](imagenes/objetos/o3D.png) | The hole that drops to another floor | [48](THE-TOWER.html#p48), FORBIDDEN HALL<br>[3](THE-TOWER.html#p3), WATER DUCT |
| ![](imagenes/objetos/o3E.png) | "Drink me!" | [47](THE-TOWER.html#p47), LABORATORY |
| ![](imagenes/objetos/o3F.png) | A sword | [45](THE-TOWER.html#p45), WEAPON STORAGE |
| ![](imagenes/objetos/o40.png) | A suit of armour | [44](THE-TOWER.html#p44), ARMOR STORAGE |
| ![](imagenes/objetos/o41.png) | A shield | [43](THE-TOWER.html#p43), SHIELD STORAGE |
| ![](imagenes/objetos/o42.png) | A helmet | [42](THE-TOWER.html#p42), HELM STORAGE |
| ![](imagenes/objetos/o43.png) | The sleeping man's computer | [40](THE-TOWER.html#p40), DEAD END |
| ![](imagenes/objetos/o44.png) | The hooks in the torture chamber | [20](THE-TOWER.html#p20), TORTURE CHAMBER |
| ![](imagenes/objetos/o45.png) | The ladder | [16](THE-TOWER.html#p16), THIRD CELL |
| ![](imagenes/objetos/o46.png) | A fence | [10](THE-TOWER.html#p10), STABLE |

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
