"""Los nombres que lleva la ROM en ingles, en castellano, y lo que hace cada hechizo en los dos idiomas. El original se lee
siempre de la ROM (tools/formatos.py); aqui solo esta la traduccion, en el mismo orden."""

PISOS_ES = """Lo alto de la torre|La tumba de Druaga|El observatorio|El almacén del tesoro|La zona de banquetes|El almacén de joyas|La galería vacía|El almacén de comida
La caverna maldita|El cuarto cerrado|La cámara de almacenaje|El corral de esclavos|El solárium|La cámara secreta|La cocina|El cuarto del caudillo
El cuarto de juegos|El cuarto del botín|La cisterna vacía|El cuarto de descanso|La cúpula pequeña|La escalera|La atalaya|La despensa
El cuarto del adepto|El gran salón|La traída de agua|El cuarto de fiestas|El comedor|El coliseo|El patio de entrenamiento|El cuarto de los alumnos
El patio verde|El cementerio de los muertos vivientes|La cámara de los caballeros|La zona inviolada|El cruce de pasillos|La capilla del mal|El templo del caos|La cámara sagrada
El santuario del mal|La celda del espectro|La cueva de la magia|Los aposentos de los sacerdotes|La capilla de misas|El sanctasanctórum|El camino enrevesado|El techo trampa
El altar privado|La guarida del trasgo|El pasadizo|El punto de cruce|El cuarto olvidado|El cuarto de los trofeos|El pasadizo de subida|El escondite del ladrón
El cuarto de la puerta trampa|El cuarto del alquimista|El tocador|El museo|La biblioteca|El barrio laberíntico|El dormitorio|El laberinto de Quox
El salón|La sala de audiencias|La sala común|La escalera de incendios|El cuarto de la reina|El cuarto de los sirvientes de cámara|La cámara de los armarios|La sala del servicio
La antecámara|El salón del trono|El cuarto del rey|El patio rojo|La guarida del dragón|El paso de los peñascos|La administración|El pasillo secreto
La sala prohibida|El laboratorio|La armería|El almacén de armas|El almacén de armaduras|El almacén de escudos|El almacén de yelmos|El cuarto maldito
El callejón sin salida|Los restos|La prisión del Calvario|El pasadizo de arcos|El paso del laberinto|El pabellón de los condenados|El corredor abovedado|La ruina antigua
La cámara común|El cuarto de la vanguardia|El puesto de mando|El cuerpo de guardia|El almacén de arneses|La cámara del carcelero|El cuartel|Los aposentos del jefe
El patio azul|La sala de los guerreros|La cripta|El sótano de los barriles|La cámara de tortura|El vestíbulo del laberinto|La primera celda|La segunda celda
La tercera celda|La cuarta celda|El almacén|El campo de ejercicios|La cámara de invitados|El cuarto del líder|El establo|El hangar de los carros
El cuarto común|La sala de espera|El rastrillo|Bajo el foso|La escalera secreta|El conducto de agua|La sala de entrada|La puerta principal""".replace("\n", "|").split("|")

