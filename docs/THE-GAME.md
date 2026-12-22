# The game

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
