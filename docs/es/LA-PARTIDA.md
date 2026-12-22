# La partida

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