HECHIZOS = [l.split("|") for l in """Bola de fuego|Un disparo recto. Quita 1, y solo a vampiros y slimes|A straight shot. Takes 1, and only from vampires and slimes
Disco volador|Quita 10 a vampiros, slimes y murciélagos|Takes 10 from vampires, slimes and bats
Rayo|Quita 23; llega también al Blue Knight|Takes 23; it also works on the Blue Knight
Elemento de fuego|Una llama que avanza mientras se mantiene el botón y al soltarlo se queda ardiendo en el suelo. Quita 50; alcanza además a las serpientes y al Blue Knight|A flame that moves while the button is held and burns on the floor when it is let go. Takes 50; snakes and the Blue Knight too
Prensa|Aplasta de golpe todo lo débil que se ve: vampiros, slimes (menos los dos Dark), murciélagos, serpientes, Mage y Blue Knight|Flattens everything weak in sight at once: vampires, slimes (except the two Dark ones), bats, snakes, Mage and Blue Knight
Chispa|Quita 150; alcanza hasta los oozes, al Green Roper y a los Blue Knight, Blue Captain, Black Knight y Mirror Knight|Takes 150; works up to oozes, and on the Green Roper and the Blue, Blue Captain, Black and Mirror Knights
Aliento de hielo|Una nube que crece y mata todo lo que toca hasta los oozes, el Green Roper y los caballeros hasta el Mirror Knight|A growing cloud that kills everything it touches up to oozes, the Green Roper and knights up to the Mirror Knight
Cuerpo ardiente|Cuesta 20 de vida a Gil, de la de ahora y de la máxima. Mientras la pantalla destella (255 cuadros), mata a quien toque|Costs Gil 20 life, current and maximum. While the screen flashes (255 frames) he kills whoever he touches
Explosión de fuego|Avanza y estalla en cuatro. Mata hasta el Blue Roper y los caballeros hasta el Hyper Knight|Flies and bursts into four. Kills up to the Blue Roper and knights up to the Hyper Knight
Rayo del trueno|Mata a todos los Green, Red y Blue Roper y a los caballeros, del Blue al Golden Mirror, que se ven|Kills every Green, Red and Blue Roper and every knight in sight from Blue to Golden Mirror
Nube asesina|Se pega al enemigo que toca y le quita 7 en cada paso hasta matarlo|Sticks to the enemy it touches and takes 7 at each step until it dies
Hechizo de muerte|Mata a cualquiera menos a los magos y al Akynd Knight. **Le quita a Ki 1.000 de su MP para siempre**|Kills anyone except the mages and the Akynd Knight. **Ki loses 1,000 MP for good**
Gran quema|Mata casi todo lo que se ve, hasta los fuegos fatuos rojos y el Land Archin. **Le quita a Ki 3.000 de su MP para siempre**|Kills nearly everything in sight, even red Will 'O' Wisps and the Land Archin. **Ki loses 3,000 MP for good**
Escudo|Gil pierde 6 por golpe como mucho, y no 12|Gil loses 6 per hit at most, instead of 12
Protección|Un escudo alrededor de Ki que aguanta 3|A shield around Ki that takes 3
Neutralizar hechizo I|**Nada**: gasta MP y vuelve|**Nothing**: it spends MP and returns
Reflejar hechizo I|Gil devuelve el disparo de un mago si le mira de frente o casi|Gil sends a mage's shot back if he faces it or nearly
Escudo de línea roja|4 por golpe como mucho|4 per hit at most
Protección grande|El escudo de Ki aguanta 63 más|Ki's shield takes 63 more
Neutralizar hechizo II|**Nada**: gasta MP y vuelve|**Nothing**: it spends MP and returns
Reflejar hechizo II|Lo devuelve mirando a cualquier lado menos de espaldas|Sends it back facing any way but directly away
Escudo de línea azul|3 por golpe como mucho, y el Mage ya no dispara|3 per hit at most, and the Mage no longer fires
Barrera de espadas|El escudo de Ki aguanta 512 más|Ki's shield takes 512 more
Alta velocidad|Los disparos ya no alcanzan a Gil, salvo los del Hyper Druid y el Hyper Wizard|Shots no longer hit Gil, except those of the Hyper Druid and Hyper Wizard
Sueño|Duerme a slimes y oozes. Otra vez, los despierta|Puts slimes and oozes to sleep. Cast again, it wakes them
Clavar en roca I|Clava 16 pasos a vampiros y slimes|Holds vampires and slimes for 16 steps
Silencio|No calla a nadie: solo deshace el Wizard Lock|Silences nobody: all it does is undo Wizard Lock
Cortina de humo|Echa humo sobre los caballeros. Debía confundirlos y no lo hace: ver [SECRETOS](SECRETOS.html)|Blows smoke over the knights. It should confuse them and does not: see [SECRETS](SECRETS.html)
Clavar en roca II|Clava además a los oozes y al Blue Knight|Holds oozes and the Blue Knight too
Pánico|Unos 30 pasos con los enemigos torciendo un cuarto de vuelta. Los magos y los fuegos fatuos, no|For some 30 steps the enemies turn a quarter to the side. Not the mages or the Will 'O' Wisps
Roca a barro|Con un Rock Hold en marcha, borra a los que estén clavados y a la vista|With a Rock Hold on, wipes out whoever is held and in sight
Cierre de magos|Ningún mago dispara|No mage fires
Identificar monstruo I|Al tocar a un enemigo sale su nombre, pero de muchos solo dice "Un Identified"|Touching an enemy shows its name, but for many it only says "Un Identified"
Identificar puerta|Las cerraduras enseñan su color|Locks show their colour
Detectar monstruo|Los muros dejan de tapar a los enemigos, y se ven las llaves escondidas en ellos|Walls no longer cover the enemies, and the keys hidden in them show
Detectar llave|Las llaves enseñan su color: las que no lo cambian son falsas|Keys show their colour: the ones that do not change are fake
Detectar magia|Dice si Gil está envenenado (POISON), paralizado (PARALYZE) o las dos cosas|Says whether Gil is poisoned (POISON), paralysed (PARALYZE) or both
Buscar puerta trampa|Delata las puertas falsas del piso|Gives away the fake doors on the floor
Identificar monstruo II|El nombre de cualquier enemigo|The name of any enemy
Buscar pasadizo secreto|En los pisos 48 y 3 deja a la vista el hueco por el que se cae a otro piso|On floors 48 and 3 it uncovers the hole that drops to another floor
Detectar escalera mágica|En el piso 16 deja a la vista la escalera|On floor 16 it uncovers the ladder
Curar I|8 de vida para Gil|8 life for Gil
Sanar I|2 más de tiempo|2 more time
Antídoto|Quita el veneno una vez de cada dos|Cures poison one time in two
Curar II|64 de vida|64 life
Sanar II|20 más de tiempo|20 more time
Primeros auxilios|**Nada**: gasta MP y vuelve|**Nothing**: it spends MP and returns
Curar III|480 de vida|480 life
Sanar III|60 más de tiempo|60 more time
Superantídoto|Quita el veneno y la parálisis|Cures poison and paralysis
Curar IV|Toda la vida|Full life
Sanar IV|Todo el tiempo: 120|Full time: 120
Recuperar|Vida y tiempo enteros, sin veneno ni parálisis|Full life and time, no poison or paralysis
Vara de cristal azul|Teniéndola elegida, el botón abre los cofres escondidos. Lanzada, deshace el Metamorphose|With it selected, the button opens the hidden chests. Cast, it undoes Metamorphose
Llamar a GIL|Si Gil se ha quedado fuera de la pantalla, aparece al lado de Ki|If Gil is off the screen, he appears next to Ki
Ver estado|Enseña el tiempo que queda|Shows the time left
Disipar magia|Gil puede volver a llevar escudos tras un disparo de Druid|Gil can carry shields again after a Druid's shot
Escribir marca|Pinta una marca en el suelo. Con la cuarta, Ki ya no puede lanzar nada en ese piso|Paints a mark on the floor. After the fourth, Ki can cast nothing else on that floor
Oído extrasensorial|Calla la música|Turns the music off
Dúo Dimensión|Vuelve a cargar el piso desde el principio. En el piso 2, además, saca la llave|Loads the floor again from the start. On floor 2 it also brings out the key
Sirviente invisible|16 pasos con los enemigos huyendo|For 16 steps the enemies run away
Metamorfosis|Ki se queda quieta y solo los fuegos fatuos pueden matarla|Ki stays put and only the Will 'O' Wisps can kill her
Parar el tiempo|Unos 30 pasos con casi todos los enemigos parados|For some 30 steps nearly every enemy stops
Reencarnación|Todos los pisos vuelven a tener 120 de tiempo|Every floor has 120 of time again""".split("\n")]

ENEMIGOS_ES = """vampiro violeta claro|vampiro naranja|vampiro verde|vampiro negro|slime verde|slime negro|slime rojo|slime azul|slime amarillo|slime rosa|slime verde oscuro|slime amarillo oscuro
murciélago violeta claro|murciélago naranja|murciélago azul|murciélago negro|serpiente verde|serpiente azul|serpiente naranja|serpiente negra|ooze verde|ooze negro|ooze rojo|ooze azul|ooze amarillo|ooze rosa|ooze verde oscuro|ooze amarillo oscuro
mago|hechicero|druida|brujo|hipermago|hiperhechicero|hiperdruida|hiperbrujo|roper verde|roper rojo|roper azul|roper amarillo|roper AC|superroper verde|superroper rojo|superroper azul
caballero azul|capitán azul|caballero negro|caballero de ojo azul|capitán negro|caballero espejo|caballero espejo dorado|hipercaballero|hipercaballero de acero|hipercaballero de plata|hipercaballero de oro
hombre lagarto|caballero de la espada rosa|hombre lagarto negro|hombre lagarto pardo|fuego fatuo rojo|fuego fatuo azul|erizo de tierra|caballero rojo|caballero del escudo azul|caballero Akynd""".replace("\n", "|").split("|")

assert (len(PISOS_ES), len(HECHIZOS), len(ENEMIGOS_ES)) == (128, 64, 65)
