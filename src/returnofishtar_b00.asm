; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", INIT = 0x41A1 y nada mas
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,0a1h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.A............

; ======================================================================
; CODIGO 0x4010..0x49cf  (2495 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VECTORES PARA LOS OTROS BANCOS =====
; ----------------------------------------------------------------------
v_piso:		; Cargar el piso al que lleva IX
	jp cruza_puerta		;4010   ; cruza_puerta: IX apunta a la puerta
v_otra:		; Otra partida
	jp otra_partida		;4013   ; otra_partida: Musica fuera, y a decidir
v_menu:		; La pantalla de elegir partida
	jp menu		;4016   ; menu: Elegir partida
int_arranque:		; La interrupcion mientras nadie pone otra: solo lee S#0
	xor a			;4019   ; S#0
	out (099h),a		;401a
	ld a,08fh		;401c   ; R#15
	out (099h),a		;401e
	ret			;4020

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION DEL JUEGO =====
; ----------------------------------------------------------------------
interrupcion:		; H.TIMI: musica, reloj, boton de Ki, hechizos y cambio de pagina
	ld a,006h		;4021   ; banco 6
	ld (077ffh),a		;4023   ; 0x77FF mapper: ventana 0x8000
	call 08000h		;4026   ; un cuadro de musica
	ld a,(0eb86h)		;4029   ; 0xEB86 es el final
	or a			;402c
	jp nz,int_pagina		;402d   ; en el final, ni boton ni hechizos
	ld hl,0e9fdh		;4030   ; 0xE9FD cuadros del segundo
	inc (hl)			;4033   ; un cuadro mas del segundo
	ld a,(0e9fbh)		;4034   ; 0xE9FB Big Burn: destello
	dec a			;4037
	cp 0ffh		;4038
	jp z,int_heat		;403a   ; int_heat: El destello blanco del Heat Body
	ld (0e9fbh),a		;403d   ; 0xE9FB Big Burn: destello
	and 001h		;4040
	ld a,008h		;4042   ; rojo un cuadro si y otro no
	jr nz,int_destello		;4044   ; int_destello: El fondo, del color que toque
	xor a			;4046
int_destello:		; El fondo, del color que toque (R#7)
	ld b,007h		;4047   ; R#7
	call wrtvdp		;4049   ; wrtvdp: A al registro B
int_heat:		; El destello blanco del Heat Body
	ld a,(0e9fch)		;404c   ; 0xE9FC Heat Body: destello
	dec a			;404f
	cp 0ffh		;4050
	jp z,int_boton		;4052   ; int_boton: Cada cuatro cuadros mira el boton de Ki
	ld (0e9fch),a		;4055   ; 0xE9FC Heat Body: destello
	and 001h		;4058
	ld a,00fh		;405a
	jr nz,int_heat_405F		;405c   ; int_heat_405F
	xor a			;405e
int_heat_405F:
	ld b,007h		;405f   ; R#7
	call wrtvdp		;4061   ; wrtvdp: A al registro B
int_boton:		; Cada cuatro cuadros mira el boton de Ki
	ld hl,(0e7bch)		;4064   ; 0xE7BC cuenta de cuadros
	inc hl			;4067
	ld (0e7bch),hl		;4068   ; 0xE7BC cuenta de cuadros
	ld a,l			;406b
	and 003h		;406c   ; uno de cada cuatro cuadros
	jp nz,int_mueve		;406e   ; int_mueve: Mueve los sprites de los hechizos
	ld a,(0e303h)		;4071   ; 0xE303 la entrada ya ha acabado
	or a			;4074
	jp z,int_mueve		;4075   ; int_mueve: Mueve los sprites de los hechizos
	ld a,(0e444h)		;4078   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	ld hl,0e464h		;407b   ; 0xE464 que ha pasado con Gil (0x0A muere)
	or (hl)			;407e
	jp nz,int_mueve		;407f   ; alguno de los dos ya no esta: nada
	ld a,(0f014h)		;4082   ; 0xF014 pasos que quedan de la demostracion
	or a			;4085
	jp z,int_boton_4096		;4086   ; int_boton_4096
	ld hl,0e9f1h		;4089   ; 0xE9F1 el boton, antes
	bit 4,(hl)		;408c   ; en la demostracion el boton sale de la grabacion
	ld (hl),0ffh		;408e
	jp z,int_lanza		;4090   ; int_lanza: Lanza el hechizo elegido
	jp int_mueve		;4093   ; int_mueve: Mueve los sprites de los hechizos
int_boton_4096:
	ld a,00fh		;4096   ; R15 del PSG
	out (0a0h),a		;4098
	ld a,08fh		;409a   ; mando 1
	out (0a1h),a		;409c
	ld a,00eh		;409e   ; R14
	out (0a0h),a		;40a0
	in a,(0a2h)		;40a2   ; el mando
	ld hl,0e9f1h		;40a4   ; 0xE9F1 el boton, antes
	and 010h		;40a7
	ld (0e9f2h),a		;40a9   ; 0xE9F2 el boton A
	jr z,int_boton_40B2		;40ac   ; pulsado: se apunta y ya; lanza al soltar
	ld (hl),a			;40ae
	jp int_boton_40BA		;40af   ; int_boton_40BA
int_boton_40B2:
	bit 4,(hl)		;40b2   ; el boton, antes
	jr z,int_boton_40BA		;40b4   ; int_boton_40BA
	ld (hl),a			;40b6
	jp int_lanza		;40b7   ; int_lanza: Lanza el hechizo elegido
int_boton_40BA:
	in a,(0aah)		;40ba   ; PPI, puerto C
	and 0f0h		;40bc   ; sin la fila
	add a,008h		;40be   ; la fila del teclado
	out (0aah),a		;40c0
	in a,(0a9h)		;40c2   ; sus ocho teclas
	ld hl,0eb81h		;40c4   ; lo mismo con la barra
	and 001h		;40c7
	ld (0eb80h),a		;40c9   ; 0xEB80 la barra
	jr z,int_boton_40D2		;40cc   ; int_boton_40D2
	ld (hl),a			;40ce
	jp int_mueve		;40cf   ; int_mueve: Mueve los sprites de los hechizos
int_boton_40D2:
	bit 0,(hl)		;40d2
	jr z,int_mueve		;40d4   ; int_mueve: Mueve los sprites de los hechizos
	ld (hl),a			;40d6
int_lanza:		; Lanza el hechizo elegido: cuatro como mucho en marcha, y si esta aprendido y hay MP
	ld ix,0e8d1h		;40d7   ; 0xE8D1 los ocho sprites de los hechizos
	ld de,00010h		;40db   ; de 16 en 16
	ld bc,00800h		;40de   ; C cuenta, B los ocho
int_lanza_40E1:
	ld a,(ix+000h)		;40e1   ; +0x00 vive
	or a			;40e4
	jr z,int_lanza_uno_40F7		;40e5   ; int_lanza_uno_40F7
	ld a,(ix+005h)		;40e7   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 003h		;40ea   ; solo cuentan los de clase 0, 1, 2, 5 y 0x0B
	jr c,int_lanza_uno		;40ec   ; int_lanza_uno: Este cuenta
	cp 005h		;40ee
	jr z,int_lanza_uno		;40f0   ; int_lanza_uno: Este cuenta
	cp 00bh		;40f2   ; Death Spell
	jr nz,int_lanza_uno_40F7		;40f4   ; int_lanza_uno_40F7
int_lanza_uno:		; Este cuenta
	inc c			;40f6
int_lanza_uno_40F7:
	add ix,de		;40f7
	djnz int_lanza_40E1		;40f9   ; int_lanza_40E1
	ld a,c			;40fb
	cp 004h		;40fc   ; ya hay cuatro
	jp nc,int_mueve		;40fe   ; int_mueve: Mueve los sprites de los hechizos
	ld hl,0e40fh		;4101   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	ld bc,00002h		;4104
	ld a,(0e40eh)		;4107   ; 0xE40E hechizo elegido
	ld e,a			;410a
	sub 00dh		;410b   ; el libro 0 tiene 13 hechizos
	jr c,int_lanza_uno_4129		;410d   ; int_lanza_uno_4129
	add hl,bc			;410f
	ld e,a			;4110
	sub 00bh		;4111   ; el 1, 11
	jr c,int_lanza_uno_4129		;4113   ; int_lanza_uno_4129
	add hl,bc			;4115
	ld e,a			;4116
	sub 008h		;4117   ; el 2, 8
	jr c,int_lanza_uno_4129		;4119   ; int_lanza_uno_4129
	add hl,bc			;411b
	ld e,a			;411c
	sub 009h		;411d   ; el 3, 9
	jr c,int_lanza_uno_4129		;411f   ; int_lanza_uno_4129
	add hl,bc			;4121
	ld e,a			;4122
	sub 00ch		;4123   ; el 4, 12
	jr c,int_lanza_uno_4129		;4125   ; int_lanza_uno_4129
	add hl,bc			;4127
	ld e,a			;4128
int_lanza_uno_4129:
	ld a,e			;4129
	cp (hl)			;412a   ; E es el orden dentro del libro: ¿lo ha aprendido?
	jr nc,int_mueve		;412b   ; int_mueve: Mueve los sprites de los hechizos
	ld a,(0e40eh)		;412d   ; 0xE40E hechizo elegido
	add a,a			;4130   ; x2
	ld l,a			;4131
	ld h,000h		;4132
	ld de,04a4fh		;4134   ; la MP que gasta
	add hl,de			;4137
	ld e,(hl)			;4138
	inc hl			;4139
	ld d,(hl)			;413a
	ld hl,(0e433h)		;413b   ; 0xE433 MP que le queda a Ki en el piso
	or a			;413e   ; sin acarreo
	sbc hl,de		;413f
	jr c,int_mueve		;4141   ; no le llega
	ld (0e433h),hl		;4143   ; se le resta
	ld a,001h		;4146   ; banco 1
	ld (077ffh),a		;4148   ; 0x77FF mapper: ventana 0x8000
	call 08003h		;414b   ; lo lanza
int_mueve:		; Mueve los sprites de los hechizos
	ld a,001h		;414e   ; banco 1
	ld (077ffh),a		;4150   ; 0x77FF mapper: ventana 0x8000
	call 08009h		;4153   ; b01 j_alcanza: A quien alcanzan
	call 08006h		;4156   ; b01 j_mueve: Mueve los sprites de los hechizos
int_pagina:		; Si hay cuadro nuevo, ensena la otra pagina
	ld a,(0e71ah)		;4159   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;415c
	jp z,int_cursor		;415d   ; int_cursor: Repone el banco y pinta el cursor del menu
	xor a			;4160
	ld (0e71ah),a		;4161   ; 0xE71A hay cuadro nuevo que ensenar
	ld a,(0e708h)		;4164   ; 0xE708 pagina que se ve (0 o 1)
	inc a			;4167
	and 001h		;4168
	ld (0e708h),a		;416a   ; 0xE708 pagina que se ve (0 o 1)
	ld a,01fh		;416d   ; pagina 0
	jr z,int_pagina_4173		;416f   ; int_pagina_4173
	ld a,03fh		;4171   ; pagina 1
int_pagina_4173:
	ld b,002h		;4173   ; R#2
	call wrtvdp		;4175   ; wrtvdp: A al registro B
int_cursor:		; Repone el banco y pinta el cursor del menu
	ld a,(0e9f5h)		;4178   ; 0xE9F5 banco puesto en 0x8000
	ld (077ffh),a		;417b   ; 0x77FF mapper: ventana 0x8000
	ld a,(0e7b9h)		;417e   ; 0xE7B9 menu de hechizos a la vista
	or a			;4181
	ret z			;4182
	ld a,(0e9f9h)		;4183   ; 0xE9F9 Thunder Bolt en marcha
	or a			;4186
	ret nz			;4187
	ld de,07650h		;4188   ; VRAM 0x17650
	call pon_vram		;418b   ; el sprite 20
	ld a,(0e7bch)		;418e   ; 0xE7BC cuenta de cuadros
	and 001h		;4191
	ld h,0abh		;4193   ; abajo del todo o en su sitio, segun el cuadro
	jr z,int_cursor_4199		;4195   ; int_cursor_4199
	ld h,0c1h		;4197
int_cursor_4199:
	out (c),h		;4199
	ld a,(0e7bbh)		;419b   ; 0xE7BB Y del cursor del menu
	out (c),a		;419e
	ret			;41a0
inicio:		; INIT: apunta la ranura, enciende la pagina 2 y limpia la RAM
	di			;41a1
	im 1		;41a2
	ld sp,0f010h		;41a4   ; la pila
	call 00138h		;41a7   ; BIOS RSLREG - Reads the primary slot register | RSLREG
	rrca			;41aa   ; la ranura primaria de la pagina 1
	rrca			;41ab
	and 003h		;41ac
	ld c,a			;41ae
	ld b,000h		;41af
	ld hl,0fcc1h		;41b1   ; 0xFCC1 EXPTBL
	add hl,bc			;41b4
	ld a,(hl)			;41b5
	and 080h		;41b6   ; ¿tiene secundarias?
	or c			;41b8
	ld c,a			;41b9
	ld de,00004h		;41ba
	add hl,de			;41bd
	ld a,(hl)			;41be   ; SLTTBL: la secundaria
	and 00ch		;41bf
	or c			;41c1
	ld (0f016h),a		;41c2   ; 0xF016 ranura del cartucho
	ld h,080h		;41c5   ; en 0x8000, la misma ranura
	call 00024h		;41c7   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
empieza:		; Limpia la RAM y pone la interrupcion minima
	di			;41ca
	ld a,0c9h		;41cb   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;41cd   ; 0xFD9F H.TIMI
	ld a,(0f016h)		;41d0   ; 0xF016 ranura del cartucho
	ld hl,0c000h		;41d3
	ld de,0c001h		;41d6
	ld bc,0301ah		;41d9   ; 0xC000 a 0xF01A
	ld (hl),000h		;41dc
	ldir		;41de
	ld (0f016h),a		;41e0   ; 0xF016 ranura del cartucho
	ld hl,int_arranque		;41e3
	ld de,0f018h		;41e6   ; 0xF018 la interrupcion de arranque
	ld bc,00008h		;41e9
	ldir		;41ec   ; la rutina de 0x4019, a la RAM
	ld a,0c3h		;41ee
	ld (0fd9ah),a		;41f0   ; 0xFD9A H.KEYI
	ld hl,0f018h		;41f3   ; 0xF018 la interrupcion de arranque
	ld (0fd9bh),hl		;41f6   ; 0xFD9B a donde salta H.KEYI
	ld a,002h		;41f9   ; banco 2
	ld (077ffh),a		;41fb   ; 0x77FF mapper: ventana 0x8000
	call 0a9d0h		;41fe   ; b02 w_enciende: El arranque
	ld a,003h		;4201   ; banco 3
	ld (077ffh),a		;4203   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4206   ; 0xE9F5 banco puesto en 0x8000
otra_partida:		; Musica fuera, y a decidir: GAME OVER si se viene de jugar, o la presentacion
	xor a			;4209
	ld b,007h		;420a   ; R#7
	call wrtvdp		;420c   ; wrtvdp: A al registro B
	di			;420f
	ld a,006h		;4210   ; banco 6
	ld (077ffh),a		;4212   ; 0x77FF mapper: ventana 0x8000
	call 08006h		;4215   ; b06 v_calla: Callar
	ei			;4218
	xor a			;4219
	ld (0e404h),a		;421a   ; 0xE404 See Status: se ve el tiempo
	ld (0e41bh),a		;421d   ; 0xE41B piso 0x7E sin enemigos
	ld (0e41dh),a		;4220   ; 0xE41D libro abierto (0 a 5)
	call borra_libros		;4223   ; borra_libros: Los seis libros, cerrados
	ld a,(0e444h)		;4226   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	ld hl,0e464h		;4229   ; 0xE464 que ha pasado con Gil (0x0A muere)
	or (hl)			;422c
	cp 00ah		;422d   ; 0x0A: han muerto
	jr nz,limpia_y_presenta		;422f   ; limpia_y_presenta: Tiempos nuevos y la presentacion
	ld a,(0f014h)		;4231   ; 0xF014 pasos que quedan de la demostracion
	or a			;4234   ; se acabo una demostracion
	jr z,fin_de_partida		;4235   ; fin_de_partida: La musica de GAME OVER y la palabra de paso
	xor a			;4237
	ld (0f014h),a		;4238   ; 0xF014 pasos que quedan de la demostracion
	call repone_partida		;423b   ; repone_partida: Lo que habia antes de la demostracion
	jr limpia_y_presenta		;423e   ; limpia_y_presenta: Tiempos nuevos y la presentacion
fin_de_partida:		; La musica de GAME OVER y la palabra de paso
	xor a			;4240
	ld (0f013h),a		;4241   ; 0xF013 pantalla de la presentacion
	ld (0e71ah),a		;4244   ; 0xE71A hay cuadro nuevo que ensenar
	ld a,00ch		;4247   ; musica 12
	call toca_musica		;4249   ; toca_musica: Empieza la musica A
	ld a,0c3h		;424c   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;424e   ; 0xFD9F H.TIMI
	ld hl,00008h		;4251   ; 0.8 vueltas
	call espera		;4254   ; espera: HL vueltas de 0x10000 menos
	ld hl,00000h		;4257
espera_boton:		; Hasta que se pulse o se acabe la espera
	ld a,002h		;425a   ; banco 2
	di			;425c
	ld (077ffh),a		;425d   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4260   ; 0xE9F5 banco puesto en 0x8000
	ei			;4263
	push hl			;4264
	call 0a9cah		;4265   ; b02 w_mandos: Leer los dos mandos
	pop hl			;4268
	dec hl			;4269
	ld a,h			;426a   ; ¿HL = 0?
	or l			;426b
	jr z,limpia_y_presenta		;426c   ; limpia_y_presenta: Tiempos nuevos y la presentacion
	ld a,(0e717h)		;426e   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;4271   ; ¿algun boton?
	inc a			;4273
	jr z,espera_boton		;4274   ; espera_boton: Hasta que se pulse o se acabe la espera
limpia_y_presenta:		; Tiempos nuevos y la presentacion
	ld a,0c9h		;4276   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;4278   ; 0xFD9F H.TIMI
	ld a,00dh		;427b   ; musica 13
	call toca_musica		;427d   ; toca_musica: Empieza la musica A
	ld a,002h		;4280   ; banco 2
	ld (077ffh),a		;4282   ; 0x77FF mapper: ventana 0x8000
	call 0aa06h		;4285   ; b02 w_tiempos: 120 en todos los pisos
	call borra_paginas		;4288   ; borra_paginas: Las paginas 0 y 1, a cero
	di			;428b
	ld a,003h		;428c   ; banco 3
	ld (077ffh),a		;428e   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4291   ; 0xE9F5 banco puesto en 0x8000
	call 09ce2h		;4294   ; b03 presenta: namco PRESENTS, y a dar vueltas a las pantallas hasta que se pulse alg
menu:		; Elegir partida: nueva, continuar, palabra de paso o borrar la SRAM
	call borra_paginas		;4297   ; borra_paginas: Las paginas 0 y 1, a cero
	ld a,002h		;429a   ; banco 2
	ld (077ffh),a		;429c   ; 0x77FF mapper: ventana 0x8000
	call 0a9f1h		;429f   ; b02 w_letrero_demo: DEMONSTRATION
	di			;42a2
	ld a,01fh		;42a3   ; pantalla en la pagina 0
	ld b,002h		;42a5   ; R#2
	call wrtvdp		;42a7   ; wrtvdp: A al registro B
	xor a			;42aa
	ld (0fff6h),a		;42ab   ; 0xFFF6 copia de R#23
	ld b,017h		;42ae   ; R#23
	call wrtvdp		;42b0   ; sin desplazamiento
	di			;42b3
	ld a,005h		;42b4   ; SCREEN 5
	ld (0fcafh),a		;42b6   ; 0xFCAF SCRMOD
	call 00069h		;42b9   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	di			;42bc
	ld a,(0ffe7h)		;42bd   ; 0xFFE7 copia de R#8
	and 0fdh		;42c0   ; con sprites
	ld (0ffe7h),a		;42c2   ; 0xFFE7 copia de R#8
	ld b,008h		;42c5   ; R#8
	call wrtvdp		;42c7   ; wrtvdp: A al registro B
	ld a,002h		;42ca   ; banco 2
	ld (077ffh),a		;42cc   ; 0x77FF mapper: ventana 0x8000
	call 0a9f7h		;42cf   ; b02 w_paleta: La paleta
	ld a,001h		;42d2   ; banco 1
	ld (077ffh),a		;42d4   ; 0x77FF mapper: ventana 0x8000
	call 0803fh		;42d7   ; b01 j_carga_comunes: Los dibujos de Ki, Gil y la entrada de los magos
	call 08042h		;42da   ; los dibujos de los enemigos comunes
	ld a,(0f014h)		;42dd   ; 0xF014 pasos que quedan de la demostracion
	or a			;42e0   ; en la demostracion no se pregunta
	jr z,menu_pide		;42e1   ; menu_pide: Mira el PAC y saca el menu
	ld a,(0e41eh)		;42e3   ; 0xE41E piso de la demostracion
	jp menu_fuera		;42e6   ; menu_fuera: A = piso. Cargarlo
menu_pide:		; Mira el PAC y saca el menu
	ld a,002h		;42e9   ; banco 2
	ld (077ffh),a		;42eb   ; 0x77FF mapper: ventana 0x8000
	call 0a9dch		;42ee   ; b02 w_pac_partida: Partida guardada
	sbc a,a			;42f1
	ld (0eb85h),a		;42f2   ; 0xEB85 no hay PAC
	ld a,003h		;42f5   ; banco 3
	ld (077ffh),a		;42f7   ; 0x77FF mapper: ventana 0x8000
	call 0b0d6h		;42fa   ; b03 v_menu_juego: Elegir partida
	jr c,menu_ultima		;42fd   ; menu_ultima: La partida del PAC, si la hay
	ld a,(0eb84h)		;42ff   ; 0xEB84 borrar la SRAM
	or a			;4302
	jr z,menu_hace		;4303   ; hay que borrar la SRAM
	ld a,002h		;4305   ; banco 2
	ld (077ffh),a		;4307   ; 0x77FF mapper: ventana 0x8000
	call 0aa09h		;430a   ; b02 w_pac_borra: Borrar el PAC
menu_hace:		; Opcion 1: ultima partida; 2: palabra de paso; 0: nueva
	ld a,(0eb61h)		;430d   ; 0xEB61 opcion del menu
	dec a			;4310   ; opcion 1
	jp z,menu_nueva		;4311   ; menu_nueva: Se repite con lo que se tenia, o de cero
	dec a			;4314   ; opcion 2
	jr z,menu_palabra		;4315   ; menu_palabra: La palabra de paso escrita
	dec a			;4317   ; opcion 3: vuelve al menu
	jr z,menu_pide		;4318   ; menu_pide: Mira el PAC y saca el menu
	ld hl,01500h		;431a   ; nueva: vida 15
	ld (0e44eh),hl		;431d   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e453h),hl		;4320   ; 0xE453 vida de Gil (BCD, alto)
	ld hl,00007h		;4323   ; y MP 7
	ld (0e42eh),hl		;4326   ; 0xE42E MP de Ki, la suya
	ld (0e433h),hl		;4329   ; 0xE433 MP que le queda a Ki en el piso
	xor a			;432c
	jr menu_fuera		;432d   ; menu_fuera: A = piso. Cargarlo
menu_ultima:		; La partida del PAC, si la hay
	ld a,002h		;432f   ; banco 2
	ld (077ffh),a		;4331   ; 0x77FF mapper: ventana 0x8000
	call 0a9dch		;4334   ; b02 w_pac_partida: Partida guardada
	jr c,menu_nueva		;4337   ; menu_nueva: Se repite con lo que se tenia, o de cero
	jr menu_elige_piso		;4339   ; menu_elige_piso: El piso y su clave
menu_palabra:		; La palabra de paso escrita
	ld a,002h		;433b   ; banco 2
	ld (077ffh),a		;433d   ; 0x77FF mapper: ventana 0x8000
	call 0a9bbh		;4340   ; b02 w_lee_palabra: Descifrar la palabra de paso
	jr c,menu_no_vale		;4343   ; menu_no_vale: Palabra de paso mala
menu_elige_piso:		; El piso y su clave
	ld a,002h		;4345   ; banco 2
	ld (077ffh),a		;4347   ; 0x77FF mapper: ventana 0x8000
	call 0a9b2h		;434a   ; b02 w_elige_piso: Please Select Start Room
	jr nc,menu_clave		;434d   ; menu_clave: Comprueba la clave del piso
	ld a,002h		;434f   ; banco 2
	ld (077ffh),a		;4351   ; 0x77FF mapper: ventana 0x8000
	call 0a9dfh		;4354   ; b02 w_pac_piso: ¿Se conoce la clave de ese piso?
	ld a,000h		;4357
	jr c,menu_fuera		;4359   ; menu_fuera: A = piso. Cargarlo
	jr menu_piso_vale		;435b   ; menu_piso_vale: Vale
menu_clave:		; Comprueba la clave del piso
	ld a,002h		;435d   ; banco 2
	ld (077ffh),a		;435f   ; 0x77FF mapper: ventana 0x8000
	call 0a9beh		;4362   ; b02 w_mira_clave: Comprobar la clave del piso
	ld a,000h		;4365
	jr c,menu_fuera		;4367   ; menu_fuera: A = piso. Cargarlo
menu_piso_vale:		; Vale: ese piso
	ld a,(0eb6ah)		;4369   ; 0xEB6A piso elegido
menu_fuera:		; A = piso. Cargarlo
	ld (0e300h),a		;436c   ; 0xE300 piso
	push af			;436f
	ld hl,02001h		;4370   ; 120 de tiempo
	ld (0e9feh),hl		;4373   ; 0xE9FE tiempo que queda (BCD, alto)
	call prepara_piso		;4376   ; prepara_piso: Apunta el tiempo del piso y busca su sitio de salida
	ld a,001h		;4379
	ld (0e40dh),a		;437b   ; 0xE40D misma partida: no se repone la vida
	pop af			;437e
	or a			;437f
	jr z,primer_piso		;4380   ; primer_piso: Primera vez en el piso 0
	ld a,001h		;4382
	ld (0e303h),a		;4384   ; 0xE303 la entrada ya ha acabado
	jp carga_piso		;4387   ; carga_piso: Fichas, clave en el PAC, paleta y RAM a cero
menu_no_vale:		; Palabra de paso mala: partida nueva
	ld hl,00007h		;438a
	ld (0e42eh),hl		;438d   ; 0xE42E MP de Ki, la suya
	ld hl,01500h		;4390
	ld (0e44eh),hl		;4393   ; 0xE44E vida maxima de Gil (BCD)
	ld hl,00000h		;4396
	ld (0e43bh),hl		;4399   ; 0xE43B experiencia ganada en el piso
	xor a			;439c
	jr menu_fuera		;439d   ; menu_fuera: A = piso. Cargarlo
menu_nueva:		; Se repite con lo que se tenia, o de cero
	ld a,(0f012h)		;439f   ; 0xF012 ya se ha jugado
	or a			;43a2
	jr nz,menu_sigue		;43a3   ; menu_sigue: Repone la vida y la MP
	ld hl,04acfh		;43a5
	ld de,0e405h		;43a8   ; 0xE405 nombre del jugador y sus dos marcas
	ld bc,00008h		;43ab
	ldir		;43ae   ; el nombre de fabrica
	xor a			;43b0
	ld (0e300h),a		;43b1   ; 0xE300 piso
	ld hl,01500h		;43b4
	ld (0e44eh),hl		;43b7   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e453h),hl		;43ba   ; 0xE453 vida de Gil (BCD, alto)
	ld hl,00007h		;43bd
	ld (0e42eh),hl		;43c0   ; 0xE42E MP de Ki, la suya
	ld (0e433h),hl		;43c3   ; 0xE433 MP que le queda a Ki en el piso
	jr menu_carga		;43c6   ; menu_carga: Tiempo y piso
menu_sigue:		; Repone la vida y la MP
	ld hl,(0e42eh)		;43c8   ; 0xE42E MP de Ki, la suya
	ld (0e433h),hl		;43cb   ; 0xE433 MP que le queda a Ki en el piso
	ld hl,(0e44eh)		;43ce   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e453h),hl		;43d1   ; 0xE453 vida de Gil (BCD, alto)
menu_carga:		; Tiempo y piso
	ld hl,02001h		;43d4
	ld (0e9feh),hl		;43d7   ; 0xE9FE tiempo que queda (BCD, alto)
	call prepara_piso		;43da   ; los enemigos y la ventana del piso
	ld a,001h		;43dd
	ld (0e40dh),a		;43df   ; 0xE40D misma partida: no se repone la vida
	ld a,(0e300h)		;43e2   ; 0xE300 piso
	or a			;43e5
	jr z,primer_piso		;43e6   ; primer_piso: Primera vez en el piso 0
	ld a,001h		;43e8
	ld (0e303h),a		;43ea   ; 0xE303 la entrada ya ha acabado
	jr carga_piso		;43ed   ; carga_piso: Fichas, clave en el PAC, paleta y RAM a cero
primer_piso:		; Primera vez en el piso 0: Ki coge la vara
	di			;43ef
	ld a,001h		;43f0   ; banco 1
	ld (077ffh),a		;43f2   ; 0x77FF mapper: ventana 0x8000
	call 08045h		;43f5   ; b01 j_carga_entrada: Los de la entrada del piso 0
	ld a,(0e300h)		;43f8   ; 0xE300 piso
	or a			;43fb
	jr nz,cruza_puerta		;43fc   ; cruza_puerta: IX apunta a la puerta
	xor a			;43fe
	ld (0e303h),a		;43ff   ; 0xE303 la entrada ya ha acabado
	ld ix,04ad4h		;4402   ; la puerta que lleva al piso 0

; ----------------------------------------------------------------------
; ===== CARGAR UN PISO =====
; ----------------------------------------------------------------------
cruza_puerta:		; IX apunta a la puerta: pantalla de paso y el piso nuevo
	di			;4406
	ld a,0c9h		;4407   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;4409   ; 0xFD9F H.TIMI
	push ix		;440c   ; se guarda para despues
	ld a,00ah		;440e   ; banco a
	ld (077ffh),a		;4410   ; 0x77FF mapper: ventana 0x8000
	ld d,(ix+002h)		;4413   ; +0x02 clase de puerta
	push de			;4416
	ld a,00dh		;4417   ; musica 13
	call toca_musica		;4419   ; toca_musica: Empieza la musica A
	pop de			;441c
	ld a,002h		;441d   ; banco 2
	ld (077ffh),a		;441f   ; 0x77FF mapper: ventana 0x8000
	call 0a9eeh		;4422   ; el letrero, si toca
	pop ix		;4425
	ld a,(0ea49h)		;4427   ; 0xEA49 ya se ha sentado
	or a			;442a
	jr z,cruza_puerta_ya		;442b   ; cruza_puerta_ya: Enemigos fuera, ventana y numero de piso
	ld ix,04ad7h		;442d   ; se ha despertado el hombre del piso 0x58: al 0x5A
cruza_puerta_ya:		; Enemigos fuera, ventana y numero de piso
	call borra_enemigos		;4431   ; borra_enemigos: Y todas las marcas de hechizos
	call salida_de_puerta		;4434   ; salida_de_puerta: De la puerta IX
	ld a,(ix+005h)		;4437   ; +0x05 a que piso, mas 1
	dec a			;443a   ; guardado con uno de mas
	ld (0e300h),a		;443b   ; 0xE300 piso
carga_piso:		; Fichas, clave en el PAC, paleta y RAM a cero
	di			;443e
	ld a,002h		;443f   ; banco 2
	ld (077ffh),a		;4441   ; 0x77FF mapper: ventana 0x8000
	call 0a9e2h		;4444   ; las fichas de Ki y Gil
	ld a,002h		;4447   ; banco 2
	di			;4449
	ld (077ffh),a		;444a   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;444d   ; 0xE9F5 banco puesto en 0x8000
	ei			;4450
	call 0a9d3h		;4451   ; los hechizos que alcanza la MP
	di			;4454
	ld a,002h		;4455   ; banco 2
	ld (077ffh),a		;4457   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;445a   ; 0xE9F5 banco puesto en 0x8000
	call 0a9f4h		;445d   ; b02 w_color_muro: El color del muro
	ld a,003h		;4460   ; banco 3
	ld (077ffh),a		;4462   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4465   ; sin puertas abiertas ni enemigos
	ld hl,0e000h		;4468
	ld de,0e001h		;446b
	ld bc,002ffh		;446e
	ld (hl),000h		;4471
	ldir		;4473
	ld ix,0ea4ah		;4475   ; los cuatro bichos del piso 0x64
	ld de,00020h		;4479
	ld a,00eh		;447c
	ld bc,00401h		;447e
figuras_prepara:		; X, Y y paso de cada una
	ld (ix+001h),a		;4481   ; +0x01 X, en casillas (0 a 127)
	ld (ix+002h),009h		;4484   ; +0x02 Y, en casillas (0 a 63)
	ld (ix+008h),c		;4488   ; +0x08 vida, BCD alto
	add a,006h		;448b
	add ix,de		;448d
	inc c			;448f
	djnz figuras_prepara		;4490   ; figuras_prepara: X, Y y paso de cada una
	ld a,(0e300h)		;4492   ; 0xE300 piso
	cp 058h		;4495
	jr nz,figuras_prepara_44A4		;4497   ; solo en el piso 0x58
	ld a,001h		;4499   ; banco 1
	di			;449b
	ld (077ffh),a		;449c   ; 0x77FF mapper: ventana 0x8000
	call 0804bh		;449f   ; b01 j_carga58: Sus dibujos
	jr carga_dibujos		;44a2   ; carga_dibujos: Sprites fuera, casillas del fondo, mapa y enemigos
figuras_prepara_44A4:
	cp 064h		;44a4
	jr nz,carga_dibujos		;44a6   ; solo en el 0x64
	ld a,001h		;44a8   ; banco 1
	di			;44aa
	ld (077ffh),a		;44ab   ; 0x77FF mapper: ventana 0x8000
	call 08051h		;44ae   ; b01 j_carga64: Sus dibujos
carga_dibujos:		; Sprites fuera, casillas del fondo, mapa y enemigos
	call quita_hechizos		;44b1   ; quita_hechizos: Los ocho sprites y sus fichas, fuera
	call carga_casillas		;44b4   ; las casillas a la VRAM
	call monta_mapa		;44b7   ; el mapa a la RAM
	ld a,001h		;44ba   ; banco 1
	di			;44bc
	ld (077ffh),a		;44bd   ; 0x77FF mapper: ventana 0x8000
	call 08054h		;44c0   ; los enemigos y sus dibujos
	call borra_paginas		;44c3   ; borra_paginas: Las paginas 0 y 1, a cero
	ld a,(0e303h)		;44c6   ; 0xE303 la entrada ya ha acabado
	or a			;44c9
	jp z,entrada_torre		;44ca   ; entrada_torre: Ki coge la Blue Crystal Rod de su pedestal
	ld a,(0e40dh)		;44cd   ; si repite partida, no ensena la clave
	or a			;44d0
	jr nz,entra_piso		;44d1   ; entra_piso: El marcador, la musica y la salida de los dos
	ld a,002h		;44d3   ; banco 2
	ld (077ffh),a		;44d5   ; 0x77FF mapper: ventana 0x8000
	call 0a9b8h		;44d8   ; b02 w_ensena_clave: NEXT ROOM IS ... AND ROOM PASS IS ...
	ld hl,00000h		;44db
ensena_clave:		; Hasta que se pulse
	push hl			;44de
	ld a,002h		;44df   ; banco 2
	di			;44e1
	ld (077ffh),a		;44e2   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;44e5   ; 0xE9F5 banco puesto en 0x8000
	ei			;44e8
	call 0a9cah		;44e9   ; b02 w_mandos: Leer los dos mandos
	pop hl			;44ec
	ld a,(0e717h)		;44ed   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;44f0
	inc a			;44f2
	jr nz,entra_piso		;44f3   ; entra_piso: El marcador, la musica y la salida de los dos
	dec hl			;44f5
	ld a,h			;44f6   ; ¿HL = 0?
	or l			;44f7
	jr nz,ensena_clave		;44f8   ; ensena_clave: Hasta que se pulse
entra_piso:		; El marcador, la musica y la salida de los dos
	call pinta_marcador		;44fa   ; pinta_marcador: Todo el pie de la pantalla
	ld a,(0e300h)		;44fd   ; 0xE300 piso
	cp 07fh		;4500
	jr nz,entra_piso_sale		;4502   ; el piso 0x7F es el final
	ld a,002h		;4504   ; banco 2
	ld (077ffh),a		;4506   ; 0x77FF mapper: ventana 0x8000
	call 0a9c4h		;4509   ; b02 w_felicita: El texto del final
	ld a,0c3h		;450c   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;450e   ; 0xFD9F H.TIMI
	ld a,00bh		;4511   ; musica 11
	call toca_musica		;4513   ; toca_musica: Empieza la musica A
	ld hl,00007h		;4516   ; 0.7 vueltas
	call espera		;4519   ; espera: HL vueltas de 0x10000 menos
	call prepara_sprites		;451c   ; prepara_sprites: Colores, tabla y dibujos de los sprites del pie
	call pinta_nombre_piso		;451f   ; pinta_nombre_piso: Las 16 letras del piso
	call pinta_cifras		;4522   ; pinta_cifras: Las 14 letras del tiempo y la vida, como sprites
	call pinta_cursor		;4525   ; pinta_cursor: El dibujo del cursor del menu, el 0x50 de los sprites
entra_piso_sale:		; Abre la puerta por la que salen
	ld a,0ffh		;4528
	ld (0e717h),a		;452a   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ld a,(0f017h)		;452d   ; 0xF017 ha caido por una trampa
	or a			;4530   ; si ha caido por una trampa no hay puerta
	jr nz,entra_piso_pinta		;4531   ; entra_piso_pinta: Pinta el fondo entero y pone la interrupcion del juego
	di			;4533
	ld a,002h		;4534   ; banco 2
	ld (077ffh),a		;4536   ; 0x77FF mapper: ventana 0x8000
	call 0a9e8h		;4539   ; b02 w_puerta_abre: La puerta de Ki, abierta
	push af			;453c
	push hl			;453d
entra_piso_pinta:		; Pinta el fondo entero y pone la interrupcion del juego
	call pinta_ventana		;453e   ; pinta_ventana: Las 32 x 24 casillas, en la pagina 0
	di			;4541
	ld a,0c3h		;4542   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;4544   ; 0xFD9F H.TIMI
	ld hl,interrupcion		;4547
	ld (0fda0h),hl		;454a   ; 0xFDA0 a donde salta H.TIMI
	ei			;454d
	ld a,(0f017h)		;454e   ; 0xF017 ha caido por una trampa
	or a			;4551
	jp nz,piso_musica		;4552   ; piso_musica: Deja acabar la musica de la puerta y pone la del piso
	ld a,00ah		;4555   ; musica 10
	call toca_musica		;4557   ; toca_musica: Empieza la musica A
	ld a,005h		;455a
	ld (0e718h),a		;455c   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;455f   ; 0xE719 rumbo del mando de Gil
	ld b,002h		;4562   ; dos cuadros
entra_piso_pasos:		; Andan hacia abajo
	push bc			;4564
entra_piso_pasos_4565:
	ld a,(0e71ah)		;4565   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;4568
	jr nz,entra_piso_pasos_4565		;4569   ; entra_piso_pasos_4565
	call paso		;456b   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	pop bc			;456e
	djnz entra_piso_pasos		;456f   ; entra_piso_pasos: Andan hacia abajo
	pop hl			;4571
	pop af			;4572
	cp 05eh		;4573   ; 0x5E es la puerta abierta
	jp z,piso_musica		;4575   ; piso_musica: Deja acabar la musica de la puerta y pone la del piso
	push af			;4578
	ld a,002h		;4579   ; banco 2
	di			;457b
	ld (077ffh),a		;457c   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;457f   ; 0xE9F5 banco puesto en 0x8000
	ei			;4582
	pop af			;4583
	call 0a9ebh		;4584   ; la cierra
	ld de,(0e427h)		;4587   ; 0xE427 Ki: X, en casillas
	dec d			;458b
	dec d			;458c
	call en_ventana_de		;458d   ; en_ventana_de: Casilla E, D
	ld l,b			;4590
	ld h,000h		;4591
	ld b,h			;4593
	add hl,hl			;4594   ; x2
	add hl,hl			;4595   ; x4
	add hl,hl			;4596   ; x8
	add hl,hl			;4597   ; x16
	add hl,hl			;4598   ; x32
	add hl,bc			;4599
	ld bc,0e000h		;459a
	add hl,bc			;459d
	ld c,004h		;459e
entra_piso_marca:		; Sus 4 x 4 casillas, por pintar
	ld b,004h		;45a0
entra_piso_marca_b:		; Una
	ld (hl),001h		;45a2
	inc hl			;45a4
	djnz entra_piso_marca_b		;45a5   ; entra_piso_marca_b: Una
	ld de,0001ch		;45a7
	add hl,de			;45aa
	dec c			;45ab
	jr nz,entra_piso_marca		;45ac   ; entra_piso_marca: Sus 4 x 4 casillas, por pintar
	jp piso_musica		;45ae   ; piso_musica: Deja acabar la musica de la puerta y pone la del piso
entrada_torre:		; Ki coge la Blue Crystal Rod de su pedestal: 16 dibujos
	call pinta_marcador		;45b1   ; pinta_marcador: Todo el pie de la pantalla
	di			;45b4
	ld a,0c3h		;45b5   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;45b7   ; 0xFD9F H.TIMI
	ld hl,interrupcion		;45ba
	ld (0fda0h),hl		;45bd   ; 0xFDA0 a donde salta H.TIMI
	ei			;45c0
	ld hl,(0e427h)		;45c1   ; 0xE427 Ki: X, en casillas
	push hl			;45c4
	dec l			;45c5
	dec l			;45c6
	ld (0e427h),hl		;45c7   ; 0xE427 Ki: X, en casillas
	ld a,0ffh		;45ca
	ld (0e445h),a		;45cc   ; 0xE445 cuenta de la salida
	ld (0e717h),a		;45cf   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	xor a			;45d2
	ld (0e718h),a		;45d3   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;45d6   ; 0xE719 rumbo del mando de Gil
	call pinta_ventana		;45d9   ; pinta_ventana: Las 32 x 24 casillas, en la pagina 0
	ld a,008h		;45dc   ; musica 8
	call toca_musica		;45de   ; toca_musica: Empieza la musica A
entrada_torre_a:		; Hasta que el paso llega a cero
	call paso		;45e1   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	ld a,(0e445h)		;45e4   ; 0xE445 cuenta de la salida
	or a			;45e7
	jr nz,entrada_torre_a		;45e8   ; entrada_torre_a: Hasta que el paso llega a cero
	ld hl,00002h		;45ea   ; 0.2 vueltas
	call espera		;45ed   ; espera: HL vueltas de 0x10000 menos
entrada_torre_b:		; Y hasta el 15
	call paso		;45f0   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	ld a,(0e445h)		;45f3   ; 0xE445 cuenta de la salida
	cp 00fh		;45f6
	jr nz,entrada_torre_b		;45f8   ; entrada_torre_b: Y hasta el 15
	ld a,001h		;45fa
	ld (0e303h),a		;45fc   ; 0xE303 la entrada ya ha acabado
	ld (0e444h),a		;45ff   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	pop hl			;4602
	ld (0e427h),hl		;4603   ; 0xE427 Ki: X, en casillas
	ld hl,00004h		;4606   ; 0.4 vueltas
	call espera		;4609   ; espera: HL vueltas de 0x10000 menos
entrada_torre_c:		; Espera a que se vea
	ld a,(0e71ah)		;460c   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;460f
	jr nz,entrada_torre_c		;4610   ; entrada_torre_c: Espera a que se vea
	call paso		;4612   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
piso_musica:		; Deja acabar la musica de la puerta y pone la del piso
	ld a,(0ee1bh)		;4615   ; 0xEE1B musica
	cp 008h		;4618
	jr nz,piso_musica_4621		;461a   ; piso_musica_4621
	ld hl,00003h		;461c
	jr piso_espera		;461f   ; piso_espera: Un rato
piso_musica_4621:
	cp 00ah		;4621
	jr nz,piso_empieza		;4623   ; piso_empieza: La musica del piso y a jugar
	ld hl,00004h		;4625   ; 0.4 vueltas
piso_espera:		; Un rato
	call espera		;4628   ; espera: HL vueltas de 0x10000 menos
piso_empieza:		; La musica del piso y a jugar
	ld a,(0e300h)		;462b   ; 0xE300 piso
	cp 07fh		;462e
	jp z,final		;4630   ; el final
	call musica_del_piso		;4633   ; musica_del_piso: La que toca en este
	xor a			;4636
	ld (0f017h),a		;4637   ; 0xF017 ha caido por una trampa
	ld (0e40dh),a		;463a   ; 0xE40D misma partida: no se repone la vida
	ld (0e444h),a		;463d   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	ld a,(0f014h)		;4640   ; 0xF014 pasos que quedan de la demostracion
	or a			;4643
	jr nz,piso_llaves		;4644   ; piso_llaves: En el 0x7E la llave la dan los enemigos
	ld a,001h		;4646
	ld (0f012h),a		;4648   ; ya se puede seguir la partida
piso_llaves:		; En el 0x7E la llave la dan los enemigos
	ld a,(0e41bh)		;464b   ; 0xE41B piso 0x7E sin enemigos
	ld (0eb78h),a		;464e   ; 0xEB78 la segunda llave de Gil

; ----------------------------------------------------------------------
; ===== EL BUCLE DEL PISO =====
; ----------------------------------------------------------------------
bucle:		; Un paso: la demostracion o el mando, mover, llaves, puertas, tiempo y muertes
	ld a,(0e71ah)		;4651   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;4654   ; aun no se ha visto el cuadro anterior
	jr nz,mando		;4655   ; mando: Lee los mandos
	ld a,(0f014h)		;4657   ; 0xF014 pasos que quedan de la demostracion
	dec a			;465a
	jp m,mando		;465b   ; no es demostracion
	ld (0f014h),a		;465e   ; 0xF014 pasos que quedan de la demostracion
	cp 032h		;4661   ; sus ultimos 0x32 pasos no se ven
	jr nc,demo_sigue		;4663   ; demo_sigue: ¿Ha pulsado alguien?
demo_acaba:		; Repone lo que habia y a la presentacion
	xor a			;4665
	ld (0f014h),a		;4666   ; 0xF014 pasos que quedan de la demostracion
	call repone_partida		;4669   ; repone_partida: Lo que habia antes de la demostracion
	jp otra_partida		;466c   ; otra_partida: Musica fuera, y a decidir
demo_sigue:		; ¿Ha pulsado alguien?
	ld a,(0f014h)		;466f   ; 0xF014 pasos que quedan de la demostracion
	ex af,af'			;4672
	xor a			;4673
	ld (0f014h),a		;4674   ; 0xF014 pasos que quedan de la demostracion
	ld a,002h		;4677   ; banco 2
	di			;4679
	ld (077ffh),a		;467a   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;467d   ; 0xE9F5 banco puesto en 0x8000
	ei			;4680
	call 0a9cah		;4681   ; b02 w_mandos: Leer los dos mandos
	ld a,(0e717h)		;4684   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;4687
	inc a			;4689
	jr nz,demo_acaba		;468a   ; demo_acaba: Repone lo que habia y a la presentacion
	ex af,af'			;468c
	ld (0f014h),a		;468d   ; 0xF014 pasos que quedan de la demostracion
	ld a,(0e41eh)		;4690   ; 0xE41E piso de la demostracion
	or a			;4693
	ld de,0b886h		;4694   ; la grabacion del piso 0
	jr z,demo_lee		;4697   ; demo_lee: Cuatro bytes por paso
	sub 034h		;4699
	ld de,0b9c6h		;469b   ; la del 0x34
	jr z,demo_lee		;469e   ; demo_lee: Cuatro bytes por paso
	ld de,0bb06h		;46a0   ; la del 0x4C
demo_lee:		; Cuatro bytes por paso: rumbo de Ki, de Gil, botones y boton de antes
	ld a,003h		;46a3   ; banco 3
	di			;46a5
	ld (077ffh),a		;46a6   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;46a9   ; 0xE9F5 banco puesto en 0x8000
	ei			;46ac
	ld a,(0f014h)		;46ad   ; 0xF014 pasos que quedan de la demostracion
	cpl			;46b0   ; 0x80 pasos
	and 07fh		;46b1
	ld l,a			;46b3
	ld h,000h		;46b4
	add hl,hl			;46b6   ; x2
	add hl,hl			;46b7   ; x2
	add hl,de			;46b8
	ld de,0e718h		;46b9   ; 0xE718 rumbo del mando de Ki
	ldi		;46bc
	ld de,0e719h		;46be   ; 0xE719 rumbo del mando de Gil
	ldi		;46c1
	ld de,0e717h		;46c3   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ldi		;46c6
	ld de,0e9f1h		;46c8   ; 0xE9F1 el boton, antes
	ldi		;46cb
mando:		; Lee los mandos; F1 para la partida
	ld a,002h		;46cd   ; banco 2
	di			;46cf
	ld (077ffh),a		;46d0   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;46d3   ; 0xE9F5 banco puesto en 0x8000
	ei			;46d6
	call 0a9cah		;46d7   ; b02 w_mandos: Leer los dos mandos
	ld a,(0f014h)		;46da   ; 0xF014 pasos que quedan de la demostracion
	or a			;46dd
	jr nz,recarga		;46de   ; recarga: Duo Dimension
	ld a,006h		;46e0
	call 0a9cdh		;46e2   ; la fila 6 del teclado
	bit 5,a		;46e5   ; F1: pausa
	jr nz,recarga		;46e7   ; recarga: Duo Dimension
pausa:		; Quieto hasta que alguien toque algo
	ld a,002h		;46e9   ; banco 2
	di			;46eb
	ld (077ffh),a		;46ec   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;46ef   ; 0xE9F5 banco puesto en 0x8000
	ei			;46f2
	call 0a9cah		;46f3   ; b02 w_mandos: Leer los dos mandos
	ld a,(0e717h)		;46f6   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;46f9
	inc a			;46fb
	jr nz,recarga		;46fc   ; recarga: Duo Dimension
	ld a,(0e718h)		;46fe   ; 0xE718 rumbo del mando de Ki
	or a			;4701
	jr nz,recarga		;4702   ; recarga: Duo Dimension
	ld a,(0e719h)		;4704   ; 0xE719 rumbo del mando de Gil
	or a			;4707
	jr z,pausa		;4708   ; pausa: Quieto hasta que alguien toque algo
recarga:		; Duo Dimension: el mismo piso otra vez
	ld a,(0e41ch)		;470a   ; 0xE41C Duo Dimension: recargar el piso
	or a			;470d
	jr z,juega		;470e   ; juega: Mueve todo y mira llaves y puertas
	ld (0e40dh),a		;4710   ; 0xE40D misma partida: no se repone la vida
	ld a,(0e300h)		;4713   ; 0xE300 piso
	cp 07eh		;4716
	jr nz,recarga_ya		;4718   ; en el piso 0x7E
	ld a,(0e41ch)		;471a   ; 0xE41C Duo Dimension: recargar el piso
	or a			;471d
	jr z,recarga_ya		;471e   ; recarga_ya: Para la musica y vuelve a cargar
	ld a,(0e41bh)		;4720   ; 0xE41B piso 0x7E sin enemigos
	or a			;4723
	jr nz,recarga_ya		;4724   ; recarga_ya: Para la musica y vuelve a cargar
	ld a,001h		;4726   ; Duo Dimension saca la llave
	ld (0e41bh),a		;4728   ; 0xE41B piso 0x7E sin enemigos
	ld a,008h		;472b   ; efecto 0x8
	ld (0ed02h),a		;472d   ; 0xED02 efecto que se pide
recarga_ya:		; Para la musica y vuelve a cargar
	di			;4730
	ld a,0c9h		;4731   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;4733   ; 0xFD9F H.TIMI
	ld a,006h		;4736   ; banco 6
	ld (077ffh),a		;4738   ; 0x77FF mapper: ventana 0x8000
	call 08006h		;473b   ; b06 v_calla: Callar
	call repite_piso		;473e   ; repite_piso: Guarda el tiempo
	jp carga_piso		;4741   ; carga_piso: Fichas, clave en el PAC, paleta y RAM a cero
juega:		; Mueve todo y mira llaves y puertas
	call paso		;4744   ; todo lo que se mueve
	call abre_puertas		;4747   ; las llaves en las puertas
	call entra_puerta		;474a   ; las puertas en que se entra
	ld a,(0e9fdh)		;474d   ; 0xE9FD cuadros del segundo
	cp 050h		;4750   ; 80 cuadros: un segundo de la torre
	jp c,mira_muertes		;4752   ; mira_muertes: ¿Ha muerto alguno?
	ld hl,0e9feh		;4755   ; 0xE9FE tiempo que queda (BCD, alto)
	ld a,(hl)			;4758
	inc hl			;4759
	or (hl)			;475a
	jr nz,resta_segundo		;475b   ; se acabo el tiempo
	ld a,(0e404h)		;475d   ; 0xE404 See Status: se ve el tiempo
	or a			;4760
	jr z,segundo_nuevo		;4761   ; segundo_nuevo: El veneno quita 1
	ld a,030h		;4763
	ld (0e7b1h),a		;4765   ; un cero
	jr segundo_nuevo		;4768   ; segundo_nuevo: El veneno quita 1
resta_segundo:		; Uno menos, en BCD
	ld de,00001h		;476a
	ld a,(hl)			;476d
	sub e			;476e
	daa			;476f   ; en BCD
	ld (hl),a			;4770
	dec hl			;4771
	ld a,(hl)			;4772
	sbc a,d			;4773
	daa			;4774   ; en BCD
	ld (hl),a			;4775
	ld a,(0e404h)		;4776   ; 0xE404 See Status: se ve el tiempo
	or a			;4779
	jr z,segundo_nuevo		;477a   ; segundo_nuevo: El veneno quita 1
	call escribe_tiempo		;477c   ; escribe_tiempo: Las tres cifras del tiempo
segundo_nuevo:		; El veneno quita 1
	xor a			;477f
	ld (0e9fdh),a		;4780   ; 0xE9FD cuadros del segundo
	ld a,(0ea1fh)		;4783   ; 0xEA1F Gil envenenado
	or a			;4786
	jr z,mira_muertes		;4787   ; mira_muertes: ¿Ha muerto alguno?
	ld de,00001h		;4789   ; un punto
	ld a,001h		;478c   ; banco 1
	di			;478e
	ld (077ffh),a		;478f   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4792   ; 0xE9F5 banco puesto en 0x8000
	ei			;4795
	call 08036h		;4796   ; b01 j_quita_vida: Le quita DE a Gil
mira_muertes:		; ¿Ha muerto alguno?
	call pinta_cifras		;4799   ; pinta_cifras: Las 14 letras del tiempo y la vida, como sprites
	ld a,(0e464h)		;479c   ; 0xE464 que ha pasado con Gil (0x0A muere)
	ld hl,0e444h		;479f   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	or (hl)			;47a2
	jr z,sigue_vivo		;47a3   ; sigue_vivo: Extrasensory Hearing calla la musica
	ld a,00dh		;47a5   ; sin musica
	call toca_musica		;47a7   ; toca_musica: Empieza la musica A
	ld a,00fh		;47aa   ; efecto 0xf
	ld (0ed02h),a		;47ac   ; 0xED02 efecto que se pide
	xor a			;47af
	ld (0e718h),a		;47b0   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;47b3   ; 0xE719 rumbo del mando de Gil
	dec a			;47b6
	ld (0e717h),a		;47b7   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ld b,008h		;47ba   ; ocho parpadeos
muere:		; Parpadea el que ha muerto
	ld a,(0e71ah)		;47bc   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;47bf
	jr nz,muere		;47c0   ; muere: Parpadea el que ha muerto
	push bc			;47c2
	ld a,b			;47c3
	and 001h		;47c4
	ld b,a			;47c6
	ld a,(0e464h)		;47c7   ; 0xE464 que ha pasado con Gil (0x0A muere)
	or a			;47ca
	jr z,muere_ki		;47cb   ; muere_ki: Y Ki, si es ella
	ld a,b			;47cd
	ld (0e446h),a		;47ce   ; 0xE446 Gil: vive
muere_ki:		; Y Ki, si es ella
	ld a,(0e444h)		;47d1   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	or a			;47d4
	jr z,muere_pinta		;47d5   ; muere_pinta: Un cuadro
	ld a,b			;47d7
	ld (0e426h),a		;47d8   ; 0xE426 Ki: vive
muere_pinta:		; Un cuadro
	call paso		;47db   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	pop bc			;47de
	djnz muere		;47df   ; muere: Parpadea el que ha muerto
	di			;47e1
	xor a			;47e2
	ld (0ed02h),a		;47e3   ; 0xED02 efecto que se pide
	ld a,006h		;47e6   ; banco 6
	ld (077ffh),a		;47e8   ; 0x77FF mapper: ventana 0x8000
	call 08006h		;47eb   ; b06 v_calla: Callar
	ld a,002h		;47ee   ; banco 2
	ld (077ffh),a		;47f0   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;47f3   ; 0xE9F5 banco puesto en 0x8000
	jp 0a9b5h		;47f6   ; GAME OVER
sigue_vivo:		; Extrasensory Hearing calla la musica
	ld a,(0eb6eh)		;47f9   ; 0xEB6E Extrasensory Hearing
	or a			;47fc
	jp z,sigue_vivo_4805		;47fd   ; sigue_vivo_4805
	ld a,00dh		;4800   ; musica 13
	call toca_musica		;4802   ; toca_musica: Empieza la musica A
sigue_vivo_4805:
	ld a,002h		;4805   ; banco 2
	di			;4807
	ld (077ffh),a		;4808   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;480b   ; 0xE9F5 banco puesto en 0x8000
	ei			;480e
	call 0a9d3h		;480f   ; b02 w_aprendidos: Los hechizos que alcanza la MP
	ld a,(0ea48h)		;4812   ; 0xEA48 el hombre del 0x58 se despierta
	dec a			;4815
	jr nz,mira_vida		;4816   ; mira_vida: Con el boton B se repinta el pie
	ld a,002h		;4818   ; el hombre del 0x58 se despierta
	ld (0ea48h),a		;481a   ; 0xEA48 el hombre del 0x58 se despierta
	xor a			;481d
	call toca_musica		;481e   ; toca_musica: Empieza la musica A
mira_vida:		; Con el boton B se repinta el pie; sin vida, muere
	ld a,(0e717h)		;4821   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	and 020h		;4824
	call z,marca_pie		;4826   ; marca_pie: Las tres ultimas filas, por pintar
	ld hl,(0e453h)		;4829   ; 0xE453 vida de Gil (BCD, alto)
	ld a,h			;482c   ; ¿HL = 0?
	or l			;482d
	jr nz,mira_piso_7E		;482e   ; mira_piso_7E: En el piso 0x7E la llave sale al matar a los ocho ultimos
	ld a,00ah		;4830
	ld (0e464h),a		;4832   ; 0xE464 que ha pasado con Gil (0x0A muere)
mira_piso_7E:		; En el piso 0x7E la llave sale al matar a los ocho ultimos
	ld a,(0e300h)		;4835   ; 0xE300 piso
	cp 07eh		;4838
	jr nz,mira_tiempo		;483a   ; mira_tiempo: Cuando quedan 29, el aviso
	ld a,(0e41bh)		;483c   ; 0xE41B piso 0x7E sin enemigos
	or a			;483f
	jr nz,mira_tiempo		;4840   ; mira_tiempo: Cuando quedan 29, el aviso
	ld hl,0e4e6h		;4842   ; 0xE4E6 el quinto enemigo
	ld de,00020h		;4845   ; de ficha en ficha
	ld b,008h		;4848
mira_piso_7E_b:		; Vivo aun
	ld a,(hl)			;484a
	or a			;484b
	jr nz,mira_tiempo		;484c   ; mira_tiempo: Cuando quedan 29, el aviso
	add hl,de			;484e
	djnz mira_piso_7E_b		;484f   ; mira_piso_7E_b: Vivo aun
	ld a,001h		;4851   ; la segunda llave de Gil
	ld (0eb78h),a		;4853   ; 0xEB78 la segunda llave de Gil
	ld (0e41bh),a		;4856   ; 0xE41B piso 0x7E sin enemigos
	ld a,008h		;4859   ; efecto 0x8
	ld (0ed02h),a		;485b   ; 0xED02 efecto que se pide
mira_tiempo:		; Cuando quedan 29, el aviso; a cero, los fuegos fatuos
	ld hl,(0e9feh)		;485e   ; 0xE9FE tiempo que queda (BCD, alto)
	ld a,l			;4861
	or a			;4862
	jr nz,mira_tiempo_486F		;4863   ; mira_tiempo_486F
	ld a,h			;4865
	cp 029h		;4866   ; 29
	jr nz,mira_tiempo_486F		;4868   ; mira_tiempo_486F
	ld a,006h		;486a   ; efecto 0x6
	ld (0ed02h),a		;486c   ; 0xED02 efecto que se pide
mira_tiempo_486F:
	ld a,h			;486f   ; ¿HL = 0?
	or l			;4870   ; ¿0?
	jr nz,bucle_otra		;4871   ; bucle_otra: Otra vuelta
	ld a,002h		;4873   ; banco 2
	ld (077ffh),a		;4875   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4878   ; 0xE9F5 banco puesto en 0x8000
	call 0a9c1h		;487b   ; saca fuegos fatuos
bucle_otra:		; Otra vuelta
	jp bucle		;487e   ; bucle: Un paso
repone_partida:		; Lo que habia antes de la demostracion
	ld hl,(0e41fh)		;4881   ; 0xE41F copia de la MP para la demostracion
	ld (0e42eh),hl		;4884   ; 0xE42E MP de Ki, la suya
	ld hl,(0e421h)		;4887   ; 0xE421 copia de la experiencia
	ld (0e43bh),hl		;488a   ; 0xE43B experiencia ganada en el piso
	ld hl,(0e423h)		;488d   ; 0xE423 copia de la vida maxima
	ld (0e44eh),hl		;4890   ; 0xE44E vida maxima de Gil (BCD)
	ld a,(0e425h)		;4893   ; 0xE425 copia del piso
	ld (0e300h),a		;4896   ; 0xE300 piso
	ret			;4899

; ----------------------------------------------------------------------
; ===== PIEZAS SUELTAS =====
; ----------------------------------------------------------------------
quita_hechizos:		; Los ocho sprites y sus fichas, fuera
	ld hl,0e9d1h		;489a   ; 0xE9D1 sprites de los hechizos, para la VRAM
	ld b,008h		;489d
quita_hechizos_a:		; Dos sprites por vuelta
	ld (hl),0c8h		;489f
	inc hl			;48a1
	inc hl			;48a2
	ld (hl),080h		;48a3
	inc hl			;48a5
	inc hl			;48a6
	djnz quita_hechizos_a		;48a7   ; quita_hechizos_a: Dos sprites por vuelta
	ld hl,0e8d1h		;48a9   ; 0xE8D1 los ocho sprites de los hechizos
	ld de,00010h		;48ac
	ld bc,00800h		;48af
quita_hechizos_b:		; La ficha, parada
	ld (hl),c			;48b2
	add hl,de			;48b3
	djnz quita_hechizos_b		;48b4   ; quita_hechizos_b: La ficha, parada
	ld de,07650h		;48b6   ; VRAM 0x17650
	di			;48b9
	call pon_vram		;48ba   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,0d8h		;48bd   ; debajo de la pantalla
	out (c),a		;48bf
	ei			;48c1
	ret			;48c2
repite_piso:		; Guarda el tiempo; en el piso 0, la entrada
	ld a,(0e300h)		;48c3   ; 0xE300 piso
	or a			;48c6
	jr nz,prepara_piso		;48c7   ; prepara_piso: Apunta el tiempo del piso y busca su sitio de salida
	ld a,(0e41ch)		;48c9   ; 0xE41C Duo Dimension: recargar el piso
	or a			;48cc
	jp nz,primer_piso		;48cd   ; primer_piso: Primera vez en el piso 0
prepara_piso:		; Apunta el tiempo del piso y busca su sitio de salida
	ld hl,(0e300h)		;48d0   ; 0xE300 piso
	ld h,000h		;48d3
	add hl,hl			;48d5   ; x2
	ld de,0e304h		;48d6   ; dos bytes por piso
	add hl,de			;48d9
	ld de,(0e9feh)		;48da   ; 0xE9FE tiempo que queda (BCD, alto)
	ld (hl),e			;48de
	inc hl			;48df
	ld (hl),d			;48e0
	call borra_enemigos		;48e1   ; borra_enemigos: Y todas las marcas de hechizos
	ld a,00ah		;48e4   ; banco a
	ld (077ffh),a		;48e6   ; 0x77FF mapper: ventana 0x8000
	ld hl,(0e300h)		;48e9   ; 0xE300 piso
	ld h,000h		;48ec
	add hl,hl			;48ee   ; x2
	ld de,0b320h		;48ef   ; la tabla de puertas
	add hl,de			;48f2
	ld e,(hl)			;48f3
	inc hl			;48f4
	ld d,(hl)			;48f5
	push de			;48f6
	pop ix		;48f7
	jp salida_de_piso		;48f9   ; salida_de_piso: De la tabla del piso
borra_enemigos:		; Y todas las marcas de hechizos
	ld hl,0e466h		;48fc   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,0e467h		;48ff   ; 0xE467 X del primer enemigo
	ld bc,00899h		;4902   ; 0x899 bytes
	ld (hl),000h		;4905
	ldir		;4907
	ret			;4909
borra_libros:		; Los seis libros, cerrados
	ld hl,0e40eh		;490a   ; 0xE40E hechizo elegido
	ld de,0e40fh		;490d   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	ld bc,0000ch		;4910
	ld (hl),000h		;4913
	ldir		;4915
	ret			;4917
escribe_tiempo:		; Las tres cifras del tiempo
	ld hl,0e7afh		;4918   ; 0xE7AF el tiempo, en letras
	ld de,0e9feh		;491b   ; 0xE9FE tiempo que queda (BCD, alto)
	ld b,001h		;491e
	ld a,(de)			;4920
	or a			;4921
	jr nz,escribe_tiempo_a		;4922   ; escribe_tiempo_a: La segunda
	ld a,0f0h		;4924   ; sin ceros delante
	ld b,000h		;4926
escribe_tiempo_a:		; La segunda
	add a,030h		;4928   ; a ASCII
	ld (hl),a			;492a
	inc hl			;492b
	inc de			;492c
	ld a,(de)			;492d
	rra			;492e   ; la cifra alta
	rra			;492f
	rra			;4930
	rra			;4931
	and 00fh		;4932
	jr nz,escribe_tiempo_b		;4934   ; escribe_tiempo_b: La tercera
	bit 0,b		;4936
	jr nz,escribe_tiempo_b		;4938   ; escribe_tiempo_b: La tercera
	ld a,0f0h		;493a
escribe_tiempo_b:		; La tercera
	add a,030h		;493c   ; a ASCII
	ld (hl),a			;493e
	inc hl			;493f
	ld a,(de)			;4940
	and 00fh		;4941   ; 0 a 15
	add a,030h		;4943   ; a ASCII
	ld (hl),a			;4945
	ret			;4946
salida_de_puerta:		; De la puerta IX: donde sale Ki
	ld a,00ah		;4947   ; banco a
	ld (077ffh),a		;4949   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;494c   ; 0xE9F5 banco puesto en 0x8000
	ld e,(ix+003h)		;494f   ; +0x03 a donde lleva: X
	ld d,(ix+004h)		;4952   ; +0x04 a donde lleva: Y
	jr centra_ventana		;4955   ; centra_ventana: Ki queda en la columna 15, fila 10
salida_de_piso:		; De la tabla del piso: donde sale Ki
	ld a,00ah		;4957   ; banco a
	ld (077ffh),a		;4959   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;495c   ; 0xE9F5 banco puesto en 0x8000
	ld e,(ix+000h)		;495f   ; +0x00 X / 2
	ld d,(ix+001h)		;4962   ; +0x01 Y / 2
centra_ventana:		; Ki queda en la columna 15, fila 10
	ld a,e			;4965
	add a,a			;4966   ; x2
	ld (0e427h),a		;4967   ; 0xE427 Ki: X, en casillas
	ld b,00fh		;496a
	call resta_x		;496c   ; resta_x: A - B, en 128 columnas
	ld (0e706h),a		;496f   ; 0xE706 ventana: X, en casillas
	ld a,d			;4972
	add a,a			;4973   ; x2
	ld (0e428h),a		;4974   ; 0xE428 Ki: Y, en casillas
	ld b,00ah		;4977
	call resta_y		;4979   ; resta_y: A - B, en 64 filas
	ld (0e707h),a		;497c   ; 0xE707 ventana: Y, en casillas
	ret			;497f
borra_paginas:		; Las paginas 0 y 1, a cero
	di			;4980
	ld hl,00000h		;4981
	ld bc,06000h		;4984   ; 192 lineas
	push bc			;4987
	xor a			;4988
	call 0016bh		;4989   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	di			;498c
	ld hl,08000h		;498d
	pop bc			;4990   ; la pagina 1
	xor a			;4991
	jp 0016bh		;4992   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
wrtvdp:		; A al registro B
	out (099h),a		;4995
	ld a,b			;4997
	or 080h		;4998
	out (099h),a		;499a
	ret			;499c
espera:		; HL vueltas de 0x10000 menos
	dec de			;499d
	ld a,d			;499e   ; ¿DE = 0?
	or e			;499f
	jr nz,espera		;49a0   ; espera: HL vueltas de 0x10000 menos
	dec hl			;49a2
	ld a,h			;49a3   ; ¿HL = 0?
	or l			;49a4
	jr nz,espera		;49a5   ; espera: HL vueltas de 0x10000 menos
	ret			;49a7
musica_del_piso:		; La que toca en este
	ld hl,(0e300h)		;49a8   ; 0xE300 piso
	ld h,000h		;49ab
	ld de,049cfh		;49ad
	add hl,de			;49b0
	ld a,(hl)			;49b1
toca_musica:		; Empieza la musica A
	di			;49b2
	ld (0ee1bh),a		;49b3   ; 0xEE1B musica
	ld a,006h		;49b6   ; el banco del sonido
	ld (077ffh),a		;49b8   ; 0x77FF mapper: ventana 0x8000
	call 08003h		;49bb   ; b06 v_empieza: Empezar la musica de 0xEE1B
	ei			;49be
	ret			;49bf
pinta_marcador:		; Todo el pie de la pantalla
	call prepara_sprites		;49c0   ; prepara_sprites: Colores, tabla y dibujos de los sprites del pie
	call pinta_nombre_piso		;49c3   ; pinta_nombre_piso: Las 16 letras del piso
	call pinta_cifras		;49c6   ; pinta_cifras: Las 14 letras del tiempo y la vida, como sprites
	call pinta_cursor		;49c9   ; pinta_cursor: El dibujo del cursor del menu, el 0x50 de los sprites
	jp pinta_hechizo		;49cc   ; pinta_hechizo: Que hechizo es el elegido, su nombre y su dibujo

; ----------------------------------------------------------------------
; DATOS MUSICAS_PISO: La musica de cada piso, uno por byte
;   0x49cf..0x4a4f  (128 bytes)
DATA_MUSICAS_PISO:
	defb 000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 49cf  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; 49df  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; 49ef  ................
	defb 001h,000h,001h,000h,004h,000h,001h,000h,000h,000h,000h,000h,000h,001h,000h,003h	; 49ff  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,001h,000h,000h,001h,003h,001h,000h,001h	; 4a0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,001h,000h,000h,000h,001h	; 4a1f  ................
	defb 000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,001h,000h,000h,000h,000h,000h	; 4a2f  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,005h,009h	; 4a3f  ................

; ----------------------------------------------------------------------
; DATOS GASTO: La MP que gasta cada hechizo (64 palabras); b02:AF00 es la
;   misma tabla
;   0x4a4f..0x4acf  (128 bytes)
DATA_GASTO:
	defw 00000h,00002h,00004h,00008h,00010h,00020h,00040h,00080h	; 4a4f
	defw 00100h,00200h,00400h,00800h,01000h,00001h,00001h,00009h	; 4a5f
	defw 00015h,00027h,0003fh,0008eh,0012fh,001c5h,00712h,00e5ah	; 4a6f
	defw 00001h,0000bh,00015h,0002ah,000c2h,0021ch,005dch,01770h	; 4a7f
	defw 00001h,0000ah,0001eh,0005ah,000fah,00384h,004b0h,01388h	; 4a8f
	defw 01f40h,00002h,00005h,0000bh,00017h,00031h,00060h,000c0h	; 4a9f
	defw 00186h,00322h,004cah,0061bh,00c32h,00000h,00000h,00001h	; 4aaf
	defw 0001bh,00058h,000a2h,001ach,0064ch,007d1h,00b4ch,01388h	; 4abf

; ----------------------------------------------------------------------
; DATOS NOMBRE_FABRICA: "NMCDMP", 1, 0: el nombre de quien no pone ninguno
;   0x4acf..0x4ad7  (8 bytes)
DATA_NOMBRE_FABRICA:
	defb 04eh,04dh,043h,044h,04dh,050h,001h,000h	; 4acf  NMCDMP..

; ----------------------------------------------------------------------
; DATOS PUERTAS_FIJAS: Las dos puertas que no estan en la tabla: X, Y y piso +
;   1 (0x10, 0x0F, al 0) y (0x0A, 6, al 0x5A)
;   0x4ad7..0x4add  (6 bytes)
DATA_PUERTAS_FIJAS:
	defb 010h,00fh,001h,00ah,006h,05bh	; 4ad7

; ======================================================================
; CODIGO 0x4add..0x4c5d  (384 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL FONDO =====
; ----------------------------------------------------------------------
pinta_ventana:		; Las 32 x 24 casillas, en la pagina 0
	di			;4add
	ld a,01fh		;4ade
	ld b,002h		;4ae0   ; R#2
	call wrtvdp		;4ae2   ; wrtvdp: A al registro B
	ld hl,00000h		;4ae5
	ld (0e70dh),hl		;4ae8   ; 0xE70D X de destino
	ld (0e70fh),hl		;4aeb   ; 0xE70F Y de destino
	ld hl,(0e706h)		;4aee   ; 0xE706 ventana: X, en casillas
	ld b,018h		;4af1   ; 24 filas
pinta_ventana_fila:		; Una fila
	push hl			;4af3
	push bc			;4af4
	call pinta_fila		;4af5   ; 32 casillas
	ld hl,00000h		;4af8
	ld (0e70dh),hl		;4afb   ; 0xE70D X de destino
	ld hl,(0e70fh)		;4afe   ; 0xE70F Y de destino
	ld de,00008h		;4b01
	add hl,de			;4b04
	ld (0e70fh),hl		;4b05   ; 0xE70F Y de destino
	pop bc			;4b08
	pop hl			;4b09
	inc h			;4b0a
	ld a,h			;4b0b
	cp 040h		;4b0c   ; ¿pasa del borde?
	jr c,pinta_ventana_otra		;4b0e   ; pinta_ventana_otra: La siguiente
	ld h,000h		;4b10   ; da la vuelta: 64 casillas de alto
pinta_ventana_otra:		; La siguiente
	djnz pinta_ventana_fila		;4b12   ; pinta_ventana_fila: Una fila
	ret			;4b14
carga_casillas:		; Las casillas del piso a la fila 0xC0 de la VRAM: suelo, muro, puertas y llaves
	ld hl,00000h		;4b15
	ld (0e709h),hl		;4b18   ; 0xE709 orden del VDP: X de origen
	ld hl,000c0h		;4b1b
	ld (0e70bh),hl		;4b1e   ; fila 192
	ld hl,00008h		;4b21
	ld (0e70dh),hl		;4b24   ; 0xE70D X de destino
	ld (0e70fh),hl		;4b27   ; 0xE70F Y de destino
	di			;4b2a
	ld a,004h		;4b2b   ; banco 4
	ld (077ffh),a		;4b2d   ; 0x77FF mapper: ventana 0x8000
	ld b,020h		;4b30   ; 32 casillas de muro
	ld de,0a000h		;4b32
	call manda_casillas		;4b35   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4b38   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld b,014h		;4b3b   ; 20 de escaleras
	call manda_casillas		;4b3d   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ld c,008h		;4b40   ; ocho veces la misma: el suelo
carga_casillas_suelo:		; Una
	ld b,001h		;4b42
	ld de,0a540h		;4b44
	call manda_casillas		;4b47   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	dec c			;4b4a
	jr nz,carga_casillas_suelo		;4b4b   ; carga_casillas_suelo: Una
	ld b,004h		;4b4d   ; las cuatro de la puerta
	ld de,0a780h		;4b4f
	call manda_casillas		;4b52   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4b55   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld b,00ah		;4b58   ; las diez que tapan las llaves
	call manda_casillas		;4b5a   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ld c,009h		;4b5d
carga_casillas_llave:		; Nueve iguales
	ld b,001h		;4b5f
	ld de,0a940h		;4b61
	call manda_casillas		;4b64   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	dec c			;4b67
	jr nz,carga_casillas_llave		;4b68   ; carga_casillas_llave: Nueve iguales
	ld c,002h		;4b6a
carga_casillas_mas:		; Dos
	ld b,001h		;4b6c
	ld de,0aa60h		;4b6e
	call manda_casillas		;4b71   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	dec c			;4b74
	jr nz,carga_casillas_mas		;4b75   ; carga_casillas_mas: Dos
	ld c,003h		;4b77
carga_casillas_mas_b:		; Tres
	ld b,001h		;4b79
	ld de,0a000h		;4b7b
	call manda_casillas		;4b7e   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	dec c			;4b81
	jr nz,carga_casillas_mas_b		;4b82   ; carga_casillas_mas_b: Tres
	ld b,007h		;4b84   ; las siete ultimas
	ld de,0ab00h		;4b86
	call manda_casillas		;4b89   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ld a,003h		;4b8c   ; banco 3
	ld (077ffh),a		;4b8e   ; 0x77FF mapper: ventana 0x8000
	ld hl,(0e300h)		;4b91   ; 0xE300 piso
	ld h,000h		;4b94
	add hl,hl			;4b96   ; x2
	ld de,080a0h		;4b97   ; los objetos del piso
	add hl,de			;4b9a
	ld e,(hl)			;4b9b
	inc hl			;4b9c
	ld d,(hl)			;4b9d
busca_adorno:		; El primer adorno del piso (0x2F a 0x46) manda en el juego de casillas
	ld a,(de)			;4b9e
	cp 080h		;4b9f   ; fin de la lista
	jr z,carga_adorno_b		;4ba1   ; carga_adorno_b: Tres pisos llevan otra cosa
	inc de			;4ba3
	inc de			;4ba4
	ld a,(de)			;4ba5
	and 07fh		;4ba6
	cp 047h		;4ba8   ; 0x47: el cofre
	jr z,busca_adorno_otro		;4baa   ; busca_adorno_otro: No es
	sub 02fh		;4bac   ; de 0x2F en adelante, adornos
	jr nc,carga_adorno		;4bae   ; carga_adorno: 0x2F a 0x38 en el banco 4
busca_adorno_otro:		; No es
	inc de			;4bb0
	jr busca_adorno		;4bb1   ; busca_adorno: El primer adorno del piso
carga_adorno:		; 0x2F a 0x38 en el banco 4; las demas en el 5
	cp 00ah		;4bb3   ; los diez primeros, en el banco 4
	ld de,0ac00h		;4bb5   ; b04:AC00
	ld c,004h		;4bb8
	jr c,carga_adorno_a		;4bba   ; carga_adorno_a: Su sitio
	sub 00ah		;4bbc
	ld de,08000h		;4bbe   ; b05:8000
	ld c,005h		;4bc1
carga_adorno_a:		; Su sitio
	ld h,a			;4bc3
	ld l,000h		;4bc4
	add hl,hl			;4bc6   ; de 512 en 512 bytes
	add hl,de			;4bc7
	ld a,c			;4bc8
	ld (077ffh),a		;4bc9   ; 0x77FF mapper: ventana 0x8000
	ex de,hl			;4bcc
carga_adorno_b:		; Tres pisos llevan otra cosa
	ld a,(0e300h)		;4bcd   ; 0xE300 piso
	cp 050h		;4bd0   ; 0x50 y 0x7D: el pasadizo, tapado con muro
	jr z,carga_tapado		;4bd2   ; carga_tapado: 32 veces la casilla del muro
	cp 070h		;4bd4   ; 0x70: la escalera magica, tapada
	jr z,carga_tapado_70		;4bd6   ; carga_tapado_70: Con la tabla de 16 muros
	cp 07dh		;4bd8
	jr z,carga_tapado		;4bda   ; carga_tapado: 32 veces la casilla del muro
	ld b,001h		;4bdc
	call manda_casillas		;4bde   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4be1   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld b,01fh		;4be4
	call manda_casillas		;4be6   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	jr carga_letras		;4be9   ; carga_letras: Las 32 del marco y la negra
carga_tapado:		; 32 veces la casilla del muro
	ld a,004h		;4beb   ; banco 4
	ld (077ffh),a		;4bed   ; 0x77FF mapper: ventana 0x8000
	ld b,001h		;4bf0
	ld de,0a160h		;4bf2
	call manda_casillas		;4bf5   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4bf8   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld c,01fh		;4bfb
carga_tapado_a:		; Una
	ld b,001h		;4bfd
	ld de,0a160h		;4bff
	call manda_casillas		;4c02   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	dec c			;4c05
	jr nz,carga_tapado_a		;4c06   ; carga_tapado_a: Una
	jr carga_letras		;4c08   ; carga_letras: Las 32 del marco y la negra
carga_tapado_70:		; Con la tabla de 16 muros; lee 32, y las otras 16 no se usan
	ld a,004h		;4c0a   ; banco 4
	ld (077ffh),a		;4c0c   ; 0x77FF mapper: ventana 0x8000
	ld ix,04c5dh		;4c0f
	ld b,001h		;4c13
	ld e,(ix+000h)		;4c15
	ld d,(ix+001h)		;4c18
	call manda_casillas		;4c1b   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4c1e   ; fila_siguiente: 8 puntos mas abajo, X = 0
	inc ix		;4c21   ; al siguiente
	inc ix		;4c23
	ld c,01fh		;4c25
carga_tapado_70_a:		; Una
	ld b,001h		;4c27
	ld e,(ix+000h)		;4c29
	ld d,(ix+001h)		;4c2c
	call manda_casillas		;4c2f   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	inc ix		;4c32   ; al siguiente
	inc ix		;4c34
	dec c			;4c36
	jr nz,carga_tapado_70_a		;4c37   ; carga_tapado_70_a: Una
carga_letras:		; Las 32 del marco y la negra
	ld a,005h		;4c39   ; banco 5
	ld (077ffh),a		;4c3b   ; 0x77FF mapper: ventana 0x8000
	ld b,001h		;4c3e
	ld de,09c00h		;4c40
	call manda_casillas		;4c43   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	call fila_siguiente		;4c46   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld b,01fh		;4c49
	call manda_casillas		;4c4b   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ld a,004h		;4c4e   ; banco 4
	ld (077ffh),a		;4c50   ; 0x77FF mapper: ventana 0x8000
	ld b,001h		;4c53
	ld de,0abe0h		;4c55
	call manda_casillas		;4c58   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ei			;4c5b
	ret			;4c5c

; ----------------------------------------------------------------------
; DATOS MUROS_70: Donde estan las 16 casillas de muro que tapan la escalera
;   del piso 0x70
;   0x4c5d..0x4c7d  (32 bytes)
DATA_MUROS_70:
	defw 0a200h,0a1a0h,0a240h,0a1e0h,0a200h,0a1a0h,0a240h,0a1e0h	; 4c5d
	defw 0a380h,0a420h,0a3c0h,0a460h,0a380h,0a420h,0a3c0h,0a460h	; 4c6d

; ======================================================================
; CODIGO 0x4c7d..0x5040  (963 bytes)
; ======================================================================


fila_siguiente:		; 8 puntos mas abajo, X = 0
	ld hl,00000h		;4c7d
	ld (0e709h),hl		;4c80   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;4c83   ; 0xE70B Y de origen
	ld bc,00008h		;4c86
	add hl,bc			;4c89
	ld (0e70bh),hl		;4c8a   ; 0xE70B Y de origen
	ret			;4c8d
manda_casillas:		; B casillas de 8 x 8 desde DE, una al lado de otra
	push bc			;4c8e
	call manda_dibujo		;4c8f   ; manda_dibujo: DE a la VRAM con una HMMC
	ld hl,(0e709h)		;4c92   ; 0xE709 orden del VDP: X de origen
	ld bc,00008h		;4c95
	add hl,bc			;4c98
	ld (0e709h),hl		;4c99   ; 0xE709 orden del VDP: X de origen
	pop bc			;4c9c
	djnz manda_casillas		;4c9d   ; manda_casillas: B casillas de 8 x 8 desde DE, una al lado de otra
	ret			;4c9f
manda_dibujo:		; DE a la VRAM con una HMMC: sitio y tamano en 0xE709
	call espera_vdp		;4ca0   ; espera_vdp: Hasta que acabe la orden anterior
	ld a,024h		;4ca3   ; R#36, el destino
	ld b,011h		;4ca5   ; R#17
	call wrtvdp		;4ca7   ; wrtvdp: A al registro B
	ld c,09bh		;4caa
	ld hl,0e709h		;4cac   ; 0xE709 orden del VDP: X de origen
	outi		;4caf   ; X
	outi		;4cb1
	outi		;4cb3   ; Y
	outi		;4cb5
	outi		;4cb7   ; ancho
	outi		;4cb9
	outi		;4cbb   ; alto
	outi		;4cbd
	ex de,hl			;4cbf
	outi		;4cc0   ; el primer byte va en R#44
	xor a			;4cc2   ; 0
	out (09bh),a		;4cc3   ; R#45: a la derecha y abajo
	ld a,0f0h		;4cc5   ; HMMC: del Z80 a la VRAM
	out (09bh),a		;4cc7   ; en marcha
	ld a,0ach		;4cc9   ; R#17 = 44, sin avanzar
	ld b,011h		;4ccb   ; R#17
	call wrtvdp		;4ccd   ; wrtvdp: A al registro B
	ld c,09bh		;4cd0
	ld e,080h		;4cd2   ; bit 7: pide otro
manda_dibujo_a:		; Mientras la orden siga
	ld a,002h		;4cd4   ; S#2
	out (099h),a		;4cd6
	ld a,08fh		;4cd8   ; R#15
	out (099h),a		;4cda
	in a,(099h)		;4cdc   ; el estado
	bit 0,a		;4cde   ; CE: ¿sigue?
	jr z,manda_dibujo_fin		;4ce0   ; manda_dibujo_fin: Queda leido S#0
	and e			;4ce2   ; TR: ¿pide byte?
	jr z,manda_dibujo_a		;4ce3   ; manda_dibujo_a: Mientras la orden siga
	outi		;4ce5   ; otro
	jp manda_dibujo_a		;4ce7   ; manda_dibujo_a: Mientras la orden siga
manda_dibujo_fin:		; Queda leido S#0
	ex de,hl			;4cea
	xor a			;4ceb
	jp lee_s0		;4cec   ; lee_s0: Deja S#0 elegido
espera_vdp:		; Hasta que acabe la orden anterior (S#2, bit 0); deja pasar interrupciones
	ld bc,00201h		;4cef   ; B = 2, C = la mascara
	ld l,08fh		;4cf2   ; R#15
espera_vdp_a:		; Mira otra vez
	ld a,b			;4cf4
	out (099h),a		;4cf5
	ld a,l			;4cf7
	out (099h),a		;4cf8
	in a,(099h)		;4cfa
	and c			;4cfc
	ret z			;4cfd
	ei			;4cfe   ; un hueco para la interrupcion
	nop			;4cff
	nop			;4d00
	nop			;4d01
	nop			;4d02
	di			;4d03
	jp espera_vdp_a		;4d04   ; espera_vdp_a: Mira otra vez
lee_s0:		; Deja S#0 elegido
	out (099h),a		;4d07
	ld a,08fh		;4d09
	out (099h),a		;4d0b
	in a,(099h)		;4d0d
	ret			;4d0f

; ----------------------------------------------------------------------
; ===== EL MAPA: DE 512 BITS A 128 x 64 CASILLAS =====
; ----------------------------------------------------------------------
monta_mapa:		; Desenrolla los 64 bytes del piso y le pone los cantos, las esquinas y los objetos
	ld hl,0c000h		;4d10
	ld de,0c001h		;4d13   ; 0x0B: suelo
	ld bc,01fffh		;4d16
	ld (hl),00bh		;4d19
	ldir		;4d1b
	ld hl,0e000h		;4d1d   ; 32 x 16 bytes a cero
	ld de,0e001h		;4d20
	ld bc,001ffh		;4d23
	ld (hl),000h		;4d26
	ldir		;4d28
	ld hl,(0e300h)		;4d2a   ; 64 bytes por piso
	ld h,000h		;4d2d
	add hl,hl			;4d2f   ; x2
	add hl,hl			;4d30   ; x4
	add hl,hl			;4d31   ; x8
	add hl,hl			;4d32   ; x16
	add hl,hl			;4d33   ; x32
	add hl,hl			;4d34   ; x2
	ld de,08000h		;4d35
	add hl,de			;4d38
	ex de,hl			;4d39
	ld a,004h		;4d3a   ; banco 4
	di			;4d3c
	ld (077ffh),a		;4d3d   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4d40   ; 0xE9F5 banco puesto en 0x8000
	ei			;4d43
	ld hl,0e000h		;4d44
	ld c,040h		;4d47
monta_mapa_byte:		; Ocho bloques
	ld a,(de)			;4d49
	ld b,008h		;4d4a
monta_mapa_bit:		; Bit a 1: muro
	rlca			;4d4c
	jr nc,monta_mapa_sig		;4d4d   ; monta_mapa_sig: El siguiente
	ld (hl),001h		;4d4f
monta_mapa_sig:		; El siguiente
	inc hl			;4d51
	djnz monta_mapa_bit		;4d52   ; monta_mapa_bit: Bit a 1
	inc de			;4d54
	dec c			;4d55
	jr nz,monta_mapa_byte		;4d56   ; monta_mapa_byte: Ocho bloques
	ld hl,0c000h		;4d58   ; a casillas
	ld ix,0e000h		;4d5b
	ld c,010h		;4d5f
monta_mapa_fila:		; Una fila de 32 bloques
	ld b,020h		;4d61
monta_mapa_bloque:		; 4 x 4 casillas de muro
	ld a,(ix+000h)		;4d63
	or a			;4d66
	jr z,monta_mapa_b3		;4d67   ; monta_mapa_b3: Al bloque de al lado
	push bc			;4d69
	push hl			;4d6a
	ld c,004h		;4d6b
monta_mapa_b1:		; Una fila de cuatro
	ld b,004h		;4d6d
monta_mapa_b2:		; Una casilla
	ld (hl),000h		;4d6f
	inc hl			;4d71
	djnz monta_mapa_b2		;4d72   ; monta_mapa_b2: Una casilla
	ld de,0007ch		;4d74
	add hl,de			;4d77
	dec c			;4d78
	jr nz,monta_mapa_b1		;4d79   ; monta_mapa_b1: Una fila de cuatro
	pop hl			;4d7b
	pop bc			;4d7c
monta_mapa_b3:		; Al bloque de al lado
	ld de,00004h		;4d7d
	add hl,de			;4d80
	inc ix		;4d81
	djnz monta_mapa_bloque		;4d83   ; monta_mapa_bloque: 4 x 4 casillas de muro
	ld de,00180h		;4d85
	add hl,de			;4d88
	dec c			;4d89
	jr nz,monta_mapa_fila		;4d8a   ; monta_mapa_fila: Una fila de 32 bloques
	ld hl,0e000h		;4d8c
	ld de,0e1e0h		;4d8f   ; la fila de arriba de la primera es la ultima
	ld ix,0c000h		;4d92
	call canto_arriba		;4d96   ; el canto de abajo
	ld de,0e000h		;4d99
	ld c,00fh		;4d9c
monta_mapa_c1:		; Las otras 15
	call canto_arriba		;4d9e   ; canto_arriba: Una fila
	dec c			;4da1
	jr nz,monta_mapa_c1		;4da2   ; monta_mapa_c1: Las otras 15
	ld hl,0e000h		;4da4   ; el canto de la derecha
	ld de,0e001h		;4da7
	ld ix,0c000h		;4daa
	ld c,010h		;4dae
monta_mapa_c2:		; Las 16
	call canto_derecho		;4db0   ; canto_derecho: Una fila
	dec c			;4db3
	jr nz,monta_mapa_c2		;4db4   ; monta_mapa_c2: Las 16
	ld hl,0e000h		;4db6   ; el canto de la izquierda
	ld de,0e01fh		;4db9
	ld ix,0c000h		;4dbc
	ld c,010h		;4dc0
monta_mapa_c3:		; Las 16
	call canto_izquierdo		;4dc2   ; canto_izquierdo: Una fila
	dec c			;4dc5
	jr nz,monta_mapa_c3		;4dc6   ; monta_mapa_c3: Las 16
	ld ix,0c000h		;4dc8   ; y ahora los remates, cada uno con su rutina
	ld iy,0df80h		;4dcc
	call remate_2		;4dd0   ; remate_2: Macizo
	ld ix,0c200h		;4dd3
	ld iy,0c180h		;4dd7
	ld c,00fh		;4ddb
monta_mapa_e1:		; Remate 0x02
	call remate_2		;4ddd   ; remate_2: Macizo
	ld de,00180h		;4de0
	add ix,de		;4de3
	add iy,de		;4de5
	dec c			;4de7
	jr nz,monta_mapa_e1		;4de8   ; monta_mapa_e1: Remate 0x02
	ld ix,0c000h		;4dea
	ld iy,0df80h		;4dee
	call remate_3		;4df2   ; remate_3: Macizo
	ld ix,0c200h		;4df5
	ld iy,0c180h		;4df9
	ld c,00fh		;4dfd
monta_mapa_e2:		; Remate 0x03
	call remate_3		;4dff   ; remate_3: Macizo
	ld de,00180h		;4e02
	add ix,de		;4e05
	add iy,de		;4e07
	dec c			;4e09
	jr nz,monta_mapa_e2		;4e0a   ; monta_mapa_e2: Remate 0x03
	ld ix,0c000h		;4e0c
	ld iy,0df80h		;4e10
	call remate_5		;4e14   ; remate_5: 0x01 con macizo encima
	ld ix,0c200h		;4e17
	ld iy,0c180h		;4e1b
	ld c,00fh		;4e1f
monta_mapa_e3:		; Remate 0x05
	call remate_5		;4e21   ; remate_5: 0x01 con macizo encima
	ld de,00180h		;4e24
	add ix,de		;4e27
	add iy,de		;4e29
	dec c			;4e2b
	jr nz,monta_mapa_e3		;4e2c   ; monta_mapa_e3: Remate 0x05
	ld ix,0c000h		;4e2e
	ld iy,0df80h		;4e32
	call remate_6		;4e36   ; remate_6: 0x04 con macizo encima
	ld ix,0c200h		;4e39
	ld iy,0c180h		;4e3d
	ld c,00fh		;4e41
monta_mapa_e4:		; Remate 0x06
	call remate_6		;4e43   ; remate_6: 0x04 con macizo encima
	ld de,00180h		;4e46
	add ix,de		;4e49
	add iy,de		;4e4b
	dec c			;4e4d
	jr nz,monta_mapa_e4		;4e4e   ; monta_mapa_e4: Remate 0x06
	ld ix,0c000h		;4e50
	ld iy,0df80h		;4e54
	call remate_8		;4e58   ; remate_8: 0x01 con suelo encima
	ld ix,0c200h		;4e5b
	ld iy,0c180h		;4e5f
	ld c,00fh		;4e63
monta_mapa_e5:		; Remate 0x08
	call remate_8		;4e65   ; remate_8: 0x01 con suelo encima
	ld de,00180h		;4e68
	add ix,de		;4e6b
	add iy,de		;4e6d
	dec c			;4e6f
	jr nz,monta_mapa_e5		;4e70   ; monta_mapa_e5: Remate 0x08
	ld ix,0c000h		;4e72
	ld iy,0df80h		;4e76
	call remate_9		;4e7a   ; remate_9: 0x04 con suelo encima
	ld ix,0c200h		;4e7d
	ld iy,0c180h		;4e81
	ld c,00fh		;4e85
monta_mapa_e6:		; Remate 0x09
	call remate_9		;4e87   ; remate_9: 0x04 con suelo encima
	ld de,00180h		;4e8a
	add ix,de		;4e8d
	add iy,de		;4e8f
	dec c			;4e91
	jr nz,monta_mapa_e6		;4e92   ; monta_mapa_e6: Remate 0x09
	ld ix,0e000h		;4e94
	ld iy,0e020h		;4e98
	ld hl,0c200h		;4e9c
	ld c,00fh		;4e9f
monta_mapa_e7:		; La cara del muro
	call cara		;4ea1   ; cara: Muro sin muro debajo
	dec c			;4ea4
	jr nz,monta_mapa_e7		;4ea5   ; monta_mapa_e7: La cara del muro
	ld iy,0e000h		;4ea7
	ld hl,0c000h		;4eab
	call cara		;4eae   ; cara: Muro sin muro debajo
	ld ix,0c000h		;4eb1
	ld iy,0df80h		;4eb5
	call cara_derecha		;4eb9   ; cara_derecha: Cara de muro debajo de un 0x01
	ld ix,0c200h		;4ebc
	ld iy,0c180h		;4ec0
	ld c,00fh		;4ec4
monta_mapa_e8:		; Su lado derecho
	call cara_derecha		;4ec6   ; cara_derecha: Cara de muro debajo de un 0x01
	ld de,00180h		;4ec9
	add ix,de		;4ecc
	add iy,de		;4ece
	dec c			;4ed0
	jr nz,monta_mapa_e8		;4ed1   ; monta_mapa_e8: Su lado derecho
	ld ix,0c000h		;4ed3
	ld iy,0df80h		;4ed7
	call cara_izquierda		;4edb   ; cara_izquierda: Cara de muro debajo de un 0x04
	ld ix,0c200h		;4ede
	ld iy,0c180h		;4ee2
	ld c,00fh		;4ee6
monta_mapa_e9:		; Su lado izquierdo
	call cara_izquierda		;4ee8   ; cara_izquierda: Cara de muro debajo de un 0x04
	ld de,00180h		;4eeb
	add ix,de		;4eee
	add iy,de		;4ef0
	dec c			;4ef2
	jr nz,monta_mapa_e9		;4ef3   ; monta_mapa_e9: Su lado izquierdo
	ld ix,0c000h		;4ef5
	ld iy,0c07ch		;4ef9
	ld c,010h		;4efd
monta_mapa_s1:		; Sombras
	call sombra_1		;4eff   ; sombra_1: Cara de muro con un 0x05 a la izquierda
	ld de,00180h		;4f02
	add ix,de		;4f05
	add iy,de		;4f07
	dec c			;4f09
	jr nz,monta_mapa_s1		;4f0a   ; monta_mapa_s1: Sombras
	ld ix,0c000h		;4f0c
	ld iy,0c07ch		;4f10
	ld c,010h		;4f14
monta_mapa_s2:		; Sombras
	call sombra_2		;4f16   ; sombra_2: Suelo con un 0x08 a la izquierda
	ld de,00180h		;4f19
	add ix,de		;4f1c
	add iy,de		;4f1e
	dec c			;4f20
	jr nz,monta_mapa_s2		;4f21   ; monta_mapa_s2: Sombras
	ld ix,0c000h		;4f23
	ld iy,0c07ch		;4f27
	ld c,010h		;4f2b
monta_mapa_s3:		; Sombras
	call sombra_3		;4f2d   ; sombra_3: Suelo con un 0x01 a la izquierda
	ld de,00180h		;4f30
	add ix,de		;4f33
	add iy,de		;4f35
	dec c			;4f37
	jr nz,monta_mapa_s3		;4f38   ; monta_mapa_s3: Sombras
	ld ix,0c000h		;4f3a
	ld iy,0c07ch		;4f3e
	ld c,010h		;4f42
monta_mapa_s4:		; Sombras
	call sombra_4		;4f44   ; sombra_4: Suelo con un 0x11 a la izquierda
	ld de,00180h		;4f47
	add ix,de		;4f4a
	add iy,de		;4f4c
	dec c			;4f4e
	jr nz,monta_mapa_s4		;4f4f   ; monta_mapa_s4: Sombras
pon_objetos:		; Los objetos del piso, de tres en tres bytes (b03:80A0)
	ld a,003h		;4f51   ; banco 3
	di			;4f53
	ld (077ffh),a		;4f54   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4f57   ; 0xE9F5 banco puesto en 0x8000
	ei			;4f5a
	ld hl,(0e300h)		;4f5b   ; 0xE300 piso
	ld h,000h		;4f5e
	add hl,hl			;4f60   ; x2
	ld de,080a0h		;4f61
	add hl,de			;4f64
	ld e,(hl)			;4f65
	inc hl			;4f66
	ld d,(hl)			;4f67
	push de			;4f68
	pop ix		;4f69
pon_objetos_otro:		; Segun la clase
	ld a,(ix+000h)		;4f6b   ; +0x00 X
	cp 080h		;4f6e
	jp z,pon_objetos_fin		;4f70   ; pon_objetos_fin: 0x80
	ld a,(ix+002h)		;4f73   ; +0x02 clase
	and 07fh		;4f76
	cp 021h		;4f78   ; 0x17 a 0x20: un dibujo de 4 x 4 casillas
	jr c,pon_forma		;4f7a   ; pon_forma: Las 16 casillas de b03
	cp 02fh		;4f7c   ; 0x21 a 0x2E: una llave
	jr c,pon_llave		;4f7e   ; pon_llave: La 0x4A es falsa y las de 0x54 en adelante van dentro de un muro. Una
	cp 047h		;4f80   ; 0x47: el cofre
	jr z,pon_cofre		;4f82   ; pon_cofre: El cofre en su hueco
	jr pon_adorno		;4f84   ; pon_adorno: La primera del piso usa el segundo juego de casillas
pon_forma:		; Las 16 casillas de b03:8000
	sub 017h		;4f86
	ld l,a			;4f88
	ld h,000h		;4f89
	add hl,hl			;4f8b   ; x2
	add hl,hl			;4f8c   ; x4
	add hl,hl			;4f8d   ; x8
	add hl,hl			;4f8e   ; x16
	ld de,08000h		;4f8f
	add hl,de			;4f92
	ex de,hl			;4f93
	ld a,003h		;4f94   ; banco 3
	di			;4f96
	ld (077ffh),a		;4f97   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;4f9a   ; 0xE9F5 banco puesto en 0x8000
	ei			;4f9d
	ld b,(ix+001h)		;4f9e   ; +0x01 Y
	ld c,000h		;4fa1
	ld l,(ix+000h)		;4fa3   ; +0x00 X
	ld h,c			;4fa6
	add hl,hl			;4fa7   ; x2
	add hl,bc			;4fa8
	ld bc,0c000h		;4fa9
	add hl,bc			;4fac
	ld c,004h		;4fad
pon_forma_fila:		; Cuatro casillas
	ld b,004h		;4faf
pon_forma_una:		; Una
	ld a,(de)			;4fb1
	ld (hl),a			;4fb2
	inc de			;4fb3
	inc hl			;4fb4
	djnz pon_forma_una		;4fb5   ; pon_forma_una: Una
	push de			;4fb7
	ld de,0007ch		;4fb8
	add hl,de			;4fbb
	pop de			;4fbc
	dec c			;4fbd
	jr nz,pon_forma_fila		;4fbe   ; pon_forma_fila: Cuatro casillas
	jr pon_objetos_sig		;4fc0   ; pon_objetos_sig: El siguiente
pon_llave:		; La 0x4A es falsa y las de 0x54 en adelante van dentro de un muro. Una sola casilla, 0x4A en adelante, en el centro del bloque
	sub 021h		;4fc2
	add a,04ah		;4fc4
	ld b,(ix+001h)		;4fc6   ; +0x01 Y
	ld c,000h		;4fc9
	ld l,(ix+000h)		;4fcb   ; +0x00 X
	ld h,c			;4fce
	add hl,hl			;4fcf   ; x2
	add hl,bc			;4fd0
	cp 056h		;4fd1   ; las de Ki van dos filas mas abajo
	ld bc,0c082h		;4fd3
	jr nc,pon_llave_ya		;4fd6   ; pon_llave_ya: Puesta
	ld bc,0c102h		;4fd8
pon_llave_ya:		; Puesta
	add hl,bc			;4fdb
	ld (hl),a			;4fdc
	jr pon_objetos_sig		;4fdd   ; pon_objetos_sig: El siguiente
pon_cofre:		; El cofre en su hueco
	ld b,(ix+001h)		;4fdf   ; +0x01 Y
	ld c,000h		;4fe2
	ld l,(ix+000h)		;4fe4   ; +0x00 X
	ld h,c			;4fe7
	add hl,hl			;4fe8   ; x2
	add hl,bc			;4fe9
	ld bc,0c000h		;4fea
	add hl,bc			;4fed
	ld c,020h		;4fee
	call pon_16		;4ff0   ; pon_16: Las 16 casillas de la tabla, mas C
	jr pon_objetos_sig		;4ff3   ; pon_objetos_sig: El siguiente
pon_adorno:		; La primera del piso usa el segundo juego de casillas
	ld b,(ix+001h)		;4ff5   ; +0x01 Y
	ld c,000h		;4ff8
	ld l,(ix+000h)		;4ffa   ; +0x00 X
	ld h,c			;4ffd
	add hl,hl			;4ffe   ; x2
	add hl,bc			;4fff
	ld bc,0c000h		;5000
	add hl,bc			;5003
	ld a,(0e716h)		;5004   ; 0xE716 ya se ha puesto el primer adorno
	or a			;5007
	ld c,010h		;5008
	jr nz,pon_adorno_ya		;500a   ; pon_adorno_ya: Puesta
	ld c,000h		;500c
pon_adorno_ya:		; Puesta
	call pon_16		;500e   ; pon_16: Las 16 casillas de la tabla, mas C
	ld a,001h		;5011
	ld (0e716h),a		;5013   ; 0xE716 ya se ha puesto el primer adorno
pon_objetos_sig:		; El siguiente
	ld de,00003h		;5016
	add ix,de		;5019
	jp pon_objetos_otro		;501b   ; pon_objetos_otro: Segun la clase
pon_objetos_fin:		; 0x80: no hay mas
	ret			;501e
pon_16:		; Las 16 casillas de la tabla, mas C
	ld de,05040h		;501f
	ld b,004h		;5022
pon_16_fila:		; Cuatro
	ld a,(de)			;5024
	add a,c			;5025
	ld (hl),a			;5026   ; mas el juego de casillas que toque
	inc de			;5027
	inc hl			;5028
	ld a,(de)			;5029
	add a,c			;502a
	ld (hl),a			;502b
	inc de			;502c   ; la tercera
	inc hl			;502d
	ld a,(de)			;502e
	add a,c			;502f
	ld (hl),a			;5030
	inc de			;5031
	inc hl			;5032   ; la cuarta
	ld a,(de)			;5033
	add a,c			;5034
	ld (hl),a			;5035
	inc de			;5036
	push bc			;5037
	ld bc,0007dh		;5038
	add hl,bc			;503b
	pop bc			;503c
	djnz pon_16_fila		;503d   ; pon_16_fila: Cuatro
	ret			;503f

; ----------------------------------------------------------------------
; DATOS ORDEN_ADORNO: Las 16 casillas de un adorno, por filas
;   0x5040..0x5050  (16 bytes)
DATA_ORDEN_ADORNO:
	defb 05fh,060h,063h,064h	; 5040
	defb 061h,062h,065h,066h	; 5044
	defb 067h,068h,06bh,06ch	; 5048
	defb 069h,06ah,06dh,06eh	; 504c

; ======================================================================
; CODIGO 0x5050..0x55f8  (1448 bytes)
; ======================================================================


sombra_4:		; Suelo con un 0x11 a la izquierda: sombra entera, con pico
	ld b,001h		;5050
	call sombra_4_a		;5052   ; sombra_4_a: Bloque a bloque
	ld de,0ff80h		;5055
	add iy,de		;5058
	ld b,01fh		;505a
	call sombra_4_a		;505c   ; sombra_4_a: Bloque a bloque
	ld de,00080h		;505f
	add iy,de		;5062
	ret			;5064
sombra_4_a:		; Bloque a bloque
	ld a,(ix+000h)		;5065
	cp 00bh		;5068   ; menos de 0x0B: muro
	jr nz,sombra_4_sig		;506a   ; la casilla de la izquierda
	ld a,(iy+003h)		;506c
	cp 011h		;506f
	jr nz,sombra_4_sig		;5071   ; sombra_4_sig: El de al lado
	push ix		;5073
	ld de,00080h		;5075
	ld (ix+000h),016h		;5078
	ld (ix+001h),016h		;507c
	add ix,de		;5080
	ld (ix+000h),016h		;5082
	ld (ix+001h),016h		;5086
	add ix,de		;508a
	ld (ix+000h),016h		;508c
	ld (ix+001h),017h		;5090
	add ix,de		;5094
	ld (ix+000h),017h		;5096
	pop ix		;509a
sombra_4_sig:		; El de al lado
	ld de,00004h		;509c
	add ix,de		;509f
	add iy,de		;50a1
	djnz sombra_4_a		;50a3   ; sombra_4_a: Bloque a bloque
	ret			;50a5
sombra_3:		; Suelo con un 0x01 a la izquierda: sombra entera
	ld b,001h		;50a6
	call sombra_3_a		;50a8   ; sombra_3_a: Bloque a bloque
	ld de,0ff80h		;50ab
	add iy,de		;50ae
	ld b,01fh		;50b0
	call sombra_3_a		;50b2   ; sombra_3_a: Bloque a bloque
	ld de,00080h		;50b5
	add iy,de		;50b8
	ret			;50ba
sombra_3_a:		; Bloque a bloque
	ld a,(ix+000h)		;50bb
	cp 00bh		;50be   ; menos de 0x0B: muro
	jr nz,sombra_3_sig		;50c0   ; sombra_3_sig: El de al lado
	ld a,(iy+003h)		;50c2
	cp 001h		;50c5
	jr nz,sombra_3_sig		;50c7   ; sombra_3_sig: El de al lado
	push ix		;50c9
	ld de,00080h		;50cb
	ld (ix+000h),016h		;50ce
	ld (ix+001h),016h		;50d2
	add ix,de		;50d6
	ld (ix+000h),016h		;50d8
	ld (ix+001h),016h		;50dc
	add ix,de		;50e0
	ld (ix+000h),016h		;50e2
	ld (ix+001h),016h		;50e6
	add ix,de		;50ea
	ld (ix+000h),016h		;50ec
	ld (ix+001h),016h		;50f0
	pop ix		;50f4
sombra_3_sig:		; El de al lado
	ld de,00004h		;50f6
	add ix,de		;50f9
	add iy,de		;50fb
	djnz sombra_3_a		;50fd   ; sombra_3_a: Bloque a bloque
	ret			;50ff
sombra_2:		; Suelo con un 0x08 a la izquierda: media sombra
	ld b,001h		;5100
	call sombra_2_a		;5102   ; sombra_2_a: Bloque a bloque
	ld de,0ff80h		;5105
	add iy,de		;5108
	ld b,01fh		;510a
	call sombra_2_a		;510c   ; sombra_2_a: Bloque a bloque
	ld de,00080h		;510f
	add iy,de		;5112
	ret			;5114
sombra_2_a:		; Bloque a bloque
	ld a,(ix+000h)		;5115
	cp 00bh		;5118   ; menos de 0x0B: muro
	jr nz,sombra_2_sig		;511a   ; sombra_2_sig: El de al lado
	ld a,(iy+003h)		;511c
	cp 008h		;511f
	jr nz,sombra_2_sig		;5121   ; sombra_2_sig: El de al lado
	push ix		;5123
	ld de,00080h		;5125
	add ix,de		;5128
	add ix,de		;512a
	ld (ix+000h),016h		;512c
	ld (ix+001h),016h		;5130
	add ix,de		;5134
	ld (ix+000h),016h		;5136
	ld (ix+001h),016h		;513a
	pop ix		;513e
sombra_2_sig:		; El de al lado
	ld de,00004h		;5140
	add ix,de		;5143
	add iy,de		;5145
	djnz sombra_2_a		;5147   ; sombra_2_a: Bloque a bloque
	ret			;5149
sombra_1:		; Cara de muro con un 0x05 a la izquierda: el canto en sombra
	ld b,001h		;514a
	call sombra_1_a		;514c   ; sombra_1_a: Bloque a bloque
	ld de,0ff80h		;514f
	add iy,de		;5152
	ld b,01fh		;5154
	call sombra_1_a		;5156   ; sombra_1_a: Bloque a bloque
	ld de,00080h		;5159
	add iy,de		;515c
	ret			;515e
sombra_1_a:		; Bloque a bloque
	ld a,(ix+000h)		;515f
	cp 010h		;5162
	jr nz,sombra_1_sig		;5164   ; sombra_1_sig: El de al lado
	ld a,(iy+003h)		;5166
	cp 005h		;5169
	jr nz,sombra_1_sig		;516b   ; sombra_1_sig: El de al lado
	push ix		;516d
	ld de,00080h		;516f
	ld (ix+000h),00ch		;5172
	add ix,de		;5176
	ld (ix+000h),00eh		;5178
	add ix,de		;517c
	ld (ix+000h),018h		;517e
	ld (ix+001h),019h		;5182
	add ix,de		;5186
	ld (ix+000h),01ah		;5188
	ld (ix+001h),01bh		;518c
	pop ix		;5190
sombra_1_sig:		; El de al lado
	ld de,00004h		;5192
	add ix,de		;5195
	add iy,de		;5197
	djnz sombra_1_a		;5199   ; sombra_1_a: Bloque a bloque
	ret			;519b
cara_izquierda:		; Cara de muro debajo de un 0x04: su borde
	ld b,020h		;519c
cara_izquierda_a:		; Bloque a bloque
	ld a,(ix+000h)		;519e
	cp 010h		;51a1
	jr nz,cara_izquierda_sig		;51a3   ; cara_izquierda_sig: El de al lado
	ld a,(iy+000h)		;51a5
	cp 004h		;51a8
	jr nz,cara_izquierda_sig		;51aa   ; cara_izquierda_sig: El de al lado
	push ix		;51ac
	ld de,00080h		;51ae
	ld (ix+000h),014h		;51b1
	add ix,de		;51b5
	ld (ix+000h),015h		;51b7
	add ix,de		;51bb
	ld (ix+000h),020h		;51bd
	add ix,de		;51c1
	ld (ix+000h),022h		;51c3
	pop ix		;51c7
cara_izquierda_sig:		; El de al lado
	ld de,00004h		;51c9
	add ix,de		;51cc
	add iy,de		;51ce
	djnz cara_izquierda_a		;51d0   ; cara_izquierda_a: Bloque a bloque
	ret			;51d2
cara_derecha:		; Cara de muro debajo de un 0x01: su borde
	ld b,020h		;51d3
cara_derecha_a:		; Bloque a bloque
	ld a,(ix+003h)		;51d5
	cp 00dh		;51d8
	jr nz,cara_derecha_sig		;51da   ; cara_derecha_sig: El de al lado
	ld a,(iy+003h)		;51dc
	cp 001h		;51df
	jr nz,cara_derecha_sig		;51e1   ; cara_derecha_sig: El de al lado
	push ix		;51e3
	ld de,00080h		;51e5
	ld (ix+003h),011h		;51e8
	add ix,de		;51ec
	ld (ix+003h),013h		;51ee
	add ix,de		;51f2
	ld (ix+003h),01dh		;51f4
	add ix,de		;51f8
	ld (ix+003h),01fh		;51fa
	pop ix		;51fe
cara_derecha_sig:		; El de al lado
	ld de,00004h		;5200
	add ix,de		;5203
	add iy,de		;5205
	djnz cara_derecha_a		;5207   ; cara_derecha_a: Bloque a bloque
	ret			;5209
cara:		; Muro sin muro debajo: 16 casillas de pared vista
	ld b,020h		;520a
cara_a:		; Bloque a bloque
	ld a,(ix+000h)		;520c
	or a			;520f
	jr z,cara_sig		;5210   ; cara_sig: El de al lado
	ld a,(iy+000h)		;5212
	or a			;5215
	jr nz,cara_sig		;5216   ; cara_sig: El de al lado
	push hl			;5218   ; el patron de 4 x 4
	ld de,0007dh		;5219
	ld (hl),010h		;521c
	inc hl			;521e
	ld (hl),00dh		;521f
	inc hl			;5221
	ld (hl),010h		;5222
	inc hl			;5224
	ld (hl),00dh		;5225
	add hl,de			;5227
	ld (hl),012h		;5228   ; segunda fila: 0x12 0x0F
	inc hl			;522a
	ld (hl),00fh		;522b
	inc hl			;522d
	ld (hl),012h		;522e
	inc hl			;5230
	ld (hl),00fh		;5231
	add hl,de			;5233
	ld (hl),01ch		;5234   ; tercera: 0x1C 0x21
	inc hl			;5236
	ld (hl),021h		;5237
	inc hl			;5239
	ld (hl),01ch		;523a
	inc hl			;523c
	ld (hl),021h		;523d
	add hl,de			;523f
	ld (hl),01eh		;5240   ; cuarta: 0x1E 0x23
	inc hl			;5242
	ld (hl),023h		;5243
	inc hl			;5245
	ld (hl),01eh		;5246
	inc hl			;5248
	ld (hl),023h		;5249
	pop hl			;524b
cara_sig:		; El de al lado
	inc ix		;524c
	inc iy		;524e
	inc hl			;5250
	inc hl			;5251
	inc hl			;5252
	inc hl			;5253
	djnz cara_a		;5254   ; cara_a: Bloque a bloque
	ld de,00180h		;5256
	add hl,de			;5259
	ret			;525a
remate_3:		; Macizo (0) con un 0x01 encima, por la derecha: 0x03
	ld b,020h		;525b
remate_3_a:		; Bloque a bloque
	ld a,(ix+003h)		;525d
	or a			;5260
	jr nz,remate_3_sig		;5261   ; remate_3_sig: El de al lado
	ld a,(iy+003h)		;5263
	cp 001h		;5266
	jr nz,remate_3_sig		;5268   ; remate_3_sig: El de al lado
	ld (ix+003h),003h		;526a
remate_3_sig:		; El de al lado
	ld de,00004h		;526e
	add ix,de		;5271
	add iy,de		;5273
	djnz remate_3_a		;5275   ; remate_3_a: Bloque a bloque
	ret			;5277
remate_2:		; Macizo (0) con un 0x04 encima, por la izquierda: 0x02
	ld b,020h		;5278
remate_2_a:		; Bloque a bloque
	ld a,(ix+000h)		;527a
	or a			;527d
	jr nz,remate_2_sig		;527e   ; remate_2_sig: El de al lado
	ld a,(iy+000h)		;5280
	cp 004h		;5283
	jr nz,remate_2_sig		;5285   ; remate_2_sig: El de al lado
	ld (ix+000h),002h		;5287
remate_2_sig:		; El de al lado
	ld de,00004h		;528b
	add ix,de		;528e
	add iy,de		;5290
	djnz remate_2_a		;5292   ; remate_2_a: Bloque a bloque
	ret			;5294
remate_9:		; 0x04 con suelo encima: 0x09
	ld b,020h		;5295
remate_9_a:		; Bloque a bloque
	ld a,(ix+000h)		;5297
	cp 004h		;529a
	jr nz,remate_9_sig		;529c   ; remate_9_sig: El de al lado
	ld a,(iy+000h)		;529e
	cp 00bh		;52a1   ; menos de 0x0B: muro
	jr nz,remate_9_sig		;52a3   ; remate_9_sig: El de al lado
	ld (ix+000h),009h		;52a5
remate_9_sig:		; El de al lado
	ld de,00004h		;52a9
	add ix,de		;52ac
	add iy,de		;52ae
	djnz remate_9_a		;52b0   ; remate_9_a: Bloque a bloque
	ret			;52b2
remate_8:		; 0x01 con suelo encima: 0x08
	ld b,020h		;52b3
remate_8_a:		; Bloque a bloque
	ld a,(ix+003h)		;52b5
	cp 001h		;52b8
	jr nz,remate_8_sig		;52ba   ; remate_8_sig: El de al lado
	ld a,(iy+003h)		;52bc
	cp 00bh		;52bf   ; menos de 0x0B: muro
	jr nz,remate_8_sig		;52c1   ; remate_8_sig: El de al lado
	ld (ix+003h),008h		;52c3
remate_8_sig:		; El de al lado
	ld de,00004h		;52c7
	add ix,de		;52ca
	add iy,de		;52cc
	djnz remate_8_a		;52ce   ; remate_8_a: Bloque a bloque
	ret			;52d0
remate_6:		; 0x04 con macizo encima: 0x06
	ld b,020h		;52d1
remate_6_a:		; Bloque a bloque
	ld a,(ix+000h)		;52d3
	cp 004h		;52d6
	jr nz,remate_6_sig		;52d8   ; remate_6_sig: El de al lado
	ld a,(iy+000h)		;52da
	or a			;52dd
	jr nz,remate_6_sig		;52de   ; remate_6_sig: El de al lado
	ld (ix+000h),006h		;52e0
remate_6_sig:		; El de al lado
	ld de,00004h		;52e4
	add ix,de		;52e7
	add iy,de		;52e9
	djnz remate_6_a		;52eb   ; remate_6_a: Bloque a bloque
	ret			;52ed
remate_5:		; 0x01 con macizo encima: 0x05
	ld b,020h		;52ee
remate_5_a:		; Bloque a bloque
	ld a,(ix+003h)		;52f0
	cp 001h		;52f3
	jr nz,remate_5_sig		;52f5   ; remate_5_sig: El de al lado
	ld a,(iy+003h)		;52f7
	or a			;52fa
	jr nz,remate_5_sig		;52fb   ; remate_5_sig: El de al lado
	ld (ix+003h),005h		;52fd
remate_5_sig:		; El de al lado
	ld de,00004h		;5301
	add ix,de		;5304
	add iy,de		;5306
	djnz remate_5_a		;5308   ; remate_5_a: Bloque a bloque
	ret			;530a
canto_izquierdo:		; Una fila: el muro sin muro a su izquierda
	ld b,001h		;530b
	call canto_izquierdo_a		;530d   ; canto_izquierdo_a: B bloques
	push hl			;5310
	ld hl,0ffe0h		;5311
	add hl,de			;5314
	ex de,hl			;5315
	pop hl			;5316
	ld b,01fh		;5317
	call canto_izquierdo_a		;5319   ; canto_izquierdo_a: B bloques
	push hl			;531c
	ld hl,00020h		;531d
	add hl,de			;5320
	ld de,00180h		;5321
	add ix,de		;5324
	ex de,hl			;5326
	pop hl			;5327
	ret			;5328
canto_izquierdo_a:		; B bloques
	ld a,(hl)			;5329
	or a			;532a
	jr z,canto_izquierdo_sig		;532b   ; canto_izquierdo_sig: El de al lado
	ld a,(de)			;532d
	or a			;532e
	jr nz,canto_izquierdo_sig		;532f   ; canto_izquierdo_sig: El de al lado
	push ix		;5331
	push de			;5333
	ld de,00080h		;5334
	ld (ix+000h),004h		;5337   ; cuatro casillas 0x04
	add ix,de		;533b
	ld (ix+000h),004h		;533d
	add ix,de		;5341
	ld (ix+000h),004h		;5343
	add ix,de		;5347
	ld (ix+000h),004h		;5349
	pop de			;534d
	pop ix		;534e
canto_izquierdo_sig:		; El de al lado
	inc hl			;5350
	inc de			;5351
	inc ix		;5352   ; al siguiente
	inc ix		;5354
	inc ix		;5356   ; al siguiente
	inc ix		;5358
	djnz canto_izquierdo_a		;535a   ; canto_izquierdo_a: B bloques
	ret			;535c
canto_derecho:		; Una fila: el muro sin muro a su derecha
	ld b,01fh		;535d
	call canto_derecho_a		;535f   ; canto_derecho_a: B bloques
	ld b,001h		;5362
	push de			;5364
	push hl			;5365
	ld hl,0ffe0h		;5366
	add hl,de			;5369
	ex de,hl			;536a
	pop hl			;536b
	call canto_derecho_a		;536c   ; canto_derecho_a: B bloques
	ld de,00180h		;536f
	add ix,de		;5372
	pop de			;5374
	inc de			;5375
	ret			;5376
canto_derecho_a:		; B bloques
	ld a,(hl)			;5377
	or a			;5378
	jr z,canto_derecho_sig		;5379   ; canto_derecho_sig: El de al lado
	ld a,(de)			;537b
	or a			;537c
	jr nz,canto_derecho_sig		;537d   ; canto_derecho_sig: El de al lado
	push ix		;537f
	push de			;5381
	ld de,00080h		;5382
	ld (ix+003h),001h		;5385   ; cuatro casillas 0x01
	add ix,de		;5389
	ld (ix+003h),001h		;538b
	add ix,de		;538f
	ld (ix+003h),001h		;5391
	add ix,de		;5395
	ld (ix+003h),001h		;5397
	pop de			;539b
	pop ix		;539c
canto_derecho_sig:		; El de al lado
	inc hl			;539e
	inc de			;539f
	inc ix		;53a0   ; al siguiente
	inc ix		;53a2
	inc ix		;53a4   ; al siguiente
	inc ix		;53a6
	djnz canto_derecho_a		;53a8   ; canto_derecho_a: B bloques
	ret			;53aa
canto_arriba:		; Una fila: el muro sin muro encima
	ld b,020h		;53ab
canto_arriba_a:		; 32 bloques
	ld a,(hl)			;53ad
	or a			;53ae
	jr z,canto_arriba_sig		;53af   ; canto_arriba_sig: El de al lado
	ld a,(de)			;53b1
	or a			;53b2
	jr nz,canto_arriba_sig		;53b3   ; canto_arriba_sig: El de al lado
	ld (ix+000h),007h		;53b5   ; 0x07 0x0A 0x07 0x0A
	ld (ix+001h),00ah		;53b9
	ld (ix+002h),007h		;53bd   ; 0x07
	ld (ix+003h),00ah		;53c1   ; 0x0A
canto_arriba_sig:		; El de al lado
	inc de			;53c5
	inc hl			;53c6
	inc ix		;53c7   ; cuatro casillas por bloque
	inc ix		;53c9
	inc ix		;53cb   ; al siguiente
	inc ix		;53cd
	djnz canto_arriba_a		;53cf   ; canto_arriba_a: 32 bloques
	push de			;53d1
	ld de,00180h		;53d2
	add ix,de		;53d5   ; el resto de la fila de bloques
	pop de			;53d7
	ret			;53d8

; ----------------------------------------------------------------------
; ===== EL SCROLL =====
; ----------------------------------------------------------------------
mueve_ventana:		; Copia la otra pagina corrida una casilla y pinta el borde que entra
	call corre_pagina		;53d9   ; corre_pagina: Copia la pagina que se ve a la otra, corrida segun el rumbo
	ld a,(0e725h)		;53dc   ; quieta
	or a			;53df
	jp z,mueve_ventana_fin		;53e0   ; mueve_ventana_fin: Ya
	ld a,(0e717h)		;53e3   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 5,a		;53e6   ; el boton B
	jp z,mueve_ventana_fin		;53e8   ; con el boton B pulsado no se anda
	ld a,(0e715h)		;53eb   ; 0xE715 rumbo que lleva Ki
	or a			;53ee
	jr z,mueve_ventana_fin		;53ef   ; mueve_ventana_fin: Ya
	dec a			;53f1   ; arriba
	jr nz,mueve_ventana_53FC		;53f2   ; mueve_ventana_53FC
	call ventana_arriba		;53f4   ; ventana_arriba: Y - 1
	call fila_de_arriba		;53f7   ; fila_de_arriba: Pinta la fila que entra por arriba
	jr mueve_ventana_fin		;53fa   ; mueve_ventana_fin: Ya
mueve_ventana_53FC:
	dec a			;53fc   ; arriba a la derecha
	jr nz,mueve_ventana_540D		;53fd   ; mueve_ventana_540D
	call ventana_arriba		;53ff   ; ventana_arriba: Y - 1
	call ventana_derecha		;5402   ; ventana_derecha: X + 1
	call fila_de_arriba		;5405   ; fila_de_arriba: Pinta la fila que entra por arriba
	call columna_derecha		;5408   ; columna_derecha: Pinta la que entra por la derecha
	jr mueve_ventana_fin		;540b   ; mueve_ventana_fin: Ya
mueve_ventana_540D:
	dec a			;540d   ; derecha
	jr nz,mueve_ventana_5418		;540e   ; mueve_ventana_5418
	call ventana_derecha		;5410   ; ventana_derecha: X + 1
	call columna_derecha		;5413   ; columna_derecha: Pinta la que entra por la derecha
	jr mueve_ventana_fin		;5416   ; mueve_ventana_fin: Ya
mueve_ventana_5418:
	dec a			;5418   ; abajo a la derecha
	jr nz,mueve_ventana_5429		;5419   ; mueve_ventana_5429
	call ventana_derecha		;541b   ; ventana_derecha: X + 1
	call ventana_abajo		;541e   ; ventana_abajo: Y + 1
	call columna_derecha		;5421   ; columna_derecha: Pinta la que entra por la derecha
	call fila_de_abajo		;5424   ; fila_de_abajo: Pinta la que entra por abajo
	jr mueve_ventana_fin		;5427   ; mueve_ventana_fin: Ya
mueve_ventana_5429:
	dec a			;5429   ; abajo
	jr nz,mueve_ventana_5434		;542a   ; mueve_ventana_5434
	call ventana_abajo		;542c   ; ventana_abajo: Y + 1
	call fila_de_abajo		;542f   ; fila_de_abajo: Pinta la que entra por abajo
	jr mueve_ventana_fin		;5432   ; mueve_ventana_fin: Ya
mueve_ventana_5434:
	dec a			;5434   ; abajo a la izquierda
	jr nz,mueve_ventana_5445		;5435   ; mueve_ventana_5445
	call ventana_abajo		;5437   ; ventana_abajo: Y + 1
	call ventana_izquierda		;543a   ; ventana_izquierda: X - 1
	call fila_de_abajo		;543d   ; fila_de_abajo: Pinta la que entra por abajo
	call columna_izquierda		;5440   ; columna_izquierda: Pinta la que entra por la izquierda
	jr mueve_ventana_fin		;5443   ; mueve_ventana_fin: Ya
mueve_ventana_5445:
	dec a			;5445   ; izquierda
	jr nz,mueve_ventana_5450		;5446   ; mueve_ventana_5450
	call ventana_izquierda		;5448   ; ventana_izquierda: X - 1
	call columna_izquierda		;544b   ; columna_izquierda: Pinta la que entra por la izquierda
	jr mueve_ventana_fin		;544e   ; mueve_ventana_fin: Ya
mueve_ventana_5450:
	call ventana_izquierda		;5450   ; arriba a la izquierda
	call ventana_arriba		;5453   ; ventana_arriba: Y - 1
	call columna_izquierda		;5456   ; columna_izquierda: Pinta la que entra por la izquierda
	call fila_de_arriba		;5459   ; fila_de_arriba: Pinta la fila que entra por arriba
mueve_ventana_fin:		; Ya
	ret			;545c
ventana_derecha:		; X + 1
	ld a,(0e706h)		;545d   ; 0xE706 ventana: X, en casillas
	inc a			;5460
	cp 080h		;5461   ; ¿pasa del borde?
	jr c,ventana_derecha_a		;5463   ; ventana_derecha_a: Puesta
	xor a			;5465   ; da la vuelta: 128 casillas de ancho
ventana_derecha_a:		; Puesta
	ld (0e706h),a		;5466   ; 0xE706 ventana: X, en casillas
	ret			;5469
ventana_izquierda:		; X - 1
	ld a,(0e706h)		;546a   ; 0xE706 ventana: X, en casillas
	dec a			;546d
	jp p,ventana_izquierda_a		;546e   ; ventana_izquierda_a: Puesta
	ld a,07fh		;5471   ; 128 casillas de ancho
ventana_izquierda_a:		; Puesta
	ld (0e706h),a		;5473   ; 0xE706 ventana: X, en casillas
	ret			;5476
ventana_abajo:		; Y + 1
	ld a,(0e707h)		;5477   ; 0xE707 ventana: Y, en casillas
	inc a			;547a
	cp 040h		;547b   ; ¿pasa del borde?
	jr c,ventana_abajo_a		;547d   ; ventana_abajo_a: Puesta
	xor a			;547f   ; da la vuelta: 64 casillas de alto
ventana_abajo_a:		; Puesta
	ld (0e707h),a		;5480   ; 0xE707 ventana: Y, en casillas
	ret			;5483
ventana_arriba:		; Y - 1
	ld a,(0e707h)		;5484   ; 0xE707 ventana: Y, en casillas
	dec a			;5487
	jp p,ventana_arriba_a		;5488   ; ventana_arriba_a: Puesta
	ld a,03fh		;548b   ; 64 de alto
ventana_arriba_a:		; Puesta
	ld (0e707h),a		;548d   ; 0xE707 ventana: Y, en casillas
	ret			;5490
fila_de_arriba:		; Pinta la fila que entra por arriba
	ld hl,00000h		;5491
	ld (0e70dh),hl		;5494   ; 0xE70D X de destino
	ld a,(0e708h)		;5497   ; 0xE708 pagina que se ve (0 o 1)
	or a			;549a
	jr nz,fila_de_arriba_a		;549b   ; fila_de_arriba_a: En su pagina
	ld hl,00100h		;549d
fila_de_arriba_a:		; En su pagina
	ld (0e70fh),hl		;54a0   ; 0xE70F Y de destino
	ld hl,(0e706h)		;54a3   ; 0xE706 ventana: X, en casillas
pinta_fila:		; 32 casillas desde L, H
	ld b,020h		;54a6
pinta_fila_a:		; Una
	push hl			;54a8
	call pinta_casilla		;54a9   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	ld hl,(0e70dh)		;54ac   ; 0xE70D X de destino
	ld de,00008h		;54af
	add hl,de			;54b2
	ld (0e70dh),hl		;54b3   ; 0xE70D X de destino
	pop hl			;54b6
	inc l			;54b7
	ld a,l			;54b8
	cp 080h		;54b9   ; ¿pasa del borde?
	jr c,pinta_fila_a_54BF		;54bb   ; pinta_fila_a_54BF
	ld l,000h		;54bd   ; da la vuelta: 128 casillas de ancho
pinta_fila_a_54BF:
	djnz pinta_fila_a		;54bf   ; pinta_fila_a: Una
	ret			;54c1
fila_de_abajo:		; Pinta la que entra por abajo
	ld hl,00000h		;54c2
	ld (0e70dh),hl		;54c5   ; 0xE70D X de destino
	ld hl,000b8h		;54c8
	ld a,(0e708h)		;54cb   ; 0xE708 pagina que se ve (0 o 1)
	or a			;54ce
	jr nz,fila_de_abajo_a		;54cf   ; fila_de_abajo_a: En su pagina
	ld hl,001b8h		;54d1
fila_de_abajo_a:		; En su pagina
	ld (0e70fh),hl		;54d4   ; 0xE70F Y de destino
	ld hl,(0e706h)		;54d7   ; 0xE706 ventana: X, en casillas
	ld a,h			;54da
	add a,017h		;54db   ; la fila 23
	ld h,a			;54dd
	sub 040h		;54de
	jr c,fila_de_abajo_b		;54e0   ; fila_de_abajo_b: 32 casillas
	ld h,a			;54e2
fila_de_abajo_b:		; 32 casillas
	ld b,020h		;54e3
fila_de_abajo_c:		; Una
	push hl			;54e5
	call pinta_casilla		;54e6   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	ld hl,(0e70dh)		;54e9   ; 0xE70D X de destino
	ld de,00008h		;54ec
	add hl,de			;54ef
	ld (0e70dh),hl		;54f0   ; 0xE70D X de destino
	pop hl			;54f3
	inc l			;54f4
	ld a,l			;54f5
	cp 080h		;54f6   ; ¿pasa del borde?
	jr c,fila_de_abajo_c_54FC		;54f8   ; fila_de_abajo_c_54FC
	ld l,000h		;54fa   ; da la vuelta: 128 casillas de ancho
fila_de_abajo_c_54FC:
	djnz fila_de_abajo_c		;54fc   ; fila_de_abajo_c: Una
	ret			;54fe
columna_derecha:		; Pinta la que entra por la derecha
	ld hl,000f8h		;54ff
	ld (0e70dh),hl		;5502   ; 0xE70D X de destino
	ld hl,00000h		;5505
	ld a,(0e708h)		;5508   ; 0xE708 pagina que se ve (0 o 1)
	or a			;550b
	jr nz,columna_derecha_a		;550c   ; columna_derecha_a: En su pagina
	ld hl,00100h		;550e
columna_derecha_a:		; En su pagina
	ld (0e70fh),hl		;5511   ; 0xE70F Y de destino
	ld hl,(0e706h)		;5514   ; 0xE706 ventana: X, en casillas
	ld a,l			;5517
	add a,01fh		;5518   ; la columna 31
	ld l,a			;551a
	sub 080h		;551b
	jr c,columna_derecha_b		;551d   ; columna_derecha_b: 24 casillas
	ld l,a			;551f
columna_derecha_b:		; 24 casillas
	ld b,018h		;5520
columna_derecha_c:		; Una
	push hl			;5522
	call pinta_casilla		;5523   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	ld hl,(0e70fh)		;5526   ; 0xE70F Y de destino
	ld de,00008h		;5529
	add hl,de			;552c
	ld (0e70fh),hl		;552d   ; 0xE70F Y de destino
	pop hl			;5530
	inc h			;5531
	ld a,h			;5532
	cp 040h		;5533   ; ¿pasa del borde?
	jr c,columna_derecha_c_5539		;5535   ; columna_derecha_c_5539
	ld h,000h		;5537   ; da la vuelta: 64 casillas de alto
columna_derecha_c_5539:
	djnz columna_derecha_c		;5539   ; columna_derecha_c: Una
	ret			;553b
columna_izquierda:		; Pinta la que entra por la izquierda
	ld hl,00000h		;553c
	ld (0e70dh),hl		;553f   ; 0xE70D X de destino
	ld a,(0e708h)		;5542   ; 0xE708 pagina que se ve (0 o 1)
	or a			;5545
	jr nz,columna_izquierda_a		;5546   ; columna_izquierda_a: En su pagina
	ld hl,00100h		;5548
columna_izquierda_a:		; En su pagina
	ld (0e70fh),hl		;554b   ; 0xE70F Y de destino
	ld hl,(0e706h)		;554e   ; 0xE706 ventana: X, en casillas
	ld b,018h		;5551
columna_izquierda_b:		; Una
	push hl			;5553
	call pinta_casilla		;5554   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	ld hl,(0e70fh)		;5557   ; 0xE70F Y de destino
	ld de,00008h		;555a
	add hl,de			;555d
	ld (0e70fh),hl		;555e   ; 0xE70F Y de destino
	pop hl			;5561
	inc h			;5562
	ld a,h			;5563
	cp 040h		;5564   ; ¿pasa del borde?
	jr c,columna_izquierda_b_556A		;5566   ; columna_izquierda_b_556A
	ld h,000h		;5568   ; da la vuelta: 64 casillas de alto
columna_izquierda_b_556A:
	djnz columna_izquierda_b		;556a   ; columna_izquierda_b: Una
	ret			;556c
pinta_casilla:		; La casilla L, H del mapa, en el sitio de 0xE70D
	push bc			;556d
	ld e,l			;556e
	ld d,000h		;556f
	ld l,d			;5571
	srl h		;5572   ; Y x 128...
	rr l		;5574
	add hl,de			;5576
	ld de,0c000h		;5577   ; el mapa del piso
	add hl,de			;557a
	ld a,(hl)			;557b
	and 01fh		;557c   ; 32 dibujos por fila
	add a,a			;557e   ; x2
	add a,a			;557f   ; x4
	add a,a			;5580   ; x8: puntos
	ld (0e709h),a		;5581   ; 0xE709 orden del VDP: X de origen
	xor a			;5584
	ld (0e70ah),a		;5585   ; 0xE70A X de origen, alto
	ld a,(hl)			;5588
	rra			;5589   ; la fila: cuatro de 32
	rra			;558a
	and 038h		;558b
	add a,0c0h		;558d   ; desde la linea 0xC0
	ld (0e70bh),a		;558f   ; 0xE70B Y de origen
	xor a			;5592
	ld (0e70ch),a		;5593   ; 0xE70C Y de origen, alto
	di			;5596
	call espera_vdp		;5597   ; espera_vdp: Hasta que acabe la orden anterior
	ld a,020h		;559a   ; R#32
	ld b,011h		;559c   ; R#17
	call wrtvdp		;559e   ; wrtvdp: A al registro B
	ld c,09bh		;55a1
	ld hl,0e709h		;55a3   ; 0xE709 orden del VDP: X de origen
	outi		;55a6   ; los ocho registros del origen y el destino
	outi		;55a8
	outi		;55aa
	outi		;55ac
	outi		;55ae
	outi		;55b0
	outi		;55b2
	outi		;55b4
	ld b,000h		;55b6   ; 8 x 8 puntos
	ld a,008h		;55b8
	out (09bh),a		;55ba
	out (c),b		;55bc
	out (09bh),a		;55be
	out (c),b		;55c0
	out (c),b		;55c2
	out (c),b		;55c4
	ld a,0d0h		;55c6
	out (09bh),a		;55c8
	ei			;55ca
	pop bc			;55cb
	ret			;55cc
corre_pagina:		; Copia la pagina que se ve a la otra, corrida segun el rumbo
	ld hl,corre_0_0		;55cd
	ld a,(0e708h)		;55d0   ; 0xE708 pagina que se ve (0 o 1)
	or a			;55d3
	jr z,corre_pagina_a		;55d4   ; corre_pagina_a: Cero si no se anda
	ld hl,05685h		;55d6   ; de la 1 a la 0
corre_pagina_a:		; Cero si no se anda
	ld a,(0e725h)		;55d9   ; 0xE725 la ventana se mueve
	or a			;55dc
	jr z,corre_pagina_b		;55dd   ; corre_pagina_b: 16 bytes por rumbo
	ld a,(0e717h)		;55df   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 5,a		;55e2   ; el boton B
	ld a,000h		;55e4
	jr z,corre_pagina_b		;55e6   ; corre_pagina_b: 16 bytes por rumbo
	ld a,(0e715h)		;55e8   ; 0xE715 rumbo que lleva Ki
corre_pagina_b:		; 16 bytes por rumbo: un call y sus registros detras
	add a,a			;55eb   ; x2
	add a,a			;55ec   ; x4
	add a,a			;55ed   ; x8
	add a,a			;55ee   ; x16
	ld e,a			;55ef
	ld d,000h		;55f0
	add hl,de			;55f2
	di			;55f3
	jp (hl)			;55f4
corre_0_0:		; Pagina 0 a 1, quieto
	call copia_pagina		;55f5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_0: Origen X, Y, destino X, Y, ancho y alto
;   0x55f8..0x5605  (13 bytes)
DATA_REG_0_0:
	defw 00000h,00000h,00000h,00100h,00100h,000c0h	; 55f8
	defb 000h	; 5604

; ======================================================================
; CODIGO 0x5605..0x5608  (3 bytes)
; ======================================================================


corre_0_1:		; Pagina 0 a 1, arriba
	call copia_pagina		;5605   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_1: Origen X, Y, destino X, Y, ancho y alto
;   0x5608..0x5615  (13 bytes)
DATA_REG_0_1:
	defw 00000h,00000h,00000h,00108h,00100h,000b8h	; 5608
	defb 000h	; 5614

; ======================================================================
; CODIGO 0x5615..0x5618  (3 bytes)
; ======================================================================


corre_0_2:		; Pagina 0 a 1, arriba y derecha
	call copia_pagina		;5615   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_2: Origen X, Y, destino X, Y, ancho y alto
;   0x5618..0x5625  (13 bytes)
DATA_REG_0_2:
	defw 00008h,00000h,00000h,00108h,000f8h,000b8h	; 5618
	defb 000h	; 5624

; ======================================================================
; CODIGO 0x5625..0x5628  (3 bytes)
; ======================================================================


corre_0_3:		; Pagina 0 a 1, derecha
	call copia_pagina		;5625   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_3: Origen X, Y, destino X, Y, ancho y alto
;   0x5628..0x5635  (13 bytes)
DATA_REG_0_3:
	defw 00008h,00000h,00000h,00100h,000f8h,000c0h	; 5628
	defb 000h	; 5634

; ======================================================================
; CODIGO 0x5635..0x5638  (3 bytes)
; ======================================================================


corre_0_4:		; Pagina 0 a 1, abajo y derecha
	call copia_pagina		;5635   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_4: Origen X, Y, destino X, Y, ancho y alto
;   0x5638..0x5645  (13 bytes)
DATA_REG_0_4:
	defw 00008h,00008h,00000h,00100h,000f8h,000b8h	; 5638
	defb 000h	; 5644

; ======================================================================
; CODIGO 0x5645..0x5648  (3 bytes)
; ======================================================================


corre_0_5:		; Pagina 0 a 1, abajo
	call copia_pagina		;5645   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_5: Origen X, Y, destino X, Y, ancho y alto
;   0x5648..0x5655  (13 bytes)
DATA_REG_0_5:
	defw 00000h,00008h,00000h,00100h,00100h,000b8h	; 5648
	defb 000h	; 5654

; ======================================================================
; CODIGO 0x5655..0x5658  (3 bytes)
; ======================================================================


corre_0_6:		; Pagina 0 a 1, abajo e izquierda
	call copia_pagina		;5655   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_6: Origen X, Y, destino X, Y, ancho y alto
;   0x5658..0x5665  (13 bytes)
DATA_REG_0_6:
	defw 00000h,00008h,00008h,00100h,000f8h,000b8h	; 5658
	defb 000h	; 5664

; ======================================================================
; CODIGO 0x5665..0x5668  (3 bytes)
; ======================================================================


corre_0_7:		; Pagina 0 a 1, izquierda
	call copia_pagina		;5665   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_7: Origen X, Y, destino X, Y, ancho y alto
;   0x5668..0x5675  (13 bytes)
DATA_REG_0_7:
	defw 00000h,00000h,00008h,00100h,000f8h,000c0h	; 5668
	defb 000h	; 5674

; ======================================================================
; CODIGO 0x5675..0x5678  (3 bytes)
; ======================================================================


corre_0_8:		; Pagina 0 a 1, arriba e izquierda
	call copia_pagina		;5675   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_0_8: Origen X, Y, destino X, Y, ancho y alto
;   0x5678..0x5685  (13 bytes)
DATA_REG_0_8:
	defw 00000h,00000h,00008h,00108h,000f8h,000b8h	; 5678
	defb 000h	; 5684

; ======================================================================
; CODIGO 0x5685..0x5688  (3 bytes)
; ======================================================================


corre_1_0:		; Pagina 1 a 0, quieto
	call copia_pagina		;5685   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_0: Origen X, Y, destino X, Y, ancho y alto
;   0x5688..0x5695  (13 bytes)
DATA_REG_1_0:
	defw 00000h,00100h,00000h,00000h,00100h,000c0h	; 5688
	defb 000h	; 5694

; ======================================================================
; CODIGO 0x5695..0x5698  (3 bytes)
; ======================================================================


corre_1_1:		; Pagina 1 a 0, arriba
	call copia_pagina		;5695   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_1: Origen X, Y, destino X, Y, ancho y alto
;   0x5698..0x56a5  (13 bytes)
DATA_REG_1_1:
	defw 00000h,00100h,00000h,00008h,00100h,000b8h	; 5698
	defb 000h	; 56a4

; ======================================================================
; CODIGO 0x56a5..0x56a8  (3 bytes)
; ======================================================================


corre_1_2:		; Pagina 1 a 0, arriba y derecha
	call copia_pagina		;56a5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_2: Origen X, Y, destino X, Y, ancho y alto
;   0x56a8..0x56b5  (13 bytes)
DATA_REG_1_2:
	defw 00008h,00100h,00000h,00008h,000f8h,000b8h	; 56a8
	defb 000h	; 56b4

; ======================================================================
; CODIGO 0x56b5..0x56b8  (3 bytes)
; ======================================================================


corre_1_3:		; Pagina 1 a 0, derecha
	call copia_pagina		;56b5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_3: Origen X, Y, destino X, Y, ancho y alto
;   0x56b8..0x56c5  (13 bytes)
DATA_REG_1_3:
	defw 00008h,00100h,00000h,00000h,000f8h,000c0h	; 56b8
	defb 000h	; 56c4

; ======================================================================
; CODIGO 0x56c5..0x56c8  (3 bytes)
; ======================================================================


corre_1_4:		; Pagina 1 a 0, abajo y derecha
	call copia_pagina		;56c5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_4: Origen X, Y, destino X, Y, ancho y alto
;   0x56c8..0x56d5  (13 bytes)
DATA_REG_1_4:
	defw 00008h,00108h,00000h,00000h,000f8h,000b8h	; 56c8
	defb 000h	; 56d4

; ======================================================================
; CODIGO 0x56d5..0x56d8  (3 bytes)
; ======================================================================


corre_1_5:		; Pagina 1 a 0, abajo
	call copia_pagina		;56d5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_5: Origen X, Y, destino X, Y, ancho y alto
;   0x56d8..0x56e5  (13 bytes)
DATA_REG_1_5:
	defw 00000h,00108h,00000h,00000h,00100h,000b8h	; 56d8
	defb 000h	; 56e4

; ======================================================================
; CODIGO 0x56e5..0x56e8  (3 bytes)
; ======================================================================


corre_1_6:		; Pagina 1 a 0, abajo e izquierda
	call copia_pagina		;56e5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_6: Origen X, Y, destino X, Y, ancho y alto
;   0x56e8..0x56f5  (13 bytes)
DATA_REG_1_6:
	defw 00000h,00108h,00008h,00000h,000f8h,000b8h	; 56e8
	defb 000h	; 56f4

; ======================================================================
; CODIGO 0x56f5..0x56f8  (3 bytes)
; ======================================================================


corre_1_7:		; Pagina 1 a 0, izquierda
	call copia_pagina		;56f5   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_7: Origen X, Y, destino X, Y, ancho y alto
;   0x56f8..0x5705  (13 bytes)
DATA_REG_1_7:
	defw 00000h,00100h,00008h,00000h,000f8h,000c0h	; 56f8
	defb 000h	; 5704

; ======================================================================
; CODIGO 0x5705..0x5708  (3 bytes)
; ======================================================================


corre_1_8:		; Pagina 1 a 0, arriba e izquierda
	call copia_pagina		;5705   ; copia_pagina: Los 12 registros van detras del call

; ----------------------------------------------------------------------
; DATOS REG_1_8: Origen X, Y, destino X, Y, ancho y alto
;   0x5708..0x5715  (13 bytes)
DATA_REG_1_8:
	defw 00000h,00100h,00008h,00008h,000f8h,000b8h	; 5708
	defb 000h	; 5714

; ======================================================================
; CODIGO 0x5715..0x74f1  (7644 bytes)
; ======================================================================


copia_pagina:		; Los 12 registros van detras del call
	call espera_vdp		;5715   ; espera_vdp: Hasta que acabe la orden anterior
	ld a,020h		;5718
	ld b,011h		;571a   ; R#17
	call wrtvdp		;571c   ; wrtvdp: A al registro B
	ld c,09bh		;571f
	pop hl			;5721   ; su sitio: no vuelve ahi
	outi		;5722   ; doce registros, R#32 a R#43
	outi		;5724
	outi		;5726
	outi		;5728
	outi		;572a
	outi		;572c
	outi		;572e
	outi		;5730
	outi		;5732
	outi		;5734
	outi		;5736
	outi		;5738
	xor a			;573a   ; 0
	out (09bh),a		;573b   ; R#44: 0
	out (09bh),a		;573d   ; R#45: a la derecha y abajo
	ld a,0d0h		;573f   ; HMMM: copia rapida
	out (09bh),a		;5741   ; en marcha
	ei			;5743
	ret			;5744

; ----------------------------------------------------------------------
; ===== EL DIBUJO DE LOS ENEMIGOS =====
; ----------------------------------------------------------------------
pinta_enemigo:		; Cuentas de su dibujo segun la clase, y lo pinta en cuatro trozos de 16 x 16
	ld a,(ix+000h)		;5745   ; +0x00 vive
	or a			;5748   ; no hay
	ret z			;5749
	ld a,002h		;574a   ; banco 2
	di			;574c
	ld (077ffh),a		;574d   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;5750   ; 0xE9F5 banco puesto en 0x8000
	ei			;5753
	ld a,001h		;5754
	ld (0e72ah),a		;5756   ; 0xE72A se pinta un enemigo
	ld (0e8c6h),a		;5759   ; 0xE8C6 el dibujo es de un enemigo
	ld a,(ix+00bh)		;575c   ; +0x0B clase
	cp 01ch		;575f   ; los magos (0x1C a 0x23) deciden despues si se ven
	jr c,pinta_enemigo_ve		;5761   ; pinta_enemigo_ve: ¿Esta en la ventana?
	cp 024h		;5763
	jr c,pinta_enemigo_tiempo		;5765   ; pinta_enemigo_tiempo: Con el Time Stop solo se mueven unos
pinta_enemigo_ve:		; ¿Esta en la ventana?
	call situa		;5767   ; situa: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	jp c,pinta_4_fin		;576a   ; pinta_4_fin: Ya no se pinta un enemigo
	ld (0e728h),hl		;576d   ; 0xE728 Y de destino guardada
	ld hl,(0e70dh)		;5770   ; 0xE70D X de destino
	ld (0e726h),hl		;5773   ; 0xE726 X de destino guardada
pinta_enemigo_tiempo:		; Con el Time Stop solo se mueven unos
	ld a,(0ea11h)		;5776   ; 0xEA11 Time Stop
	or a			;5779
	jr z,pinta_enemigo_anima		;577a   ; pinta_enemigo_anima: Avanza el dibujo
	ld a,(ix+00bh)		;577c   ; +0x0B clase
	cp 010h		;577f   ; vampiros, slimes y murcielagos, quietos
	jp c,elige_dibujo		;5781   ; elige_dibujo: Que tabla de dibujos lleva la clase
	cp 014h		;5784
	jr c,pinta_enemigo_anima		;5786   ; pinta_enemigo_anima: Avanza el dibujo
	cp 024h		;5788
	jp c,elige_dibujo		;578a   ; elige_dibujo: Que tabla de dibujos lleva la clase
	cp 02ch		;578d
	jp nc,elige_dibujo		;578f   ; elige_dibujo: Que tabla de dibujos lleva la clase
	ld a,(ix+00eh)		;5792   ; +0x0E despierto
	or a			;5795
	jp nz,elige_dibujo		;5796   ; elige_dibujo: Que tabla de dibujos lleva la clase
pinta_enemigo_anima:		; Avanza el dibujo
	ld a,(ix+00bh)		;5799   ; +0x0B clase
	cp 004h		;579c
	jr nc,pinta_enemigo_anima_57AD		;579e   ; pinta_enemigo_anima_57AD
	ld a,(0ea21h)		;57a0   ; 0xEA21 Rock Hold I
	ld hl,0ea22h		;57a3   ; 0xEA22 Rock Hold II
	or (hl)			;57a6
	jp nz,elige_dibujo		;57a7   ; elige_dibujo: Que tabla de dibujos lleva la clase
	jp anima_4		;57aa   ; anima_4: Cuatro pasos
pinta_enemigo_anima_57AD:
	cp 00ch		;57ad   ; los slimes, aparte
	jr nc,pinta_enemigo_anima_57BE		;57af   ; pinta_enemigo_anima_57BE
	ld a,(0ea21h)		;57b1   ; 0xEA21 Rock Hold I
	ld hl,0ea22h		;57b4   ; 0xEA22 Rock Hold II
	or (hl)			;57b7
	jp nz,elige_dibujo		;57b8   ; elige_dibujo: Que tabla de dibujos lleva la clase
	jp anima_slime		;57bb   ; anima_slime: 24 pasos, si anda
pinta_enemigo_anima_57BE:
	cp 010h		;57be
	jp c,anima_8		;57c0   ; anima_8: Ocho pasos
	cp 014h		;57c3   ; 0x0C a 0x0F, murcielagos: siempre
	jp c,anima_4		;57c5   ; anima_4: Cuatro pasos
	cp 01ch		;57c8   ; serpientes: cuatro pasos
	jr nc,pinta_enemigo_anima_57D6		;57ca   ; pinta_enemigo_anima_57D6
	ld a,(0ea22h)		;57cc   ; 0xEA22 Rock Hold II
	or a			;57cf
	jp nz,elige_dibujo		;57d0   ; elige_dibujo: Que tabla de dibujos lleva la clase
	jp elige_dibujo		;57d3   ; elige_dibujo: Que tabla de dibujos lleva la clase
pinta_enemigo_anima_57D6:
	cp 024h		;57d6
	jp c,elige_dibujo		;57d8   ; elige_dibujo: Que tabla de dibujos lleva la clase
	cp 02ch		;57db
	jp c,pinta_enemigo_roper		;57dd   ; pinta_enemigo_roper: Los ropers
	cp 03bh		;57e0
	jr nc,pinta_enemigo_anima_57F3		;57e2   ; pinta_enemigo_anima_57F3
	cp 02ch		;57e4
	jp nz,anima_4		;57e6   ; anima_4: Cuatro pasos
	ld a,(0ea22h)		;57e9   ; el Blue Knight se para con el Rock Hold II
	or a			;57ec
	jp nz,elige_dibujo		;57ed   ; elige_dibujo: Que tabla de dibujos lleva la clase
	jp anima_4		;57f0   ; anima_4: Cuatro pasos
pinta_enemigo_anima_57F3:
	cp 03dh		;57f3
	jp c,anima_2		;57f5   ; anima_2: Dos pasos
	jp anima_4		;57f8   ; anima_4: Cuatro pasos
pinta_enemigo_roper:		; Los ropers (0x24 a 0x2B)
	cp 024h		;57fb   ; Green Roper
	jr nz,roper_rojo		;57fd   ; roper_rojo: Red Roper
	ld a,(ix+007h)		;57ff   ; +0x07 estado
	or a			;5802
	jp z,elige_dibujo		;5803   ; elige_dibujo: Que tabla de dibujos lleva la clase
	cp 001h		;5806
	jr z,roper_brota		;5808   ; roper_brota: Paso 4
	cp 002h		;580a
	jr z,roper_sale		;580c   ; roper_sale: Sale y se mete dos veces antes de andar
	jp anima_8		;580e   ; anima_8: Ocho pasos
roper_brota:		; Paso 4: empieza a salir
	ld a,(ix+006h)		;5811   ; +0x06 paso del dibujo
	cp 004h		;5814
	jp nz,anima_8		;5816   ; anima_8: Ocho pasos
	ld (ix+007h),002h		;5819   ; +0x07 estado
	ld (ix+006h),000h		;581d   ; +0x06 paso del dibujo
	jp elige_dibujo		;5821   ; elige_dibujo: Que tabla de dibujos lleva la clase
roper_sale:		; Sale y se mete dos veces antes de andar
	ld a,(ix+000h)		;5824   ; +0x00 vive
	dec a			;5827
	jr z,roper_sube		;5828   ; a la primera
	dec a			;582a
	jr z,roper_baja		;582b   ; roper_baja: Hacia atras
	dec a			;582d
	jr z,roper_sube		;582e   ; roper_sube: Hacia delante
	dec a			;5830
	jr z,roper_baja		;5831   ; roper_baja: Hacia atras
	jr roper_fuera		;5833   ; roper_fuera: Ya esta fuera
roper_sube:		; Hacia delante
	ld a,(ix+006h)		;5835   ; +0x06 paso del dibujo
	cp 002h		;5838
	jr nz,anima_slime		;583a   ; anima_slime: 24 pasos, si anda
	inc (ix+000h)		;583c   ; +0x00 vive
	jr anima_slime		;583f   ; anima_slime: 24 pasos, si anda
roper_baja:		; Hacia atras
	ld a,(ix+006h)		;5841   ; +0x06 paso del dibujo
	cp 001h		;5844
	jp nz,anima_atras		;5846   ; anima_atras: Cuatro pasos, al reves
	inc (ix+000h)		;5849   ; +0x00 vive
	jp anima_atras		;584c   ; anima_atras: Cuatro pasos, al reves
roper_fuera:		; Ya esta fuera: despierto
	ld a,(ix+006h)		;584f   ; +0x06 paso del dibujo
	cp 003h		;5852
	jr nz,anima_slime		;5854   ; anima_slime: 24 pasos, si anda
	inc (ix+007h)		;5856   ; +0x07 estado
	ld (ix+00eh),001h		;5859   ; +0x0E despierto
	jp elige_dibujo		;585d   ; elige_dibujo: Que tabla de dibujos lleva la clase
roper_rojo:		; Red Roper: brota directamente
	cp 025h		;5860
	jr nz,roper_azul		;5862   ; roper_azul: Del 0x26 al 0x28, cinco pasos dormido
	ld a,(ix+007h)		;5864   ; +0x07 estado
	or a			;5867
	jr z,anima_8		;5868   ; anima_8: Ocho pasos
	cp 001h		;586a
	jr nz,anima_8		;586c   ; anima_8: Ocho pasos
roper_brota_b:		; La primera vez, a cero
	ld a,(ix+00ch)		;586e   ; +0x0C lo que pisa
	or a			;5871
	jr nz,roper_sale		;5872   ; roper_sale: Sale y se mete dos veces antes de andar
	ld (ix+00ch),001h		;5874   ; +0x0C lo que pisa
	ld (ix+006h),a		;5878   ; +0x06 paso del dibujo
	jr roper_sale		;587b   ; roper_sale: Sale y se mete dos veces antes de andar
roper_azul:		; Del 0x26 al 0x28, cinco pasos dormido
	cp 029h		;587d
	jr nc,anima_8		;587f   ; anima_8: Ocho pasos
	ld a,(ix+007h)		;5881   ; +0x07 estado
	or a			;5884
	jr z,roper_azul_dormido		;5885   ; roper_azul_dormido: Late
	cp 001h		;5887
	jr nz,anima_8		;5889   ; anima_8: Ocho pasos
	jr roper_brota_b		;588b   ; roper_brota_b: La primera vez, a cero
roper_azul_dormido:		; Late
	ld a,(ix+006h)		;588d   ; +0x06 paso del dibujo
	inc a			;5890
	cp 005h		;5891
	jr c,roper_azul_a		;5893   ; roper_azul_a: Puesto
	xor a			;5895
roper_azul_a:		; Puesto
	ld (ix+006h),a		;5896   ; +0x06 paso del dibujo
	jr elige_dibujo		;5899   ; elige_dibujo: Que tabla de dibujos lleva la clase
anima_4:		; Cuatro pasos
	ld a,(ix+006h)		;589b   ; +0x06 paso del dibujo
	inc a			;589e
	cp 004h		;589f
	jr c,anima_4_a		;58a1   ; anima_4_a: Puesto
	xor a			;58a3
anima_4_a:		; Puesto
	ld (ix+006h),a		;58a4   ; +0x06 paso del dibujo
	jr elige_dibujo		;58a7   ; elige_dibujo: Que tabla de dibujos lleva la clase
anima_slime:		; 24 pasos, si anda
	ld a,(ix+007h)		;58a9   ; +0x07 estado
	or a			;58ac
	jr z,elige_dibujo		;58ad   ; elige_dibujo: Que tabla de dibujos lleva la clase
	ld a,(ix+006h)		;58af   ; +0x06 paso del dibujo
	inc a			;58b2
	cp 018h		;58b3   ; 0x18
	jr c,anima_slime_a		;58b5   ; anima_slime_a: Puesto
	xor a			;58b7
anima_slime_a:		; Puesto
	ld (ix+006h),a		;58b8   ; +0x06 paso del dibujo
	jr elige_dibujo		;58bb   ; elige_dibujo: Que tabla de dibujos lleva la clase
anima_8:		; Ocho pasos
	ld a,(ix+006h)		;58bd   ; +0x06 paso del dibujo
	inc a			;58c0
	cp 008h		;58c1
	jr c,anima_8_a		;58c3   ; anima_8_a: Puesto
	xor a			;58c5
anima_8_a:		; Puesto
	ld (ix+006h),a		;58c6   ; +0x06 paso del dibujo
	jr elige_dibujo		;58c9   ; elige_dibujo: Que tabla de dibujos lleva la clase
anima_atras:		; Cuatro pasos, al reves
	ld a,(ix+006h)		;58cb   ; +0x06 paso del dibujo
	dec a			;58ce
	jp p,anima_atras_a		;58cf   ; anima_atras_a: Puesto
	ld a,003h		;58d2
anima_atras_a:		; Puesto
	ld (ix+006h),a		;58d4   ; +0x06 paso del dibujo
	jr elige_dibujo		;58d7   ; elige_dibujo: Que tabla de dibujos lleva la clase
anima_2:		; Dos pasos: los fuegos fatuos
	ld a,(ix+006h)		;58d9   ; +0x06 paso del dibujo
	inc a			;58dc
	and 001h		;58dd
	ld (ix+006h),a		;58df   ; +0x06 paso del dibujo
elige_dibujo:		; Que tabla de dibujos lleva la clase
	ld a,(ix+00bh)		;58e2   ; +0x0B clase
	cp 004h		;58e5
	jp c,dibujo_vampiro		;58e7   ; dibujo_vampiro: Tabla de b02
	cp 00ch		;58ea   ; slimes
	jp c,dibujo_slime		;58ec   ; dibujo_slime: Tabla de b02
	cp 010h		;58ef   ; murcielagos
	jp c,dibujo_murcielago		;58f1   ; dibujo_murcielago: Tabla de b02
	cp 014h		;58f4   ; serpientes
	jp c,dibujo_serpiente		;58f6   ; dibujo_serpiente: Tabla de b02
	cp 01ch		;58f9   ; oozes
	jp c,dibujo_ooze		;58fb   ; dibujo_ooze: Con la tabla de los vampiros
	cp 024h		;58fe   ; magos
	jp c,mago		;5900   ; mago: Escondido, aparece al lado de Gil mirandolo, dispara y se va
	cp 02ch		;5903
	jr c,dibujo_roper		;5905   ; dibujo_roper: Segun como este de salido
	cp 03bh		;5907   ; caballeros y hombres lagarto
	jp c,dibujo_caballero		;5909   ; dibujo_caballero: Tabla de b02
	cp 03dh		;590c   ; los dos fuegos fatuos
	jr c,elige_dibujo_5917		;590e   ; elige_dibujo_5917
	cp 03eh		;5910   ; Land Archin
	jr c,elige_dibujo_5920		;5912   ; elige_dibujo_5920
	jp dibujo_caballero		;5914   ; dibujo_caballero: Tabla de b02
elige_dibujo_5917:
	ld bc,0a2fdh		;5917
	ld de,00000h		;591a
	jp dibujo_paso		;591d   ; dibujo_paso: Mas 4 por paso
elige_dibujo_5920:
	ld bc,0a2fdh		;5920
	ld de,00000h		;5923
	jp dibujo_paso		;5926   ; dibujo_paso: Mas 4 por paso
dibujo_roper:		; Segun como este de salido
	ld de,00000h		;5929
	ld a,(ix+00bh)		;592c   ; +0x0B clase
	cp 024h		;592f
	jr z,dibujo_roper_verde		;5931   ; dibujo_roper_verde: 0x24
	cp 025h		;5933   ; Green Roper
	jr z,dibujo_roper_rojo		;5935   ; dibujo_roper_rojo: 0x25
	cp 029h		;5937   ; Red Roper
	jr c,dibujo_roper_azul		;5939   ; dibujo_roper_azul: 0x26 a 0x28
	ld bc,0a2fdh		;593b
	jp dibujo_paso		;593e   ; dibujo_paso: Mas 4 por paso
dibujo_roper_verde:		; 0x24
	ld a,(ix+007h)		;5941   ; +0x07 estado
	ld bc,0a311h		;5944
	cp 002h		;5947
	jp z,dibujo_paso		;5949   ; dibujo_paso: Mas 4 por paso
	ld bc,0a321h		;594c
	cp 003h		;594f
	jp z,dibujo_paso		;5951   ; dibujo_paso: Mas 4 por paso
	ld bc,0a2fdh		;5954
	jp dibujo_paso		;5957   ; dibujo_paso: Mas 4 por paso
dibujo_roper_rojo:		; 0x25
	ld a,(ix+007h)		;595a   ; +0x07 estado
	ld bc,0a31dh		;595d
	cp 001h		;5960
	jp z,dibujo_paso		;5962   ; dibujo_paso: Mas 4 por paso
	ld bc,0a32dh		;5965
	cp 002h		;5968
	jp z,dibujo_paso		;596a   ; dibujo_paso: Mas 4 por paso
	ld bc,0a2fdh		;596d
	jp dibujo_paso		;5970   ; dibujo_paso: Mas 4 por paso
dibujo_roper_azul:		; 0x26 a 0x28
	ld a,(ix+007h)		;5973   ; +0x07 estado
	ld bc,0a311h		;5976
	cp 001h		;5979
	jp z,dibujo_paso		;597b   ; dibujo_paso: Mas 4 por paso
	ld bc,0a321h		;597e
	cp 002h		;5981
	jp z,dibujo_paso		;5983   ; dibujo_paso: Mas 4 por paso
	ld bc,0a2fdh		;5986
	jp dibujo_paso		;5989   ; dibujo_paso: Mas 4 por paso

; ----------------------------------------------------------------------
; ===== LOS MAGOS (0x1C A 0x23) =====
; ----------------------------------------------------------------------
mago:		; Escondido, aparece al lado de Gil mirandolo, dispara y se va
	ld a,(ix+007h)		;598c   ; +0x07 estado
	or a			;598f
	jr nz,mago_aparece		;5990   ; mago_aparece: Sortea por que lado de Gil sale
	ld a,(ix+006h)		;5992   ; +0x06 paso del dibujo
	inc a			;5995
	ld (ix+006h),a		;5996   ; +0x06 paso del dibujo
	cp 00ah		;5999   ; diez cuadros escondido
	jp c,pinta_4_fin		;599b   ; pinta_4_fin: Ya no se pinta un enemigo
	ld (ix+006h),000h		;599e   ; +0x06 paso del dibujo
	ld b,00ah		;59a2
	call azar		;59a4   ; y uno de cada diez sorteos
	or a			;59a7
	jp nz,pinta_4_fin		;59a8   ; pinta_4_fin: Ya no se pinta un enemigo
	ld (ix+007h),001h		;59ab   ; +0x07 estado
mago_aparece:		; Sortea por que lado de Gil sale
	ld a,(ix+00ch)		;59af   ; +0x0C lo que pisa
	or a			;59b2
	jp nz,mago_paso		;59b3   ; mago_paso: Aparece parpadeando, 4 pasos entero, y se va parpadeando
	ld b,004h		;59b6
	call azar		;59b8   ; cuatro lados
	ld hl,(0e447h)		;59bb   ; 0xE447 Gil: X, en casillas (0 a 127)
	or a			;59be
	jr z,mago_arriba		;59bf   ; mago_arriba: Ocho casillas por encima, mirando abajo
	dec a			;59c1
	jr z,mago_derecha		;59c2   ; mago_derecha: Siete a la derecha, mirando a la izquierda
	dec a			;59c4
	jr z,mago_abajo		;59c5   ; mago_abajo: Ocho por debajo, mirando arriba
	jr mago_izquierda		;59c7   ; mago_izquierda: Ocho a la izquierda, mirando a la derecha
mago_arriba:		; Ocho casillas por encima, mirando abajo
	ld a,h			;59c9
	ld b,008h		;59ca
	call resta_y		;59cc   ; resta_y: A - B, en 64 filas
	ld h,a			;59cf
	ld a,l			;59d0
	ld b,001h		;59d1
	call resta_x		;59d3   ; resta_x: A - B, en 128 columnas
	ld l,a			;59d6
	ld (ix+005h),005h		;59d7   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	jr mago_cabe		;59db   ; mago_cabe: Si hay suelo por los cuatro lados
mago_derecha:		; Siete a la derecha, mirando a la izquierda
	ld a,l			;59dd
	ld b,007h		;59de
	call suma_x		;59e0   ; suma_x: A + B, en 128 columnas
	ld l,a			;59e3
	ld (ix+005h),007h		;59e4   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	jr mago_cabe		;59e8   ; mago_cabe: Si hay suelo por los cuatro lados
mago_abajo:		; Ocho por debajo, mirando arriba
	ld a,h			;59ea
	ld b,008h		;59eb
	call suma_y		;59ed   ; suma_y: A + B, en 64 filas
	ld h,a			;59f0
	ld a,l			;59f1
	ld b,001h		;59f2
	call resta_x		;59f4   ; resta_x: A - B, en 128 columnas
	ld l,a			;59f7
	ld (ix+005h),001h		;59f8   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	jr mago_cabe		;59fc   ; mago_cabe: Si hay suelo por los cuatro lados
mago_izquierda:		; Ocho a la izquierda, mirando a la derecha
	ld a,l			;59fe
	ld b,008h		;59ff
	call resta_x		;5a01   ; resta_x: A - B, en 128 columnas
	ld l,a			;5a04
	ld (ix+005h),003h		;5a05   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
mago_cabe:		; Si hay suelo por los cuatro lados
	push hl			;5a09
	ld a,l			;5a0a
	ld b,001h		;5a0b
	call suma_x		;5a0d   ; suma_x: A + B, en 128 columnas
	ld (ix+001h),a		;5a10   ; +0x01 X, en casillas (0 a 127)
	ld (ix+002h),h		;5a13   ; +0x02 Y, en casillas (0 a 63)
	call muro_arriba_1		;5a16   ; muro_arriba_1: Una casilla mas arriba
	jr c,mago_no_cabe		;5a19   ; mago_no_cabe: No cabe
	call muro_derecha_1		;5a1b   ; muro_derecha_1: Una casilla a la derecha
	jr c,mago_no_cabe		;5a1e   ; mago_no_cabe: No cabe
	call muro_abajo_1		;5a20   ; muro_abajo_1: Una mas abajo
	jr c,mago_no_cabe		;5a23   ; mago_no_cabe: No cabe
	call muro_aqui		;5a25   ; muro_aqui: En su misma columna
	jr c,mago_no_cabe		;5a28   ; mago_no_cabe: No cabe
	pop hl			;5a2a
	ld (ix+001h),l		;5a2b   ; +0x01 X, en casillas (0 a 127)
	ld (ix+00ch),001h		;5a2e   ; +0x0C lo que pisa
	jr mago_paso		;5a32   ; mago_paso: Aparece parpadeando, 4 pasos entero, y se va parpadeando
mago_no_cabe:		; No cabe: otra vez sera
	pop hl			;5a34
	jp pinta_4_fin		;5a35   ; pinta_4_fin: Ya no se pinta un enemigo
mago_paso:		; Aparece parpadeando, 4 pasos entero, y se va parpadeando
	ld a,(ix+006h)		;5a38   ; +0x06 paso del dibujo
	inc a			;5a3b
	ld (ix+006h),a		;5a3c   ; +0x06 paso del dibujo
	cp 006h		;5a3f
	jr c,mago_parpadea		;5a41   ; mago_parpadea: Un cuadro si y otro no
	cp 00ah		;5a43   ; del 6 al 9, entero
	jr c,mago_quieto		;5a45   ; mago_quieto: Con el Time Stop se queda
	cp 010h		;5a47   ; hasta el 16, parpadea
	jr c,mago_parpadea		;5a49   ; mago_parpadea: Un cuadro si y otro no
	jr mago_se_va		;5a4b   ; mago_se_va: A esconderse
mago_quieto:		; Con el Time Stop se queda
	ld a,(0ea11h)		;5a4d   ; 0xEA11 Time Stop
	or a			;5a50
	jr z,mago_pinta		;5a51   ; mago_pinta: A la vista
	dec (ix+006h)		;5a53   ; +0x06 paso del dibujo
	jr mago_pinta		;5a56   ; mago_pinta: A la vista
mago_parpadea:		; Un cuadro si y otro no
	bit 0,a		;5a58
	jp z,pinta_4_fin		;5a5a   ; pinta_4_fin: Ya no se pinta un enemigo
	jr mago_pinta		;5a5d   ; mago_pinta: A la vista
mago_se_va:		; A esconderse
	ld (ix+00ch),000h		;5a5f   ; +0x0C lo que pisa
	ld (ix+007h),000h		;5a63   ; +0x07 estado
	ld (ix+006h),000h		;5a67   ; +0x06 paso del dibujo
	ld (ix+003h),080h		;5a6b   ; +0x03 columna en la ventana
	jp pinta_4_fin		;5a6f   ; pinta_4_fin: Ya no se pinta un enemigo
mago_pinta:		; A la vista; en el paso 7 dispara
	call situa		;5a72   ; situa: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	jp c,pinta_4_fin		;5a75   ; pinta_4_fin: Ya no se pinta un enemigo
	ld (0e728h),hl		;5a78   ; 0xE728 Y de destino guardada
	ld hl,(0e70dh)		;5a7b   ; 0xE70D X de destino
	ld (0e726h),hl		;5a7e   ; 0xE726 X de destino guardada
	ld a,(ix+007h)		;5a81   ; +0x07 estado
	cp 002h		;5a84
	jr z,mago_dibujo		;5a86   ; mago_dibujo: 8 bytes por rumbo, y otro si ha disparado
	ld a,(ix+006h)		;5a88   ; +0x06 paso del dibujo
	cp 007h		;5a8b
	jr c,mago_dibujo		;5a8d   ; mago_dibujo: 8 bytes por rumbo, y otro si ha disparado
	ld (ix+007h),002h		;5a8f   ; +0x07 estado
	ld a,(ix+00bh)		;5a93   ; ya ha disparado
	sub 01ch		;5a96   ; A = cual de los ocho es
	ld e,a			;5a98
	jr nz,mago_dispara		;5a99   ; mago_dispara: Si no hay Wizard Lock
	ld a,(0ea04h)		;5a9b   ; el Mage no puede con el Shield Blueline
	or a			;5a9e
	jr nz,mago_dibujo		;5a9f   ; mago_dibujo: 8 bytes por rumbo, y otro si ha disparado
mago_dispara:		; Si no hay Wizard Lock
	ld a,(0ea0ah)		;5aa1   ; 0xEA0A Wizard Lock
	or a			;5aa4
	jr nz,mago_dibujo		;5aa5   ; mago_dibujo: 8 bytes por rumbo, y otro si ha disparado
	ld a,e			;5aa7
	call dispara		;5aa8   ; dispara: A = cual de los ocho magos
mago_dibujo:		; 8 bytes por rumbo, y otro si ha disparado
	ld bc,0a2ddh		;5aab
	ld l,(ix+005h)		;5aae   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	srl l		;5ab1
	ld h,000h		;5ab3
	add hl,hl			;5ab5   ; x2
	add hl,hl			;5ab6   ; x4
	add hl,hl			;5ab7   ; x8
	ex de,hl			;5ab8
	ld l,(ix+007h)		;5ab9   ; +0x07 estado
	dec l			;5abc
	ld h,000h		;5abd
	add hl,hl			;5abf   ; x2
	add hl,hl			;5ac0   ; x2
	add hl,de			;5ac1
	jr pinta_4		;5ac2   ; pinta_4: Los cuatro trozos
dibujo_serpiente:		; Tabla de b02:A29D
	ld bc,0a29dh		;5ac4
	jr dibujo_rumbo		;5ac7   ; dibujo_rumbo: 16 bytes por rumbo
dibujo_ooze:		; Con la tabla de los vampiros
	ld bc,0a1ddh		;5ac9
	ld de,00000h		;5acc
	jr dibujo_paso		;5acf   ; dibujo_paso: Mas 4 por paso
dibujo_caballero:		; Tabla de b02:A2FD
	ld bc,0a2fdh		;5ad1
	jr dibujo_rumbo		;5ad4   ; dibujo_rumbo: 16 bytes por rumbo
dibujo_slime:		; Tabla de b02:A21D
	ld bc,0a21dh		;5ad6
	ld de,00000h		;5ad9
	jr dibujo_paso		;5adc   ; dibujo_paso: Mas 4 por paso
dibujo_murcielago:		; Tabla de b02:A27D
	ld bc,0a27dh		;5ade
	ld de,00000h		;5ae1
	jr dibujo_paso		;5ae4   ; dibujo_paso: Mas 4 por paso
dibujo_vampiro:		; Tabla de b02:A1DD
	ld bc,0a1ddh		;5ae6
dibujo_rumbo:		; 16 bytes por rumbo
	ld l,(ix+005h)		;5ae9   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	srl l		;5aec
	ld h,000h		;5aee
	add hl,hl			;5af0   ; x2
	add hl,hl			;5af1   ; x4
	add hl,hl			;5af2   ; x8
	add hl,hl			;5af3   ; x16
	ex de,hl			;5af4
dibujo_paso:		; Mas 4 por paso
	ld l,(ix+006h)		;5af5   ; +0x06 paso del dibujo
	ld h,000h		;5af8
	add hl,hl			;5afa   ; x2
	add hl,hl			;5afb   ; x2
	add hl,de			;5afc
pinta_4:		; Los cuatro trozos: DE apunta a sus cuatro numeros de dibujo
	add hl,bc			;5afd
	ex de,hl			;5afe
	call mira_debajo		;5aff   ; lo que hay debajo
	call cabe_arriba_izq		;5b02   ; arriba a la izquierda
	jr c,pinta_4_b		;5b05   ; pinta_4_b: Arriba a la derecha
	call trozo_1		;5b07   ; trozo_1: Origen y tamano del trozo de arriba a la izquierda
	call y_de_su_clase		;5b0a   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	call pinta_trozo		;5b0d   ; pinta_trozo: La orden de 0xE709
pinta_4_b:		; Arriba a la derecha
	call marca_arriba_izq		;5b10   ; marca_arriba_izq: Marca las 2 x 2 casillas del primer trozo
	inc de			;5b13
	call cabe_arriba_der		;5b14   ; cabe_arriba_der: Del segundo
	jr c,pinta_4_c		;5b17   ; pinta_4_c: Abajo a la izquierda
	call trozo_2		;5b19   ; trozo_2: Del de arriba a la derecha
	call y_de_su_clase		;5b1c   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	call pinta_trozo		;5b1f   ; pinta_trozo: La orden de 0xE709
pinta_4_c:		; Abajo a la izquierda
	ld hl,(0e726h)		;5b22   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;5b25   ; 0xE70D X de destino
	call marca_arriba_der		;5b28   ; marca_arriba_der: Las del segundo
	inc de			;5b2b
	call cabe_abajo_izq		;5b2c   ; cabe_abajo_izq: Del tercero
	jr c,pinta_4_d		;5b2f   ; pinta_4_d: Abajo a la derecha
	call trozo_3		;5b31   ; trozo_3: Del de abajo a la izquierda, sin lo que tapa el muro
	jr c,pinta_4_d		;5b34   ; pinta_4_d: Abajo a la derecha
	call y_de_su_clase		;5b36   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	call pinta_trozo		;5b39   ; pinta_trozo: La orden de 0xE709
pinta_4_d:		; Abajo a la derecha
	ld hl,(0e726h)		;5b3c   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;5b3f   ; 0xE70D X de destino
	ld hl,(0e728h)		;5b42   ; 0xE728 Y de destino guardada
	ld (0e70fh),hl		;5b45   ; 0xE70F Y de destino
	call marca_abajo_izq		;5b48   ; marca_abajo_izq: Las del tercero
	inc de			;5b4b
	call cabe_abajo_der		;5b4c   ; cabe_abajo_der: Del cuarto
	jr c,pinta_4_fin		;5b4f   ; pinta_4_fin: Ya no se pinta un enemigo
	call trozo_4		;5b51   ; trozo_4: Del de abajo a la derecha, sin lo que tapa el muro
	jr c,pinta_4_fin		;5b54   ; pinta_4_fin: Ya no se pinta un enemigo
	call y_de_su_clase		;5b56   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	call pinta_trozo		;5b59   ; pinta_trozo: La orden de 0xE709
	call marca_abajo_der		;5b5c   ; marca_abajo_der: Las del cuarto
pinta_4_fin:		; Ya no se pinta un enemigo
	xor a			;5b5f
	ld (0e72ah),a		;5b60   ; 0xE72A se pinta un enemigo
	ld (0e8c6h),a		;5b63   ; 0xE8C6 el dibujo es de un enemigo
	ret			;5b66

; ----------------------------------------------------------------------
; ===== EL DISPARO DE UN MAGO =====
; ----------------------------------------------------------------------
dispara:		; A = cual de los ocho magos (0 a 7), IX = su ficha
	push af			;5b67
	ld a,00dh		;5b68   ; efecto 0xd
	ld (0ed02h),a		;5b6a   ; 0xED02 efecto que se pide
	ld a,(ix+005h)		;5b6d   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	srl a		;5b70   ; dos bytes por casilla: rumbo / 2 x 16
	ld l,a			;5b72
	ld h,000h		;5b73
	add hl,hl			;5b75   ; x2
	add hl,hl			;5b76   ; x4
	add hl,hl			;5b77   ; x8
	add hl,hl			;5b78   ; x16
	ld de,07570h		;5b79
	add hl,de			;5b7c
	push hl			;5b7d
	pop iy		;5b7e
	ld de,07bc0h		;5b80   ; el dibujo 0x78 de los sprites
	di			;5b83
	call pon_vram		;5b84   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,00ah		;5b87   ; banco a
	ld (077ffh),a		;5b89   ; 0x77FF mapper: ventana 0x8000
	ld b,040h		;5b8c   ; 64 bytes: 4 sprites de 16 x 16
dispara_a:		; Ocho bytes del dibujo
	ld l,(iy+000h)		;5b8e
	ld h,(iy+001h)		;5b91
	add hl,hl			;5b94   ; x2
	add hl,hl			;5b95   ; x4
	add hl,hl			;5b96   ; x8
	ld de,09a80h		;5b97
	add hl,de			;5b9a
	outi		;5b9b
	outi		;5b9d
	outi		;5b9f
	outi		;5ba1
	outi		;5ba3
	outi		;5ba5
	outi		;5ba7
	outi		;5ba9
	inc iy		;5bab
	inc iy		;5bad
	jp nz,dispara_a		;5baf   ; dispara_a: Ocho bytes del dibujo
	ld a,002h		;5bb2   ; banco 2
	ld (077ffh),a		;5bb4   ; 0x77FF mapper: ventana 0x8000
	ld de,075f0h		;5bb7   ; su color, en la tabla de colores
	call pon_vram		;5bba   ; pon_vram: Prepara la VRAM para escribir en DE
	pop af			;5bbd
	ld d,a			;5bbe
	or a			;5bbf
	ld a,00fh		;5bc0   ; Mage: blanco
	jr z,dispara_b		;5bc2   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bc4
	ld a,008h		;5bc5   ; Sorcerer: rojo oscuro
	jr z,dispara_b		;5bc7   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bc9
	ld a,005h		;5bca   ; Druid: amarillo
	jr z,dispara_b		;5bcc   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bce
	ld a,006h		;5bcf   ; Wizard: verde oscuro
	jr z,dispara_b		;5bd1   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bd3
	ld a,002h		;5bd4   ; Hyper Mage: azul
	jr z,dispara_b		;5bd6   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bd8
	ld a,007h		;5bd9   ; Hyper Sorcerer: azul vivo
	jr z,dispara_b		;5bdb   ; dispara_b: Y con el color se sabe de quien es
	dec d			;5bdd
	ld a,004h		;5bde   ; Hyper Druid: morado
	jr z,dispara_b		;5be0   ; dispara_b: Y con el color se sabe de quien es
	ld a,009h		;5be2   ; Hyper Wizard: rosa
dispara_b:		; Y con el color se sabe de quien es
	ld (0ea17h),a		;5be4   ; 0xEA17 disparo: de quien
	or 020h		;5be7
	ld b,010h		;5be9
dispara_c:		; Una linea
	out (c),a		;5beb
	djnz dispara_c		;5bed   ; dispara_c: Una linea
	ei			;5bef
	ld hl,0ea12h		;5bf0   ; 0xEA12 disparo de un mago: Y
	ld a,(ix+004h)		;5bf3   ; +0x04 fila en la ventana
	add a,a			;5bf6   ; x2
	add a,a			;5bf7   ; x4
	add a,a			;5bf8   ; x8: puntos
	add a,010h		;5bf9   ; el centro del mago
	ld (hl),a			;5bfb
	inc hl			;5bfc
	ld a,(ix+003h)		;5bfd   ; +0x03 columna en la ventana
	add a,a			;5c00   ; x2
	add a,a			;5c01   ; x4
	add a,a			;5c02   ; x8: puntos
	add a,008h		;5c03
	ld (hl),a			;5c05
	inc hl			;5c06
	inc hl			;5c07
	ld (hl),001h		;5c08   ; en marcha
	inc hl			;5c0a
	ld a,(ix+005h)		;5c0b   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld (hl),a			;5c0e
	ret			;5c0f
y_de_su_clase:		; La Y de origen, segun donde se cargaron los dibujos de su clase
	ld l,(ix+00bh)		;5c10   ; +0x0B clase
	ld h,000h		;5c13
	add hl,hl			;5c15   ; x2
	ld bc,0e844h		;5c16   ; 0xE844 Y de los dibujos de cada clase
	add hl,bc			;5c19   ; dos bytes por clase
	ld c,(hl)			;5c1a
	inc hl			;5c1b
	ld b,(hl)			;5c1c
	ld hl,(0e70bh)		;5c1d   ; 0xE70B Y de origen
	add hl,bc			;5c20
	ld bc,0fe00h		;5c21
	add hl,bc			;5c24
	ld (0e70bh),hl		;5c25   ; 0xE70B Y de origen
	ret			;5c28

; ----------------------------------------------------------------------
; ===== EL MENU DE HECHIZOS =====
; ----------------------------------------------------------------------
pinta_menu:		; Los dibujos de los hechizos aprendidos del libro abierto, al pie
	ld a,(0e7bah)		;5c29   ; 0xE7BA menu que pintar
	or a			;5c2c
	ret z			;5c2d
	ld hl,00004h		;5c2e
	ld (0e70dh),hl		;5c31   ; 0xE70D X de destino
	ld a,(0e708h)		;5c34   ; 0xE708 pagina que se ve (0 o 1)
	ld hl,000ach		;5c37   ; a 172 lineas
	or a			;5c3a
	jr nz,pinta_menu_a		;5c3b   ; pinta_menu_a: 16 x 16 cada uno
	ld hl,001ach		;5c3d
pinta_menu_a:		; 16 x 16 cada uno
	ld (0e70fh),hl		;5c40   ; 0xE70F Y de destino
	ld hl,00010h		;5c43
	ld (0e711h),hl		;5c46   ; 0xE711 ancho
	ld (0e713h),hl		;5c49   ; 0xE713 alto
	ld a,(0e41dh)		;5c4c   ; 0xE41D libro abierto (0 a 5)
	dec a			;5c4f
	jr z,pinta_menu_1		;5c50   ; pinta_menu_1: Libro 1
	dec a			;5c52
	jr z,pinta_menu_2		;5c53   ; pinta_menu_2: Libro 2
	dec a			;5c55
	jr z,pinta_menu_3		;5c56   ; pinta_menu_3: Libro 3
	dec a			;5c58
	jr z,pinta_menu_4		;5c59   ; pinta_menu_4: Libro 4
	dec a			;5c5b
	jp z,pinta_menu_5		;5c5c   ; pinta_menu_5: Libro 5
	ld hl,00000h		;5c5f   ; libro 0
	ld (0e709h),hl		;5c62   ; 0xE709 orden del VDP: X de origen
	ld hl,001c0h		;5c65
	ld (0e70bh),hl		;5c68   ; 0xE70B Y de origen
	ld a,(0e40fh)		;5c6b   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	jp pinta_iconos		;5c6e   ; pinta_iconos: A dibujos seguidos
pinta_menu_1:		; Libro 1: los tres ultimos estan en la fila siguiente
	ld hl,000d0h		;5c71
	ld (0e709h),hl		;5c74   ; 0xE709 orden del VDP: X de origen
	ld hl,001c0h		;5c77
	ld (0e70bh),hl		;5c7a   ; 0xE70B Y de origen
	ld a,(0e411h)		;5c7d   ; 0xE411 libro 1: aprendidos
	cp 004h		;5c80
	jr c,pinta_iconos		;5c82   ; pinta_iconos: A dibujos seguidos
	push af			;5c84
	ld a,003h		;5c85
	call pinta_iconos		;5c87   ; pinta_iconos: A dibujos seguidos
	ld hl,00000h		;5c8a
	ld (0e709h),hl		;5c8d   ; 0xE709 orden del VDP: X de origen
	ld hl,001d0h		;5c90
	ld (0e70bh),hl		;5c93   ; 0xE70B Y de origen
	pop af			;5c96
	sub 003h		;5c97
	jr pinta_iconos		;5c99   ; pinta_iconos: A dibujos seguidos
pinta_menu_2:		; Libro 2
	ld hl,00080h		;5c9b
	ld (0e709h),hl		;5c9e   ; 0xE709 orden del VDP: X de origen
	ld hl,001d0h		;5ca1
	ld (0e70bh),hl		;5ca4   ; 0xE70B Y de origen
	ld a,(0e413h)		;5ca7   ; 0xE413 libro 2: aprendidos
	jr pinta_iconos		;5caa   ; pinta_iconos: A dibujos seguidos
pinta_menu_3:		; Libro 3
	ld hl,00000h		;5cac
	ld (0e709h),hl		;5caf   ; 0xE709 orden del VDP: X de origen
	ld hl,001e0h		;5cb2
	ld (0e70bh),hl		;5cb5   ; 0xE70B Y de origen
	ld a,(0e415h)		;5cb8   ; 0xE415 libro 3: aprendidos
	jr pinta_iconos		;5cbb   ; pinta_iconos: A dibujos seguidos
pinta_menu_4:		; Libro 4: siete en una fila y el resto en otra
	ld hl,00090h		;5cbd
	ld (0e709h),hl		;5cc0   ; 0xE709 orden del VDP: X de origen
	ld hl,001e0h		;5cc3
	ld (0e70bh),hl		;5cc6   ; 0xE70B Y de origen
	ld a,(0e417h)		;5cc9   ; 0xE417 libro 4: aprendidos
	cp 008h		;5ccc
	jr c,pinta_iconos		;5cce   ; pinta_iconos: A dibujos seguidos
	push af			;5cd0
	ld a,007h		;5cd1
	call pinta_iconos		;5cd3   ; pinta_iconos: A dibujos seguidos
	ld hl,00000h		;5cd6
	ld (0e709h),hl		;5cd9   ; 0xE709 orden del VDP: X de origen
	ld hl,001f0h		;5cdc
	ld (0e70bh),hl		;5cdf   ; 0xE70B Y de origen
	pop af			;5ce2
	sub 007h		;5ce3
	jr pinta_iconos		;5ce5   ; pinta_iconos: A dibujos seguidos
pinta_menu_5:		; Libro 5
	ld hl,00050h		;5ce7
	ld (0e709h),hl		;5cea   ; 0xE709 orden del VDP: X de origen
	ld hl,001f0h		;5ced
	ld (0e70bh),hl		;5cf0   ; 0xE70B Y de origen
	ld a,(0e419h)		;5cf3   ; 0xE419 libro 5: aprendidos
pinta_iconos:		; A dibujos seguidos
	or a			;5cf6
	ret z			;5cf7
pinta_iconos_a:		; Uno
	push af			;5cf8
	call pinta_trozo		;5cf9   ; pinta_trozo: La orden de 0xE709
	ld hl,(0e709h)		;5cfc   ; 0xE709 orden del VDP: X de origen
	ld de,00010h		;5cff
	add hl,de			;5d02
	ld (0e709h),hl		;5d03   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70dh)		;5d06   ; 0xE70D X de destino
	add hl,de			;5d09
	ld (0e70dh),hl		;5d0a   ; 0xE70D X de destino
	pop af			;5d0d
	dec a			;5d0e
	jr nz,pinta_iconos_a		;5d0f   ; pinta_iconos_a: Uno
	ret			;5d11

; ----------------------------------------------------------------------
; ===== UN CUADRO DEL JUEGO =====
; ----------------------------------------------------------------------
paso:		; Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	ld a,(0e71ah)		;5d12   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;5d15
	ret nz			;5d16   ; aun no se ha visto el anterior
	ld ix,0e426h		;5d17   ; 0xE426 Ki: vive
	ld iy,0e446h		;5d1b   ; 0xE446 Gil: vive
	ld a,(0ea24h)		;5d1f   ; 0xEA24 Metamorphose
	or a			;5d22   ; Metamorphose: Ki no anda
	jr z,paso_a		;5d23   ; paso_a: El rumbo del mando
	xor a			;5d25
	jr paso_ki		;5d26   ; paso_ki: Segun el rumbo
paso_a:		; El rumbo del mando
	ld a,(0e718h)		;5d28   ; 0xE718 rumbo del mando de Ki
paso_ki:		; Segun el rumbo
	push af			;5d2b
	ld e,a			;5d2c
	dec a			;5d2d
	jr z,ki_arriba		;5d2e   ; ki_arriba: Si no hay muro ni esta Gil
	dec a			;5d30
	jr z,ki_arriba_derecha		;5d31   ; ki_arriba_derecha: Si solo puede por un lado, por ese
	dec a			;5d33
	jp z,ki_derecha		;5d34   ; ki_derecha: A la derecha
	dec a			;5d37
	jp z,ki_abajo_derecha		;5d38   ; ki_abajo_derecha: Lo mismo
	dec a			;5d3b
	jp z,ki_abajo		;5d3c   ; ki_abajo: Hacia abajo
	dec a			;5d3f
	jp z,ki_abajo_izquierda		;5d40   ; ki_abajo_izquierda: Lo mismo
	dec a			;5d43
	jp z,ki_izquierda		;5d44   ; ki_izquierda: A la izquierda
	dec a			;5d47
	jp z,ki_arriba_izquierda		;5d48   ; ki_arriba_izquierda: Lo mismo
	ld d,e			;5d4b
	jp ki_quieta		;5d4c   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba:		; Si no hay muro ni esta Gil
	ld a,(0e8c8h)		;5d4f   ; saliendo no se mira
	or a			;5d52
	jr nz,ki_arriba_a		;5d53   ; ki_arriba_a: No puede
	call muro_arriba		;5d55   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
ki_arriba_a:		; No puede
	ld d,e			;5d58
	jp c,ki_quieta		;5d59   ; ki_quieta: No se mueve, pero mira hacia alli
	call choca_arriba		;5d5c   ; ¿esta Gil?
	jp nc,ki_anda		;5d5f   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5d62   ; +0x14 rumbo cerrado
	jp ki_quieta		;5d65   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_derecha:		; Si solo puede por un lado, por ese
	call muro_arriba		;5d68   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr c,ki_arriba_derecha_b		;5d6b   ; ki_arriba_derecha_b: Arriba hay muro
	call muro_derecha		;5d6d   ; muro_derecha: Dos casillas a la derecha
	jr nc,ki_arriba_derecha_c		;5d70   ; ki_arriba_derecha_c: Y la esquina
	ld d,001h		;5d72
	call choca_arriba		;5d74   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp nc,ki_anda		;5d77   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5d7a   ; +0x14 rumbo cerrado
	jp ki_quieta		;5d7d   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_derecha_b:		; Arriba hay muro
	call muro_derecha		;5d80   ; muro_derecha: Dos casillas a la derecha
	jp c,ki_quieta		;5d83   ; ki_quieta: No se mueve, pero mira hacia alli
	ld d,003h		;5d86
	call choca_derecha		;5d88   ; choca_derecha: ¿Justo a su derecha?
	jp nc,ki_anda		;5d8b   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5d8e   ; +0x14 rumbo cerrado
	jp ki_quieta		;5d91   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_derecha_c:		; Y la esquina
	ld a,(ix+001h)		;5d94   ; +0x01 X, en casillas (0 a 127)
	ld b,002h		;5d97
	call suma_x		;5d99   ; suma_x: A + B, en 128 columnas
	ld l,a			;5d9c
	ld a,(ix+002h)		;5d9d   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;5da0
	call resta_y		;5da2   ; resta_y: A - B, en 64 filas
	ld h,a			;5da5
	call casilla		;5da6   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;5da9   ; menos de 0x0B: muro
	ld d,e			;5dab
	jr nc,ki_arriba_derecha_d		;5dac   ; ki_arriba_derecha_d: Libre
	ld d,001h		;5dae
	call choca_arriba		;5db0   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp nc,ki_anda		;5db3   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5db6   ; +0x14 rumbo cerrado
	jp ki_quieta		;5db9   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_derecha_d:		; Libre
	call choca_arriba_derecha		;5dbc   ; choca_arriba_derecha: ¿En la esquina de arriba a la derecha?
	jp nc,ki_anda		;5dbf   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5dc2   ; +0x14 rumbo cerrado
	jp ki_anda		;5dc5   ; ki_anda: Se mueve, y el fondo con ella
ki_derecha:		; A la derecha
	call muro_derecha		;5dc8   ; muro_derecha: Dos casillas a la derecha
	ld d,e			;5dcb
	jp c,ki_quieta		;5dcc   ; ki_quieta: No se mueve, pero mira hacia alli
	call choca_derecha		;5dcf   ; choca_derecha: ¿Justo a su derecha?
	jp nc,ki_anda		;5dd2   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5dd5   ; +0x14 rumbo cerrado
	jp ki_quieta		;5dd8   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_derecha:		; Lo mismo
	call muro_derecha		;5ddb   ; muro_derecha: Dos casillas a la derecha
	jr c,ki_abajo_derecha_b		;5dde   ; ki_abajo_derecha_b: A la derecha hay muro
	call muro_abajo		;5de0   ; muro_abajo: Dos mas abajo
	jr nc,ki_abajo_derecha_c		;5de3   ; ki_abajo_derecha_c: Y la esquina
	ld d,003h		;5de5
	call choca_derecha		;5de7   ; choca_derecha: ¿Justo a su derecha?
	jp nc,ki_anda		;5dea   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5ded   ; +0x14 rumbo cerrado
	jp ki_quieta		;5df0   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_derecha_b:		; A la derecha hay muro
	call muro_abajo		;5df3   ; muro_abajo: Dos mas abajo
	jp c,ki_quieta		;5df6   ; ki_quieta: No se mueve, pero mira hacia alli
	ld d,005h		;5df9
	call choca_abajo		;5dfb   ; choca_abajo: ¿Justo debajo?
	jp nc,ki_anda		;5dfe   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e01   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e04   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_derecha_c:		; Y la esquina
	ld a,(ix+001h)		;5e07   ; +0x01 X, en casillas (0 a 127)
	ld b,002h		;5e0a
	call suma_x		;5e0c   ; suma_x: A + B, en 128 columnas
	ld l,a			;5e0f
	ld a,(ix+002h)		;5e10   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;5e13
	call suma_y		;5e15   ; suma_y: A + B, en 64 filas
	ld h,a			;5e18
	call casilla		;5e19   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;5e1c   ; menos de 0x0B: muro
	ld d,e			;5e1e
	jr nc,ki_abajo_derecha_d		;5e1f   ; ki_abajo_derecha_d: Libre
	ld d,005h		;5e21
	call choca_abajo		;5e23   ; choca_abajo: ¿Justo debajo?
	jp nc,ki_anda		;5e26   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e29   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e2c   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_derecha_d:		; Libre
	call choca_abajo_derecha		;5e2f   ; choca_abajo_derecha: ¿En la esquina de abajo a la derecha?
	jp nc,ki_anda		;5e32   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e35   ; +0x14 rumbo cerrado
	jp ki_anda		;5e38   ; ki_anda: Se mueve, y el fondo con ella
ki_abajo:		; Hacia abajo
	call muro_abajo		;5e3b   ; muro_abajo: Dos mas abajo
	ld d,e			;5e3e
	jp c,ki_quieta		;5e3f   ; ki_quieta: No se mueve, pero mira hacia alli
	call choca_abajo		;5e42   ; choca_abajo: ¿Justo debajo?
	jp nc,ki_anda		;5e45   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e48   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e4b   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_izquierda:		; Lo mismo
	call muro_abajo		;5e4e   ; muro_abajo: Dos mas abajo
	jr c,ki_abajo_izquierda_b		;5e51   ; ki_abajo_izquierda_b: Abajo hay muro
	call muro_izquierda		;5e53   ; muro_izquierda: Una a la izquierda
	jr nc,ki_abajo_izquierda_c		;5e56   ; ki_abajo_izquierda_c: Y la esquina
	ld d,005h		;5e58
	call choca_abajo		;5e5a   ; choca_abajo: ¿Justo debajo?
	jp nc,ki_anda		;5e5d   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e60   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e63   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_izquierda_b:		; Abajo hay muro
	call muro_izquierda		;5e66   ; muro_izquierda: Una a la izquierda
	jp c,ki_quieta		;5e69   ; ki_quieta: No se mueve, pero mira hacia alli
	ld d,007h		;5e6c
	call choca_izquierda		;5e6e   ; choca_izquierda: ¿Justo a su izquierda?
	jp nc,ki_anda		;5e71   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e74   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e77   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_izquierda_c:		; Y la esquina
	ld a,(ix+001h)		;5e7a   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;5e7d
	call resta_x		;5e7f   ; resta_x: A - B, en 128 columnas
	ld l,a			;5e82
	ld a,(ix+002h)		;5e83   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;5e86
	call suma_y		;5e88   ; suma_y: A + B, en 64 filas
	ld h,a			;5e8b
	call casilla		;5e8c   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;5e8f   ; menos de 0x0B: muro
	ld d,e			;5e91
	jr nc,ki_abajo_izquierda_d		;5e92   ; ki_abajo_izquierda_d: Libre
	ld d,005h		;5e94
	call choca_abajo		;5e96   ; choca_abajo: ¿Justo debajo?
	jp nc,ki_anda		;5e99   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5e9c   ; +0x14 rumbo cerrado
	jp ki_quieta		;5e9f   ; ki_quieta: No se mueve, pero mira hacia alli
ki_abajo_izquierda_d:		; Libre
	call choca_abajo_izquierda		;5ea2   ; choca_abajo_izquierda: ¿En la esquina de abajo a la izquierda?
	jp nc,ki_anda		;5ea5   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5ea8   ; +0x14 rumbo cerrado
	jp ki_anda		;5eab   ; ki_anda: Se mueve, y el fondo con ella
ki_izquierda:		; A la izquierda
	call muro_izquierda		;5eae   ; muro_izquierda: Una a la izquierda
	ld d,e			;5eb1
	jr c,ki_quieta		;5eb2   ; ki_quieta: No se mueve, pero mira hacia alli
	call choca_izquierda		;5eb4   ; choca_izquierda: ¿Justo a su izquierda?
	jp nc,ki_anda		;5eb7   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5eba   ; +0x14 rumbo cerrado
	jp ki_quieta		;5ebd   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_izquierda:		; Lo mismo
	call muro_izquierda		;5ec0   ; muro_izquierda: Una a la izquierda
	jr c,ki_arriba_izquierda_b		;5ec3   ; ki_arriba_izquierda_b: A la izquierda hay muro
	call muro_arriba		;5ec5   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr nc,ki_arriba_izquierda_c		;5ec8   ; ki_arriba_izquierda_c: Y la esquina
	ld d,007h		;5eca
	call choca_izquierda		;5ecc   ; choca_izquierda: ¿Justo a su izquierda?
	jp nc,ki_anda		;5ecf   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5ed2   ; +0x14 rumbo cerrado
	jr ki_quieta		;5ed5   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_izquierda_b:		; A la izquierda hay muro
	call muro_arriba		;5ed7   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr c,ki_quieta		;5eda   ; ki_quieta: No se mueve, pero mira hacia alli
	ld d,001h		;5edc
	call choca_arriba		;5ede   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp nc,ki_anda		;5ee1   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5ee4   ; +0x14 rumbo cerrado
	jr ki_quieta		;5ee7   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_izquierda_c:		; Y la esquina
	ld a,(ix+001h)		;5ee9   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;5eec
	call resta_x		;5eee   ; resta_x: A - B, en 128 columnas
	ld l,a			;5ef1
	ld a,(ix+002h)		;5ef2   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;5ef5
	call resta_y		;5ef7   ; resta_y: A - B, en 64 filas
	ld h,a			;5efa
	call casilla		;5efb   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;5efe   ; menos de 0x0B: muro
	ld d,e			;5f00
	jr nc,ki_arriba_izquierda_d		;5f01   ; ki_arriba_izquierda_d: Libre
	ld d,001h		;5f03
	call choca_arriba		;5f05   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp nc,ki_anda		;5f08   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5f0b   ; +0x14 rumbo cerrado
	jp ki_quieta		;5f0e   ; ki_quieta: No se mueve, pero mira hacia alli
ki_arriba_izquierda_d:		; Libre
	call choca_arriba_izquierda		;5f11   ; choca_arriba_izquierda: ¿En la esquina de arriba a la izquierda?
	jp nc,ki_anda		;5f14   ; ki_anda: Se mueve, y el fondo con ella
	ld d,(ix+014h)		;5f17   ; +0x14 rumbo cerrado
	jp ki_anda		;5f1a   ; ki_anda: Se mueve, y el fondo con ella
ki_quieta:		; No se mueve, pero mira hacia alli
	xor a			;5f1d
	ld (0e725h),a		;5f1e   ; 0xE725 la ventana se mueve
	ld (0e9f7h),a		;5f21   ; 0xE9F7 rumbo en que se mueve el fondo
	ld a,d			;5f24
	jr paso_ventana		;5f25   ; paso_ventana: Mueve la ventana y descuenta lo que dura un tiempo
ki_anda:		; Se mueve, y el fondo con ella
	ld a,001h		;5f27
	ld (0e725h),a		;5f29   ; 0xE725 la ventana se mueve
	ld a,d			;5f2c
	ld (0e9f7h),a		;5f2d   ; 0xE9F7 rumbo en que se mueve el fondo
paso_ventana:		; Mueve la ventana y descuenta lo que dura un tiempo
	ld (0e715h),a		;5f30   ; 0xE715 rumbo que lleva Ki
	call mueve_ventana		;5f33   ; mueve_ventana: Copia la otra pagina corrida una casilla y pinta el borde que entra
	ld a,(0ea21h)		;5f36   ; 0xEA21 Rock Hold I
	dec a			;5f39
	jp m,paso_hold2		;5f3a   ; paso_hold2: El Rock Hold II
	ld (0ea21h),a		;5f3d   ; 0xEA21 Rock Hold I
	cp 001h		;5f40   ; al acabar, el fondo negro
	jr nz,paso_hold2		;5f42   ; paso_hold2: El Rock Hold II
	ld a,(0ea24h)		;5f44   ; 0xEA24 Metamorphose
	or a			;5f47
	jr nz,paso_hold2		;5f48   ; paso_hold2: El Rock Hold II
	xor a			;5f4a
	ld b,007h		;5f4b   ; R#7
	call wrtvdp		;5f4d   ; wrtvdp: A al registro B
paso_hold2:		; El Rock Hold II
	ld a,(0ea22h)		;5f50   ; 0xEA22 Rock Hold II
	dec a			;5f53
	jp m,paso_tiempo		;5f54   ; paso_tiempo: El Time Stop
	ld (0ea22h),a		;5f57   ; 0xEA22 Rock Hold II
	cp 001h		;5f5a
	jr nz,paso_tiempo		;5f5c   ; paso_tiempo: El Time Stop
	ld a,(0ea24h)		;5f5e   ; 0xEA24 Metamorphose
	or a			;5f61
	jr nz,paso_tiempo		;5f62   ; paso_tiempo: El Time Stop
	xor a			;5f64
	ld b,007h		;5f65   ; R#7
	call wrtvdp		;5f67   ; wrtvdp: A al registro B
paso_tiempo:		; El Time Stop: al acabar, los Land Archin vuelven a su sitio
	ld a,(0ea11h)		;5f6a   ; 0xEA11 Time Stop
	dec a			;5f6d
	jp m,paso_panico		;5f6e   ; paso_panico: El Panic
	jr nz,paso_tiempo_c		;5f71   ; paso_tiempo_c: Uno menos
	ld ix,0e466h		;5f73   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,00020h		;5f77
	ld b,015h		;5f7a
paso_tiempo_a:		; Los 21
	ld a,(ix+00bh)		;5f7c   ; +0x0B clase
	cp 03dh		;5f7f   ; 0x3D, Land Archin
	jr nz,paso_tiempo_b		;5f81   ; paso_tiempo_b: El siguiente
	ld a,(ix+000h)		;5f83   ; +0x00 vive
	or a			;5f86
	jr z,paso_tiempo_b		;5f87   ; paso_tiempo_b: El siguiente
	ld a,(ix+01ch)		;5f89   ; +0x1C X guardada
	ld (ix+001h),a		;5f8c   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+01dh)		;5f8f   ; +0x1D Y guardada
	ld (ix+002h),a		;5f92   ; +0x02 Y, en casillas (0 a 63)
paso_tiempo_b:		; El siguiente
	add ix,de		;5f95
	djnz paso_tiempo_a		;5f97   ; paso_tiempo_a: Los 21
	xor a			;5f99
paso_tiempo_c:		; Uno menos
	ld (0ea11h),a		;5f9a   ; 0xEA11 Time Stop
paso_panico:		; El Panic
	ld a,(0ea08h)		;5f9d   ; 0xEA08 Panic
	dec a			;5fa0
	jp m,paso_criado		;5fa1   ; paso_criado: El Unseen servant
	ld (0ea08h),a		;5fa4   ; 0xEA08 Panic
paso_criado:		; El Unseen servant
	ld a,(0ea10h)		;5fa7   ; 0xEA10 Unseen servant
	dec a			;5faa
	jp m,paso_efectos		;5fab   ; paso_efectos: Lo que hacen los hechizos en el piso, y mover a los enemigos
	ld (0ea10h),a		;5fae   ; 0xEA10 Unseen servant
paso_efectos:		; Lo que hacen los hechizos en el piso, y mover a los enemigos
	ld a,001h		;5fb1   ; banco 1
	di			;5fb3
	ld (077ffh),a		;5fb4   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;5fb7   ; 0xE9F5 banco puesto en 0x8000
	ei			;5fba
	call 0802dh		;5fbb   ; se borra el letrero
	call 08039h		;5fbe   ; los cofres
	call 0803ch		;5fc1   ; lo que coge Gil
	call 08033h		;5fc4   ; Rock to Mud
	call 08030h		;5fc7   ; el letrero de Detect Magic
	ld a,002h		;5fca   ; banco 2
	di			;5fcc
	ld (077ffh),a		;5fcd   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;5fd0   ; 0xE9F5 banco puesto en 0x8000
	ei			;5fd3
	call 0a9e5h		;5fd4   ; el color del escudo
	ld a,007h		;5fd7   ; banco 7
	di			;5fd9
	ld (077ffh),a		;5fda   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;5fdd   ; 0xE9F5 banco puesto en 0x8000
	ei			;5fe0
	call 0aa00h		;5fe1   ; los enemigos
	ld b,017h		;5fe4   ; los 23, sin pintar
	ld de,00020h		;5fe6
	ld hl,0e430h		;5fe9   ; 0xE430 ya pintado (Ki)
paso_sin_pintar:		; Uno
	ld (hl),000h		;5fec
	add hl,de			;5fee
	djnz paso_sin_pintar		;5fef   ; paso_sin_pintar: Uno
	ld a,(0e717h)		;5ff1   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	push af			;5ff4
	bit 5,a		;5ff5   ; sin el boton B
	jp nz,menu_cierra		;5ff7   ; menu_cierra: Al soltar el boton B
	ld a,(0e9f8h)		;5ffa   ; 0xE9F8 hay sprites de hechizos
	or a			;5ffd
	jr z,menu_abre		;5ffe   ; menu_abre: Boton B
menu_mira:		; Con un hechizo en el aire no se cambia de libro
	ld ix,0e8d1h		;6000   ; 0xE8D1 los ocho sprites de los hechizos
	ld de,00010h		;6004   ; las ocho fichas
	ld b,008h		;6007
menu_mira_a:		; Una
	ld a,(ix+000h)		;6009   ; +0x00 en marcha
	or a			;600c
	jr z,menu_mira_b		;600d   ; menu_mira_b: La siguiente
	ld a,(ix+005h)		;600f   ; +0x05 hechizo
	cp 01bh		;6012
	jr z,menu_no		;6014   ; menu_no: Sin rumbo
	cp 00ch		;6016
	jr c,menu_no		;6018   ; menu_no: Sin rumbo
menu_mira_b:		; La siguiente
	add ix,de		;601a
	djnz menu_mira_a		;601c   ; menu_mira_a: Una
	jp menu_abre		;601e   ; menu_abre: Boton B
menu_no:		; Sin rumbo
	xor a			;6021
	ld (0e718h),a		;6022   ; 0xE718 rumbo del mando de Ki
menu_abre:		; Boton B: arriba y abajo cambian de libro, derecha e izquierda de hechizo
	xor a			;6025
	ld (0e9f7h),a		;6026   ; 0xE9F7 rumbo en que se mueve el fondo
	inc a			;6029
	ld (0e7b9h),a		;602a   ; 0xE7B9 menu de hechizos a la vista
	ld (0e7bah),a		;602d   ; 0xE7BA menu que pintar
	ld a,(0e718h)		;6030   ; 0xE718 rumbo del mando de Ki
	cp 001h		;6033
	jr nz,menu_abajo		;6035   ; menu_abajo: El siguiente
	ld a,(0e41dh)		;6037   ; 0xE41D libro abierto (0 a 5)
	dec a			;603a
	jp p,menu_libro		;603b   ; menu_libro: Libro nuevo
	ld a,005h		;603e   ; del 0 al 5
	jp menu_libro		;6040   ; menu_libro: Libro nuevo
menu_abajo:		; El siguiente
	cp 005h		;6043
	jr nz,menu_derecha		;6045   ; menu_derecha: Un hechizo mas, si lo ha aprendido
	ld a,(0e41dh)		;6047   ; 0xE41D libro abierto (0 a 5)
	inc a			;604a
	cp 006h		;604b
	jr c,menu_libro		;604d   ; menu_libro: Libro nuevo
	xor a			;604f   ; da la vuelta
menu_libro:		; Libro nuevo
	ld (0e41dh),a		;6050   ; 0xE41D libro abierto (0 a 5)
	ld a,001h		;6053
	ld (0e7bah),a		;6055   ; 0xE7BA menu que pintar
menu_repinta:		; El fondo del pie y los dibujos del hechizo
	call marca_pie		;6058   ; marca_pie: Las tres ultimas filas, por pintar
	call pinta_hechizo_menu		;605b   ; pinta_hechizo_menu: Si hay menu
	jp paso_cursor		;605e   ; paso_cursor: La X del cursor
menu_cierra:		; Al soltar el boton B
	ld a,(0e7b9h)		;6061   ; 0xE7B9 menu de hechizos a la vista
	or a			;6064
	jr z,paso_cursor		;6065   ; paso_cursor: La X del cursor
	xor a			;6067
	ld (0e7b9h),a		;6068   ; 0xE7B9 menu de hechizos a la vista
	ld (0e7bah),a		;606b   ; 0xE7BA menu que pintar
	ld de,07650h		;606e   ; el sprite 20 fuera
	call pon_vram		;6071   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,0c1h		;6074
	out (c),a		;6076
	jp menu_repinta		;6078   ; menu_repinta: El fondo del pie y los dibujos del hechizo
menu_derecha:		; Un hechizo mas, si lo ha aprendido
	cp 003h		;607b
	jr nz,menu_izquierda		;607d   ; menu_izquierda: Un hechizo menos
	ld a,(0e41dh)		;607f   ; 0xE41D libro abierto (0 a 5)
	ld l,a			;6082
	ld h,000h		;6083
	add hl,hl			;6085   ; x2
	ld de,0e40fh		;6086   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	add hl,de			;6089
	ld d,(hl)			;608a
	dec d			;608b
	jp m,paso_cursor		;608c   ; paso_cursor: La X del cursor
	inc hl			;608f
	ld a,(hl)			;6090
	cp d			;6091
	jr nc,paso_cursor		;6092   ; paso_cursor: La X del cursor
	inc (hl)			;6094
	call pinta_hechizo_menu		;6095   ; pinta_hechizo_menu: Si hay menu
	jp paso_cursor		;6098   ; paso_cursor: La X del cursor
menu_izquierda:		; Un hechizo menos
	cp 007h		;609b
	jr nz,paso_cursor		;609d   ; paso_cursor: La X del cursor
	ld a,(0e41dh)		;609f   ; 0xE41D libro abierto (0 a 5)
	ld l,a			;60a2
	ld h,000h		;60a3
	add hl,hl			;60a5   ; x2
	ld de,0e40fh		;60a6   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	add hl,de			;60a9
	inc hl			;60aa
	ld a,(hl)			;60ab
	or a			;60ac
	jr z,paso_cursor		;60ad   ; paso_cursor: La X del cursor
	dec (hl)			;60af
	call pinta_hechizo_menu		;60b0   ; pinta_hechizo_menu: Si hay menu
paso_cursor:		; La X del cursor
	ld a,(0e41dh)		;60b3   ; 0xE41D libro abierto (0 a 5)
	ld l,a			;60b6
	ld h,000h		;60b7
	add hl,hl			;60b9   ; x2
	ld de,0e40fh		;60ba   ; 0xE40F libros: hechizos aprendidos y elegido (6 x 2)
	add hl,de			;60bd
	inc hl			;60be
	ld a,(hl)			;60bf
	add a,a			;60c0   ; x2
	add a,a			;60c1   ; x4
	add a,a			;60c2   ; x8
	add a,a			;60c3   ; x16
	add a,004h		;60c4   ; 16 puntos por hechizo, mas 4
	ld (0e7bbh),a		;60c6   ; 0xE7BB Y del cursor del menu
	pop af			;60c9
	bit 4,a		;60ca
	ld a,001h		;60cc
	jr z,paso_boton		;60ce   ; paso_boton: El boton A
	xor a			;60d0
paso_boton:		; El boton A
	ld (0e42dh),a		;60d1   ; 0xE42D Ki: el boton A
	ld a,(0e303h)		;60d4   ; 0xE303 la entrada ya ha acabado
	or a			;60d7
	jr z,paso_x		;60d8   ; paso_x: La X de los enemigos, una mas mientras anda Gil
	ld a,(0e706h)		;60da   ; 0xE706 ventana: X, en casillas
	ld b,00fh		;60dd
	call suma_x		;60df   ; Ki siempre en la columna 15
	ld (0e427h),a		;60e2   ; 0xE427 Ki: X, en casillas
	ld a,(0e707h)		;60e5   ; 0xE707 ventana: Y, en casillas
	ld b,00ah		;60e8
	call suma_y		;60ea   ; y en la fila 10
	ld (0e428h),a		;60ed   ; 0xE428 Ki: Y, en casillas
paso_x:		; La X de los enemigos, una mas mientras anda Gil
	ld hl,0e467h		;60f0   ; 0xE467 X del primer enemigo
	ld de,00020h		;60f3
	ld c,015h		;60f6
paso_x_a:		; Uno
	ld a,(hl)			;60f8
	ld b,001h		;60f9
	call suma_x		;60fb   ; suma_x: A + B, en 128 columnas
	ld (hl),a			;60fe
	add hl,de			;60ff
	dec c			;6100
	jp nz,paso_x_a		;6101   ; paso_x_a: Uno
	ld a,002h		;6104   ; banco 2
	di			;6106
	ld (077ffh),a		;6107   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;610a   ; 0xE9F5 banco puesto en 0x8000
	ei			;610d

; ----------------------------------------------------------------------
; ===== GIL =====
; ----------------------------------------------------------------------
paso_gil:		; Rumbo de su mando, si esta en la ventana
	ld ix,0e446h		;610e   ; 0xE446 Gil: vive
	ld iy,0e426h		;6112   ; 0xE426 Ki: vive
	ld a,(ix+00fh)		;6116   ; +0x0F fuera de la ventana
	or a			;6119   ; fuera de la ventana no anda
	jr z,paso_gil_a		;611a   ; paso_gil_a: Paralizado solo da un paso de cada cinco
	ld a,(0e719h)		;611c   ; 0xE719 rumbo del mando de Gil
	or a			;611f
	jp nz,gil_mira		;6120   ; gil_mira: El rumbo
	jp paso_choques		;6123   ; paso_choques: Repone la X de los enemigos y mira quien toca a quien
paso_gil_a:		; Paralizado solo da un paso de cada cinco
	ld a,(0ea20h)		;6126   ; 0xEA20 Gil paralizado
	or a			;6129
	jr z,paso_gil_b		;612a   ; paso_gil_b: Segun el rumbo
	ld a,(ix+006h)		;612c   ; +0x06 paso del dibujo
	cp 003h		;612f
	jr z,gil_parado		;6131   ; gil_parado: Este no
paso_gil_b:		; Segun el rumbo
	ld a,(0e719h)		;6133   ; 0xE719 rumbo del mando de Gil
	dec a			;6136
	jr z,gil_arriba		;6137   ; gil_arriba: Muros, Ki y los enemigos que cierran el paso
	dec a			;6139
	jr z,gil_arriba_derecha		;613a   ; gil_arriba_derecha: Si solo puede por un lado, por ese
	dec a			;613c
	jp z,gil_derecha		;613d   ; gil_derecha: A la derecha
	dec a			;6140
	jp z,gil_abajo_derecha		;6141   ; gil_abajo_derecha: Lo mismo
	dec a			;6144
	jp z,gil_abajo		;6145   ; gil_abajo: Hacia abajo
	dec a			;6148
	jp z,gil_abajo_izquierda		;6149   ; gil_abajo_izquierda: Lo mismo
	dec a			;614c
	jp z,gil_izquierda		;614d   ; gil_izquierda: A la izquierda
	dec a			;6150
	jp z,gil_arriba_izquierda		;6151   ; gil_arriba_izquierda: Lo mismo
gil_parado:		; Este no
	ld (ix+006h),004h		;6154   ; +0x06 paso del dibujo
	jp paso_choques		;6158   ; paso_choques: Repone la X de los enemigos y mira quien toca a quien
gil_arriba:		; Muros, Ki y los enemigos que cierran el paso
	ld a,(0e8c8h)		;615b   ; 0xE8C8 saliendo del piso
	or a			;615e
	jr nz,gil_arriba_a		;615f   ; gil_arriba_a: Sube, si no se sale de la ventana
	call muro_arriba		;6161   ; ¿muro?
	jr c,gil_arriba_b		;6164   ; gil_arriba_b: Mira hacia arriba
	call choca_arriba		;6166   ; ¿Ki?
	jr c,gil_arriba_b		;6169   ; gil_arriba_b: Mira hacia arriba
	ld d,001h		;616b
	call enemigo_delante		;616d   ; ¿un caballero?
	jr c,gil_arriba_b		;6170   ; gil_arriba_b: Mira hacia arriba
gil_arriba_a:		; Sube, si no se sale de la ventana
	call 0a9fah		;6172   ; b02 w_gil_sube: Gil, una casilla
gil_arriba_b:		; Mira hacia arriba
	ld a,001h		;6175
	jp gil_mira		;6177   ; gil_mira: El rumbo
gil_arriba_derecha:		; Si solo puede por un lado, por ese
	call muro_arriba		;617a   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr c,gil_arriba_derecha_b		;617d   ; gil_arriba_derecha_b: Arriba hay muro
	call muro_derecha		;617f   ; muro_derecha: Dos casillas a la derecha
	jr nc,gil_arriba_derecha_c		;6182   ; gil_arriba_derecha_c: Y la esquina
	call choca_arriba		;6184   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp c,gil_arriba_derecha_g		;6187   ; gil_arriba_derecha_g: Mira hacia alli
	ld d,001h		;618a
	call enemigo_delante		;618c   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jp c,gil_arriba_derecha_g		;618f   ; gil_arriba_derecha_g: Mira hacia alli
	call 0a9fah		;6192   ; b02 w_gil_sube: Gil, una casilla
	jp gil_arriba_derecha_g		;6195   ; gil_arriba_derecha_g: Mira hacia alli
gil_arriba_derecha_b:		; Arriba hay muro
	call muro_derecha		;6198   ; muro_derecha: Dos casillas a la derecha
	jr c,gil_arriba_derecha_g		;619b   ; gil_arriba_derecha_g: Mira hacia alli
	call choca_derecha		;619d   ; choca_derecha: ¿Justo a su derecha?
	jr c,gil_arriba_derecha_g		;61a0   ; gil_arriba_derecha_g: Mira hacia alli
	ld d,003h		;61a2
	call enemigo_delante		;61a4   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_derecha_g		;61a7   ; gil_arriba_derecha_g: Mira hacia alli
	call 0a9fdh		;61a9   ; b02 w_gil_derecha: Una
	jr gil_arriba_derecha_g		;61ac   ; gil_arriba_derecha_g: Mira hacia alli
gil_arriba_derecha_c:		; Y la esquina
	ld a,(ix+001h)		;61ae   ; +0x01 X, en casillas (0 a 127)
	ld b,002h		;61b1
	call suma_x		;61b3   ; suma_x: A + B, en 128 columnas
	ld l,a			;61b6
	ld a,(ix+002h)		;61b7   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;61ba
	call resta_y		;61bc   ; resta_y: A - B, en 64 filas
	ld h,a			;61bf
	call casilla		;61c0   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;61c3   ; menos de 0x0B: muro
	jr nc,gil_arriba_derecha_d		;61c5   ; gil_arriba_derecha_d: Libre
	call choca_arriba		;61c7   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jr c,gil_arriba_derecha_g		;61ca   ; gil_arriba_derecha_g: Mira hacia alli
	ld d,001h		;61cc
	call enemigo_delante		;61ce   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_derecha_g		;61d1   ; gil_arriba_derecha_g: Mira hacia alli
	call 0a9fah		;61d3   ; b02 w_gil_sube: Gil, una casilla
	jr gil_arriba_derecha_g		;61d6   ; gil_arriba_derecha_g: Mira hacia alli
gil_arriba_derecha_d:		; Libre
	call choca_arriba_derecha		;61d8   ; choca_arriba_derecha: ¿En la esquina de arriba a la derecha?
	jr c,gil_arriba_derecha_f		;61db   ; gil_arriba_derecha_f: Las dos
	ld d,002h		;61dd
	call enemigo_delante		;61df   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr nc,gil_arriba_derecha_f		;61e2   ; gil_arriba_derecha_f: Las dos
	ld a,(ix+014h)		;61e4   ; +0x14 rumbo cerrado
	cp 001h		;61e7
	jr nz,gil_arriba_derecha_e		;61e9   ; gil_arriba_derecha_e: Por la derecha
	call choca_arriba		;61eb   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jr c,gil_arriba_derecha_g		;61ee   ; gil_arriba_derecha_g: Mira hacia alli
	ld d,001h		;61f0
	call enemigo_delante		;61f2   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_derecha_g		;61f5   ; gil_arriba_derecha_g: Mira hacia alli
	call 0a9fah		;61f7   ; b02 w_gil_sube: Gil, una casilla
	jp gil_arriba_derecha_g		;61fa   ; gil_arriba_derecha_g: Mira hacia alli
gil_arriba_derecha_e:		; Por la derecha
	call choca_derecha		;61fd   ; choca_derecha: ¿Justo a su derecha?
	jr c,gil_arriba_derecha_g		;6200   ; gil_arriba_derecha_g: Mira hacia alli
	ld d,003h		;6202
	call enemigo_delante		;6204   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_derecha_g		;6207   ; gil_arriba_derecha_g: Mira hacia alli
	call 0a9fdh		;6209   ; b02 w_gil_derecha: Una
	jp gil_arriba_derecha_g		;620c   ; gil_arriba_derecha_g: Mira hacia alli
gil_arriba_derecha_f:		; Las dos
	call 0a9fah		;620f   ; b02 w_gil_sube: Gil, una casilla
	call 0a9fdh		;6212   ; b02 w_gil_derecha: Una
gil_arriba_derecha_g:		; Mira hacia alli
	ld a,002h		;6215
	jp gil_mira		;6217   ; gil_mira: El rumbo
gil_derecha:		; A la derecha
	call muro_derecha		;621a   ; muro_derecha: Dos casillas a la derecha
	jr c,gil_derecha_b		;621d   ; gil_derecha_b: Mira a la derecha
	call choca_derecha		;621f   ; choca_derecha: ¿Justo a su derecha?
	jr c,gil_derecha_b		;6222   ; gil_derecha_b: Mira a la derecha
	ld d,003h		;6224
	call enemigo_delante		;6226   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_derecha_b		;6229   ; gil_derecha_b: Mira a la derecha
	call 0a9fdh		;622b   ; b02 w_gil_derecha: Una
gil_derecha_b:		; Mira a la derecha
	ld a,003h		;622e
	jp gil_mira		;6230   ; gil_mira: El rumbo
gil_abajo_derecha:		; Lo mismo
	call muro_derecha		;6233   ; muro_derecha: Dos casillas a la derecha
	jr c,gil_abajo_derecha_b		;6236   ; gil_abajo_derecha_b: A la derecha hay muro
	call muro_abajo		;6238   ; muro_abajo: Dos mas abajo
	jr nc,gil_abajo_derecha_c		;623b   ; gil_abajo_derecha_c: Y la esquina
	call choca_derecha		;623d   ; choca_derecha: ¿Justo a su derecha?
	jp c,gil_abajo_derecha_g		;6240   ; gil_abajo_derecha_g: Mira hacia alli
	ld d,003h		;6243
	call enemigo_delante		;6245   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jp c,gil_abajo_derecha_g		;6248   ; gil_abajo_derecha_g: Mira hacia alli
	call 0a9fdh		;624b   ; b02 w_gil_derecha: Una
	jp gil_abajo_derecha_g		;624e   ; gil_abajo_derecha_g: Mira hacia alli
gil_abajo_derecha_b:		; A la derecha hay muro
	call muro_abajo		;6251   ; muro_abajo: Dos mas abajo
	jr c,gil_abajo_derecha_g		;6254   ; gil_abajo_derecha_g: Mira hacia alli
	call choca_abajo		;6256   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_derecha_g		;6259   ; gil_abajo_derecha_g: Mira hacia alli
	ld d,005h		;625b
	call enemigo_delante		;625d   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_derecha_g		;6260   ; gil_abajo_derecha_g: Mira hacia alli
	call 0aa00h		;6262   ; b02 w_gil_baja: Una
	jr gil_abajo_derecha_g		;6265   ; gil_abajo_derecha_g: Mira hacia alli
gil_abajo_derecha_c:		; Y la esquina
	ld a,(ix+001h)		;6267   ; +0x01 X, en casillas (0 a 127)
	ld b,002h		;626a
	call suma_x		;626c   ; suma_x: A + B, en 128 columnas
	ld l,a			;626f
	ld a,(ix+002h)		;6270   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;6273
	call suma_y		;6275   ; suma_y: A + B, en 64 filas
	ld h,a			;6278
	call casilla		;6279   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;627c   ; menos de 0x0B: muro
	jr nc,gil_abajo_derecha_d		;627e   ; gil_abajo_derecha_d: Libre
	call choca_abajo		;6280   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_derecha_g		;6283   ; gil_abajo_derecha_g: Mira hacia alli
	ld d,005h		;6285
	call enemigo_delante		;6287   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_derecha_g		;628a   ; gil_abajo_derecha_g: Mira hacia alli
	call 0aa00h		;628c   ; b02 w_gil_baja: Una
	jp gil_abajo_derecha_g		;628f   ; gil_abajo_derecha_g: Mira hacia alli
gil_abajo_derecha_d:		; Libre
	call choca_abajo_derecha		;6292   ; choca_abajo_derecha: ¿En la esquina de abajo a la derecha?
	jr c,gil_abajo_derecha_f		;6295   ; gil_abajo_derecha_f: Las dos
	ld d,004h		;6297
	call enemigo_delante		;6299   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr nc,gil_abajo_derecha_f		;629c   ; gil_abajo_derecha_f: Las dos
	ld a,(ix+014h)		;629e   ; +0x14 rumbo cerrado
	cp 003h		;62a1
	jr nz,gil_abajo_derecha_e		;62a3   ; gil_abajo_derecha_e: Hacia abajo
	call choca_derecha		;62a5   ; choca_derecha: ¿Justo a su derecha?
	jr c,gil_abajo_derecha_g		;62a8   ; gil_abajo_derecha_g: Mira hacia alli
	ld d,003h		;62aa
	call enemigo_delante		;62ac   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_derecha_g		;62af   ; gil_abajo_derecha_g: Mira hacia alli
	call 0a9fdh		;62b1   ; b02 w_gil_derecha: Una
	jp gil_abajo_derecha_g		;62b4   ; gil_abajo_derecha_g: Mira hacia alli
gil_abajo_derecha_e:		; Hacia abajo
	call choca_abajo		;62b7   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_derecha_g		;62ba   ; gil_abajo_derecha_g: Mira hacia alli
	ld d,005h		;62bc
	call enemigo_delante		;62be   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_derecha_g		;62c1   ; gil_abajo_derecha_g: Mira hacia alli
	call 0aa00h		;62c3   ; b02 w_gil_baja: Una
	jp gil_abajo_derecha_g		;62c6   ; gil_abajo_derecha_g: Mira hacia alli
gil_abajo_derecha_f:		; Las dos
	call 0a9fdh		;62c9   ; b02 w_gil_derecha: Una
	call 0aa00h		;62cc   ; b02 w_gil_baja: Una
gil_abajo_derecha_g:		; Mira hacia alli
	ld a,004h		;62cf
	jp gil_mira		;62d1   ; gil_mira: El rumbo
gil_abajo:		; Hacia abajo
	call muro_abajo		;62d4   ; muro_abajo: Dos mas abajo
	jr c,gil_abajo_b		;62d7   ; gil_abajo_b: Mira hacia abajo
	call choca_abajo		;62d9   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_b		;62dc   ; gil_abajo_b: Mira hacia abajo
	ld d,005h		;62de
	call enemigo_delante		;62e0   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_b		;62e3   ; gil_abajo_b: Mira hacia abajo
	call 0aa00h		;62e5   ; b02 w_gil_baja: Una
gil_abajo_b:		; Mira hacia abajo
	ld a,005h		;62e8
	jp gil_mira		;62ea   ; gil_mira: El rumbo
gil_abajo_izquierda:		; Lo mismo
	call muro_abajo		;62ed   ; muro_abajo: Dos mas abajo
	jr c,gil_abajo_izquierda_b		;62f0   ; gil_abajo_izquierda_b: Abajo hay muro
	call muro_izquierda		;62f2   ; muro_izquierda: Una a la izquierda
	jr nc,gil_abajo_izquierda_c		;62f5   ; gil_abajo_izquierda_c: Y la esquina
	call choca_abajo		;62f7   ; choca_abajo: ¿Justo debajo?
	jp c,gil_abajo_izquierda_g		;62fa   ; gil_abajo_izquierda_g: Mira hacia alli
	ld d,005h		;62fd
	call enemigo_delante		;62ff   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jp c,gil_abajo_izquierda_g		;6302   ; gil_abajo_izquierda_g: Mira hacia alli
	call 0aa00h		;6305   ; b02 w_gil_baja: Una
	jp gil_abajo_izquierda_g		;6308   ; gil_abajo_izquierda_g: Mira hacia alli
gil_abajo_izquierda_b:		; Abajo hay muro
	call muro_izquierda		;630b   ; muro_izquierda: Una a la izquierda
	jr c,gil_abajo_izquierda_g		;630e   ; gil_abajo_izquierda_g: Mira hacia alli
	call choca_izquierda		;6310   ; choca_izquierda: ¿Justo a su izquierda?
	jr c,gil_abajo_izquierda_g		;6313   ; gil_abajo_izquierda_g: Mira hacia alli
	ld d,007h		;6315
	call enemigo_delante		;6317   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_izquierda_g		;631a   ; gil_abajo_izquierda_g: Mira hacia alli
	call 0aa03h		;631c   ; b02 w_gil_izquierda: Una
	jr gil_abajo_izquierda_g		;631f   ; gil_abajo_izquierda_g: Mira hacia alli
gil_abajo_izquierda_c:		; Y la esquina
	ld a,(ix+001h)		;6321   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;6324
	call resta_x		;6326   ; resta_x: A - B, en 128 columnas
	ld l,a			;6329
	ld a,(ix+002h)		;632a   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;632d
	call suma_y		;632f   ; suma_y: A + B, en 64 filas
	ld h,a			;6332
	call casilla		;6333   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6336   ; menos de 0x0B: muro
	jr nc,gil_abajo_izquierda_d		;6338   ; gil_abajo_izquierda_d: Libre
	call choca_abajo		;633a   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_izquierda_g		;633d   ; gil_abajo_izquierda_g: Mira hacia alli
	ld d,005h		;633f
	call enemigo_delante		;6341   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_izquierda_g		;6344   ; gil_abajo_izquierda_g: Mira hacia alli
	call 0aa00h		;6346   ; b02 w_gil_baja: Una
	jp gil_abajo_izquierda_g		;6349   ; gil_abajo_izquierda_g: Mira hacia alli
gil_abajo_izquierda_d:		; Libre
	call choca_abajo_izquierda		;634c   ; choca_abajo_izquierda: ¿En la esquina de abajo a la izquierda?
	jr c,gil_abajo_izquierda_f		;634f   ; gil_abajo_izquierda_f: Las dos
	ld d,006h		;6351
	call enemigo_delante		;6353   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr nc,gil_abajo_izquierda_f		;6356   ; gil_abajo_izquierda_f: Las dos
	ld a,(ix+014h)		;6358   ; +0x14 rumbo cerrado
	cp 005h		;635b
	jr nz,gil_abajo_izquierda_e		;635d   ; gil_abajo_izquierda_e: A la izquierda
	call choca_abajo		;635f   ; choca_abajo: ¿Justo debajo?
	jr c,gil_abajo_izquierda_g		;6362   ; gil_abajo_izquierda_g: Mira hacia alli
	ld d,005h		;6364
	call enemigo_delante		;6366   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_izquierda_g		;6369   ; gil_abajo_izquierda_g: Mira hacia alli
	call 0aa00h		;636b   ; b02 w_gil_baja: Una
	jp gil_abajo_izquierda_g		;636e   ; gil_abajo_izquierda_g: Mira hacia alli
gil_abajo_izquierda_e:		; A la izquierda
	call choca_izquierda		;6371   ; choca_izquierda: ¿Justo a su izquierda?
	jr c,gil_abajo_izquierda_g		;6374   ; gil_abajo_izquierda_g: Mira hacia alli
	ld d,007h		;6376
	call enemigo_delante		;6378   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_abajo_izquierda_g		;637b   ; gil_abajo_izquierda_g: Mira hacia alli
	call 0aa03h		;637d   ; b02 w_gil_izquierda: Una
	jp gil_abajo_izquierda_g		;6380   ; gil_abajo_izquierda_g: Mira hacia alli
gil_abajo_izquierda_f:		; Las dos
	call 0aa00h		;6383   ; b02 w_gil_baja: Una
	call 0aa03h		;6386   ; b02 w_gil_izquierda: Una
gil_abajo_izquierda_g:		; Mira hacia alli
	ld a,006h		;6389
	jp gil_mira		;638b   ; gil_mira: El rumbo
gil_izquierda:		; A la izquierda
	call muro_izquierda		;638e   ; muro_izquierda: Una a la izquierda
	jr c,gil_izquierda_b		;6391   ; gil_izquierda_b: Mira a la izquierda
	call choca_izquierda		;6393   ; choca_izquierda: ¿Justo a su izquierda?
	jr c,gil_izquierda_b		;6396   ; gil_izquierda_b: Mira a la izquierda
	ld d,007h		;6398
	call enemigo_delante		;639a   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_izquierda_b		;639d   ; gil_izquierda_b: Mira a la izquierda
	call 0aa03h		;639f   ; b02 w_gil_izquierda: Una
gil_izquierda_b:		; Mira a la izquierda
	ld a,007h		;63a2
	jp gil_mira		;63a4   ; gil_mira: El rumbo
gil_arriba_izquierda:		; Lo mismo
	call muro_izquierda		;63a7   ; muro_izquierda: Una a la izquierda
	jr c,gil_arriba_izquierda_b		;63aa   ; gil_arriba_izquierda_b: A la izquierda hay muro
	call muro_arriba		;63ac   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr nc,gil_arriba_izquierda_c		;63af   ; gil_arriba_izquierda_c: Y la esquina
	call choca_izquierda		;63b1   ; choca_izquierda: ¿Justo a su izquierda?
	jp c,gil_arriba_izquierda_g		;63b4   ; gil_arriba_izquierda_g: Mira hacia alli
	ld d,007h		;63b7
	call enemigo_delante		;63b9   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jp c,gil_arriba_izquierda_g		;63bc   ; gil_arriba_izquierda_g: Mira hacia alli
	call 0aa03h		;63bf   ; b02 w_gil_izquierda: Una
	jp gil_arriba_izquierda_g		;63c2   ; gil_arriba_izquierda_g: Mira hacia alli
gil_arriba_izquierda_b:		; A la izquierda hay muro
	call muro_arriba		;63c5   ; muro_arriba: ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acar
	jr c,gil_arriba_izquierda_g		;63c8   ; gil_arriba_izquierda_g: Mira hacia alli
	call choca_arriba		;63ca   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jr c,gil_arriba_izquierda_g		;63cd   ; gil_arriba_izquierda_g: Mira hacia alli
	ld d,001h		;63cf
	call enemigo_delante		;63d1   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_izquierda_g		;63d4   ; gil_arriba_izquierda_g: Mira hacia alli
	call 0a9fah		;63d6   ; b02 w_gil_sube: Gil, una casilla
	jr gil_arriba_izquierda_g		;63d9   ; gil_arriba_izquierda_g: Mira hacia alli
gil_arriba_izquierda_c:		; Y la esquina
	ld a,(ix+001h)		;63db   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;63de
	call resta_x		;63e0   ; resta_x: A - B, en 128 columnas
	ld l,a			;63e3
	ld a,(ix+002h)		;63e4   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;63e7
	call resta_y		;63e9   ; resta_y: A - B, en 64 filas
	ld h,a			;63ec
	call casilla		;63ed   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;63f0   ; menos de 0x0B: muro
	jr nc,gil_arriba_izquierda_d		;63f2   ; gil_arriba_izquierda_d: Libre
	call choca_arriba		;63f4   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jr c,gil_arriba_izquierda_g		;63f7   ; gil_arriba_izquierda_g: Mira hacia alli
	ld d,001h		;63f9
	call enemigo_delante		;63fb   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_izquierda_g		;63fe   ; gil_arriba_izquierda_g: Mira hacia alli
	call 0a9fah		;6400   ; b02 w_gil_sube: Gil, una casilla
	jr gil_arriba_izquierda_g		;6403   ; gil_arriba_izquierda_g: Mira hacia alli
gil_arriba_izquierda_d:		; Libre
	call choca_arriba_izquierda		;6405   ; choca_arriba_izquierda: ¿En la esquina de arriba a la izquierda?
	jr c,gil_arriba_izquierda_f		;6408   ; gil_arriba_izquierda_f: Las dos
	ld d,008h		;640a
	call enemigo_delante		;640c   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr nc,gil_arriba_izquierda_f		;640f   ; gil_arriba_izquierda_f: Las dos
	ld a,(ix+014h)		;6411   ; +0x14 rumbo cerrado
	cp 007h		;6414
	jr nz,gil_arriba_izquierda_e		;6416   ; gil_arriba_izquierda_e: Hacia arriba
	call choca_izquierda		;6418   ; choca_izquierda: ¿Justo a su izquierda?
	jr c,gil_arriba_izquierda_g		;641b   ; gil_arriba_izquierda_g: Mira hacia alli
	ld d,007h		;641d
	call enemigo_delante		;641f   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_izquierda_g		;6422   ; gil_arriba_izquierda_g: Mira hacia alli
	call 0aa03h		;6424   ; b02 w_gil_izquierda: Una
	jp gil_arriba_izquierda_g		;6427   ; gil_arriba_izquierda_g: Mira hacia alli
gil_arriba_izquierda_e:		; Hacia arriba
	call choca_arriba		;642a   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jr c,gil_arriba_izquierda_g		;642d   ; gil_arriba_izquierda_g: Mira hacia alli
	ld d,001h		;642f
	call enemigo_delante		;6431   ; enemigo_delante: ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D
	jr c,gil_arriba_izquierda_g		;6434   ; gil_arriba_izquierda_g: Mira hacia alli
	call 0a9fah		;6436   ; b02 w_gil_sube: Gil, una casilla
	jp gil_arriba_izquierda_g		;6439   ; gil_arriba_izquierda_g: Mira hacia alli
gil_arriba_izquierda_f:		; Las dos
	call 0aa03h		;643c   ; b02 w_gil_izquierda: Una
	call 0a9fah		;643f   ; b02 w_gil_sube: Gil, una casilla
gil_arriba_izquierda_g:		; Mira hacia alli
	ld a,008h		;6442
gil_mira:		; El rumbo
	ld (ix+005h),a		;6444   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
paso_choques:		; Repone la X de los enemigos y mira quien toca a quien
	ld hl,0e467h		;6447   ; 0xE467 X del primer enemigo
	ld de,00020h		;644a
	ld c,015h		;644d
paso_choques_a:		; Uno
	ld a,(hl)			;644f
	ld b,001h		;6450
	call resta_x		;6452   ; resta_x: A - B, en 128 columnas
	ld (hl),a			;6455
	add hl,de			;6456
	dec c			;6457
	jp nz,paso_choques_a		;6458   ; paso_choques_a: Uno
	ld a,001h		;645b   ; banco 1
	di			;645d
	ld (077ffh),a		;645e   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;6461   ; 0xE9F5 banco puesto en 0x8000
	ei			;6464
	call 0801bh		;6465   ; ¿espada en alto?
	call 08015h		;6468   ; los enemigos con Ki
	call 08018h		;646b   ; los enemigos con Gil
	ld a,(0ea19h)		;646e   ; 0xEA19 Identify Door
	or a			;6471
	jr z,paso_llaves		;6472   ; paso_llaves: Detect Key, una vez
	xor a			;6474
	ld (0ea19h),a		;6475   ; 0xEA19 Identify Door
	inc a			;6478
	di			;6479
	ld (077ffh),a		;647a   ; 0x77FF mapper: ventana 0x8000
	call 0801eh		;647d   ; Identify Door
paso_llaves:		; Detect Key, una vez
	ld a,(0ea1ah)		;6480   ; 0xEA1A Detect Key
	or a			;6483
	jr z,paso_pasadizo		;6484   ; paso_pasadizo: Find Secret Passage
	ld a,(0ea1bh)		;6486   ; 0xEA1B Detect Key ya hecho
	or a			;6489
	jr nz,paso_pasadizo		;648a   ; paso_pasadizo: Find Secret Passage
	inc a			;648c
	ld (0ea1bh),a		;648d   ; 0xEA1B Detect Key ya hecho
	di			;6490
	ld (077ffh),a		;6491   ; 0x77FF mapper: ventana 0x8000
	call 08021h		;6494   ; b01 j_llaves: Detect Key
paso_pasadizo:		; Find Secret Passage
	ld a,(0ea1ch)		;6497   ; 0xEA1C Find Secret Passage
	or a			;649a
	jr z,paso_escalera		;649b   ; paso_escalera: Detect Magic Ladder
	xor a			;649d
	ld (0ea1ch),a		;649e   ; 0xEA1C Find Secret Passage
	inc a			;64a1
	di			;64a2
	ld (077ffh),a		;64a3   ; 0x77FF mapper: ventana 0x8000
	call 08024h		;64a6   ; b01 j_pasadizo: Find Secret Passage
paso_escalera:		; Detect Magic Ladder
	ld a,(0ea1dh)		;64a9   ; 0xEA1D Detect Magic Ladder
	or a			;64ac
	jr z,paso_monstruos		;64ad   ; paso_monstruos: Detect Monster
	xor a			;64af
	ld (0ea1dh),a		;64b0   ; 0xEA1D Detect Magic Ladder
	inc a			;64b3
	di			;64b4
	ld (077ffh),a		;64b5   ; 0x77FF mapper: ventana 0x8000
	call 08027h		;64b8   ; b01 j_escalera: Detect Magic Ladder
paso_monstruos:		; Detect Monster: el letrero, una vez
	ld a,(0ea0ch)		;64bb   ; 0xEA0C Detect Monster
	or a			;64be
	jr z,paso_pinta		;64bf   ; paso_pinta: Repinta el fondo marcado y, encima, las figuras
	ld a,(0ea0dh)		;64c1   ; 0xEA0D Detect Monster ya hecho
	or a			;64c4
	jr nz,paso_pinta		;64c5   ; paso_pinta: Repinta el fondo marcado y, encima, las figuras
	inc a			;64c7
	ld (0ea0dh),a		;64c8   ; 0xEA0D Detect Monster ya hecho
	di			;64cb
	ld (077ffh),a		;64cc   ; 0x77FF mapper: ventana 0x8000
	call 0802ah		;64cf   ; b01 j_monstruos: Detect Monster
paso_pinta:		; Repinta el fondo marcado y, encima, las figuras
	call repinta_fondo		;64d2   ; repinta_fondo: Solo las casillas marcadas en 0xE000
	pop af			;64d5
	ld (0e715h),a		;64d6   ; 0xE715 rumbo que lleva Ki
	ld a,(0e300h)		;64d9   ; 0xE300 piso
	cp 058h		;64dc   ; el hombre del piso 0x58
	jr nz,paso_pinta_64		;64de   ; paso_pinta_64: Los cuatro bichos del piso 0x64
	ld a,(0eb86h)		;64e0   ; 0xEB86 es el final
	or a			;64e3
	jr nz,paso_pinta_64		;64e4   ; paso_pinta_64: Los cuatro bichos del piso 0x64
	ld a,001h		;64e6   ; banco 1
	di			;64e8
	ld (077ffh),a		;64e9   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;64ec   ; 0xE9F5 banco puesto en 0x8000
	ei			;64ef
	call 08048h		;64f0   ; b01 j_hombre58: El hombre dormido del piso 0x58
	jr paso_figuras		;64f3   ; paso_figuras: Las 23 figuras, de arriba abajo de la pantalla
paso_pinta_64:		; Los cuatro bichos del piso 0x64
	ld a,(0e300h)		;64f5   ; 0xE300 piso
	cp 064h		;64f8
	jr nz,paso_figuras		;64fa   ; paso_figuras: Las 23 figuras, de arriba abajo de la pantalla
	ld a,001h		;64fc   ; banco 1
	di			;64fe
	ld (077ffh),a		;64ff   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;6502   ; 0xE9F5 banco puesto en 0x8000
	ei			;6505
	call 0804eh		;6506   ; b01 j_figuras64: Los cuatro bichos del piso 0x64
paso_figuras:		; Las 23 figuras, de arriba abajo de la pantalla
	ld c,000h		;6509
	ld a,017h		;650b   ; 23
	ld (0e8c7h),a		;650d   ; 0xE8C7 cuantos quedan por pintar
paso_figuras_a:		; Las que estan en la fila C
	ld ix,0e426h		;6510   ; 0xE426 Ki: vive
	ld b,017h		;6514
paso_figuras_b:		; Una
	ld a,(ix+00ah)		;6516   ; +0x0A ya pintado
	or a			;6519
	jp nz,paso_figuras_d		;651a   ; paso_figuras_d: La siguiente ficha
	ld a,(ix+002h)		;651d   ; +0x02 Y, en casillas (0 a 63)
	cp c			;6520
	jp nz,paso_figuras_d		;6521   ; paso_figuras_d: La siguiente ficha
	push ix		;6524
	push bc			;6526
	ld a,(ix+00bh)		;6527   ; +0x0B clase
	cp 041h		;652a
	jr nc,paso_figuras_ki		;652c   ; 0x41, Ki; 0x42, Gil
	call pinta_enemigo		;652e   ; pinta_enemigo: Cuentas de su dibujo segun la clase, y lo pinta en cuatro trozos de 16
	jp paso_figuras_c		;6531   ; paso_figuras_c: Pintada
paso_figuras_ki:		; Es Ki o Gil
	jr z,paso_figuras_kib		;6534   ; paso_figuras_kib: Ki
	call pinta_gil		;6536   ; Gil
	jr paso_figuras_c		;6539   ; paso_figuras_c: Pintada
paso_figuras_kib:		; Ki
	call pinta_ki		;653b   ; pinta_ki: Dos trozos, o la entrada si no ha acabado
paso_figuras_c:		; Pintada
	ld (ix+00ah),001h		;653e   ; +0x0A ya pintado
	pop bc			;6542
	pop ix		;6543
	ld hl,0e8c7h		;6545   ; 0xE8C7 cuantos quedan por pintar
	dec (hl)			;6548
	jr z,paso_fin		;6549   ; paso_fin: El menu encima, y que la interrupcion lo ensene
paso_figuras_d:		; La siguiente ficha
	ld de,00020h		;654b
	add ix,de		;654e
	djnz paso_figuras_b		;6550   ; paso_figuras_b: Una
	inc c			;6552
	jp paso_figuras_a		;6553   ; paso_figuras_a: Las que estan en la fila C
paso_fin:		; El menu encima, y que la interrupcion lo ensene
	call pinta_menu		;6556   ; pinta_menu: Los dibujos de los hechizos aprendidos del libro abierto, al pie
	ld a,001h		;6559
	ld (0e71ah),a		;655b   ; 0xE71A hay cuadro nuevo que ensenar
	ret			;655e
marca_pie:		; Las tres ultimas filas, por pintar
	ld hl,0e2a0h		;655f   ; la fila 21
	ld de,0e2a1h		;6562
	ld bc,0001ah		;6565
	ld (hl),001h		;6568   ; marcada
	ldir		;656a
	ld hl,0e2c0h		;656c   ; la 22
	ld de,0e2c1h		;656f
	ld bc,0001ah		;6572
	ld (hl),001h		;6575   ; marcada
	ldir		;6577
	ld hl,0e2e0h		;6579   ; la 23
	ld de,0e2e1h		;657c
	ld bc,0001ah		;657f
	ld (hl),001h		;6582   ; marcada
	ldir		;6584
	ret			;6586

; ----------------------------------------------------------------------
; ===== QUIEN CIERRA EL PASO =====
; ----------------------------------------------------------------------
enemigo_delante:		; ¿Hay un caballero, lagarto o de los de 0x3E en adelante en el rumbo D de Gil? Acarreo si lo hay
	ld a,(0e455h)		;6587   ; 0xE455 Gil esta fuera de la ventana
	or a			;658a
	ret nz			;658b
	push iy		;658c
	ld iy,0e466h		;658e   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld e,015h		;6592
	ld bc,00020h		;6594
enemigo_delante_a:		; Uno de los 21
	ld a,(iy+000h)		;6597   ; +0x00 vive
	or a			;659a
	jp z,enemigo_delante_c		;659b   ; enemigo_delante_c: El siguiente
	ld a,(iy+00fh)		;659e   ; +0x0F fuera de la ventana
	or a			;65a1
	jp nz,enemigo_delante_c		;65a2   ; enemigo_delante_c: El siguiente
	ld a,(iy+00bh)		;65a5   ; +0x0B clase
	cp 03eh		;65a8   ; de 0x3E en adelante, si
	jr nc,enemigo_delante_b		;65aa   ; enemigo_delante_b: Segun el rumbo
	cp 03bh		;65ac   ; los fuegos fatuos y los Land Archin, no
	jr nc,enemigo_delante_c		;65ae   ; enemigo_delante_c: El siguiente
	cp 02ch		;65b0   ; y por debajo de 0x2C, tampoco
	jr c,enemigo_delante_c		;65b2   ; enemigo_delante_c: El siguiente
enemigo_delante_b:		; Segun el rumbo
	ld a,d			;65b4
	dec a			;65b5
	jr z,delante_1		;65b6   ; delante_1: Arriba
	dec a			;65b8
	jr z,delante_2		;65b9   ; delante_2: Arriba y derecha
	dec a			;65bb
	jr z,delante_3		;65bc   ; delante_3: Derecha
	dec a			;65be
	jr z,delante_4		;65bf   ; delante_4: Abajo y derecha
	dec a			;65c1
	jr z,delante_5		;65c2   ; delante_5: Abajo
	dec a			;65c4
	jr z,delante_6		;65c5   ; delante_6: Abajo e izquierda
	dec a			;65c7
	jr z,delante_7		;65c8   ; delante_7: Izquierda
	jr delante_8		;65ca   ; delante_8: Arriba e izquierda
delante_1:		; Arriba
	call choca_arriba		;65cc   ; choca_arriba: ¿Esta IY justo encima de IX? Acarreo si lo esta
	jp nc,enemigo_delante_c		;65cf   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65d2   ; enemigo_delante_d: Hay uno
delante_2:		; Arriba y derecha
	call choca_arriba_derecha		;65d5   ; choca_arriba_derecha: ¿En la esquina de arriba a la derecha?
	jp nc,enemigo_delante_c		;65d8   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65db   ; enemigo_delante_d: Hay uno
delante_3:		; Derecha
	call choca_derecha		;65de   ; choca_derecha: ¿Justo a su derecha?
	jp nc,enemigo_delante_c		;65e1   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65e4   ; enemigo_delante_d: Hay uno
delante_4:		; Abajo y derecha
	call choca_abajo_derecha		;65e7   ; choca_abajo_derecha: ¿En la esquina de abajo a la derecha?
	jp nc,enemigo_delante_c		;65ea   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65ed   ; enemigo_delante_d: Hay uno
delante_5:		; Abajo
	call choca_abajo		;65f0   ; choca_abajo: ¿Justo debajo?
	jp nc,enemigo_delante_c		;65f3   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65f6   ; enemigo_delante_d: Hay uno
delante_6:		; Abajo e izquierda
	call choca_abajo_izquierda		;65f9   ; choca_abajo_izquierda: ¿En la esquina de abajo a la izquierda?
	jp nc,enemigo_delante_c		;65fc   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;65ff   ; enemigo_delante_d: Hay uno
delante_7:		; Izquierda
	call choca_izquierda		;6602   ; choca_izquierda: ¿Justo a su izquierda?
	jp nc,enemigo_delante_c		;6605   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;6608   ; enemigo_delante_d: Hay uno
delante_8:		; Arriba e izquierda
	call choca_arriba_izquierda		;660b   ; choca_arriba_izquierda: ¿En la esquina de arriba a la izquierda?
	jp nc,enemigo_delante_c		;660e   ; enemigo_delante_c: El siguiente
	jp enemigo_delante_d		;6611   ; enemigo_delante_d: Hay uno
enemigo_delante_c:		; El siguiente
	add iy,bc		;6614
	dec e			;6616
	jp nz,enemigo_delante_a		;6617   ; enemigo_delante_a: Uno de los 21
	or a			;661a
enemigo_delante_d:		; Hay uno
	pop iy		;661b
	ret			;661d
choca_nadie:		; Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+005h)		;661e   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld (ix+014h),a		;6621   ; +0x14 rumbo cerrado
	or a			;6624
	ret			;6625
choca_arriba:		; ¿Esta IY justo encima de IX? Acarreo si lo esta
	ld a,(0e455h)		;6626   ; 0xE455 Gil esta fuera de la ventana
	or a			;6629
	jp nz,choca_nadie		;662a   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;662d   ; la misma X
	sub (iy+001h)		;6630   ; +0x01 X, en casillas (0 a 127)
	jp nz,choca_arriba_no		;6633   ; choca_arriba_no: Libre
	ld a,(ix+002h)		;6636   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6639   ; +0x02 Y, en casillas (0 a 63)
	cp 001h		;663c   ; y uno mas arriba
	jp nz,choca_arriba_no		;663e   ; choca_arriba_no: Libre
	ld (ix+014h),000h		;6641   ; +0x14 rumbo cerrado
	scf			;6645
	ret			;6646
choca_arriba_no:		; Libre: su rumbo
	ld (ix+014h),001h		;6647   ; +0x14 rumbo cerrado
	or a			;664b
	ret			;664c
choca_arriba_derecha:		; ¿En la esquina de arriba a la derecha?
	ld a,(0e455h)		;664d   ; 0xE455 Gil esta fuera de la ventana
	or a			;6650
	jp nz,choca_nadie		;6651   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;6654   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;6657   ; +0x01 X, en casillas (0 a 127)
	cp 0ffh		;665a
	jp nz,choca_arriba_derecha_b		;665c   ; choca_arriba_derecha_b: O encima
	ld a,(ix+002h)		;665f   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6662   ; +0x02 Y, en casillas (0 a 63)
	cp 002h		;6665   ; 0 o 1 mas arriba
	jp nc,choca_arriba_derecha_b		;6667   ; choca_arriba_derecha_b: O encima
	ld (ix+014h),001h		;666a   ; +0x14 rumbo cerrado
	scf			;666e
	ret			;666f
choca_arriba_derecha_b:		; O encima
	ld a,(ix+002h)		;6670   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6673   ; +0x02 Y, en casillas (0 a 63)
	cp 001h		;6676
	jp nz,choca_arriba_derecha_d		;6678   ; choca_arriba_derecha_d: Libre
	ld a,(ix+001h)		;667b   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;667e   ; +0x01 X, en casillas (0 a 127)
	jr z,choca_arriba_derecha_c		;6681   ; choca_arriba_derecha_c: Puede ir a la derecha
	cp 0ffh		;6683
	jp c,choca_arriba_derecha_d		;6685   ; choca_arriba_derecha_d: Libre
choca_arriba_derecha_c:		; Puede ir a la derecha
	ld (ix+014h),003h		;6688   ; +0x14 rumbo cerrado
	scf			;668c
	ret			;668d
choca_arriba_derecha_d:		; Libre
	ld (ix+014h),002h		;668e   ; +0x14 rumbo cerrado
	or a			;6692
	ret			;6693
choca_derecha:		; ¿Justo a su derecha?
	ld a,(0e455h)		;6694   ; 0xE455 Gil esta fuera de la ventana
	or a			;6697
	jp nz,choca_nadie		;6698   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+002h)		;669b   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;669e   ; +0x02 Y, en casillas (0 a 63)
	jp nz,choca_derecha_no		;66a1   ; choca_derecha_no: Libre
	ld a,(ix+001h)		;66a4   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;66a7   ; +0x01 X, en casillas (0 a 127)
	cp 0ffh		;66aa   ; uno mas a la derecha
	jp nz,choca_derecha_no		;66ac   ; choca_derecha_no: Libre
	ld (ix+014h),000h		;66af   ; +0x14 rumbo cerrado
	scf			;66b3
	ret			;66b4
choca_derecha_no:		; Libre
	ld (ix+014h),003h		;66b5   ; +0x14 rumbo cerrado
	or a			;66b9
	ret			;66ba
choca_abajo_derecha:		; ¿En la esquina de abajo a la derecha?
	ld a,(0e455h)		;66bb   ; 0xE455 Gil esta fuera de la ventana
	or a			;66be
	jp nz,choca_nadie		;66bf   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;66c2   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;66c5   ; +0x01 X, en casillas (0 a 127)
	cp 0ffh		;66c8
	jp nz,choca_abajo_derecha_c		;66ca   ; choca_abajo_derecha_c: O debajo
	ld a,(ix+002h)		;66cd   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;66d0   ; +0x02 Y, en casillas (0 a 63)
	jr z,choca_abajo_derecha_b		;66d3   ; choca_abajo_derecha_b: Puede ir abajo
	cp 0ffh		;66d5
	jp c,choca_abajo_derecha_c		;66d7   ; choca_abajo_derecha_c: O debajo
choca_abajo_derecha_b:		; Puede ir abajo
	ld (ix+014h),005h		;66da   ; +0x14 rumbo cerrado
	scf			;66de
	ret			;66df
choca_abajo_derecha_c:		; O debajo
	ld a,(ix+002h)		;66e0   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;66e3   ; +0x02 Y, en casillas (0 a 63)
	cp 0ffh		;66e6
	jp nz,choca_abajo_derecha_e		;66e8   ; choca_abajo_derecha_e: Libre
	ld a,(ix+001h)		;66eb   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;66ee   ; +0x01 X, en casillas (0 a 127)
	jr z,choca_abajo_derecha_d		;66f1   ; choca_abajo_derecha_d: Puede ir a la derecha
	cp 0ffh		;66f3
	jp c,choca_abajo_derecha_e		;66f5   ; choca_abajo_derecha_e: Libre
choca_abajo_derecha_d:		; Puede ir a la derecha
	ld (ix+014h),003h		;66f8   ; +0x14 rumbo cerrado
	scf			;66fc
	ret			;66fd
choca_abajo_derecha_e:		; Libre
	ld (ix+014h),004h		;66fe   ; +0x14 rumbo cerrado
	or a			;6702
	ret			;6703
choca_abajo:		; ¿Justo debajo?
	ld a,(0e455h)		;6704   ; 0xE455 Gil esta fuera de la ventana
	or a			;6707
	jp nz,choca_nadie		;6708   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;670b   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;670e   ; +0x01 X, en casillas (0 a 127)
	jp nz,choca_abajo_no		;6711   ; choca_abajo_no: Libre
	ld a,(ix+002h)		;6714   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6717   ; +0x02 Y, en casillas (0 a 63)
	cp 0ffh		;671a   ; uno mas abajo
	jp nz,choca_abajo_no		;671c   ; choca_abajo_no: Libre
	ld (ix+014h),000h		;671f   ; +0x14 rumbo cerrado
	scf			;6723
	ret			;6724
choca_abajo_no:		; Libre
	ld (ix+014h),005h		;6725   ; +0x14 rumbo cerrado
	or a			;6729
	ret			;672a
choca_abajo_izquierda:		; ¿En la esquina de abajo a la izquierda?
	ld a,(0e455h)		;672b   ; 0xE455 Gil esta fuera de la ventana
	or a			;672e
	jp nz,choca_nadie		;672f   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;6732   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;6735   ; +0x01 X, en casillas (0 a 127)
	cp 001h		;6738
	jp nz,choca_abajo_izquierda_c		;673a   ; choca_abajo_izquierda_c: O debajo
	ld a,(ix+002h)		;673d   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6740   ; +0x02 Y, en casillas (0 a 63)
	jr z,choca_abajo_izquierda_b		;6743   ; choca_abajo_izquierda_b: Puede ir abajo
	cp 0ffh		;6745
	jp c,choca_abajo_izquierda_c		;6747   ; choca_abajo_izquierda_c: O debajo
choca_abajo_izquierda_b:		; Puede ir abajo
	ld (ix+014h),005h		;674a   ; +0x14 rumbo cerrado
	scf			;674e
	ret			;674f
choca_abajo_izquierda_c:		; O debajo
	ld a,(ix+002h)		;6750   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;6753   ; +0x02 Y, en casillas (0 a 63)
	cp 0ffh		;6756
	jp nz,choca_abajo_izquierda_d		;6758   ; choca_abajo_izquierda_d: Libre
	ld a,(ix+001h)		;675b   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;675e   ; +0x01 X, en casillas (0 a 127)
	cp 002h		;6761
	jp nc,choca_abajo_izquierda_d		;6763   ; choca_abajo_izquierda_d: Libre
	ld (ix+014h),007h		;6766   ; +0x14 rumbo cerrado
	scf			;676a
	ret			;676b
choca_abajo_izquierda_d:		; Libre
	ld (ix+014h),006h		;676c   ; +0x14 rumbo cerrado
	or a			;6770
	ret			;6771
choca_izquierda:		; ¿Justo a su izquierda?
	ld a,(0e455h)		;6772   ; 0xE455 Gil esta fuera de la ventana
	or a			;6775
	jp nz,choca_nadie		;6776   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+002h)		;6779   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;677c   ; +0x02 Y, en casillas (0 a 63)
	jp nz,choca_izquierda_no		;677f   ; choca_izquierda_no: Libre
	ld a,(ix+001h)		;6782   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;6785   ; +0x01 X, en casillas (0 a 127)
	cp 001h		;6788   ; uno mas a la izquierda
	jp nz,choca_izquierda_no		;678a   ; choca_izquierda_no: Libre
	ld (ix+014h),000h		;678d   ; +0x14 rumbo cerrado
	scf			;6791
	ret			;6792
choca_izquierda_no:		; Libre
	ld (ix+014h),007h		;6793   ; +0x14 rumbo cerrado
	or a			;6797
	ret			;6798
choca_arriba_izquierda:		; ¿En la esquina de arriba a la izquierda?
	ld a,(0e455h)		;6799   ; 0xE455 Gil esta fuera de la ventana
	or a			;679c
	jp nz,choca_nadie		;679d   ; choca_nadie: Con Gil fuera de la ventana no estorba nadie
	ld a,(ix+001h)		;67a0   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;67a3   ; +0x01 X, en casillas (0 a 127)
	cp 001h		;67a6
	jp nz,choca_arriba_izquierda_b		;67a8   ; choca_arriba_izquierda_b: O encima
	ld a,(ix+002h)		;67ab   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;67ae   ; +0x02 Y, en casillas (0 a 63)
	cp 002h		;67b1
	jp nc,choca_arriba_izquierda_b		;67b3   ; choca_arriba_izquierda_b: O encima
	ld (ix+014h),001h		;67b6   ; +0x14 rumbo cerrado
	scf			;67ba
	ret			;67bb
choca_arriba_izquierda_b:		; O encima
	ld a,(ix+002h)		;67bc   ; +0x02 Y, en casillas (0 a 63)
	sub (iy+002h)		;67bf   ; +0x02 Y, en casillas (0 a 63)
	cp 001h		;67c2
	jp nz,choca_arriba_izquierda_c		;67c4   ; choca_arriba_izquierda_c: Libre
	ld a,(ix+001h)		;67c7   ; +0x01 X, en casillas (0 a 127)
	sub (iy+001h)		;67ca   ; +0x01 X, en casillas (0 a 127)
	cp 002h		;67cd
	jp nc,choca_arriba_izquierda_c		;67cf   ; choca_arriba_izquierda_c: Libre
	ld (ix+014h),007h		;67d2   ; +0x14 rumbo cerrado
	scf			;67d6
	ret			;67d7
choca_arriba_izquierda_c:		; Libre
	ld (ix+014h),008h		;67d8   ; +0x14 rumbo cerrado
	or a			;67dc
	ret			;67dd

; ----------------------------------------------------------------------
; ===== EL DIBUJO DE GIL Y DE KI =====
; ----------------------------------------------------------------------
pinta_gil:		; Cuatro trozos con la espada en alto, dos sin ella
	ld a,(ix+000h)		;67de   ; +0x00 vive
	or a			;67e1
	ret z			;67e2
	ld a,002h		;67e3   ; banco 2
	di			;67e5
	ld (077ffh),a		;67e6   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;67e9   ; 0xE9F5 banco puesto en 0x8000
	ei			;67ec
	ld a,001h		;67ed
	ld (0e72ah),a		;67ef   ; 0xE72A se pinta un enemigo
	ld a,(ix+006h)		;67f2   ; +0x06 paso del dibujo
	inc a			;67f5
	cp 004h		;67f6   ; cuatro pasos
	jr c,pinta_gil_a		;67f8   ; pinta_gil_a: Puesto
	xor a			;67fa
pinta_gil_a:		; Puesto
	ld (ix+006h),a		;67fb   ; +0x06 paso del dibujo
	ld a,(ix+007h)		;67fe   ; +0x07 estado
	or a			;6801
	jr z,pinta_gil_c		;6802   ; sin espada
	ld bc,0a44dh		;6804   ; con ella, 16 bytes por rumbo
	ld l,(ix+005h)		;6807   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	dec l			;680a
	jp p,pinta_gil_b		;680b   ; pinta_gil_b: Y 4 por paso
	ld l,000h		;680e
pinta_gil_b:		; Y 4 por paso
	ld h,000h		;6810
	add hl,hl			;6812   ; x2
	add hl,hl			;6813   ; x4
	add hl,hl			;6814   ; x8
	add hl,hl			;6815   ; x16
	ex de,hl			;6816
	ld l,(ix+006h)		;6817   ; +0x06 paso del dibujo
	ld h,000h		;681a
	add hl,hl			;681c   ; x2
	add hl,hl			;681d   ; x2
	add hl,de			;681e
	add hl,bc			;681f
	ld a,(ix+001h)		;6820   ; +0x01 X, en casillas (0 a 127)
	push af			;6823
	ld b,001h		;6824
	call resta_x		;6826   ; empieza una casilla a la izquierda
	jr pinta_gil_e		;6829   ; pinta_gil_e: Donde cae en la ventana
pinta_gil_c:		; Sin espada, 8 bytes por rumbo
	ld bc,0a40dh		;682b
	ld l,(ix+005h)		;682e   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	dec l			;6831
	jp p,pinta_gil_d		;6832   ; pinta_gil_d: Y 2 por paso
	ld l,000h		;6835
pinta_gil_d:		; Y 2 por paso
	ld h,000h		;6837
	add hl,hl			;6839   ; x2
	add hl,hl			;683a   ; x4
	add hl,hl			;683b   ; x8
	ex de,hl			;683c
	ld l,(ix+006h)		;683d   ; +0x06 paso del dibujo
	ld h,000h		;6840
	add hl,hl			;6842   ; x2
	add hl,de			;6843
	add hl,bc			;6844
	ld a,(ix+001h)		;6845   ; +0x01 X, en casillas (0 a 127)
	push af			;6848
pinta_gil_e:		; Donde cae en la ventana
	ld (ix+001h),a		;6849   ; +0x01 X, en casillas (0 a 127)
	ex de,hl			;684c
	call situa		;684d   ; situa: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	sbc a,a			;6850
	ld (ix+00fh),a		;6851   ; si no esta, no se pinta
	jp c,pinta_gil_j		;6854   ; pinta_gil_j: Repone su X
	ld (0e728h),hl		;6857   ; 0xE728 Y de destino guardada
	ld hl,(0e70dh)		;685a   ; 0xE70D X de destino
	ld (0e726h),hl		;685d   ; 0xE726 X de destino guardada
	call mira_debajo		;6860   ; mira_debajo: Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	call cabe_arriba_izq		;6863   ; cabe_arriba_izq: Recorte del primer trozo
	jr c,pinta_gil_f		;6866   ; pinta_gil_f: Arriba a la derecha
	call trozo_1		;6868   ; trozo_1: Origen y tamano del trozo de arriba a la izquierda
	call y_de_gil		;686b   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
	call pinta_trozo		;686e   ; pinta_trozo: La orden de 0xE709
pinta_gil_f:		; Arriba a la derecha
	call marca_arriba_izq		;6871   ; marca_arriba_izq: Marca las 2 x 2 casillas del primer trozo
	ld a,(ix+007h)		;6874   ; +0x07 estado
	or a			;6877
	jr z,pinta_gil_g		;6878   ; pinta_gil_g: Abajo a la izquierda
	inc de			;687a
	call cabe_arriba_der		;687b   ; cabe_arriba_der: Del segundo
	jr c,pinta_gil_g		;687e   ; pinta_gil_g: Abajo a la izquierda
	call trozo_2		;6880   ; trozo_2: Del de arriba a la derecha
	call y_de_gil		;6883   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
	call pinta_trozo		;6886   ; pinta_trozo: La orden de 0xE709
pinta_gil_g:		; Abajo a la izquierda
	ld hl,(0e726h)		;6889   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;688c   ; 0xE70D X de destino
	call marca_arriba_der		;688f   ; marca_arriba_der: Las del segundo
	inc de			;6892
	call cabe_abajo_izq		;6893   ; cabe_abajo_izq: Del tercero
	jr c,pinta_gil_h		;6896   ; pinta_gil_h: Abajo a la derecha
	call trozo_3		;6898   ; trozo_3: Del de abajo a la izquierda, sin lo que tapa el muro
	jr c,pinta_gil_h		;689b   ; pinta_gil_h: Abajo a la derecha
	call y_de_gil		;689d   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
	call pinta_trozo		;68a0   ; pinta_trozo: La orden de 0xE709
pinta_gil_h:		; Abajo a la derecha
	ld hl,(0e726h)		;68a3   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;68a6   ; 0xE70D X de destino
	ld hl,(0e728h)		;68a9   ; 0xE728 Y de destino guardada
	ld (0e70fh),hl		;68ac   ; 0xE70F Y de destino
	call marca_abajo_izq		;68af   ; marca_abajo_izq: Las del tercero
	ld a,(ix+007h)		;68b2   ; +0x07 estado
	or a			;68b5
	jr z,pinta_gil_i		;68b6   ; pinta_gil_i: ¿Pisa una llave?
	inc de			;68b8
	call cabe_abajo_der		;68b9   ; cabe_abajo_der: Del cuarto
	jr c,pinta_gil_i		;68bc   ; pinta_gil_i: ¿Pisa una llave?
	call trozo_4		;68be   ; trozo_4: Del de abajo a la derecha, sin lo que tapa el muro
	jr c,pinta_gil_i		;68c1   ; pinta_gil_i: ¿Pisa una llave?
	call y_de_gil		;68c3   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
	call pinta_trozo		;68c6   ; pinta_trozo: La orden de 0xE709
	call marca_abajo_der		;68c9   ; marca_abajo_der: Las del cuarto
pinta_gil_i:		; ¿Pisa una llave?
	call coge_llave		;68cc   ; coge_llave: Si alguna casilla de debajo es una llave
	ld a,(ix+00ch)		;68cf   ; +0x0C lo que pisa
	or a			;68d2
	jr z,pinta_gil_j		;68d3   ; pinta_gil_j: Repone su X
	ld (ix+00ch),000h		;68d5   ; +0x0C lo que pisa
	sub 04bh		;68d9   ; las llaves empiezan en 0x4B: la 0x4A es falsa y no cuenta
	jr c,pinta_gil_j		;68db   ; pinta_gil_j: Repone su X
	ld l,a			;68dd
	ld h,000h		;68de
	ld de,0eb77h		;68e0   ; 0xEB77 llaves de Gil (8)
	add hl,de			;68e3
	ld (hl),001h		;68e4
pinta_gil_j:		; Repone su X
	pop af			;68e6
	ld (ix+001h),a		;68e7   ; +0x01 X, en casillas (0 a 127)
	xor a			;68ea
	ld (0e72ah),a		;68eb   ; 0xE72A se pinta un enemigo
	ret			;68ee
y_de_gil:		; Sus dibujos estan 0x50 lineas mas abajo
	ld hl,(0e70bh)		;68ef   ; 0xE70B Y de origen
	ld bc,00050h		;68f2
	add hl,bc			;68f5
	ld (0e70bh),hl		;68f6   ; 0xE70B Y de origen
	ret			;68f9
pinta_entrada:		; Ki coge la vara: un dibujo de 32 x 32, un paso por cuadro
	ld a,002h		;68fa   ; banco 2
	di			;68fc
	ld (077ffh),a		;68fd   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;6900   ; 0xE9F5 banco puesto en 0x8000
	ei			;6903
	ld a,001h		;6904
	ld (0e72ah),a		;6906   ; 0xE72A se pinta un enemigo
	ld ix,0e426h		;6909   ; 0xE426 Ki: vive
	ld bc,0a34dh		;690d
	ld a,(ix+01fh)		;6910   ; +0x1F paso del dibujo
	inc a			;6913
	ld (ix+01fh),a		;6914   ; +0x1F paso del dibujo
	ld l,a			;6917
	ld h,000h		;6918
	add hl,hl			;691a   ; 4 bytes por paso
	add hl,hl			;691b   ; x2
	add hl,bc			;691c
	ex de,hl			;691d
	call situa		;691e   ; situa: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	ld (0e728h),hl		;6921   ; 0xE728 Y de destino guardada
	ld hl,(0e70dh)		;6924   ; 0xE70D X de destino
	ld (0e726h),hl		;6927   ; 0xE726 X de destino guardada
	call mira_debajo		;692a   ; mira_debajo: Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	call cabe_arriba_izq		;692d   ; cabe_arriba_izq: Recorte del primer trozo
	call trozo_1		;6930   ; trozo_1: Origen y tamano del trozo de arriba a la izquierda
	call y_de_la_entrada		;6933   ; estos, 0x130 lineas mas abajo
	call pinta_trozo		;6936   ; pinta_trozo: La orden de 0xE709
	call marca_arriba_izq		;6939   ; marca_arriba_izq: Marca las 2 x 2 casillas del primer trozo
	inc de			;693c
	call cabe_arriba_der		;693d   ; cabe_arriba_der: Del segundo
	call trozo_2		;6940   ; trozo_2: Del de arriba a la derecha
	call y_de_la_entrada		;6943   ; y_de_la_entrada: 0x130 lineas mas abajo
	call pinta_trozo		;6946   ; pinta_trozo: La orden de 0xE709
	ld hl,(0e726h)		;6949   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;694c   ; 0xE70D X de destino
	call marca_arriba_der		;694f   ; marca_arriba_der: Las del segundo
	inc de			;6952
	call cabe_abajo_izq		;6953   ; cabe_abajo_izq: Del tercero
	call trozo_3		;6956   ; trozo_3: Del de abajo a la izquierda, sin lo que tapa el muro
	call y_de_la_entrada		;6959   ; y_de_la_entrada: 0x130 lineas mas abajo
	call pinta_trozo		;695c   ; pinta_trozo: La orden de 0xE709
	ld hl,(0e726h)		;695f   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;6962   ; 0xE70D X de destino
	ld hl,(0e728h)		;6965   ; 0xE728 Y de destino guardada
	ld (0e70fh),hl		;6968   ; 0xE70F Y de destino
	call marca_abajo_izq		;696b   ; marca_abajo_izq: Las del tercero
	inc de			;696e
	call cabe_abajo_der		;696f   ; cabe_abajo_der: Del cuarto
	call trozo_4		;6972   ; trozo_4: Del de abajo a la derecha, sin lo que tapa el muro
	call y_de_la_entrada		;6975   ; y_de_la_entrada: 0x130 lineas mas abajo
	call pinta_trozo		;6978   ; pinta_trozo: La orden de 0xE709
	call marca_abajo_der		;697b   ; marca_abajo_der: Las del cuarto
	xor a			;697e
	ld (0e72ah),a		;697f   ; 0xE72A se pinta un enemigo
	ret			;6982
pinta_ki:		; Dos trozos, o la entrada si no ha acabado
	ld a,(0e303h)		;6983   ; 0xE303 la entrada ya ha acabado
	or a			;6986
	jp z,pinta_entrada		;6987   ; pinta_entrada: Ki coge la vara
	ld a,(ix+000h)		;698a   ; +0x00 vive
	or a			;698d
	ret z			;698e
	ld a,002h		;698f   ; banco 2
	di			;6991
	ld (077ffh),a		;6992   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;6995   ; 0xE9F5 banco puesto en 0x8000
	ei			;6998
	ld a,(0ea24h)		;6999   ; 0xEA24 Metamorphose
	or a			;699c
	jr nz,pinta_ki_b		;699d   ; pinta_ki_b: Su dibujo
	ld a,(0e715h)		;699f   ; convertida, no se mueve
	or a			;69a2
	jr z,pinta_ki_b		;69a3   ; pinta_ki_b: Su dibujo
	ld hl,0e717h		;69a5   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 5,(hl)		;69a8   ; ni eligiendo hechizo
	jr z,pinta_ki_a		;69aa   ; pinta_ki_a: Quieta
	ld (ix+005h),a		;69ac   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld a,(ix+006h)		;69af   ; +0x06 paso del dibujo
	inc a			;69b2
	cp 004h		;69b3
	jr c,pinta_ki_b		;69b5   ; pinta_ki_b: Su dibujo
pinta_ki_a:		; Quieta
	xor a			;69b7
pinta_ki_b:		; Su dibujo: 8 bytes por rumbo, 2 por paso
	ld (ix+006h),a		;69b8   ; +0x06 paso del dibujo
	ld bc,0a38dh		;69bb
	ld l,(ix+005h)		;69be   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	dec l			;69c1
	jp p,pinta_ki_c		;69c2   ; pinta_ki_c: Y 64 por estado
	ld l,000h		;69c5
pinta_ki_c:		; Y 64 por estado
	ld h,000h		;69c7
	add hl,hl			;69c9   ; x2
	add hl,hl			;69ca   ; x4
	add hl,hl			;69cb   ; x8
	ex de,hl			;69cc
	ld l,(ix+006h)		;69cd   ; +0x06 paso del dibujo
	ld h,000h		;69d0
	add hl,hl			;69d2   ; x2
	add hl,de			;69d3
	ex de,hl			;69d4
	ld l,(ix+007h)		;69d5   ; +0x07 estado
	ld h,000h		;69d8
	add hl,hl			;69da   ; x2
	add hl,hl			;69db   ; x4
	add hl,hl			;69dc   ; x8
	add hl,hl			;69dd   ; x16
	add hl,hl			;69de   ; x32
	add hl,hl			;69df   ; x2
	add hl,de			;69e0
	add hl,bc			;69e1
	ex de,hl			;69e2
	call situa		;69e3   ; situa: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	call cabe_arriba_izq		;69e6   ; la mitad de arriba
	jr c,pinta_ki_d		;69e9   ; pinta_ki_d: La de abajo
	call trozo_1		;69eb   ; trozo_1: Origen y tamano del trozo de arriba a la izquierda
	call pinta_trozo		;69ee   ; pinta_trozo: La orden de 0xE709
pinta_ki_d:		; La de abajo
	call marca_arriba_izq		;69f1   ; marca_arriba_izq: Marca las 2 x 2 casillas del primer trozo
	call cabe_abajo_izq		;69f4   ; cabe_abajo_izq: Del tercero
	jr c,pinta_ki_e		;69f7   ; pinta_ki_e: ¿Pisa una llave?
	call mira_debajo		;69f9   ; mira_debajo: Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	inc de			;69fc
	call trozo_3		;69fd   ; trozo_3: Del de abajo a la izquierda, sin lo que tapa el muro
	jr c,pinta_ki_e		;6a00   ; pinta_ki_e: ¿Pisa una llave?
	call pinta_trozo		;6a02   ; pinta_trozo: La orden de 0xE709
	call marca_abajo_izq		;6a05   ; marca_abajo_izq: Las del tercero
pinta_ki_e:		; ¿Pisa una llave?
	call coge_llave		;6a08   ; coge_llave: Si alguna casilla de debajo es una llave
	ld a,(ix+00ch)		;6a0b   ; +0x0C lo que pisa
	or a			;6a0e
	ret z			;6a0f
	ld (ix+00ch),000h		;6a10   ; +0x0C lo que pisa
	sub 04bh		;6a14   ; las llaves empiezan en 0x4B: la 0x4A es falsa y no cuenta
	ret c			;6a16
	ld l,a			;6a17
	ld h,000h		;6a18
	ld de,0eb6fh		;6a1a   ; 0xEB6F llaves de Ki (8)
	add hl,de			;6a1d
	ld (hl),001h		;6a1e
	ret			;6a20

; ----------------------------------------------------------------------
; ===== LAS LLAVES =====
; ----------------------------------------------------------------------
coge_llave:		; Si alguna casilla de debajo es una llave (0x4A a 0x57), la coge
	ld iy,0e71dh		;6a21   ; 0xE71D las 8 casillas de debajo
	ld a,(0e300h)		;6a25   ; 0xE300 piso
	cp 04ch		;6a28   ; el piso 0x4C va aparte
	jr nz,coge_llave_a		;6a2a   ; coge_llave_a: Ki y Gil sin espada
	ld a,(ix+01eh)		;6a2c   ; +0x1E cuadros que faltan
	or a			;6a2f
	ret nz			;6a30
	ld a,(0e721h)		;6a31   ; 0xE721 casilla 4 de debajo
	cp 06eh		;6a34   ; hay que estar delante de la casilla 0x6E
	ret nz			;6a36
	ld a,(0ea06h)		;6a37   ; con el dragon dormido no hay que esperar
	or a			;6a3a
	jr nz,llave_del_dragon		;6a3b   ; llave_del_dragon: Una sola vez
	ld a,00ah		;6a3d
	ld (ix+01eh),a		;6a3f   ; +0x1E cuadros que faltan
llave_del_dragon:		; Una sola vez
	ld a,(0eb70h)		;6a42   ; 0xEB70 la segunda llave de Ki
	or a			;6a45
	ret nz			;6a46
	ld a,(0eb78h)		;6a47   ; 0xEB78 la segunda llave de Gil
	or a			;6a4a
	ret nz			;6a4b
	ld a,04ch		;6a4c
	ld (ix+00ch),a		;6a4e   ; +0x0C lo que pisa
	ld a,008h		;6a51   ; efecto 0x8
	ld (0ed02h),a		;6a53   ; 0xED02 efecto que se pide
	ret			;6a56
coge_llave_a:		; Ki y Gil sin espada: las de la columna izquierda
	ld a,(ix+00bh)		;6a57   ; +0x0B clase
	cp 041h		;6a5a
	jr z,coge_llave_b		;6a5c   ; coge_llave_b: Casilla a casilla
	ld a,(ix+007h)		;6a5e   ; +0x07 estado
	or a			;6a61
	jr nz,coge_llave_c		;6a62   ; coge_llave_c: Con la espada en alto, una columna mas alla
coge_llave_b:		; Casilla a casilla
	ld a,(iy+000h)		;6a64   ; +0x00 casilla 0 de debajo
	cp 04ah		;6a67   ; llaves: 0x4A a 0x57
	jr c,coge_llave_b_6A6F		;6a69   ; coge_llave_b_6A6F
	cp 058h		;6a6b
	jr c,coge_llave_d		;6a6d   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_b_6A6F:
	ld a,(iy+001h)		;6a6f   ; +0x01 casilla 1 de debajo
	cp 04ah		;6a72
	jr c,coge_llave_b_6A7A		;6a74   ; coge_llave_b_6A7A
	cp 058h		;6a76
	jr c,coge_llave_d		;6a78   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_b_6A7A:
	ld a,(iy+004h)		;6a7a   ; +0x04 casilla 4 de debajo
	cp 04ah		;6a7d
	jr c,coge_llave_b_6A85		;6a7f   ; coge_llave_b_6A85
	cp 058h		;6a81
	jr c,coge_llave_d		;6a83   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_b_6A85:
	ld a,(iy+005h)		;6a85   ; +0x05 casilla 5 de debajo
	cp 04ah		;6a88
	ret c			;6a8a
	cp 058h		;6a8b
	ret nc			;6a8d
	jr coge_llave_d		;6a8e   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_c:		; Con la espada en alto, una columna mas alla
	ld a,(iy+001h)		;6a90   ; +0x01 casilla 1 de debajo
	cp 04ah		;6a93
	jr c,coge_llave_c_6A9B		;6a95   ; coge_llave_c_6A9B
	cp 058h		;6a97
	jr c,coge_llave_d		;6a99   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_c_6A9B:
	ld a,(iy+002h)		;6a9b   ; +0x02 casilla 2 de debajo
	cp 04ah		;6a9e
	jr c,coge_llave_c_6AA6		;6aa0   ; coge_llave_c_6AA6
	cp 058h		;6aa2
	jr c,coge_llave_d		;6aa4   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_c_6AA6:
	ld a,(iy+005h)		;6aa6   ; +0x05 casilla 5 de debajo
	cp 04ah		;6aa9
	jr c,coge_llave_c_6AB1		;6aab   ; coge_llave_c_6AB1
	cp 058h		;6aad
	jr c,coge_llave_d		;6aaf   ; coge_llave_d: Tres casillas dan la llave de otra
coge_llave_c_6AB1:
	ld a,(iy+006h)		;6ab1   ; +0x06 casilla 6 de debajo
	cp 04ah		;6ab4
	ret c			;6ab6
	cp 058h		;6ab7
	ret nc			;6ab9
coge_llave_d:		; Tres casillas dan la llave de otra
	cp 054h		;6aba   ; 0x54 da la 0x4B
	ld e,04bh		;6abc
	jr z,coge_llave_e		;6abe   ; coge_llave_e: Suena y se borra del mapa
	cp 056h		;6ac0   ; 0x56 da la 0x4C
	ld e,04ch		;6ac2
	jr z,coge_llave_e		;6ac4   ; coge_llave_e: Suena y se borra del mapa
	cp 057h		;6ac6   ; 0x57 da la 0x4B
	ld e,04bh		;6ac8
	jr z,coge_llave_e		;6aca   ; coge_llave_e: Suena y se borra del mapa
	ld e,a			;6acc
coge_llave_e:		; Suena y se borra del mapa
	ld (ix+00ch),e		;6acd   ; +0x0C lo que pisa
	ld a,008h		;6ad0   ; efecto 0x8
	ld (0ed02h),a		;6ad2   ; 0xED02 efecto que se pide
	ld e,(ix+001h)		;6ad5   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6ad8   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;6adb
	call suma_y		;6add   ; suma_y: A + B, en 64 filas
	ld d,a			;6ae0
	ld a,(ix+00bh)		;6ae1   ; +0x0B clase
	cp 041h		;6ae4
	jr z,coge_llave_e_6AF5		;6ae6   ; coge_llave_e_6AF5
	ld a,(ix+007h)		;6ae8   ; +0x07 estado
	or a			;6aeb
	jr z,coge_llave_e_6AF5		;6aec   ; coge_llave_e_6AF5
	ld b,001h		;6aee
	ld a,e			;6af0
	call suma_x		;6af1   ; suma_x: A + B, en 128 columnas
	ld e,a			;6af4
coge_llave_e_6AF5:
	ld c,002h		;6af5   ; dos filas
coge_llave_f:		; Dos columnas
	ld b,002h		;6af7
coge_llave_g:		; Una casilla
	push bc			;6af9
	ld h,d			;6afa
	ld l,000h		;6afb
	ld c,e			;6afd
	ld b,l			;6afe
	srl h		;6aff   ; HL un bit a la derecha...
	rr l		;6b01
	add hl,bc			;6b03
	ld bc,0c000h		;6b04
	add hl,bc			;6b07
	ld a,(hl)			;6b08
	cp 04ah		;6b09
	jr c,coge_llave_i		;6b0b   ; coge_llave_i: La de al lado
	cp 058h		;6b0d   ; hasta 0x52 deja suelo; desde 0x53, muro
	jr nc,coge_llave_i		;6b0f   ; coge_llave_i: La de al lado
	cp 053h		;6b11
	ld a,00bh		;6b13
	jr c,coge_llave_h		;6b15   ; coge_llave_h: Borrada
	xor a			;6b17
coge_llave_h:		; Borrada
	ld (hl),a			;6b18
	pop af			;6b19
	jp marca_abajo_izq		;6b1a   ; marca_abajo_izq: Las del tercero
coge_llave_i:		; La de al lado
	ld a,e			;6b1d
	ld b,001h		;6b1e
	call suma_x		;6b20   ; suma_x: A + B, en 128 columnas
	ld e,a			;6b23
	pop bc			;6b24
	djnz coge_llave_g		;6b25   ; coge_llave_g: Una casilla
	push bc			;6b27
	ld a,e			;6b28
	ld b,002h		;6b29
	call resta_x		;6b2b   ; resta_x: A - B, en 128 columnas
	ld e,a			;6b2e
	ld a,d			;6b2f
	ld b,001h		;6b30
	call suma_y		;6b32   ; suma_y: A + B, en 64 filas
	ld d,a			;6b35
	pop bc			;6b36
	dec c			;6b37
	jr nz,coge_llave_f		;6b38   ; coge_llave_f: Dos columnas
	ret			;6b3a

; ----------------------------------------------------------------------
; ===== LOS MUROS =====
; ----------------------------------------------------------------------
muro_arriba_1:		; Una casilla mas arriba
	ld l,(ix+001h)		;6b3b   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6b3e   ; +0x02 Y, en casillas (0 a 63)
	ld b,001h		;6b41
	jr muro_arriba_a		;6b43   ; muro_arriba_a: B casillas
muro_arriba:		; ¿Hay muro dos casillas mas arriba, en las dos columnas que ocupa? Acarreo si lo hay
	ld l,(ix+001h)		;6b45   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6b48   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;6b4b
muro_arriba_a:		; B casillas
	call resta_y		;6b4d   ; resta_y: A - B, en 64 filas
	jr muro_dos_columnas		;6b50   ; muro_dos_columnas: La casilla y la de su derecha
muro_derecha_1:		; Una casilla a la derecha
	ld a,(ix+001h)		;6b52   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;6b55
	jr muro_derecha_a		;6b57   ; muro_derecha_a: B casillas
muro_derecha:		; Dos casillas a la derecha
	ld a,(ix+001h)		;6b59   ; +0x01 X, en casillas (0 a 127)
	ld b,002h		;6b5c
muro_derecha_a:		; B casillas
	call suma_x		;6b5e   ; suma_x: A + B, en 128 columnas
	jr muro_tres_filas		;6b61   ; muro_tres_filas: La de arriba, la suya y la de abajo
muro_abajo_1:		; Una mas abajo
	ld l,(ix+001h)		;6b63   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6b66   ; +0x02 Y, en casillas (0 a 63)
	ld b,001h		;6b69
	jr muro_abajo_a		;6b6b   ; muro_abajo_a: B casillas
muro_abajo:		; Dos mas abajo
	ld l,(ix+001h)		;6b6d   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6b70   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;6b73
muro_abajo_a:		; B casillas
	call suma_y		;6b75   ; suma_y: A + B, en 64 filas
muro_dos_columnas:		; La casilla y la de su derecha
	ld h,a			;6b78
	call casilla		;6b79   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6b7c   ; menos de 0x0B: muro
	ret c			;6b7e
	ld a,l			;6b7f
	ld b,001h		;6b80
	call suma_x		;6b82   ; suma_x: A + B, en 128 columnas
	ld l,a			;6b85
	call casilla		;6b86   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6b89   ; menos de 0x0B: muro
	ret			;6b8b
muro_aqui:		; En su misma columna
	ld a,(ix+001h)		;6b8c   ; +0x01 X, en casillas (0 a 127)
	jr muro_tres_filas		;6b8f   ; muro_tres_filas: La de arriba, la suya y la de abajo
muro_izquierda:		; Una a la izquierda
	ld a,(ix+001h)		;6b91   ; +0x01 X, en casillas (0 a 127)
	ld b,001h		;6b94
	call resta_x		;6b96   ; resta_x: A - B, en 128 columnas
muro_tres_filas:		; La de arriba, la suya y la de abajo
	ld l,a			;6b99
	ld a,(ix+002h)		;6b9a   ; +0x02 Y, en casillas (0 a 63)
	ld b,001h		;6b9d
	call resta_y		;6b9f   ; resta_y: A - B, en 64 filas
	ld h,a			;6ba2
	call casilla		;6ba3   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6ba6   ; menos de 0x0B: muro
	ret c			;6ba8
	ld a,h			;6ba9
	ld b,001h		;6baa
	call suma_y		;6bac   ; suma_y: A + B, en 64 filas
	ld h,a			;6baf
	call casilla		;6bb0   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6bb3   ; menos de 0x0B: muro
	ret c			;6bb5
	ld a,h			;6bb6
	ld b,001h		;6bb7
	call suma_y		;6bb9   ; suma_y: A + B, en 64 filas
	ld h,a			;6bbc
	call casilla		;6bbd   ; casilla: A = la casilla L, H del mapa
	cp 00bh		;6bc0   ; menos de 0x0B: muro
	ret			;6bc2
suma_x:		; A + B, en 128 columnas
	add a,b			;6bc3
	cp 080h		;6bc4   ; ¿pasa del borde?
	ret c			;6bc6
	sub 080h		;6bc7   ; da la vuelta: 128 casillas de ancho
	ret			;6bc9
resta_x:		; A - B, en 128 columnas
	sub b			;6bca
	ret nc			;6bcb
	add a,080h		;6bcc
	ret			;6bce
suma_y:		; A + B, en 64 filas
	add a,b			;6bcf
	cp 040h		;6bd0   ; ¿pasa del borde?
	ret c			;6bd2
	sub 040h		;6bd3   ; da la vuelta: 64 casillas de alto
	ret			;6bd5
resta_y:		; A - B, en 64 filas
	sub b			;6bd6
	ret nc			;6bd7
	add a,040h		;6bd8
	ret			;6bda

; ----------------------------------------------------------------------
; ===== LO QUE HAY QUE REPINTAR =====
; ----------------------------------------------------------------------
marca_arriba_izq:		; Marca las 2 x 2 casillas del primer trozo
	ld c,(ix+003h)		;6bdb   ; +0x03 columna en la ventana
	ld b,000h		;6bde
	ld l,(ix+004h)		;6be0   ; +0x04 fila en la ventana
	ld h,b			;6be3
	jr marca_4		;6be4   ; marca_4: Cuatro casillas desde C, L
marca_arriba_der:		; Las del segundo
	ld c,(ix+003h)		;6be6   ; +0x03 columna en la ventana
	ld b,000h		;6be9
	ld l,(ix+004h)		;6beb   ; +0x04 fila en la ventana
	ld h,b			;6bee
	inc c			;6bef
	inc c			;6bf0
	jr marca_4		;6bf1   ; marca_4: Cuatro casillas desde C, L
marca_abajo_izq:		; Las del tercero
	ld c,(ix+003h)		;6bf3   ; +0x03 columna en la ventana
	ld b,000h		;6bf6
	ld l,(ix+004h)		;6bf8   ; +0x04 fila en la ventana
	ld h,b			;6bfb
	inc l			;6bfc
	inc l			;6bfd
	jr marca_4		;6bfe   ; marca_4: Cuatro casillas desde C, L
marca_abajo_der:		; Las del cuarto
	ld c,(ix+003h)		;6c00   ; +0x03 columna en la ventana
	ld b,000h		;6c03
	ld l,(ix+004h)		;6c05   ; +0x04 fila en la ventana
	ld h,b			;6c08
	inc c			;6c09
	inc c			;6c0a
	inc l			;6c0b
	inc l			;6c0c
marca_4:		; Cuatro casillas desde C, L
	call marca_1		;6c0d   ; marca_1: Una, si cae en la ventana de 32 x 24
	inc c			;6c10
	call marca_1		;6c11   ; marca_1: Una, si cae en la ventana de 32 x 24
	dec c			;6c14
	inc l			;6c15
	call marca_1		;6c16   ; marca_1: Una, si cae en la ventana de 32 x 24
	inc c			;6c19
marca_1:		; Una, si cae en la ventana de 32 x 24
	ld a,c			;6c1a
	cp 020h		;6c1b   ; 32 de ancho
	ret nc			;6c1d
	ld a,l			;6c1e
	cp 018h		;6c1f   ; 24 de alto
	ret nc			;6c21
	push hl			;6c22
	push bc			;6c23
	add hl,hl			;6c24   ; x2
	add hl,hl			;6c25   ; x4
	add hl,hl			;6c26   ; x8
	add hl,hl			;6c27   ; x16
	add hl,hl			;6c28   ; x32
	add hl,bc			;6c29
	ld bc,0e000h		;6c2a   ; la lista de casillas por pintar
	add hl,bc			;6c2d
	ld (hl),001h		;6c2e
	pop bc			;6c30
	pop hl			;6c31
	ret			;6c32
cabe_arriba_izq:		; Recorte del primer trozo; acarreo si no se ve
	call cabe_izquierda		;6c33   ; cabe_izquierda: 1 y 2
	ret c			;6c36
	jr cabe_encima		;6c37   ; cabe_encima: La mitad de arriba
cabe_arriba_der:		; Del segundo
	call cabe_derecha		;6c39   ; cabe_derecha: La mitad derecha
	ret c			;6c3c
	jr cabe_encima		;6c3d   ; cabe_encima: La mitad de arriba
cabe_abajo_izq:		; Del tercero
	call cabe_izquierda		;6c3f   ; cabe_izquierda: 1 y 2
	ret c			;6c42
	jr cabe_debajo		;6c43   ; cabe_debajo: La de abajo
cabe_abajo_der:		; Del cuarto
	call cabe_derecha		;6c45   ; cabe_derecha: La mitad derecha
	ret c			;6c48
	jr cabe_debajo		;6c49   ; cabe_debajo: La de abajo
cabe_izquierda:		; 1 y 2: la mitad izquierda no se ve
	ld a,(0e71bh)		;6c4b   ; 0xE71B recorte a lo ancho
	or a			;6c4e
	jr z,cabe_si		;6c4f   ; cabe_si: Se ve
	cp 003h		;6c51   ; 3 a 6
	jr c,cabe_no		;6c53   ; cabe_no: No se ve
	jr cabe_si		;6c55   ; cabe_si: Se ve
cabe_derecha:		; La mitad derecha
	ld a,(0e71bh)		;6c57   ; 0xE71B recorte a lo ancho
	or a			;6c5a
	jr z,cabe_derecha_16		;6c5b   ; cabe_derecha_16: 16 puntos mas alla
	cp 003h		;6c5d
	jr z,cabe_derecha_8		;6c5f   ; cabe_derecha_8: 8
	jr c,cabe_si		;6c61   ; cabe_si: Se ve
	cp 004h		;6c63
	jr z,cabe_derecha_16		;6c65   ; cabe_derecha_16: 16 puntos mas alla
	jr cabe_no		;6c67   ; cabe_no: No se ve
cabe_derecha_16:		; 16 puntos mas alla
	ld hl,(0e70dh)		;6c69   ; 0xE70D X de destino
	ld bc,00010h		;6c6c
	add hl,bc			;6c6f
	ld (0e70dh),hl		;6c70   ; 0xE70D X de destino
	jr cabe_si		;6c73   ; cabe_si: Se ve
cabe_derecha_8:		; 8: el borde se come medio trozo
	ld hl,(0e70dh)		;6c75   ; 0xE70D X de destino
	ld bc,00008h		;6c78
	add hl,bc			;6c7b
	ld (0e70dh),hl		;6c7c   ; 0xE70D X de destino
	jr cabe_si		;6c7f   ; cabe_si: Se ve
cabe_encima:		; La mitad de arriba
	ld a,(0e71ch)		;6c81   ; 0xE71C recorte a lo alto
	or a			;6c84
	jr z,cabe_si		;6c85   ; cabe_si: Se ve
	cp 003h		;6c87
	jr c,cabe_no		;6c89   ; cabe_no: No se ve
	jr cabe_si		;6c8b   ; cabe_si: Se ve
cabe_debajo:		; La de abajo
	ld a,(0e71ch)		;6c8d   ; 0xE71C recorte a lo alto
	or a			;6c90
	jr z,cabe_debajo_16		;6c91   ; cabe_debajo_16: 16 lineas mas abajo
	cp 003h		;6c93
	jr z,cabe_debajo_8		;6c95   ; cabe_debajo_8: 8
	jr c,cabe_si		;6c97   ; cabe_si: Se ve
	cp 004h		;6c99
	jr z,cabe_debajo_16		;6c9b   ; cabe_debajo_16: 16 lineas mas abajo
	jr cabe_no		;6c9d   ; cabe_no: No se ve
cabe_debajo_16:		; 16 lineas mas abajo
	ld hl,(0e70fh)		;6c9f   ; 0xE70F Y de destino
	ld bc,00010h		;6ca2
	add hl,bc			;6ca5
	ld (0e70fh),hl		;6ca6   ; 0xE70F Y de destino
	jr cabe_si		;6ca9   ; cabe_si: Se ve
cabe_debajo_8:		; 8
	ld hl,(0e70fh)		;6cab   ; 0xE70F Y de destino
	ld bc,00008h		;6cae
	add hl,bc			;6cb1
	ld (0e70fh),hl		;6cb2   ; 0xE70F Y de destino
cabe_si:		; Se ve
	or a			;6cb5
	ret			;6cb6
cabe_no:		; No se ve
	scf			;6cb7
	ret			;6cb8
mira_debajo:		; Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	push de			;6cb9
	ld l,(ix+001h)		;6cba   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;6cbd   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;6cc0   ; dos filas mas abajo
	call suma_y		;6cc2   ; suma_y: A + B, en 64 filas
	ld h,a			;6cc5
	ld de,0e71dh		;6cc6   ; 0xE71D las 8 casillas de debajo
	ld c,002h		;6cc9
mira_debajo_a:		; Una fila
	push hl			;6ccb
	ld b,004h		;6ccc
mira_debajo_b:		; Una casilla
	push bc			;6cce
	call casilla		;6ccf   ; casilla: A = la casilla L, H del mapa
	ld (de),a			;6cd2
	inc de			;6cd3
	ld a,l			;6cd4
	ld b,001h		;6cd5
	call suma_x		;6cd7   ; suma_x: A + B, en 128 columnas
	ld l,a			;6cda
	pop bc			;6cdb
	djnz mira_debajo_b		;6cdc   ; mira_debajo_b: Una casilla
	pop hl			;6cde
	ld a,h			;6cdf
	ld b,001h		;6ce0
	call suma_y		;6ce2   ; suma_y: A + B, en 64 filas
	ld h,a			;6ce5
	dec c			;6ce6
	jr nz,mira_debajo_a		;6ce7   ; mira_debajo_a: Una fila
	pop de			;6ce9
	ret			;6cea
casilla:		; A = la casilla L, H del mapa
	push hl			;6ceb
	ld c,l			;6cec
	ld b,000h		;6ced
	ld l,b			;6cef
	srl h		;6cf0   ; Y x 128 + X
	rr l		;6cf2
	add hl,bc			;6cf4
	ld bc,0c000h		;6cf5   ; el mapa del piso
	add hl,bc			;6cf8
	ld a,(hl)			;6cf9
	pop hl			;6cfa
	ret			;6cfb
situa:		; ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	push de			;6cfc
	call en_ventana		;6cfd   ; en_ventana: Con la casilla de IX
	pop de			;6d00
	ret c			;6d01
	ld (ix+003h),c		;6d02   ; su columna
	ld (ix+004h),b		;6d05   ; +0x04 fila en la ventana
	ld a,c			;6d08
	add a,a			;6d09   ; x2
	add a,a			;6d0a   ; x 8
	add a,a			;6d0b   ; x8: puntos
	ld l,a			;6d0c
	ld h,000h		;6d0d
	ld (0e70dh),hl		;6d0f   ; 0xE70D X de destino
	ld a,b			;6d12
	add a,a			;6d13   ; x2
	add a,a			;6d14   ; x4
	add a,a			;6d15   ; x8: puntos
	ld l,a			;6d16
	ld a,(0e708h)		;6d17   ; 0xE708 pagina que se ve (0 o 1)
	inc a			;6d1a   ; en la pagina que no se ve
	and 001h		;6d1b
	ld h,a			;6d1d
	ld (0e70fh),hl		;6d1e   ; 0xE70F Y de destino
	ret			;6d21

; ----------------------------------------------------------------------
; ===== TAPAR LO QUE QUEDA DETRAS DE UN MURO =====
; ----------------------------------------------------------------------
trozo_1:		; Origen y tamano del trozo de arriba a la izquierda
	call ancho_izq		;6d22   ; ancho_izq: X de origen y ancho del trozo izquierdo, segun el recorte
	ret c			;6d25
	jp alto_arriba		;6d26   ; alto_arriba: Y de origen y alto del trozo de arriba
trozo_2:		; Del de arriba a la derecha
	call ancho_der		;6d29   ; ancho_der: Lo mismo del derecho
	ret c			;6d2c
	jp alto_arriba		;6d2d   ; alto_arriba: Y de origen y alto del trozo de arriba
trozo_3:		; Del de abajo a la izquierda, sin lo que tapa el muro
	call ancho_izq		;6d30   ; ancho_izq: X de origen y ancho del trozo izquierdo, segun el recorte
	ret c			;6d33
	call alto_abajo		;6d34   ; alto_abajo: Lo mismo del de abajo
	ret c			;6d37
	ld a,(ix+00bh)		;6d38   ; +0x0B clase
	cp 03bh		;6d3b   ; los fuegos fatuos van por encima
	ret z			;6d3d
	cp 03ch		;6d3e
	ret z			;6d40
	ld a,(0ea0ch)		;6d41   ; y todos, con el Detect Monster
	or a			;6d44
	ret nz			;6d45
	ld iy,0e71dh		;6d46   ; 0xE71D las 8 casillas de debajo
	ld a,(0e71bh)		;6d4a   ; 0xE71B recorte a lo ancho
	cp 003h		;6d4d   ; recortado a la izquierda
	jr z,trozo_3_izq		;6d4f   ; trozo_3_izq: Solo se ve su columna derecha
	cp 006h		;6d51   ; recortado a la derecha
	jr z,trozo_3_der		;6d53   ; trozo_3_der: Solo la izquierda
	jr trozo_3_entero		;6d55   ; trozo_3_entero: Se ve entero a lo ancho
trozo_3_izq:		; Solo se ve su columna derecha
	ld a,(0e71ch)		;6d57   ; 0xE71C recorte a lo alto
	cp 001h		;6d5a
	jp z,trozo_3_m		;6d5c   ; trozo_3_m: Cuarto 5
	cp 004h		;6d5f
	jp z,trozo_3_k		;6d61   ; trozo_3_k: Cuarto 1
	jp trozo_3_t		;6d64   ; trozo_3_t: Solo la columna derecha
trozo_3_der:		; Solo la izquierda
	ld a,(0e71ch)		;6d67   ; 0xE71C recorte a lo alto
	cp 001h		;6d6a
	jp z,trozo_3_l		;6d6c   ; trozo_3_l: Cuarto 4
	cp 004h		;6d6f
	jp z,trozo_3_j		;6d71   ; trozo_3_j: Una esquina
	jp trozo_3_x		;6d74   ; trozo_3_x: Solo la columna izquierda
trozo_3_entero:		; Se ve entero a lo ancho
	ld a,(0e71ch)		;6d77   ; 0xE71C recorte a lo alto
	cp 001h		;6d7a
	jp z,trozo_3_r		;6d7c   ; trozo_3_r: Solo la de abajo
	cp 004h		;6d7f
	jp z,trozo_3_n		;6d81   ; trozo_3_n: Solo la fila de arriba
	ld a,(iy+000h)		;6d84   ; sus cuatro cuartos: 0, 1, 4 y 5
	cp 00bh		;6d87   ; menos de 0x0B: muro
	jr nc,trozo_3_b		;6d89   ; trozo_3_b: Arriba a la izquierda hay suelo
	ld a,(iy+001h)		;6d8b   ; +0x01 casilla 1 de debajo
	cp 00bh		;6d8e   ; menos de 0x0B: muro
	jp c,trozo_tapado		;6d90   ; trozo_tapado: Lo tapa el muro entero
	ld hl,(0e70dh)		;6d93   ; 0xE70D X de destino
	ld bc,00008h		;6d96
	add hl,bc			;6d99
	ld (0e70dh),hl		;6d9a   ; 0xE70D X de destino
	ld hl,(0e709h)		;6d9d   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;6da0
	ld (0e709h),hl		;6da1   ; 0xE709 orden del VDP: X de origen
	ld a,008h		;6da4
	ld (0e711h),a		;6da6   ; 0xE711 ancho
	ld a,(iy+005h)		;6da9   ; +0x05 casilla 5 de debajo
	cp 00bh		;6dac   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6dae   ; trozo_se_ve: Hay algo que pintar
	ld a,008h		;6db1
	ld (0e713h),a		;6db3   ; 0xE713 alto
	jp trozo_se_ve		;6db6   ; trozo_se_ve: Hay algo que pintar
trozo_3_b:		; Arriba a la izquierda hay suelo
	ld a,(iy+001h)		;6db9   ; +0x01 casilla 1 de debajo
	cp 00bh		;6dbc   ; menos de 0x0B: muro
	jr nc,trozo_3_c		;6dbe   ; trozo_3_c: La mitad de arriba, libre
	ld a,008h		;6dc0
	ld (0e711h),a		;6dc2   ; 0xE711 ancho
	jp trozo_se_ve		;6dc5   ; trozo_se_ve: Hay algo que pintar
trozo_3_c:		; La mitad de arriba, libre
	ld a,(iy+004h)		;6dc8   ; +0x04 casilla 4 de debajo
	cp 00bh		;6dcb   ; menos de 0x0B: muro
	jr nc,trozo_3_g		;6dcd   ; trozo_3_g: Falta el de abajo a la derecha
	ld a,(iy+005h)		;6dcf   ; +0x05 casilla 5 de debajo
	cp 00bh		;6dd2   ; menos de 0x0B: muro
	jr nc,trozo_3_d		;6dd4   ; trozo_3_d: Falta el cuarto de abajo a la izquierda
	ld a,008h		;6dd6
	ld (0e713h),a		;6dd8   ; 0xE713 alto
	jp trozo_se_ve		;6ddb   ; trozo_se_ve: Hay algo que pintar
trozo_3_d:		; Falta el cuarto de abajo a la izquierda: el otro, aparte
	ld a,008h		;6dde
	ld (0e711h),a		;6de0   ; 0xE711 ancho
	ld (0e713h),a		;6de3   ; 0xE713 alto
	ld bc,00008h		;6de6
	ld hl,(0e709h)		;6de9   ; 0xE709 orden del VDP: X de origen
	push hl			;6dec
	add hl,bc			;6ded
	ld (0e709h),hl		;6dee   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;6df1   ; 0xE70B Y de origen
	push hl			;6df4
	add hl,bc			;6df5
	ld (0e70bh),hl		;6df6   ; 0xE70B Y de origen
	ld hl,(0e70dh)		;6df9   ; 0xE70D X de destino
	push hl			;6dfc
	add hl,bc			;6dfd
	ld (0e70dh),hl		;6dfe   ; 0xE70D X de destino
	ld hl,(0e70fh)		;6e01   ; 0xE70F Y de destino
	push hl			;6e04
	add hl,bc			;6e05
	ld (0e70fh),hl		;6e06   ; 0xE70F Y de destino
	ld a,(0e72ah)		;6e09   ; 0xE72A se pinta un enemigo
	or a			;6e0c
	jr z,trozo_3_f		;6e0d   ; trozo_3_f: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;6e0f   ; 0xE8C6 el dibujo es de un enemigo
	or a			;6e12
	jr z,trozo_3_e		;6e13   ; los enemigos y Gil, de sitios distintos
	call y_de_su_clase		;6e15   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_3_f		;6e18   ; trozo_3_f: Pinta el cuarto suelto y repone la orden
trozo_3_e:		; Es Gil
	call y_de_gil		;6e1a   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
trozo_3_f:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo		;6e1d   ; pinta_trozo: La orden de 0xE709
	pop hl			;6e20
	ld (0e70fh),hl		;6e21   ; 0xE70F Y de destino
	pop hl			;6e24
	ld (0e70dh),hl		;6e25   ; 0xE70D X de destino
	pop hl			;6e28
	ld (0e70bh),hl		;6e29   ; 0xE70B Y de origen
	pop hl			;6e2c
	ld (0e709h),hl		;6e2d   ; 0xE709 orden del VDP: X de origen
	ld a,010h		;6e30   ; y la mitad de arriba
	ld (0e711h),a		;6e32   ; 0xE711 ancho
	jp trozo_se_ve		;6e35   ; trozo_se_ve: Hay algo que pintar
trozo_3_g:		; Falta el de abajo a la derecha
	ld a,(iy+005h)		;6e38   ; +0x05 casilla 5 de debajo
	cp 00bh		;6e3b   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6e3d   ; trozo_se_ve: Hay algo que pintar
	ld a,008h		;6e40
	ld (0e711h),a		;6e42   ; 0xE711 ancho
	ld (0e713h),a		;6e45   ; 0xE713 alto
	ld bc,00008h		;6e48
	ld hl,(0e70bh)		;6e4b   ; 0xE70B Y de origen
	push hl			;6e4e
	add hl,bc			;6e4f
	ld (0e70bh),hl		;6e50   ; 0xE70B Y de origen
	ld hl,(0e70fh)		;6e53   ; 0xE70F Y de destino
	push hl			;6e56
	add hl,bc			;6e57
	ld (0e70fh),hl		;6e58   ; 0xE70F Y de destino
	ld a,(0e72ah)		;6e5b   ; 0xE72A se pinta un enemigo
	or a			;6e5e
	jr z,trozo_3_i		;6e5f   ; trozo_3_i: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;6e61   ; 0xE8C6 el dibujo es de un enemigo
	or a			;6e64
	jr z,trozo_3_h		;6e65   ; trozo_3_h: Es Gil
	call y_de_su_clase		;6e67   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_3_i		;6e6a   ; trozo_3_i: Pinta el cuarto suelto y repone la orden
trozo_3_h:		; Es Gil
	call y_de_gil		;6e6c   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
trozo_3_i:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo		;6e6f   ; pinta_trozo: La orden de 0xE709
	pop hl			;6e72
	ld (0e70fh),hl		;6e73   ; 0xE70F Y de destino
	pop hl			;6e76
	ld (0e70bh),hl		;6e77   ; 0xE70B Y de origen
	ld a,010h		;6e7a
	ld (0e711h),a		;6e7c   ; 0xE711 ancho
	jp trozo_se_ve		;6e7f   ; trozo_se_ve: Hay algo que pintar
trozo_3_j:		; Una esquina: cuarto 0
	ld a,(iy+000h)		;6e82   ; +0x00 casilla 0 de debajo
	cp 00bh		;6e85   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6e87   ; trozo_se_ve: Hay algo que pintar
	jp trozo_tapado		;6e8a   ; trozo_tapado: Lo tapa el muro entero
trozo_3_k:		; Cuarto 1
	ld a,(iy+001h)		;6e8d   ; +0x01 casilla 1 de debajo
	cp 00bh		;6e90   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6e92   ; trozo_se_ve: Hay algo que pintar
	jp trozo_tapado		;6e95   ; trozo_tapado: Lo tapa el muro entero
trozo_3_l:		; Cuarto 4
	ld a,(iy+004h)		;6e98   ; +0x04 casilla 4 de debajo
	cp 00bh		;6e9b   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6e9d   ; trozo_se_ve: Hay algo que pintar
	jp trozo_tapado		;6ea0   ; trozo_tapado: Lo tapa el muro entero
trozo_3_m:		; Cuarto 5
	ld a,(iy+005h)		;6ea3   ; +0x05 casilla 5 de debajo
	cp 00bh		;6ea6   ; menos de 0x0B: muro
	jp nc,trozo_se_ve		;6ea8   ; trozo_se_ve: Hay algo que pintar
	jp trozo_tapado		;6eab   ; trozo_tapado: Lo tapa el muro entero
trozo_3_n:		; Solo la fila de arriba
	ld a,(iy+000h)		;6eae   ; +0x00 casilla 0 de debajo
	cp 00bh		;6eb1   ; menos de 0x0B: muro
	jr nc,trozo_3_p		;6eb3   ; trozo_3_p: El izquierdo se ve
	ld a,(iy+001h)		;6eb5   ; +0x01 casilla 1 de debajo
	cp 00bh		;6eb8   ; menos de 0x0B: muro
	jp c,trozo_tapado		;6eba   ; trozo_tapado: Lo tapa el muro entero
trozo_3_o:		; Sin su cuarto izquierdo
	ld hl,(0e70dh)		;6ebd   ; 0xE70D X de destino
	ld bc,00008h		;6ec0
	add hl,bc			;6ec3
	ld (0e70dh),hl		;6ec4   ; 0xE70D X de destino
	ld hl,(0e709h)		;6ec7   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;6eca
	ld (0e709h),hl		;6ecb   ; 0xE709 orden del VDP: X de origen
	jr trozo_3_q		;6ece   ; trozo_3_q: 8 de ancho
trozo_3_p:		; El izquierdo se ve
	ld a,(iy+001h)		;6ed0   ; +0x01 casilla 1 de debajo
	cp 00bh		;6ed3   ; menos de 0x0B: muro
	jr nc,trozo_se_ve		;6ed5   ; trozo_se_ve: Hay algo que pintar
trozo_3_q:		; 8 de ancho
	ld a,008h		;6ed7
	ld (0e711h),a		;6ed9   ; 0xE711 ancho
	jr trozo_se_ve		;6edc   ; trozo_se_ve: Hay algo que pintar
trozo_3_r:		; Solo la de abajo
	ld a,(iy+004h)		;6ede   ; +0x04 casilla 4 de debajo
	cp 00bh		;6ee1   ; menos de 0x0B: muro
	jr nc,trozo_3_s		;6ee3   ; trozo_3_s: El izquierdo se ve
	ld a,(iy+005h)		;6ee5   ; +0x05 casilla 5 de debajo
	cp 00bh		;6ee8   ; menos de 0x0B: muro
	jr c,trozo_tapado		;6eea   ; trozo_tapado: Lo tapa el muro entero
	jr trozo_3_o		;6eec   ; trozo_3_o: Sin su cuarto izquierdo
trozo_3_s:		; El izquierdo se ve
	ld a,(iy+005h)		;6eee   ; +0x05 casilla 5 de debajo
	cp 00bh		;6ef1   ; menos de 0x0B: muro
	jr nc,trozo_se_ve		;6ef3   ; trozo_se_ve: Hay algo que pintar
	jr trozo_3_q		;6ef5   ; trozo_3_q: 8 de ancho
trozo_3_t:		; Solo la columna derecha
	ld a,(iy+001h)		;6ef7   ; +0x01 casilla 1 de debajo
	cp 00bh		;6efa   ; menos de 0x0B: muro
	jr nc,trozo_3_v		;6efc   ; trozo_3_v: El de arriba se ve
	ld a,(iy+005h)		;6efe   ; +0x05 casilla 5 de debajo
	cp 00bh		;6f01   ; menos de 0x0B: muro
	jr c,trozo_tapado		;6f03   ; trozo_tapado: Lo tapa el muro entero
trozo_3_u:		; Sin su cuarto de arriba
	ld hl,(0e70fh)		;6f05   ; 0xE70F Y de destino
	ld bc,00008h		;6f08
	add hl,bc			;6f0b
	ld (0e70fh),hl		;6f0c   ; 0xE70F Y de destino
	ld hl,(0e70bh)		;6f0f   ; 0xE70B Y de origen
	add hl,bc			;6f12
	ld (0e70bh),hl		;6f13   ; 0xE70B Y de origen
	jr trozo_3_w		;6f16   ; trozo_3_w: 8 de alto
trozo_3_v:		; El de arriba se ve
	ld a,(iy+005h)		;6f18   ; +0x05 casilla 5 de debajo
	cp 00bh		;6f1b   ; menos de 0x0B: muro
	jr nc,trozo_se_ve		;6f1d   ; trozo_se_ve: Hay algo que pintar
trozo_3_w:		; 8 de alto
	ld a,008h		;6f1f
	ld (0e713h),a		;6f21   ; 0xE713 alto
	jr trozo_se_ve		;6f24   ; trozo_se_ve: Hay algo que pintar
trozo_3_x:		; Solo la columna izquierda
	ld a,(iy+000h)		;6f26   ; +0x00 casilla 0 de debajo
	cp 00bh		;6f29   ; menos de 0x0B: muro
	jr nc,trozo_3_y		;6f2b   ; trozo_3_y: El de arriba se ve
	ld a,(iy+004h)		;6f2d   ; +0x04 casilla 4 de debajo
	cp 00bh		;6f30   ; menos de 0x0B: muro
	jr c,trozo_tapado		;6f32   ; trozo_tapado: Lo tapa el muro entero
	jr trozo_3_u		;6f34   ; trozo_3_u: Sin su cuarto de arriba
trozo_3_y:		; El de arriba se ve
	ld a,(iy+004h)		;6f36   ; +0x04 casilla 4 de debajo
	cp 00bh		;6f39   ; menos de 0x0B: muro
	jr nc,trozo_se_ve		;6f3b   ; trozo_se_ve: Hay algo que pintar
	jr trozo_3_w		;6f3d   ; trozo_3_w: 8 de alto
trozo_se_ve:		; Hay algo que pintar
	or a			;6f3f
	ret			;6f40
trozo_tapado:		; Lo tapa el muro entero
	scf			;6f41
	ret			;6f42
trozo_4:		; Del de abajo a la derecha, sin lo que tapa el muro
	call ancho_der		;6f43   ; ancho_der: Lo mismo del derecho
	ret c			;6f46
	call alto_abajo		;6f47   ; alto_abajo: Lo mismo del de abajo
	ret c			;6f4a
	ld a,(ix+00bh)		;6f4b   ; +0x0B clase
	cp 03bh		;6f4e   ; los fuegos fatuos van por encima
	ret z			;6f50
	cp 03ch		;6f51
	ret z			;6f53
	ld a,(0ea0ch)		;6f54   ; 0xEA0C Detect Monster
	or a			;6f57
	ret nz			;6f58
	ld iy,0e71dh		;6f59   ; 0xE71D las 8 casillas de debajo
	ld a,(0e71bh)		;6f5d   ; 0xE71B recorte a lo ancho
	cp 001h		;6f60
	jr z,trozo_4_izq		;6f62   ; trozo_4_izq: Recortado a la izquierda
	cp 004h		;6f64
	jr z,trozo_4_der		;6f66   ; trozo_4_der: Recortado a la derecha
	jr trozo_4_entero		;6f68   ; trozo_4_entero: Sus cuartos
trozo_4_izq:		; Recortado a la izquierda
	ld a,(0e71ch)		;6f6a   ; 0xE71C recorte a lo alto
	cp 001h		;6f6d
	jp z,trozo_4_m		;6f6f   ; trozo_4_m: Cuarto 7
	cp 004h		;6f72
	jp z,trozo_4_k		;6f74   ; trozo_4_k: Cuarto 3
	jp trozo_4_t		;6f77   ; trozo_4_t: Solo la columna izquierda
trozo_4_der:		; Recortado a la derecha
	ld a,(0e71ch)		;6f7a   ; 0xE71C recorte a lo alto
	cp 001h		;6f7d
	jp z,trozo_4_l		;6f7f   ; trozo_4_l: Cuarto 6
	cp 004h		;6f82
	jp z,trozo_4_j		;6f84   ; trozo_4_j: Una esquina
	jp trozo_4_x		;6f87   ; trozo_4_x: Solo la columna derecha
trozo_4_entero:		; Sus cuartos: 2, 3, 6 y 7
	ld a,(0e71ch)		;6f8a   ; 0xE71C recorte a lo alto
	cp 001h		;6f8d
	jp z,trozo_4_r		;6f8f   ; trozo_4_r: Solo la de abajo
	cp 004h		;6f92
	jp z,trozo_4_n		;6f94   ; trozo_4_n: Solo la fila de arriba
	ld a,(iy+002h)		;6f97   ; +0x02 casilla 2 de debajo
	cp 00bh		;6f9a   ; menos de 0x0B: muro
	jr nc,trozo_4_b		;6f9c   ; trozo_4_b: El 2 se ve
	ld a,(iy+003h)		;6f9e   ; +0x03 casilla 3 de debajo
	cp 00bh		;6fa1   ; menos de 0x0B: muro
	jp c,trozo_4_no		;6fa3   ; trozo_4_no: Lo tapa el muro entero
	ld hl,(0e70dh)		;6fa6   ; 0xE70D X de destino
	ld bc,00008h		;6fa9
	add hl,bc			;6fac
	ld (0e70dh),hl		;6fad   ; 0xE70D X de destino
	ld hl,(0e709h)		;6fb0   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;6fb3
	ld (0e709h),hl		;6fb4   ; 0xE709 orden del VDP: X de origen
	ld a,008h		;6fb7
	ld (0e711h),a		;6fb9   ; 0xE711 ancho
	jp trozo_4_ve		;6fbc   ; trozo_4_ve: Hay algo que pintar
trozo_4_b:		; El 2 se ve
	ld a,(iy+003h)		;6fbf   ; +0x03 casilla 3 de debajo
	cp 00bh		;6fc2   ; menos de 0x0B: muro
	jr nc,trozo_4_c		;6fc4   ; trozo_4_c: La mitad de arriba, libre
	ld a,008h		;6fc6
	ld (0e711h),a		;6fc8   ; 0xE711 ancho
	ld a,(iy+006h)		;6fcb   ; +0x06 casilla 6 de debajo
	cp 00bh		;6fce   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;6fd0   ; trozo_4_ve: Hay algo que pintar
	ld a,008h		;6fd3
	ld (0e713h),a		;6fd5   ; 0xE713 alto
	jp trozo_4_ve		;6fd8   ; trozo_4_ve: Hay algo que pintar
trozo_4_c:		; La mitad de arriba, libre
	ld a,(iy+006h)		;6fdb   ; +0x06 casilla 6 de debajo
	cp 00bh		;6fde   ; menos de 0x0B: muro
	jr nc,trozo_4_g		;6fe0   ; trozo_4_g: Falta el de abajo a la derecha
	ld a,(iy+007h)		;6fe2   ; +0x07 casilla 7 de debajo
	cp 00bh		;6fe5   ; menos de 0x0B: muro
	jr nc,trozo_4_d		;6fe7   ; trozo_4_d: Falta el de abajo a la izquierda
	ld a,008h		;6fe9
	ld (0e713h),a		;6feb   ; 0xE713 alto
	jp trozo_4_ve		;6fee   ; trozo_4_ve: Hay algo que pintar
trozo_4_d:		; Falta el de abajo a la izquierda
	ld a,008h		;6ff1
	ld (0e711h),a		;6ff3   ; 0xE711 ancho
	ld (0e713h),a		;6ff6   ; 0xE713 alto
	ld bc,00008h		;6ff9
	ld hl,(0e709h)		;6ffc   ; 0xE709 orden del VDP: X de origen
	push hl			;6fff
	add hl,bc			;7000
	ld (0e709h),hl		;7001   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;7004   ; 0xE70B Y de origen
	push hl			;7007
	add hl,bc			;7008
	ld (0e70bh),hl		;7009   ; 0xE70B Y de origen
	ld hl,(0e70dh)		;700c   ; 0xE70D X de destino
	push hl			;700f
	add hl,bc			;7010
	ld (0e70dh),hl		;7011   ; 0xE70D X de destino
	ld hl,(0e70fh)		;7014   ; 0xE70F Y de destino
	push hl			;7017
	add hl,bc			;7018
	ld (0e70fh),hl		;7019   ; 0xE70F Y de destino
	ld a,(0e72ah)		;701c   ; 0xE72A se pinta un enemigo
	or a			;701f
	jr z,trozo_4_f		;7020   ; trozo_4_f: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;7022   ; 0xE8C6 el dibujo es de un enemigo
	or a			;7025   ; los enemigos y Gil, de sitios distintos
	jr z,trozo_4_e		;7026   ; trozo_4_e: Es Gil
	call y_de_su_clase		;7028   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_4_f		;702b   ; trozo_4_f: Pinta el cuarto suelto y repone la orden
trozo_4_e:		; Es Gil
	call y_de_gil		;702d   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
trozo_4_f:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo		;7030   ; pinta_trozo: La orden de 0xE709
	pop hl			;7033
	ld (0e70fh),hl		;7034   ; 0xE70F Y de destino
	pop hl			;7037
	ld (0e70dh),hl		;7038   ; 0xE70D X de destino
	pop hl			;703b
	ld (0e70bh),hl		;703c   ; 0xE70B Y de origen
	pop hl			;703f
	ld (0e709h),hl		;7040   ; 0xE709 orden del VDP: X de origen
	ld a,010h		;7043
	ld (0e711h),a		;7045   ; 0xE711 ancho
	jp trozo_4_ve		;7048   ; trozo_4_ve: Hay algo que pintar
trozo_4_g:		; Falta el de abajo a la derecha
	ld a,(iy+007h)		;704b   ; +0x07 casilla 7 de debajo
	cp 00bh		;704e   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;7050   ; trozo_4_ve: Hay algo que pintar
	ld a,008h		;7053
	ld (0e711h),a		;7055   ; 0xE711 ancho
	ld (0e713h),a		;7058   ; 0xE713 alto
	ld bc,00008h		;705b
	ld hl,(0e70bh)		;705e   ; 0xE70B Y de origen
	push hl			;7061
	add hl,bc			;7062
	ld (0e70bh),hl		;7063   ; 0xE70B Y de origen
	ld hl,(0e70fh)		;7066   ; 0xE70F Y de destino
	push hl			;7069
	add hl,bc			;706a
	ld (0e70fh),hl		;706b   ; 0xE70F Y de destino
	ld a,(0e72ah)		;706e   ; 0xE72A se pinta un enemigo
	or a			;7071
	jr z,trozo_4_i		;7072   ; trozo_4_i: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;7074   ; 0xE8C6 el dibujo es de un enemigo
	or a			;7077
	jr z,trozo_4_h		;7078   ; trozo_4_h: Es Gil
	call y_de_su_clase		;707a   ; y_de_su_clase: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_4_i		;707d   ; trozo_4_i: Pinta el cuarto suelto y repone la orden
trozo_4_h:		; Es Gil
	call y_de_gil		;707f   ; y_de_gil: Sus dibujos estan 0x50 lineas mas abajo
trozo_4_i:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo		;7082   ; pinta_trozo: La orden de 0xE709
	pop hl			;7085
	ld (0e70fh),hl		;7086   ; 0xE70F Y de destino
	pop hl			;7089
	ld (0e70bh),hl		;708a   ; 0xE70B Y de origen
	ld a,010h		;708d
	ld (0e711h),a		;708f   ; 0xE711 ancho
	jp trozo_4_ve		;7092   ; trozo_4_ve: Hay algo que pintar
trozo_4_j:		; Una esquina: cuarto 2
	ld a,(iy+002h)		;7095   ; +0x02 casilla 2 de debajo
	cp 00bh		;7098   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;709a   ; trozo_4_ve: Hay algo que pintar
	jp trozo_4_no		;709d   ; trozo_4_no: Lo tapa el muro entero
trozo_4_k:		; Cuarto 3
	ld a,(iy+003h)		;70a0   ; +0x03 casilla 3 de debajo
	cp 00bh		;70a3   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;70a5   ; trozo_4_ve: Hay algo que pintar
	jp trozo_4_no		;70a8   ; trozo_4_no: Lo tapa el muro entero
trozo_4_l:		; Cuarto 6
	ld a,(iy+006h)		;70ab   ; +0x06 casilla 6 de debajo
	cp 00bh		;70ae   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;70b0   ; trozo_4_ve: Hay algo que pintar
	jp trozo_4_no		;70b3   ; trozo_4_no: Lo tapa el muro entero
trozo_4_m:		; Cuarto 7
	ld a,(iy+007h)		;70b6   ; +0x07 casilla 7 de debajo
	cp 00bh		;70b9   ; menos de 0x0B: muro
	jp nc,trozo_4_ve		;70bb   ; trozo_4_ve: Hay algo que pintar
	jp trozo_4_no		;70be   ; trozo_4_no: Lo tapa el muro entero
trozo_4_n:		; Solo la fila de arriba
	ld a,(iy+002h)		;70c1   ; +0x02 casilla 2 de debajo
	cp 00bh		;70c4   ; menos de 0x0B: muro
	jr nc,trozo_4_p		;70c6   ; trozo_4_p: El izquierdo se ve
	ld a,(iy+003h)		;70c8   ; +0x03 casilla 3 de debajo
	cp 00bh		;70cb   ; menos de 0x0B: muro
	jp c,trozo_4_no		;70cd   ; trozo_4_no: Lo tapa el muro entero
trozo_4_o:		; Sin su cuarto izquierdo
	ld hl,(0e70dh)		;70d0   ; 0xE70D X de destino
	ld bc,00008h		;70d3
	add hl,bc			;70d6
	ld (0e70dh),hl		;70d7   ; 0xE70D X de destino
	ld hl,(0e709h)		;70da   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;70dd
	ld (0e709h),hl		;70de   ; 0xE709 orden del VDP: X de origen
	jr trozo_4_q		;70e1   ; trozo_4_q: 8 de ancho
trozo_4_p:		; El izquierdo se ve
	ld a,(iy+003h)		;70e3   ; +0x03 casilla 3 de debajo
	cp 00bh		;70e6   ; menos de 0x0B: muro
	jr nc,trozo_4_ve		;70e8   ; trozo_4_ve: Hay algo que pintar
trozo_4_q:		; 8 de ancho
	ld a,008h		;70ea
	ld (0e711h),a		;70ec   ; 0xE711 ancho
	jr trozo_4_ve		;70ef   ; trozo_4_ve: Hay algo que pintar
trozo_4_r:		; Solo la de abajo
	ld a,(iy+006h)		;70f1   ; +0x06 casilla 6 de debajo
	cp 00bh		;70f4   ; menos de 0x0B: muro
	jr nc,trozo_4_s		;70f6   ; trozo_4_s: El izquierdo se ve
	ld a,(iy+007h)		;70f8   ; +0x07 casilla 7 de debajo
	cp 00bh		;70fb   ; menos de 0x0B: muro
	jr c,trozo_4_no		;70fd   ; trozo_4_no: Lo tapa el muro entero
	jr trozo_4_o		;70ff   ; trozo_4_o: Sin su cuarto izquierdo
trozo_4_s:		; El izquierdo se ve
	ld a,(iy+007h)		;7101   ; +0x07 casilla 7 de debajo
	cp 00bh		;7104   ; menos de 0x0B: muro
	jr nc,trozo_4_ve		;7106   ; trozo_4_ve: Hay algo que pintar
	jr trozo_4_q		;7108   ; trozo_4_q: 8 de ancho
trozo_4_t:		; Solo la columna izquierda
	ld a,(iy+003h)		;710a   ; +0x03 casilla 3 de debajo
	cp 00bh		;710d   ; menos de 0x0B: muro
	jr nc,trozo_4_v		;710f   ; trozo_4_v: El de arriba se ve
	ld a,(iy+007h)		;7111   ; +0x07 casilla 7 de debajo
	cp 00bh		;7114   ; menos de 0x0B: muro
	jr c,trozo_4_no		;7116   ; trozo_4_no: Lo tapa el muro entero
trozo_4_u:		; Sin su cuarto de arriba
	ld hl,(0e70fh)		;7118   ; 0xE70F Y de destino
	ld bc,00008h		;711b
	add hl,bc			;711e
	ld (0e70fh),hl		;711f   ; 0xE70F Y de destino
	ld hl,(0e70bh)		;7122   ; 0xE70B Y de origen
	add hl,bc			;7125
	ld (0e70bh),hl		;7126   ; 0xE70B Y de origen
	jr trozo_4_w		;7129   ; trozo_4_w: 8 de alto
trozo_4_v:		; El de arriba se ve
	ld a,(iy+007h)		;712b   ; +0x07 casilla 7 de debajo
	cp 00bh		;712e   ; menos de 0x0B: muro
	jr nc,trozo_4_ve		;7130   ; trozo_4_ve: Hay algo que pintar
trozo_4_w:		; 8 de alto
	ld a,008h		;7132
	ld (0e713h),a		;7134   ; 0xE713 alto
	jr trozo_4_ve		;7137   ; trozo_4_ve: Hay algo que pintar
trozo_4_x:		; Solo la columna derecha
	ld a,(iy+002h)		;7139   ; +0x02 casilla 2 de debajo
	cp 00bh		;713c   ; menos de 0x0B: muro
	jr nc,trozo_4_y		;713e   ; trozo_4_y: El de arriba se ve
	ld a,(iy+006h)		;7140   ; +0x06 casilla 6 de debajo
	cp 00bh		;7143   ; menos de 0x0B: muro
	jr c,trozo_4_no		;7145   ; trozo_4_no: Lo tapa el muro entero
	jr trozo_4_u		;7147   ; trozo_4_u: Sin su cuarto de arriba
trozo_4_y:		; El de arriba se ve
	ld a,(iy+006h)		;7149   ; +0x06 casilla 6 de debajo
	cp 00bh		;714c   ; menos de 0x0B: muro
	jr nc,trozo_4_ve		;714e   ; trozo_4_ve: Hay algo que pintar
	jr trozo_4_w		;7150   ; trozo_4_w: 8 de alto
trozo_4_ve:		; Hay algo que pintar
	or a			;7152
	ret			;7153
trozo_4_no:		; Lo tapa el muro entero
	scf			;7154
	ret			;7155
ancho_izq:		; X de origen y ancho del trozo izquierdo, segun el recorte
	ld a,(0e71bh)		;7156   ; 0xE71B recorte a lo ancho
	or a			;7159
	jr z,ancho_16		;715a   ; ancho_16: Entero
	cp 003h		;715c
	jp c,trozo_no_vale		;715e   ; trozo_no_vale: No se ve
	jr z,ancho_8_der		;7161   ; ancho_8_der: Su mitad derecha
	cp 006h		;7163
	jr z,ancho_8_izq		;7165   ; ancho_8_izq: Su mitad izquierda
	jr ancho_16		;7167   ; ancho_16: Entero
ancho_der:		; Lo mismo del derecho
	ld a,(0e71bh)		;7169   ; 0xE71B recorte a lo ancho
	or a			;716c
	jr z,ancho_16		;716d   ; ancho_16: Entero
	cp 001h		;716f
	jr z,ancho_8_der		;7171   ; ancho_8_der: Su mitad derecha
	cp 004h		;7173
	jr z,ancho_8_izq		;7175   ; ancho_8_izq: Su mitad izquierda
	jr nc,trozo_no_vale		;7177   ; trozo_no_vale: No se ve
ancho_16:		; Entero
	ld hl,00010h		;7179
	ld (0e711h),hl		;717c   ; 0xE711 ancho
	call origen_x		;717f   ; origen_x: La cifra baja del dibujo
	ld (0e709h),hl		;7182   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale		;7185   ; trozo_vale: Se ve
ancho_8_der:		; Su mitad derecha
	ld hl,00008h		;7187
	ld (0e711h),hl		;718a   ; 0xE711 ancho
	call origen_x		;718d   ; origen_x: La cifra baja del dibujo
	ld bc,00008h		;7190
	add hl,bc			;7193
	ld (0e709h),hl		;7194   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale		;7197   ; trozo_vale: Se ve
ancho_8_izq:		; Su mitad izquierda
	ld hl,00008h		;7199
	ld (0e711h),hl		;719c   ; 0xE711 ancho
	call origen_x		;719f   ; origen_x: La cifra baja del dibujo
	ld (0e709h),hl		;71a2   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale		;71a5   ; trozo_vale: Se ve
alto_arriba:		; Y de origen y alto del trozo de arriba
	ld a,(0e71ch)		;71a7   ; 0xE71C recorte a lo alto
	or a			;71aa
	jr z,alto_16		;71ab   ; alto_16: Entero
	cp 003h		;71ad
	jr c,trozo_no_vale		;71af   ; trozo_no_vale: No se ve
	jr z,alto_8_abajo		;71b1   ; alto_8_abajo: Su mitad de abajo
	cp 006h		;71b3
	jr z,alto_8_arriba		;71b5   ; alto_8_arriba: Su mitad de arriba
	jr alto_16		;71b7   ; alto_16: Entero
alto_abajo:		; Lo mismo del de abajo
	ld a,(0e71ch)		;71b9   ; 0xE71C recorte a lo alto
	or a			;71bc
	jr z,alto_16		;71bd   ; alto_16: Entero
	cp 001h		;71bf
	jr z,alto_8_abajo		;71c1   ; alto_8_abajo: Su mitad de abajo
	cp 004h		;71c3
	jr z,alto_8_arriba		;71c5   ; alto_8_arriba: Su mitad de arriba
	jr nc,trozo_no_vale		;71c7   ; trozo_no_vale: No se ve
alto_16:		; Entero
	ld hl,00010h		;71c9
	ld (0e713h),hl		;71cc   ; 0xE713 alto
	call origen_y		;71cf   ; origen_y: La alta, desde la linea 0x200 de la VRAM
	ld (0e70bh),hl		;71d2   ; 0xE70B Y de origen
	jr trozo_vale		;71d5   ; trozo_vale: Se ve
alto_8_abajo:		; Su mitad de abajo
	ld hl,00008h		;71d7
	ld (0e713h),hl		;71da   ; 0xE713 alto
	call origen_y		;71dd   ; origen_y: La alta, desde la linea 0x200 de la VRAM
	ld bc,00008h		;71e0
	add hl,bc			;71e3
	ld (0e70bh),hl		;71e4   ; 0xE70B Y de origen
	jr trozo_vale		;71e7   ; trozo_vale: Se ve
alto_8_arriba:		; Su mitad de arriba
	ld hl,00008h		;71e9
	ld (0e713h),hl		;71ec   ; 0xE713 alto
	call origen_y		;71ef   ; origen_y: La alta, desde la linea 0x200 de la VRAM
	ld (0e70bh),hl		;71f2   ; 0xE70B Y de origen
trozo_vale:		; Se ve
	or a			;71f5
	ret			;71f6
trozo_no_vale:		; No se ve
	scf			;71f7
	ret			;71f8
origen_x:		; La cifra baja del dibujo: 16 por fila
	ld a,(de)			;71f9
	and 00fh		;71fa   ; 0 a 15
	add a,a			;71fc   ; x2
	add a,a			;71fd   ; x4
	add a,a			;71fe   ; x8
	add a,a			;71ff   ; x16
	ld l,a			;7200
	ld h,000h		;7201
	ret			;7203
origen_y:		; La alta, desde la linea 0x200 de la VRAM
	ld a,(de)			;7204
	and 0f0h		;7205   ; 16 lineas por fila
	ld l,a			;7207
	ld h,000h		;7208
	ld bc,00200h		;720a   ; la linea 0x200
	add hl,bc			;720d
	ret			;720e

; ----------------------------------------------------------------------
; ===== ¿ESTA EN LA VENTANA? =====
; ----------------------------------------------------------------------
en_ventana:		; Con la casilla de IX
	ld e,(ix+001h)		;720f   ; +0x01 X, en casillas (0 a 127)
	ld d,(ix+002h)		;7212   ; +0x02 Y, en casillas (0 a 63)
en_ventana_de:		; Casilla E, D: acarreo si esta fuera; si no, C y B su sitio, y el recorte en 0xE71B y 0xE71C
	ld hl,(0e706h)		;7215   ; 0xE706 ventana: X, en casillas
	ld a,l			;7218
	sub 003h		;7219   ; tres casillas de margen a la izquierda
	jr c,en_ventana_cero		;721b   ; en_ventana_cero: La ventana empieza en las tres primeras
	ld a,l			;721d
	add a,020h		;721e   ; ¿la ventana llega al borde del piso?
	cp 080h		;7220
	jr nc,en_ventana_borde		;7222   ; en_ventana_borde: La ventana da la vuelta por la derecha
	ld a,l			;7224
	sub 003h		;7225
	ld c,a			;7227
	ld a,e			;7228
	sub c			;7229
	cp 023h		;722a   ; 32 de ancho y tres de margen
	jp nc,en_ventana_no		;722c   ; en_ventana_no: Fuera
	sub 003h		;722f
	jr nc,en_ventana_mas		;7231   ; en_ventana_mas: Asoma por la derecha
	jr en_ventana_menos		;7233   ; en_ventana_menos: Asoma por la izquierda
en_ventana_borde:		; La ventana da la vuelta por la derecha
	ld a,l			;7235
	sub 003h		;7236
	ld c,a			;7238
	ld a,080h		;7239
	sub c			;723b
	ld b,a			;723c
	ld a,080h		;723d
	sub b			;723f
	ld a,e			;7240
	sub c			;7241
	cp b			;7242
	jr nc,en_ventana_otro		;7243   ; en_ventana_otro: Al otro lado del borde
	sub 003h		;7245
	jr nc,en_ventana_mas		;7247   ; en_ventana_mas: Asoma por la derecha
	jr en_ventana_menos		;7249   ; en_ventana_menos: Asoma por la izquierda
en_ventana_otro:		; Al otro lado del borde
	ld a,023h		;724b
	sub b			;724d
	ld c,a			;724e
	ld a,e			;724f
	cp c			;7250
	jp nc,en_ventana_no		;7251   ; en_ventana_no: Fuera
	add a,b			;7254
	sub 003h		;7255
	jr en_ventana_mas		;7257   ; en_ventana_mas: Asoma por la derecha
en_ventana_cero:		; La ventana empieza en las tres primeras
	add a,080h		;7259
	ld c,a			;725b
	ld a,080h		;725c
	sub c			;725e
	ld b,a			;725f
	ld a,e			;7260
	sub c			;7261
	cp b			;7262
	jr nc,en_ventana_cero_b		;7263   ; en_ventana_cero_b: Dentro
	ld b,001h		;7265
	or a			;7267
	jr z,en_ventana_cero_a		;7268   ; en_ventana_cero_a: Columna 0
	ld b,002h		;726a
	cp 001h		;726c
	jr z,en_ventana_cero_a		;726e   ; en_ventana_cero_a: Columna 0
	ld b,003h		;7270
en_ventana_cero_a:		; Columna 0
	jr en_ventana_x0		;7272   ; en_ventana_x0: Columna 0
en_ventana_cero_b:		; Dentro
	ld a,023h		;7274
	sub b			;7276
	ld c,a			;7277
	ld a,e			;7278
	cp c			;7279
	jp nc,en_ventana_no		;727a   ; en_ventana_no: Fuera
	ld c,a			;727d
	ld a,003h		;727e
	sub b			;7280
	ld b,a			;7281
	ld a,c			;7282
	sub b			;7283
	jr nc,en_ventana_mas		;7284   ; en_ventana_mas: Asoma por la derecha
	ld b,002h		;7286
	cp 0feh		;7288
	jr z,en_ventana_x0		;728a   ; en_ventana_x0: Columna 0
	ld b,003h		;728c
en_ventana_x0:		; Columna 0
	xor a			;728e
	jr en_ventana_y		;728f   ; en_ventana_y: Y lo mismo a lo alto
en_ventana_menos:		; Asoma por la izquierda: 1, 2 o 3 casillas fuera
	cp 0fdh		;7291
	ld b,001h		;7293
	jr z,en_ventana_menos_a		;7295   ; en_ventana_menos_a: Columna 0
	cp 0feh		;7297
	ld b,002h		;7299
	jr z,en_ventana_menos_a		;729b   ; en_ventana_menos_a: Columna 0
	ld b,003h		;729d
en_ventana_menos_a:		; Columna 0
	xor a			;729f
	jr en_ventana_y		;72a0   ; en_ventana_y: Y lo mismo a lo alto
en_ventana_mas:		; Asoma por la derecha: 4, 5 o 6
	cp 01dh		;72a2
	ld b,004h		;72a4
	jr z,en_ventana_y		;72a6   ; en_ventana_y: Y lo mismo a lo alto
	cp 01eh		;72a8
	ld b,005h		;72aa
	jr z,en_ventana_y		;72ac   ; en_ventana_y: Y lo mismo a lo alto
	cp 01fh		;72ae
	ld b,006h		;72b0
	jr z,en_ventana_y		;72b2   ; en_ventana_y: Y lo mismo a lo alto
	ld b,000h		;72b4
en_ventana_y:		; Y lo mismo a lo alto
	ex af,af'			;72b6
	ld a,b			;72b7
	ld (0e71bh),a		;72b8   ; 0xE71B recorte a lo ancho
	ld a,h			;72bb
	sub 003h		;72bc
	jr c,en_ventana_y_cero		;72be   ; en_ventana_y_cero: Empieza en las tres primeras
	ld a,h			;72c0
	add a,018h		;72c1   ; 24 de alto
	cp 040h		;72c3
	jr nc,en_ventana_y_borde		;72c5   ; en_ventana_y_borde: La ventana da la vuelta por abajo
	ld a,h			;72c7
	sub 003h		;72c8
	ld c,a			;72ca
	ld a,d			;72cb
	sub c			;72cc
	cp 01bh		;72cd
	jp nc,en_ventana_no		;72cf   ; en_ventana_no: Fuera
	sub 003h		;72d2
	jr nc,en_ventana_y_mas		;72d4   ; en_ventana_y_mas: Asoma por abajo
	jr en_ventana_y_menos		;72d6   ; en_ventana_y_menos: Asoma por arriba
en_ventana_y_borde:		; La ventana da la vuelta por abajo
	ld a,h			;72d8
	sub 003h		;72d9
	ld c,a			;72db
	ld a,040h		;72dc
	sub c			;72de
	ld b,a			;72df
	ld a,040h		;72e0
	sub b			;72e2
	ld a,d			;72e3
	sub c			;72e4
	cp b			;72e5
	jr nc,en_ventana_y_otro		;72e6   ; en_ventana_y_otro: Al otro lado
	sub 003h		;72e8
	jr nc,en_ventana_y_mas		;72ea   ; en_ventana_y_mas: Asoma por abajo
	jr en_ventana_y_menos		;72ec   ; en_ventana_y_menos: Asoma por arriba
en_ventana_y_otro:		; Al otro lado
	ld a,01bh		;72ee
	sub b			;72f0
	ld c,a			;72f1
	ld a,d			;72f2
	cp c			;72f3
	jr nc,en_ventana_no		;72f4   ; en_ventana_no: Fuera
	add a,b			;72f6
	sub 003h		;72f7
	jr en_ventana_y_mas		;72f9   ; en_ventana_y_mas: Asoma por abajo
en_ventana_y_cero:		; Empieza en las tres primeras
	add a,040h		;72fb
	ld c,a			;72fd
	ld a,040h		;72fe
	sub c			;7300
	ld b,a			;7301
	ld a,d			;7302
	sub c			;7303
	cp b			;7304
	jr nc,en_ventana_y_cero_b		;7305   ; en_ventana_y_cero_b: Dentro
	ld b,001h		;7307
	or a			;7309
	jr z,en_ventana_y_cero_a		;730a   ; en_ventana_y_cero_a: Fila 0
	ld b,002h		;730c
	cp 001h		;730e
	jr z,en_ventana_y_cero_a		;7310   ; en_ventana_y_cero_a: Fila 0
	ld b,003h		;7312
en_ventana_y_cero_a:		; Fila 0
	jr en_ventana_y0		;7314   ; en_ventana_y0: Fila 0
en_ventana_y_cero_b:		; Dentro
	ld a,01bh		;7316
	sub b			;7318
	ld c,a			;7319
	ld a,d			;731a
	cp c			;731b
	jr nc,en_ventana_no		;731c   ; en_ventana_no: Fuera
	ld c,a			;731e
	ld a,003h		;731f
	sub b			;7321
	ld b,a			;7322
	ld a,c			;7323
	sub b			;7324
	jr nc,en_ventana_y_mas		;7325   ; en_ventana_y_mas: Asoma por abajo
	ld b,002h		;7327
	cp 0feh		;7329
	jr z,en_ventana_y0		;732b   ; en_ventana_y0: Fila 0
	ld b,003h		;732d
en_ventana_y0:		; Fila 0
	xor a			;732f
	jr en_ventana_si		;7330   ; en_ventana_si: C columna, B fila
en_ventana_y_menos:		; Asoma por arriba
	cp 0fdh		;7332
	ld b,001h		;7334
	jr z,en_ventana_y_menos_a		;7336   ; en_ventana_y_menos_a: Fila 0
	cp 0feh		;7338
	ld b,002h		;733a
	jr z,en_ventana_y_menos_a		;733c   ; en_ventana_y_menos_a: Fila 0
	ld b,003h		;733e
en_ventana_y_menos_a:		; Fila 0
	xor a			;7340
	jr en_ventana_si		;7341   ; en_ventana_si: C columna, B fila
en_ventana_y_mas:		; Asoma por abajo
	cp 015h		;7343
	ld b,004h		;7345
	jr z,en_ventana_si		;7347   ; en_ventana_si: C columna, B fila
	cp 016h		;7349
	ld b,005h		;734b
	jr z,en_ventana_si		;734d   ; en_ventana_si: C columna, B fila
	cp 017h		;734f
	ld b,006h		;7351
	jr z,en_ventana_si		;7353   ; en_ventana_si: C columna, B fila
	ld b,000h		;7355
en_ventana_si:		; C columna, B fila
	ld c,a			;7357
	ld a,b			;7358
	ld (0e71ch),a		;7359   ; 0xE71C recorte a lo alto
	ld b,c			;735c
	ex af,af'			;735d
	ld c,a			;735e
	or a			;735f
	ret			;7360
en_ventana_no:		; Fuera
	scf			;7361
	ret			;7362

; ----------------------------------------------------------------------
; ===== REPINTAR EL FONDO MARCADO =====
; ----------------------------------------------------------------------
repinta_fondo:		; Solo las casillas marcadas en 0xE000; las del borde que entra ya estan
	ld ix,00000h		;7363
	ld a,(0e708h)		;7367   ; 0xE708 pagina que se ve (0 o 1)
	or a			;736a
	ld iy,00100h		;736b   ; en la pagina que no se ve
	jr z,repinta_fondo_7375		;736f   ; repinta_fondo_7375
	ld iy,00000h		;7371
repinta_fondo_7375:
	exx			;7375
	ld de,00008h		;7376
	exx			;7379
	ld hl,(0e706h)		;737a   ; 0xE706 ventana: X, en casillas
	ld de,0e000h		;737d
	ld bc,00008h		;7380
	ld a,(0e725h)		;7383   ; 0xE725 la ventana se mueve
	or a			;7386
	jr z,repinta_todo		;7387   ; repinta_todo: 24 filas de 32
	ld a,(0e717h)		;7389   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 5,a		;738c   ; con el boton B el fondo no se mueve
	jr z,repinta_todo		;738e   ; repinta_todo: 24 filas de 32
	ld a,(0e715h)		;7390   ; 0xE715 rumbo que lleva Ki
	or a			;7393
	jr z,repinta_todo		;7394   ; repinta_todo: 24 filas de 32
	dec a			;7396
	jr z,repinta_1		;7397   ; repinta_1: Arriba
	dec a			;7399
	jr z,repinta_2		;739a   ; repinta_2: Arriba y derecha
	dec a			;739c
	jr z,repinta_3		;739d   ; repinta_3: Derecha
	dec a			;739f
	jr z,repinta_4		;73a0   ; repinta_4: Abajo y derecha
	dec a			;73a2
	jr z,repinta_5		;73a3   ; repinta_5: Abajo
	dec a			;73a5   ; y si no, segun el rumbo
	jr z,repinta_6		;73a6   ; repinta_6: Abajo e izquierda
	dec a			;73a8
	jr z,repinta_7		;73a9   ; repinta_7: Izquierda
	jp repinta_8		;73ab   ; repinta_8: Arriba e izquierda
repinta_todo:		; 24 filas de 32
	ld c,018h		;73ae
	ex af,af'			;73b0
	ld a,020h		;73b1   ; 32 casillas por fila
	ex af,af'			;73b3
	ld a,l			;73b4   ; la columna del mapa
	exx			;73b5
	push ix		;73b6   ; X de destino
	pop hl			;73b8
	ld c,a			;73b9
	ld b,000h		;73ba
	exx			;73bc
	jp repinta_fila		;73bd   ; repinta_fila: Una fila
repinta_1:		; Arriba: sin la primera fila
	call limpia_fila_23		;73c0   ; limpia_fila_23: La ultima
	add iy,bc		;73c3
	ld a,h			;73c5
	ld b,001h		;73c6
	call suma_y		;73c8   ; suma_y: A + B, en 64 filas
	ld h,a			;73cb
	jr repinta_23		;73cc   ; repinta_23: 23 filas de 32
repinta_2:		; Arriba y derecha
	call limpia_fila_23		;73ce   ; limpia_fila_23: La ultima
	call limpia_col_0		;73d1   ; limpia_col_0: La primera columna
	add iy,bc		;73d4
	ld a,h			;73d6
	ld b,001h		;73d7
	call suma_y		;73d9   ; suma_y: A + B, en 64 filas
	ld h,a			;73dc
	inc de			;73dd
	jr repinta_23x31		;73de   ; repinta_23x31: 23 filas de 31
repinta_3:		; Derecha: sin la ultima columna
	call limpia_col_0		;73e0   ; limpia_col_0: La primera columna
	inc de			;73e3
	jr repinta_31		;73e4   ; repinta_31: 24 filas de 31
repinta_4:		; Abajo y derecha
	call limpia_col_0		;73e6   ; limpia_col_0: La primera columna
	call limpia_fila_0		;73e9   ; limpia_fila_0: La primera fila de la lista, sin marcas
	inc de			;73ec
	push hl			;73ed
	ld hl,00020h		;73ee
	add hl,de			;73f1
	ex de,hl			;73f2
	pop hl			;73f3
	jr repinta_23x31		;73f4   ; repinta_23x31: 23 filas de 31
repinta_5:		; Abajo: sin la ultima fila
	call limpia_fila_0		;73f6   ; limpia_fila_0: La primera fila de la lista, sin marcas
	push hl			;73f9
	ld hl,00020h		;73fa
	add hl,de			;73fd
	ex de,hl			;73fe
	pop hl			;73ff
repinta_23:		; 23 filas de 32
	ld c,017h		;7400
	ex af,af'			;7402
	ld a,020h		;7403   ; 32 casillas por fila
	ex af,af'			;7405
	ld a,l			;7406   ; la columna del mapa
	exx			;7407
	push ix		;7408   ; X de destino
	pop hl			;740a
	ld c,a			;740b
	ld b,000h		;740c
	exx			;740e
	jr repinta_fila		;740f   ; repinta_fila: Una fila
repinta_6:		; Abajo e izquierda
	call limpia_fila_0		;7411   ; limpia_fila_0: La primera fila de la lista, sin marcas
	call limpia_col_31		;7414   ; limpia_col_31: La ultima
	push hl			;7417
	ld hl,00020h		;7418
	add hl,de			;741b
	ex de,hl			;741c
	pop hl			;741d
	add ix,bc		;741e
	ld a,l			;7420
	ld b,001h		;7421
	call suma_x		;7423   ; suma_x: A + B, en 128 columnas
	ld l,a			;7426
	jr repinta_23x31		;7427   ; repinta_23x31: 23 filas de 31
repinta_7:		; Izquierda: sin la primera columna
	call limpia_col_31		;7429   ; limpia_col_31: La ultima
	add ix,bc		;742c
	ld a,l			;742e
	ld b,001h		;742f
	call suma_x		;7431   ; suma_x: A + B, en 128 columnas
	ld l,a			;7434
repinta_31:		; 24 filas de 31
	ld c,018h		;7435
	ex af,af'			;7437
	ld a,01fh		;7438   ; 31 casillas por fila
	ex af,af'			;743a
	ld a,l			;743b   ; la columna del mapa
	exx			;743c
	push ix		;743d   ; X de destino
	pop hl			;743f
	ld c,a			;7440
	ld b,001h		;7441
	exx			;7443
	jr repinta_fila		;7444   ; repinta_fila: Una fila
repinta_8:		; Arriba e izquierda
	call limpia_col_31		;7446   ; limpia_col_31: La ultima
	call limpia_fila_23		;7449   ; limpia_fila_23: La ultima
	add ix,bc		;744c
	add iy,bc		;744e
	ld a,l			;7450
	ld b,001h		;7451
	call suma_x		;7453   ; suma_x: A + B, en 128 columnas
	ld l,a			;7456
	ld a,h			;7457
	ld b,001h		;7458
	call suma_y		;745a   ; suma_y: A + B, en 64 filas
	ld h,a			;745d
repinta_23x31:		; 23 filas de 31
	ld c,017h		;745e   ; 23 filas
	ex af,af'			;7460
	ld a,01fh		;7461   ; 31 casillas por fila
	ex af,af'			;7463
	ld a,l			;7464   ; la columna del mapa
	exx			;7465
	push ix		;7466   ; X de destino
	pop hl			;7468
	ld c,a			;7469
	ld b,001h		;746a
	exx			;746c
repinta_fila:		; Una fila
	ex af,af'			;746d
	ld b,a			;746e
	ex af,af'			;746f
repinta_casilla:		; Si esta marcada, la pinta
	ld a,(de)			;7470
	or a			;7471
	jp z,repinta_sig		;7472   ; repinta_sig: La siguiente
	xor a			;7475
	ld (de),a			;7476   ; y le quita la marca
	push hl			;7477
	push de			;7478
	ld (0e70dh),ix		;7479   ; 0xE70D X de destino
	ld (0e70fh),iy		;747d   ; 0xE70F Y de destino
	call pinta_casilla		;7481   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	pop de			;7484
	pop hl			;7485
repinta_sig:		; La siguiente
	inc de			;7486
	ld a,l			;7487
	exx			;7488
	push bc			;7489
	ld b,001h		;748a
	call suma_x		;748c   ; suma_x: A + B, en 128 columnas
	pop bc			;748f
	add ix,de		;7490
	exx			;7492
	ld l,a			;7493
	djnz repinta_casilla		;7494   ; repinta_casilla: Si esta marcada, la pinta
	exx			;7496
	ld a,b			;7497
	exx			;7498
	or a			;7499
	jr z,repinta_otra		;749a   ; repinta_otra: La fila siguiente
	inc de			;749c
repinta_otra:		; La fila siguiente
	exx			;749d
	push hl			;749e
	pop ix		;749f
	ld a,c			;74a1
	exx			;74a2
	ld l,a			;74a3
	ld a,h			;74a4
	exx			;74a5
	push bc			;74a6
	ld b,001h		;74a7
	call suma_y		;74a9   ; suma_y: A + B, en 64 filas
	pop bc			;74ac
	add iy,de		;74ad
	exx			;74af
	ld h,a			;74b0
	dec c			;74b1
	jp nz,repinta_fila		;74b2   ; repinta_fila: Una fila
	ret			;74b5
limpia_fila_0:		; La primera fila de la lista, sin marcas
	push hl			;74b6
	push de			;74b7
	push bc			;74b8
	ld hl,0e000h		;74b9
	ld de,0e001h		;74bc
	jr limpia_fila		;74bf   ; limpia_fila: 32 a cero
limpia_fila_23:		; La ultima
	push hl			;74c1
	push de			;74c2
	push bc			;74c3
	ld hl,0e2e0h		;74c4
	ld de,0e2e1h		;74c7
limpia_fila:		; 32 a cero
	ld bc,0001fh		;74ca   ; 31 mas
	ld (hl),000h		;74cd   ; la primera, a cero
	ldir		;74cf
	pop bc			;74d1
	pop de			;74d2
	pop hl			;74d3
	ret			;74d4
limpia_col_0:		; La primera columna
	push hl			;74d5
	push de			;74d6
	push bc			;74d7
	ld hl,0e000h		;74d8
	jr limpia_col		;74db   ; limpia_col: 24 a cero
limpia_col_31:		; La ultima
	push hl			;74dd
	push de			;74de
	push bc			;74df
	ld hl,0e01fh		;74e0
limpia_col:		; 24 a cero
	ld de,00020h		;74e3
	ld b,018h		;74e6
limpia_col_a:		; Una
	ld (hl),000h		;74e8
	add hl,de			;74ea
	djnz limpia_col_a		;74eb   ; limpia_col_a: Una
	pop bc			;74ed
	pop de			;74ee
	pop hl			;74ef
	ret			;74f0

; ----------------------------------------------------------------------
; DATOS SIN_USO_MUEVE: Cuatro rutinas que nadie llama: Y - 1, X + 1, Y + 1 y X
;   - 1 de la ficha IX
;   0x74f1..0x7521  (48 bytes)
DATA_SIN_USO_MUEVE:
	defb 0ddh,07eh,002h,006h,001h,0cdh,0d6h,06bh,0ddh,077h,002h,0c9h	; 74f1  .~.....k.w..
	defb 0ddh,07eh,001h,006h,001h,0cdh,0c3h,06bh,0ddh,077h,001h,0c9h	; 74fd  .~.....k.w..
	defb 0ddh,07eh,002h,006h,001h,0cdh,0cfh,06bh,0ddh,077h,002h,0c9h	; 7509  .~.....k.w..
	defb 0ddh,07eh,001h,006h,001h,0cdh,0cah,06bh,0ddh,077h,001h,0c9h	; 7515  .~.....k.w..

; ======================================================================
; CODIGO 0x7521..0x7570  (79 bytes)
; ======================================================================


pinta_trozo:		; La orden de 0xE709: copia sin el color 0 (LMMM, TIMP)
	di			;7521
	call espera_vdp		;7522   ; espera_vdp: Hasta que acabe la orden anterior
	ld a,020h		;7525   ; R#32
	ld b,011h		;7527   ; R#17
	call wrtvdp		;7529   ; wrtvdp: A al registro B
	ld c,09bh		;752c
	ld hl,0e709h		;752e   ; 0xE709 orden del VDP: X de origen
	outi		;7531   ; once registros
	outi		;7533
	outi		;7535
	outi		;7537
	outi		;7539
	outi		;753b
	outi		;753d
	outi		;753f
	outi		;7541
	outi		;7543
	outi		;7545
	outi		;7547
	xor a			;7549   ; S#0
	out (09bh),a		;754a   ; R#44: 0
	out (09bh),a		;754c   ; R#45: a la derecha y abajo
	ld a,098h		;754e   ; LMMM con TIMP: el color 0 no se copia
	out (09bh),a		;7550   ; en marcha
	ei			;7552
	ret			;7553
azar:		; A = un numero menor que B, con los bytes que van saliendo y el registro R
	ld hl,(0e301h)		;7554   ; 0xE301 puntero del azar
	ld a,r		;7557   ; el registro R: azar
azar_a:		; Otro, hasta que valga
	add a,(hl)			;7559
	inc hl			;755a
	and 00fh		;755b   ; 0 a 15
	cp b			;755d
	jp nc,azar_a		;755e   ; azar_a: Otro, hasta que valga
	ld (0e301h),hl		;7561   ; 0xE301 puntero del azar
	ret			;7564
y_de_la_entrada:		; 0x130 lineas mas abajo
	ld hl,(0e70bh)		;7565   ; 0xE70B Y de origen
	ld bc,00130h		;7568
	add hl,bc			;756b
	ld (0e70bh),hl		;756c   ; 0xE70B Y de origen
	ret			;756f

; ----------------------------------------------------------------------
; DATOS DISPARO_SPRITES: Los dibujos del disparo para cada rumbo: 4 veces 8
;   palabras (numero de casilla en b0A)
;   0x7570..0x75b0  (64 bytes)
DATA_DISPARO_SPRITES:
	defw 00130h,00132h,00131h,00133h,00134h,00136h,00135h,00137h	; 7570
	defw 00138h,0013ah,00139h,0013bh,0013ch,0013eh,0013dh,0013fh	; 7580
	defw 00140h,00142h,00141h,00143h,00144h,00146h,00145h,00147h	; 7590
	defw 00148h,0014ah,00149h,0014bh,0014ch,0014eh,0014dh,0014fh	; 75a0

; ======================================================================
; CODIGO 0x75b0..0x77a1  (497 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PIE DE LA PANTALLA =====
; ----------------------------------------------------------------------
pinta_cursor:		; El dibujo del cursor del menu, el 0x50 de los sprites
	ld de,07a80h		;75b0   ; VRAM 0x17A80
	di			;75b3
	call pon_vram		;75b4   ; pon_vram: Prepara la VRAM para escribir en DE
	ld hl,077a1h		;75b7
	ld b,020h		;75ba
	otir		;75bc
	ei			;75be
	ret			;75bf
pinta_hechizo_menu:		; Si hay menu
	ld a,(0e7bah)		;75c0   ; 0xE7BA menu que pintar
	or a			;75c3
	ret z			;75c4
pinta_hechizo:		; Que hechizo es el elegido, su nombre y su dibujo
	ld a,(0e41dh)		;75c5   ; 0xE41D libro abierto (0 a 5)
	ld l,a			;75c8
	ld b,00dh		;75c9   ; los del libro 0: 13
	dec a			;75cb
	jr z,pinta_hechizo_a		;75cc   ; pinta_hechizo_a: Mas el que tiene elegido en ese libro
	ld b,018h		;75ce   ; 0 + 13 + 11
	dec a			;75d0
	jr z,pinta_hechizo_a		;75d1   ; pinta_hechizo_a: Mas el que tiene elegido en ese libro
	ld b,020h		;75d3   ; + 8
	dec a			;75d5
	jr z,pinta_hechizo_a		;75d6   ; pinta_hechizo_a: Mas el que tiene elegido en ese libro
	ld b,029h		;75d8   ; + 9
	dec a			;75da
	jr z,pinta_hechizo_a		;75db   ; pinta_hechizo_a: Mas el que tiene elegido en ese libro
	ld b,035h		;75dd   ; + 12
	dec a			;75df
	jr z,pinta_hechizo_a		;75e0   ; pinta_hechizo_a: Mas el que tiene elegido en ese libro
	ld b,000h		;75e2
pinta_hechizo_a:		; Mas el que tiene elegido en ese libro
	ld h,000h		;75e4
	add hl,hl			;75e6   ; x2
	ld de,0e410h		;75e7   ; 0xE410 libro 0: elegido
	add hl,de			;75ea
	ld a,(hl)			;75eb
	add a,b			;75ec
	ld (0e40eh),a		;75ed   ; 0xE40E hechizo elegido
	ld l,a			;75f0
	ld h,000h		;75f1
	add hl,hl			;75f3   ; 32 letras por hechizo
	add hl,hl			;75f4   ; x4
	add hl,hl			;75f5   ; x8
	add hl,hl			;75f6   ; x16
	add hl,hl			;75f7   ; x32
	ld de,094e2h		;75f8
	add hl,de			;75fb
	push hl			;75fc
	pop ix		;75fd
	ld de,07980h		;75ff   ; los sprites desde el dibujo 0x30
	di			;7602
	call pon_vram		;7603   ; pon_vram: Prepara la VRAM para escribir en DE
	ld b,010h		;7606
pinta_hechizo_b:		; Una letra de cada una de las dos lineas
	push bc			;7608
	ld a,003h		;7609   ; banco 3
	ld (077ffh),a		;760b   ; 0x77FF mapper: ventana 0x8000
	ld l,(ix+000h)		;760e
	call manda_letra		;7611   ; manda_letra: Los 8 bytes de la letra L
	ld a,003h		;7614   ; banco 3
	ld (077ffh),a		;7616   ; 0x77FF mapper: ventana 0x8000
	ld l,(ix+010h)		;7619
	call manda_letra		;761c   ; manda_letra: Los 8 bytes de la letra L
	inc ix		;761f
	pop bc			;7621
	djnz pinta_hechizo_b		;7622   ; pinta_hechizo_b: Una letra de cada una de las dos lineas
	ei			;7624
	ld a,001h		;7625   ; banco 1
	ld (077ffh),a		;7627   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;762a   ; 0xE9F5 banco puesto en 0x8000
	jp 08000h		;762d   ; b01 j_nombre_hechizo: El dibujo del hechizo elegido
pinta_cifras:		; Las 14 letras del tiempo y la vida, como sprites
	ld ix,0e7abh		;7630   ; 0xE7AB el marcador, en letras
	ld de,07900h		;7634   ; VRAM 0x17900
	di			;7637
	call pon_vram		;7638   ; pon_vram: Prepara la VRAM para escribir en DE
	exx			;763b
	ld b,007h		;763c
pinta_cifras_a:		; Las dos medias
	exx			;763e
	ld a,003h		;763f   ; banco 3
	ld (077ffh),a		;7641   ; 0x77FF mapper: ventana 0x8000
	ld l,(ix+000h)		;7644
	call manda_letra		;7647   ; manda_letra: Los 8 bytes de la letra L
	ld a,003h		;764a   ; banco 3
	ld (077ffh),a		;764c   ; 0x77FF mapper: ventana 0x8000
	ld l,(ix+007h)		;764f
	call manda_letra		;7652   ; manda_letra: Los 8 bytes de la letra L
	inc ix		;7655
	exx			;7657
	djnz pinta_cifras_a		;7658   ; pinta_cifras_a: Las dos medias
	ei			;765a
	ret			;765b
manda_letra:		; Los 8 bytes de la letra L
	ld h,000h		;765c
	add hl,hl			;765e   ; x2
	add hl,hl			;765f   ; x4
	add hl,hl			;7660   ; x8
	ld de,0b280h		;7661
	add hl,de			;7664   ; las letras estan en b0B:B280
	ld a,00bh		;7665   ; banco b
	ld (077ffh),a		;7667   ; 0x77FF mapper: ventana 0x8000
	outi		;766a
	outi		;766c
	outi		;766e
	outi		;7670
	outi		;7672
	outi		;7674
	outi		;7676
	outi		;7678
	ret			;767a
pinta_nombre_piso:		; Las 16 letras del piso
	ld hl,(0e300h)		;767b   ; 0xE300 piso
	ld h,000h		;767e
	add hl,hl			;7680   ; x2
	add hl,hl			;7681   ; x4
	add hl,hl			;7682   ; x8
	add hl,hl			;7683   ; x16
	ld de,08ce2h		;7684
	add hl,de			;7687
	push hl			;7688
	pop ix		;7689
	ld de,07800h		;768b   ; VRAM 0x17800
	di			;768e
	call pon_vram		;768f   ; pon_vram: Prepara la VRAM para escribir en DE
	ld b,010h		;7692
pinta_nombre_a:		; Una
	push bc			;7694
	ld a,003h		;7695   ; banco 3
	ld (077ffh),a		;7697   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;769a   ; 0xE9F5 banco puesto en 0x8000
	ld l,(ix+000h)		;769d
	ld h,000h		;76a0
	add hl,hl			;76a2   ; x2
	add hl,hl			;76a3   ; x4
	add hl,hl			;76a4   ; x8
	ld de,0b280h		;76a5
	add hl,de			;76a8
	ld a,00bh		;76a9   ; banco b
	ld (077ffh),a		;76ab   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;76ae   ; 0xE9F5 banco puesto en 0x8000
	ld b,008h		;76b1
	otir		;76b3
	xor a			;76b5   ; y su mitad de abajo, vacia
	ld b,008h		;76b6
pinta_nombre_b:		; Un cero
	out (c),a		;76b8
	djnz pinta_nombre_b		;76ba   ; pinta_nombre_b: Un cero
	inc ix		;76bc
	pop bc			;76be
	djnz pinta_nombre_a		;76bf   ; pinta_nombre_a: Una
	ei			;76c1
	ret			;76c2
prepara_sprites:		; Colores, tabla y dibujos de los sprites del pie
	di			;76c3
	ld de,07400h		;76c4   ; VRAM 0x17400
	call pon_vram		;76c7   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,02fh		;76ca   ; los ocho del nombre
	ld b,080h		;76cc
colores_a:		; Un color
	out (c),a		;76ce
	djnz colores_a		;76d0   ; colores_a: Un color
	ld l,025h		;76d2
	ld h,022h		;76d4
	ld e,004h		;76d6
colores_b:		; Cuatro de dos colores
	ld b,008h		;76d8
colores_c:		; Ocho lineas
	out (c),l		;76da
	djnz colores_c		;76dc   ; colores_c: Ocho lineas
	ld b,008h		;76de
colores_d:		; Y otras ocho
	out (c),h		;76e0
	djnz colores_d		;76e2   ; colores_d: Y otras ocho
	dec e			;76e4
	jp nz,colores_b		;76e5   ; colores_b: Cuatro de dos colores
	ld a,027h		;76e8
	ld b,080h		;76ea
colores_e:		; Los del hechizo
	out (c),a		;76ec
	djnz colores_e		;76ee   ; colores_e: Los del hechizo
	ld a,023h		;76f0   ; color 23
	ld b,010h		;76f2   ; 16 lineas
colores_f:		; Uno mas
	out (c),a		;76f4
	djnz colores_f		;76f6   ; colores_f: Uno mas
	ld a,028h		;76f8
	ld b,0b0h		;76fa
colores_g:		; Los 11 de los hechizos
	out (c),a		;76fc
	djnz colores_g		;76fe   ; colores_g: Los 11 de los hechizos
	ld hl,0e72bh		;7700   ; 0xE72B tabla de sprites del marcador
	ld e,004h		;7703   ; Y = 4: el nombre del piso
	ld a,040h		;7705
	ld d,000h		;7707
	ld b,008h		;7709
	call fila_de_sprites		;770b   ; fila_de_sprites: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,0ach		;770e   ; Y = 0xAC: tiempo y vida
	ld a,0c4h		;7710
	ld b,004h		;7712
	call fila_de_sprites		;7714   ; fila_de_sprites: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,09ch		;7717   ; Y = 0x9C: el hechizo
	ld a,040h		;7719
	ld b,008h		;771b
	call fila_de_sprites		;771d   ; fila_de_sprites: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,0c1h		;7720   ; Y = 0xC1: el cursor
	ld a,004h		;7722
	ld b,001h		;7724
	call fila_de_sprites		;7726   ; fila_de_sprites: B sprites a la altura E, desde X = A, de 16 en 16
	ld de,07600h		;7729   ; VRAM 0x17600
	call pon_vram		;772c   ; pon_vram: Prepara la VRAM para escribir en DE
	ld hl,0e72bh		;772f   ; 0xE72B tabla de sprites del marcador
	ld b,054h		;7732   ; 21 sprites
	otir		;7734
	ld a,0c8h		;7736
	ld b,02ch		;7738
colores_h:		; Y 11 fuera de la vista
	out (c),a		;773a
	djnz colores_h		;773c   ; colores_h: Y 11 fuera de la vista
	ld ix,077c1h		;773e   ; los dibujos de los hechizos que siempre estan
	ld de,07aa0h		;7742   ; VRAM 0x17AA0
	call pon_vram		;7745   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,00ah		;7748   ; banco a
	ld (077ffh),a		;774a   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;774d   ; 0xE9F5 banco puesto en 0x8000
colores_i:		; Ocho bytes de cada uno
	ld l,(ix+000h)		;7750
	ld h,(ix+001h)		;7753
	ld a,l			;7756   ; ¿HL = 0?
	or h			;7757
	jr z,colores_fin		;7758   ; colores_fin: Listo
	add hl,hl			;775a   ; x2
	add hl,hl			;775b   ; x4
	add hl,hl			;775c   ; x8
	ld de,09a80h		;775d
	add hl,de			;7760
	outi		;7761
	outi		;7763
	outi		;7765
	outi		;7767
	outi		;7769
	outi		;776b
	outi		;776d
	outi		;776f
	inc ix		;7771   ; al siguiente
	inc ix		;7773
	jp colores_i		;7775   ; colores_i: Ocho bytes de cada uno
colores_fin:		; Listo
	ei			;7778
	ret			;7779
fila_de_sprites:		; B sprites a la altura E, desde X = A, de 16 en 16
	ld (hl),e			;777a
	inc hl			;777b   ; Y
	ld (hl),a			;777c
	inc hl			;777d   ; X
	ld (hl),d			;777e
	inc hl			;777f   ; dibujo
	inc hl			;7780   ; el cuarto byte no se toca
	add a,010h		;7781   ; 16 puntos mas alla
	inc d			;7783
	inc d			;7784
	inc d			;7785
	inc d			;7786
	djnz fila_de_sprites		;7787   ; fila_de_sprites: B sprites a la altura E, desde X = A, de 16 en 16
	ret			;7789
pon_vram:		; Prepara la VRAM para escribir en DE (+ 0x10000 no: DE son los 16 bits)
	ld c,099h		;778a   ; el puerto de control del VDP
	ld a,d			;778c   ; los dos bits altos de la direccion
	rlca			;778d
	rlca			;778e
	and 003h		;778f
	out (099h),a		;7791
	ld a,08eh		;7793   ; R#14
	out (099h),a		;7795
	out (c),e		;7797   ; la baja
	res 7,d		;7799
	set 6,d		;779b   ; para escribir
	out (c),d		;779d   ; y la alta
	dec c			;779f   ; queda el puerto de datos
	ret			;77a0

; ----------------------------------------------------------------------
; DATOS CURSOR: Dibujo del cursor del menu: 32 bytes de un sprite de 16 x 16
;   0x77a1..0x77c1  (32 bytes)
DATA_CURSOR:
	defb 000h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,000h	; 77a1  ................
	defb 000h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,000h	; 77b1  ................

; ----------------------------------------------------------------------
; DATOS SPRITES_FIJOS: Casillas de b0A de los dibujos que siempre estan
;   cargados; un 0 al final
;   0x77c1..0x780b  (74 bytes)
DATA_SPRITES_FIJOS:
	defw 00150h,00152h,00151h,00153h,00154h,00156h,00155h,00157h	; 77c1
	defw 00158h,0015ah,00159h,0015bh,0015ch,0015eh,0015dh,0015fh	; 77d1
	defw 00160h,00162h,00161h,00163h,00164h,00166h,00165h,00167h	; 77e1
	defw 00168h,0016ah,00169h,0016bh,0016ch,0016eh,0016dh,0016fh	; 77f1
	defw 0019ch,0019eh,0019dh,0019fh,00000h	; 7801

; ======================================================================
; CODIGO 0x780b..0x7d0f  (1284 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PUERTAS =====
; ----------------------------------------------------------------------
abre_puertas:		; Ki con sus llaves, y Gil con las suyas
	ld iy,0e426h		;780b   ; 0xE426 Ki: vive
	ld de,0eb6fh		;780f   ; 0xEB6F llaves de Ki (8)
	call abre_puerta		;7812   ; abre_puerta: ¿Hay una puerta aqui y se tiene su llave?
	ld iy,0e446h		;7815   ; 0xE446 Gil: vive
	ld de,0eb77h		;7819   ; 0xEB77 llaves de Gil (8)
abre_puerta:		; ¿Hay una puerta aqui y se tiene su llave?
	push de			;781c
	call busca_puerta		;781d   ; busca_puerta: A = la clase de la puerta en que esta IY, IX = la puerta
	pop de			;7820
	ret nc			;7821
	ld a,(ix+002h)		;7822   ; +0x02 clase de puerta
	sub 018h		;7825   ; 0x18 a 0x1F: con cerradura
	ret c			;7827
	ld l,a			;7828
	ld h,000h		;7829
	add hl,de			;782b
	ld a,(hl)			;782c
	or a			;782d
	ret z			;782e
	ld (hl),000h		;782f   ; la llave se gasta
	ld a,009h		;7831   ; efecto 0x9
	ld (0ed02h),a		;7833   ; 0xED02 efecto que se pide
	ld h,(ix+001h)		;7836   ; +0x01 Y / 2
	ld l,000h		;7839
	ld c,(ix+000h)		;783b   ; +0x00 X / 2
	ld b,l			;783e
	sla c		;783f   ; cada unidad son dos casillas
	add hl,bc			;7841
	ld bc,0c000h		;7842
	add hl,bc			;7845
	ld (hl),03ch		;7846   ; el dibujo de la puerta abierta, 4 x 4
	inc hl			;7848
	ld (hl),03dh		;7849
	inc hl			;784b
	ld (hl),03fh		;784c
	inc hl			;784e
	ld (hl),040h		;784f
	ld bc,0007dh		;7851
	add hl,bc			;7854
	ld (hl),03eh		;7855
	inc hl			;7857
	ld (hl),05eh		;7858
	inc hl			;785a
	ld (hl),05eh		;785b
	inc hl			;785d
	ld (hl),041h		;785e
	ld bc,0007dh		;7860
	add hl,bc			;7863
	ld (hl),042h		;7864
	inc hl			;7866
	ld (hl),043h		;7867
	inc hl			;7869
	ld (hl),046h		;786a
	inc hl			;786c
	ld (hl),047h		;786d
	ld bc,0007dh		;786f
	add hl,bc			;7872
	ld (hl),044h		;7873
	inc hl			;7875
	ld (hl),045h		;7876
	inc hl			;7878
	ld (hl),048h		;7879
	inc hl			;787b
	ld (hl),049h		;787c
	ld e,(ix+000h)		;787e   ; +0x00 X / 2
	ld d,(ix+001h)		;7881   ; +0x01 Y / 2
	sla e		;7884
	sla d		;7886
	call en_ventana_de		;7888   ; en_ventana_de: Casilla E, D
	ld l,b			;788b
	ld h,000h		;788c
	ld b,h			;788e   ; la parte que se ve, por pintar
	add hl,hl			;788f   ; x2
	add hl,hl			;7890   ; x4
	add hl,hl			;7891   ; x8
	add hl,hl			;7892   ; x16
	add hl,hl			;7893   ; x32
	add hl,bc			;7894
	ld bc,0e000h		;7895
	add hl,bc			;7898
	ld c,004h		;7899
abre_puerta_a:		; Una fila
	ld b,004h		;789b
abre_puerta_b:		; Una casilla
	ld (hl),001h		;789d
	inc hl			;789f
	djnz abre_puerta_b		;78a0   ; abre_puerta_b: Una casilla
	ld de,0001ch		;78a2
	add hl,de			;78a5
	dec c			;78a6
	jr nz,abre_puerta_a		;78a7   ; abre_puerta_a: Una fila
	ld a,(ix+002h)		;78a9   ; +0x02 clase de puerta
	sub 018h		;78ac
	ld l,a			;78ae
	ld h,000h		;78af
	ld de,0e8c9h		;78b1   ; 0xE8C9 puertas abiertas (8)
	add hl,de			;78b4
	ld (hl),001h		;78b5   ; abierta
	ret			;78b7
entra_puerta:		; Si los dos estan en la misma puerta abierta, o uno en una trampa, se va del piso
	ld iy,0e426h		;78b8   ; 0xE426 Ki: vive
	call busca_puerta		;78bc   ; la de Ki
	push ix		;78bf
	ex af,af'			;78c1
	ld iy,0e446h		;78c2   ; 0xE446 Gil: vive
	call busca_puerta		;78c6   ; la de Gil
	pop hl			;78c9
	cp 03dh		;78ca   ; 0x3D: una trampa
	jr z,cae_trampa		;78cc   ; cae_trampa: A = 0x3D
	push hl			;78ce
	pop ix		;78cf
	ld l,a			;78d1
	ex af,af'			;78d2
	cp 03dh		;78d3
	jr z,cae_trampa		;78d5   ; cae_trampa: A = 0x3D
	cp l			;78d7
	ret nz			;78d8
	or l			;78d9
	ret z			;78da   ; ninguna
	jr entra_puerta_a		;78db   ; entra_puerta_a: ¿Esta abierta?
cae_trampa:		; A = 0x3D
	ld a,001h		;78dd
	ld (0f017h),a		;78df   ; 0xF017 ha caido por una trampa
entra_puerta_a:		; ¿Esta abierta?
	ld a,(0f017h)		;78e2   ; 0xF017 ha caido por una trampa
	or a			;78e5
	jr nz,entra_puerta_c		;78e6   ; entra_puerta_c: La musica de la puerta, y dentro
	ld a,(ix+002h)		;78e8   ; +0x02 clase de puerta
	sub 018h		;78eb
	cp 008h		;78ed
	jr nc,entra_puerta_b		;78ef   ; entra_puerta_b: Gil se pone detras de Ki y suben los dos
	ld l,a			;78f1
	ld h,000h		;78f2
	ld de,0e8c9h		;78f4   ; 0xE8C9 puertas abiertas (8)
	add hl,de			;78f7
	ld a,(hl)			;78f8
	or a			;78f9
	ret z			;78fa
entra_puerta_b:		; Gil se pone detras de Ki y suben los dos
	xor a			;78fb
	ld (0ea24h),a		;78fc   ; 0xEA24 Metamorphose
	ld a,007h		;78ff   ; rumbo 7: hasta estar delante
	ld (0e718h),a		;7901   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;7904   ; 0xE719 rumbo del mando de Gil
	ld a,00ah		;7907   ; banco a
	di			;7909
	ld (077ffh),a		;790a   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;790d   ; 0xE9F5 banco puesto en 0x8000
	ei			;7910
	ld a,(ix+000h)		;7911   ; +0x00 X / 2
	add a,a			;7914   ; x2
	ld e,a			;7915
	ld hl,0e427h		;7916   ; 0xE427 Ki: X, en casillas
	cp (hl)			;7919
	push af			;791a
	ld a,e			;791b
	ld b,002h		;791c
	call suma_x		;791e   ; suma_x: A + B, en 128 columnas
	ld (0e447h),a		;7921   ; 0xE447 Gil: X, en casillas (0 a 127)
	pop af			;7924
	jr z,entra_puerta_c		;7925   ; entra_puerta_c: La musica de la puerta, y dentro
	push ix		;7927
	call espera_paso		;7929   ; espera_paso: Un paso, cuando se haya visto el anterior
	pop ix		;792c
	jr entra_puerta_b		;792e   ; entra_puerta_b: Gil se pone detras de Ki y suben los dos
entra_puerta_c:		; La musica de la puerta, y dentro
	push ix		;7930
	ld a,009h		;7932   ; musica 9
	ld (0e444h),a		;7934   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	call toca_musica		;7937   ; toca_musica: Empieza la musica A
	xor a			;793a
	ld (0e718h),a		;793b   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;793e   ; 0xE719 rumbo del mando de Gil
	ld a,0ffh		;7941
	ld (0e717h),a		;7943   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	call espera_paso		;7946   ; un paso quietos
	ld a,001h		;7949
	ld (0e718h),a		;794b   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;794e   ; y uno hacia arriba
	ld (0e8c8h),a		;7951   ; 0xE8C8 saliendo del piso
	call espera_paso		;7954   ; espera_paso: Un paso, cuando se haya visto el anterior
	ld a,00ah		;7957   ; banco a
	di			;7959
	ld (077ffh),a		;795a   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;795d   ; 0xE9F5 banco puesto en 0x8000
	ei			;7960
	pop ix		;7961
	ld a,(ix+002h)		;7963   ; +0x02 clase de puerta
	push ix		;7966
	sub 018h		;7968
	cp 008h		;796a
	jp nc,entra_puerta_f		;796c   ; entra_puerta_f: Los dos fuera
	ld hl,(0e427h)		;796f   ; 0xE427 Ki: X, en casillas
	ld c,l			;7972
	ld l,000h		;7973
	ld b,l			;7975
	srl h		;7976   ; HL un bit a la derecha...
	rr l		;7978
	add hl,bc			;797a
	ld bc,0c000h		;797b
	add hl,bc			;797e
	ld a,002h		;797f   ; banco 2
	di			;7981   ; la puerta se cierra detras
	ld (077ffh),a		;7982   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;7985   ; 0xE9F5 banco puesto en 0x8000
	ei			;7988
	ld a,02ah		;7989
	call 0a9ebh		;798b   ; b02 w_puerta_cierra: Y cerrada
	ld de,(0e427h)		;798e   ; 0xE427 Ki: X, en casillas
	call en_ventana_de		;7992   ; en_ventana_de: Casilla E, D
	ld l,b			;7995
	ld h,000h		;7996
	ld b,h			;7998
	add hl,hl			;7999   ; x2
	add hl,hl			;799a   ; x4
	add hl,hl			;799b   ; x8
	add hl,hl			;799c   ; x16
	add hl,hl			;799d   ; x32
	add hl,bc			;799e
	ld bc,0e000h		;799f
	add hl,bc			;79a2
	ld c,004h		;79a3
entra_puerta_d:		; Una fila
	ld b,004h		;79a5
entra_puerta_e:		; Una casilla
	ld (hl),001h		;79a7
	inc hl			;79a9
	djnz entra_puerta_e		;79aa   ; entra_puerta_e: Una casilla
	ld de,0001ch		;79ac
	add hl,de			;79af
	dec c			;79b0
	jr nz,entra_puerta_d		;79b1   ; entra_puerta_d: Una fila
entra_puerta_f:		; Los dos fuera; el piso guarda su tiempo mas 10
	xor a			;79b3
	ld (0e426h),a		;79b4   ; 0xE426 Ki: vive
	ld (0e446h),a		;79b7   ; 0xE446 Gil: vive
	ld (0e8c8h),a		;79ba   ; 0xE8C8 saliendo del piso
	ld (0e718h),a		;79bd   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;79c0   ; 0xE719 rumbo del mando de Gil
	call quita_hechizos		;79c3   ; quita_hechizos: Los ocho sprites y sus fichas, fuera
	call espera_paso		;79c6   ; espera_paso: Un paso, cuando se haya visto el anterior
	call espera_paso		;79c9   ; espera_paso: Un paso, cuando se haya visto el anterior
	call espera_paso		;79cc   ; espera_paso: Un paso, cuando se haya visto el anterior
	ld a,(0e9ffh)		;79cf   ; 10 en BCD
	ld bc,00010h		;79d2
	add a,c			;79d5
	daa			;79d6   ; en BCD
	ld e,a			;79d7
	ld a,(0e9feh)		;79d8   ; 0xE9FE tiempo que queda (BCD, alto)
	adc a,b			;79db
	daa			;79dc   ; en BCD
	ld d,a			;79dd
	ld hl,00120h		;79de   ; como mucho, 120
	or a			;79e1   ; sin acarreo
	sbc hl,de		;79e2
	jr nc,entra_puerta_g		;79e4   ; entra_puerta_g: Guardado
	ld de,00120h		;79e6
entra_puerta_g:		; Guardado
	ld hl,(0e300h)		;79e9   ; 0xE300 piso
	ld h,000h		;79ec
	add hl,hl			;79ee   ; x2
	ld bc,0e304h		;79ef   ; 0xE304 tiempo de cada piso (128 x 2, BCD)
	add hl,bc			;79f2
	ld (hl),d			;79f3
	inc hl			;79f4
	ld (hl),e			;79f5
	ld hl,(0e453h)		;79f6   ; 0xE453 vida de Gil (BCD, alto)
	ld a,l			;79f9   ; con menos de 8 de vida
	or a			;79fa
	jr nz,entra_puerta_i		;79fb   ; entra_puerta_i: Y al piso nuevo
	ld a,h			;79fd
	cp 008h		;79fe
	jr nc,entra_puerta_i		;7a00   ; entra_puerta_i: Y al piso nuevo
	add a,005h		;7a02   ; se reponen 5
	cp 009h		;7a04
	jr c,entra_puerta_h		;7a06   ; entra_puerta_h: Hasta 8
	ld a,008h		;7a08
entra_puerta_h:		; Hasta 8
	ld (0e454h),a		;7a0a   ; 0xE454 vida de Gil (BCD, bajo)
entra_puerta_i:		; Y al piso nuevo
	ld hl,00005h		;7a0d   ; 0.5 vueltas
	call espera		;7a10   ; espera: HL vueltas de 0x10000 menos
	xor a			;7a13
	ld (0e444h),a		;7a14   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	pop ix		;7a17
	ld sp,0f010h		;7a19
	jp cruza_puerta		;7a1c   ; cruza_puerta: IX apunta a la puerta
espera_paso:		; Un paso, cuando se haya visto el anterior
	ld a,(0e71ah)		;7a1f   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;7a22
	jr nz,espera_paso		;7a23   ; espera_paso: Un paso, cuando se haya visto el anterior
	jp paso		;7a25   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
busca_puerta:		; A = la clase de la puerta en que esta IY, IX = la puerta; 0 si ninguna
	ld a,00ah		;7a28   ; banco a
	di			;7a2a
	ld (077ffh),a		;7a2b   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;7a2e   ; 0xE9F5 banco puesto en 0x8000
	ei			;7a31
	ld e,(iy+001h)		;7a32   ; +0x01 X, en casillas (0 a 127)
	ld d,(iy+002h)		;7a35   ; +0x02 Y, en casillas (0 a 63)
	ld hl,(0e300h)		;7a38   ; 0xE300 piso
	ld h,000h		;7a3b
	add hl,hl			;7a3d   ; x2
	ld bc,0b320h		;7a3e
	add hl,bc			;7a41
	ld c,(hl)			;7a42
	inc hl			;7a43
	ld b,(hl)			;7a44
	push bc			;7a45
	pop ix		;7a46
busca_puerta_a:		; 6 bytes por puerta; 0xFF acaba
	ld a,(ix+000h)		;7a48   ; +0x00 X / 2
	inc a			;7a4b
	or a			;7a4c
	ret z			;7a4d
	ld a,(ix+001h)		;7a4e   ; +0x01 Y / 2
	add a,a			;7a51   ; x2
	inc a			;7a52   ; la fila de delante
	sub d			;7a53
	jr nz,busca_puerta_b		;7a54   ; busca_puerta_b: La siguiente
	ld a,(ix+000h)		;7a56   ; +0x00 X / 2
	add a,a			;7a59   ; x2
	add a,002h		;7a5a
	sub e			;7a5c
	cp 003h		;7a5d   ; tres columnas de margen
	ld a,(ix+002h)		;7a5f   ; +0x02 clase de puerta
	ret c			;7a62
busca_puerta_b:		; La siguiente
	ld bc,00006h		;7a63
	add ix,bc		;7a66
	jr busca_puerta_a		;7a68   ; busca_puerta_a: 6 bytes por puerta

; ----------------------------------------------------------------------
; ===== EL FINAL =====
; ----------------------------------------------------------------------
final:		; Vuelve a pasar por 27 pisos, y el fin
	ld hl,0e466h		;7a6a   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,0e467h		;7a6d   ; 0xE467 X del primer enemigo
	ld bc,0029fh		;7a70   ; los 21 enemigos
	ld (hl),000h		;7a73
	ldir		;7a75
	ld a,001h		;7a77
	ld (0eb86h),a		;7a79   ; 0xEB86 es el final
	ld a,001h		;7a7c   ; banco 1
	di			;7a7e
	ld (077ffh),a		;7a7f   ; 0x77FF mapper: ventana 0x8000
	call 08051h		;7a82   ; los dibujos de los bichos
	ei			;7a85
	ld ix,0ea4ah		;7a86   ; 0xEA4A los cuatro bichos del piso 0x64
	ld de,00020h		;7a8a
	ld a,00eh		;7a8d
	ld bc,00401h		;7a8f
final_figuras:		; Cuatro bichos
	ld (ix+001h),a		;7a92   ; +0x01 X, en casillas (0 a 127)
	ld (ix+002h),009h		;7a95   ; +0x02 Y, en casillas (0 a 63)
	ld (ix+008h),c		;7a99   ; +0x08 vida, BCD alto
	add a,006h		;7a9c
	add ix,de		;7a9e
	inc c			;7aa0
	djnz final_figuras		;7aa1   ; final_figuras: Cuatro bichos
	ld a,008h		;7aa3   ; musica 8
	call toca_musica		;7aa5   ; toca_musica: Empieza la musica A
	ld b,014h		;7aa8   ; veinte pasos
	call final_pasos		;7aaa   ; final_pasos: B pasos
	ld hl,00006h		;7aad   ; 0.6 vueltas
	call espera		;7ab0   ; espera: HL vueltas de 0x10000 menos
	di			;7ab3
	call carga_casillas		;7ab4   ; carga_casillas: Las casillas del piso a la fila 0xC0 de la VRAM
	ei			;7ab7
	ld a,006h		;7ab8   ; musica 6
	call toca_musica		;7aba   ; toca_musica: Empieza la musica A
	ld ix,07d0fh		;7abd   ; la lista de escenas
final_escena:		; Piso, sitio de los dos y rumbo
	xor a			;7ac1
	ld (0e716h),a		;7ac2   ; 0xE716 ya se ha puesto el primer adorno
	ld a,(ix+000h)		;7ac5   ; +0x00 piso
	cp 0ffh		;7ac8
	jp z,final_fin		;7aca   ; final_fin: Pantalla de fin
	ld (0e300h),a		;7acd   ; 0xE300 piso
	ld a,(ix+001h)		;7ad0   ; +0x01 X de Ki
	ld (0e427h),a		;7ad3   ; 0xE427 Ki: X, en casillas
	ld b,00fh		;7ad6
	call resta_x		;7ad8   ; resta_x: A - B, en 128 columnas
	ld (0e706h),a		;7adb   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;7ade   ; +0x02 Y de Ki
	ld (0e428h),a		;7ae1   ; 0xE428 Ki: Y, en casillas
	ld b,00ah		;7ae4
	call resta_y		;7ae6   ; resta_y: A - B, en 64 filas
	ld (0e707h),a		;7ae9   ; 0xE707 ventana: Y, en casillas
	ld a,(ix+003h)		;7aec   ; +0x03 X de Gil
	ld (0e447h),a		;7aef   ; 0xE447 Gil: X, en casillas (0 a 127)
	ld a,(ix+004h)		;7af2   ; +0x04 Y de Gil
	ld (0e448h),a		;7af5   ; 0xE448 Gil: Y, en casillas (0 a 63)
	ld a,(ix+005h)		;7af8   ; +0x05 rumbo de los dos
	ld (0e718h),a		;7afb   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;7afe   ; 0xE719 rumbo del mando de Gil
	push ix		;7b01
	ld a,(ix+000h)		;7b03   ; +0x00 piso
	cp 051h		;7b06   ; en el 0x51 cambia la musica
	jr nz,final_adorno		;7b08   ; final_adorno: Las casillas de su adorno
	ld a,006h		;7b0a   ; musica 6
	call toca_musica		;7b0c   ; toca_musica: Empieza la musica A
final_adorno:		; Las casillas de su adorno
	ld hl,000f8h		;7b0f
	ld (0e709h),hl		;7b12   ; 0xE709 orden del VDP: X de origen
	ld hl,000d0h		;7b15
	ld (0e70bh),hl		;7b18   ; 0xE70B Y de origen
	ld hl,00008h		;7b1b
	ld (0e70dh),hl		;7b1e   ; 0xE70D X de destino
	ld (0e70fh),hl		;7b21   ; 0xE70F Y de destino
	ld a,003h		;7b24   ; banco 3
	di			;7b26
	ld (077ffh),a		;7b27   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;7b2a   ; 0xE9F5 banco puesto en 0x8000
	ei			;7b2d
	ld hl,(0e300h)		;7b2e   ; 0xE300 piso
	ld h,000h		;7b31
	add hl,hl			;7b33   ; x2
	ld de,080a0h		;7b34
	add hl,de			;7b37
	ld e,(hl)			;7b38
	inc hl			;7b39
	ld d,(hl)			;7b3a
final_adorno_a:		; El primer objeto que lo sea
	inc de			;7b3b   ; los dos primeros bytes son X e Y
	inc de			;7b3c
	ld a,(de)			;7b3d
	and 07fh		;7b3e   ; el bit 7 no cuenta
	cp 047h		;7b40   ; el cofre no
	jr z,final_adorno_b		;7b42   ; final_adorno_b: No es
	sub 02fh		;7b44   ; de 0x2F en adelante, adornos
	jr nc,final_adorno_c		;7b46   ; final_adorno_c: Como en 0x4BB3
final_adorno_b:		; No es
	inc de			;7b48
	jr final_adorno_a		;7b49   ; final_adorno_a: El primer objeto que lo sea
final_adorno_c:		; Como en 0x4BB3
	cp 00ah		;7b4b
	ld de,0ac00h		;7b4d   ; b04:AC00
	ld c,004h		;7b50
	jr c,final_adorno_d		;7b52   ; final_adorno_d: Su sitio
	sub 00ah		;7b54
	ld de,08000h		;7b56   ; b05:8000
	ld c,005h		;7b59
final_adorno_d:		; Su sitio
	ld h,a			;7b5b
	ld l,000h		;7b5c
	add hl,hl			;7b5e   ; x2
	add hl,de			;7b5f
	ld a,c			;7b60
	di			;7b61
	ld (077ffh),a		;7b62   ; 0x77FF mapper: ventana 0x8000
	ld (0e9f5h),a		;7b65   ; 0xE9F5 banco puesto en 0x8000
	ei			;7b68
	ex de,hl			;7b69
	ld b,001h		;7b6a
	call final_casillas		;7b6c   ; final_casillas: Como manda_casillas, soltando la interrupcion entre una y otra
	call fila_siguiente		;7b6f   ; fila_siguiente: 8 puntos mas abajo, X = 0
	ld b,01fh		;7b72
	call final_casillas		;7b74   ; final_casillas: Como manda_casillas, soltando la interrupcion entre una y otra
	call monta_mapa		;7b77   ; el mapa
	call final_fondo		;7b7a   ; el fondo
	ld a,002h		;7b7d   ; banco 2
	di			;7b7f
	ld (077ffh),a		;7b80   ; 0x77FF mapper: ventana 0x8000
	call 0a9f4h		;7b83   ; b02 w_color_muro: El color del muro
	ei			;7b86
	call pinta_nombre_piso		;7b87   ; su nombre
	ld b,003h		;7b8a   ; tres pasos andando
	call final_pasos		;7b8c   ; final_pasos: B pasos
	xor a			;7b8f
	ld (0e718h),a		;7b90   ; 0xE718 rumbo del mando de Ki
	ld (0e719h),a		;7b93   ; 0xE719 rumbo del mando de Gil
	ld b,007h		;7b96   ; y siete quietos
	call final_pasos		;7b98   ; final_pasos: B pasos
	ld hl,04000h		;7b9b
final_espera:		; Un rato
	dec hl			;7b9e
	ld a,h			;7b9f   ; ¿HL = 0?
	or l			;7ba0
	jr nz,final_espera		;7ba1   ; final_espera: Un rato
	pop ix		;7ba3
	ld de,00006h		;7ba5   ; 6 bytes por escena
	add ix,de		;7ba8
	jp final_escena		;7baa   ; final_escena: Piso, sitio de los dos y rumbo
final_fin:		; Pantalla de fin: Ki, Gil y los dibujos de arriba
	ld hl,00007h		;7bad   ; 0.7 vueltas
	call espera		;7bb0   ; espera: HL vueltas de 0x10000 menos
	ld a,001h		;7bb3
	ld (0e708h),a		;7bb5   ; 0xE708 pagina que se ve (0 o 1)
	ld a,0c9h		;7bb8   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;7bba   ; 0xFD9F H.TIMI
	ld de,07600h		;7bbd   ; VRAM 0x17600
	di			;7bc0
	call pon_vram		;7bc1   ; pon_vram: Prepara la VRAM para escribir en DE
	ld a,0d8h		;7bc4   ; Y = 0xD8: fuera de la vista
	out (c),a		;7bc6
	call borra_paginas		;7bc8   ; borra_paginas: Las paginas 0 y 1, a cero
	ld hl,0c000h		;7bcb
	ld de,0c001h		;7bce   ; el mapa, todo de la casilla 0x5E
	ld bc,01fffh		;7bd1
	ld (hl),05eh		;7bd4
	ldir		;7bd6
	ld hl,00000h		;7bd8
	ld (0e706h),hl		;7bdb   ; 0xE706 ventana: X, en casillas
	ld a,001h		;7bde
	ld (0e426h),a		;7be0   ; 0xE426 Ki: vive
	ld (0e446h),a		;7be3   ; 0xE446 Gil: vive
	ld hl,00a0fh		;7be6
	ld (0e427h),hl		;7be9   ; 0xE427 Ki: X, en casillas
	ld a,005h		;7bec
	ld (0e42bh),a		;7bee   ; 0xE42B Ki: rumbo
	ld (0e44bh),a		;7bf1   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld a,041h		;7bf4
	ld (0e431h),a		;7bf6   ; 0xE431 clase de Ki (0x41)
	inc a			;7bf9
	ld (0e451h),a		;7bfa   ; 0xE451 clase de Gil (0x42)
	ld hl,00a11h		;7bfd
	ld (0e447h),hl		;7c00   ; 0xE447 Gil: X, en casillas (0 a 127)
	call paso		;7c03   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	ld ix,07db2h		;7c06   ; los 22 dibujos
	ld a,00bh		;7c0a   ; banco b
	di			;7c0c
	ld (077ffh),a		;7c0d   ; 0x77FF mapper: ventana 0x8000
	ld hl,00050h		;7c10
	ld (0e709h),hl		;7c13   ; 0xE709 orden del VDP: X de origen
	ld hl,00000h		;7c16
	ld (0e70bh),hl		;7c19   ; 0xE70B Y de origen
	ld hl,00010h		;7c1c
	ld (0e70dh),hl		;7c1f   ; 0xE70D X de destino
	ld (0e70fh),hl		;7c22   ; 0xE70F Y de destino
	ld b,006h		;7c25
	call final_dibujos		;7c27   ; final_dibujos: B dibujos de 16 x 16
	call final_dibujos_b		;7c2a   ; final_dibujos_b: La fila de abajo
	ld b,002h		;7c2d
final_fin_a:		; Dos filas de ocho
	push bc			;7c2f
	ld hl,00040h		;7c30
	ld (0e709h),hl		;7c33   ; 0xE709 orden del VDP: X de origen
	ld b,008h		;7c36
	call final_dibujos		;7c38   ; final_dibujos: B dibujos de 16 x 16
	call final_dibujos_b		;7c3b   ; final_dibujos_b: La fila de abajo
	pop bc			;7c3e
	djnz final_fin_a		;7c3f   ; final_fin_a: Dos filas de ocho
	ld a,01fh		;7c41
	ld b,002h		;7c43   ; R#2
	call wrtvdp		;7c45   ; wrtvdp: A al registro B
	ld a,002h		;7c48   ; banco 2
	ld (077ffh),a		;7c4a   ; 0x77FF mapper: ventana 0x8000
	call 0a9d6h		;7c4d   ; los puntos
	ld hl,00014h		;7c50   ; 0.20 vueltas
	call espera		;7c53   ; espera: HL vueltas de 0x10000 menos
	call 0aa0ch		;7c56   ; GAME OVER
	ld a,0c3h		;7c59   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;7c5b   ; 0xFD9F H.TIMI
	ld a,00ch		;7c5e   ; musica 12
	call toca_musica		;7c60   ; toca_musica: Empieza la musica A
	ld hl,00028h		;7c63   ; 0.40 vueltas
	call espera		;7c66   ; espera: HL vueltas de 0x10000 menos
	ld sp,0f010h		;7c69
	jp empieza		;7c6c   ; y a empezar
final_dibujos:		; B dibujos de 16 x 16
	push bc			;7c6f
	ld h,(ix+000h)		;7c70
	ld l,000h		;7c73
	srl h		;7c75   ; HL un bit a la derecha...
	rr l		;7c77
	ld de,0a780h		;7c79
	add hl,de			;7c7c   ; b0B:A780
	ex de,hl			;7c7d
	call manda_dibujo		;7c7e   ; manda_dibujo: DE a la VRAM con una HMMC
	ld hl,(0e709h)		;7c81   ; 0xE709 orden del VDP: X de origen
	ld bc,00010h		;7c84
	add hl,bc			;7c87
	ld (0e709h),hl		;7c88   ; 0xE709 orden del VDP: X de origen
	inc ix		;7c8b
	pop bc			;7c8d
	djnz final_dibujos		;7c8e   ; final_dibujos: B dibujos de 16 x 16
	ret			;7c90
final_dibujos_b:		; La fila de abajo
	ld hl,(0e70bh)		;7c91   ; 0xE70B Y de origen
	ld bc,00010h		;7c94
	add hl,bc			;7c97
	ld (0e70bh),hl		;7c98   ; 0xE70B Y de origen
	ret			;7c9b
final_fondo:		; Las 32 x 24 casillas, con la interrupcion en marcha
	ld a,01fh		;7c9c
	ld b,002h		;7c9e   ; R#2
	di			;7ca0
	call wrtvdp		;7ca1   ; wrtvdp: A al registro B
	ei			;7ca4
	ld hl,00000h		;7ca5
	ld (0e70dh),hl		;7ca8   ; 0xE70D X de destino
	ld (0e70fh),hl		;7cab   ; 0xE70F Y de destino
	ld hl,(0e706h)		;7cae   ; 0xE706 ventana: X, en casillas
	ld b,018h		;7cb1
final_fondo_a:		; Una fila
	push hl			;7cb3
	push bc			;7cb4
	ld b,020h		;7cb5
final_fondo_b:		; Una casilla
	push hl			;7cb7
	call pinta_casilla		;7cb8   ; pinta_casilla: La casilla L, H del mapa, en el sitio de 0xE70D
	ld hl,(0e70dh)		;7cbb   ; 0xE70D X de destino
	ld de,00008h		;7cbe
	add hl,de			;7cc1
	ld (0e70dh),hl		;7cc2   ; 0xE70D X de destino
	pop hl			;7cc5
	inc l			;7cc6
	ld a,l			;7cc7
	cp 080h		;7cc8   ; ¿pasa del borde?
	jr c,final_fondo_c		;7cca   ; final_fondo_c: La siguiente
	ld l,000h		;7ccc   ; da la vuelta: 128 casillas de ancho
final_fondo_c:		; La siguiente
	djnz final_fondo_b		;7cce   ; final_fondo_b: Una casilla
	ld hl,00000h		;7cd0
	ld (0e70dh),hl		;7cd3   ; 0xE70D X de destino
	ld hl,(0e70fh)		;7cd6   ; 0xE70F Y de destino
	ld de,00008h		;7cd9
	add hl,de			;7cdc
	ld (0e70fh),hl		;7cdd   ; 0xE70F Y de destino
	pop bc			;7ce0
	pop hl			;7ce1
	inc h			;7ce2
	ld a,h			;7ce3
	cp 040h		;7ce4   ; ¿pasa del borde?
	jr c,final_fondo_d		;7ce6   ; final_fondo_d: La fila siguiente
	ld h,000h		;7ce8   ; da la vuelta: 64 casillas de alto
final_fondo_d:		; La fila siguiente
	djnz final_fondo_a		;7cea   ; final_fondo_a: Una fila
	ret			;7cec
final_casillas:		; Como manda_casillas, soltando la interrupcion entre una y otra
	push bc			;7ced
	di			;7cee
	call manda_dibujo		;7cef   ; manda_dibujo: DE a la VRAM con una HMMC
	ei			;7cf2
	ld hl,(0e709h)		;7cf3   ; 0xE709 orden del VDP: X de origen
	ld bc,00008h		;7cf6
	add hl,bc			;7cf9
	ld (0e709h),hl		;7cfa   ; 0xE709 orden del VDP: X de origen
	pop bc			;7cfd
	djnz final_casillas		;7cfe   ; final_casillas: Como manda_casillas, soltando la interrupcion entre una y otra
	ret			;7d00
final_pasos:		; B pasos
	push bc			;7d01
final_pasos_a:		; Cuando se haya visto el anterior
	ld a,(0e71ah)		;7d02   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;7d05
	jr nz,final_pasos_a		;7d06   ; final_pasos_a: Cuando se haya visto el anterior
	call paso		;7d08   ; paso: Ki, la ventana, los hechizos, los enemigos, Gil, y el dibujo de todo
	pop bc			;7d0b
	djnz final_pasos		;7d0c   ; final_pasos: B pasos
	ret			;7d0e

; ----------------------------------------------------------------------
; DATOS ESCENAS_FINAL: Las escenas del final: piso, X e Y de Ki, X e Y de Gil,
;   rumbo; un 0xFF acaba
;   0x7d0f..0x7db2  (163 bytes)
DATA_ESCENAS_FINAL:
	defb 001h,012h,021h,011h,023h,007h	; 7d0f
	defb 002h,07ah,02ah,07ch,02ah,001h	; 7d15
	defb 00eh,040h,036h,041h,039h,003h	; 7d1b
	defb 022h,046h,013h,044h,015h,005h	; 7d21
	defb 028h,06ch,00eh,06dh,00fh,003h	; 7d27
	defb 034h,064h,035h,066h,035h,001h	; 7d2d
	defb 035h,00ch,00eh,00eh,00eh,005h	; 7d33
	defb 037h,00dh,00dh,00bh,00ah,007h	; 7d39
	defb 039h,059h,01dh,057h,01ch,003h	; 7d3f
	defb 03bh,03eh,00ah,040h,00ah,001h	; 7d45
	defb 03ch,04eh,007h,04fh,009h,007h	; 7d4b
	defb 043h,02ah,036h,02ch,036h,005h	; 7d51
	defb 04ch,058h,037h,05ah,037h,001h	; 7d57
	defb 050h,057h,03dh,059h,03eh,003h	; 7d5d
	defb 051h,04ch,00ch,04eh,00ch,001h	; 7d63
	defb 053h,03fh,021h,03dh,01eh,003h	; 7d69
	defb 054h,029h,00fh,027h,00dh,001h	; 7d6f
	defb 055h,010h,033h,00dh,031h,007h	; 7d75
	defb 056h,01ch,00eh,01eh,00eh,001h	; 7d7b
	defb 058h,019h,01ch,01dh,01bh,007h	; 7d81
	defb 064h,017h,00dh,019h,00ch,003h	; 7d87
	defb 06ch,048h,03bh,04ah,03bh,001h	; 7d8d
	defb 070h,040h,00ah,042h,00ah,001h	; 7d93
	defb 076h,034h,021h,035h,023h,007h	; 7d99
	defb 07bh,06fh,023h,06eh,021h,003h	; 7d9f
	defb 07dh,06ah,010h,06ch,010h,001h	; 7da5
	defb 07eh,03eh,012h,040h,012h,001h	; 7dab
	defb 0ffh	; 7db1

; ----------------------------------------------------------------------
; DATOS DIBUJOS_FINAL: Los 22 dibujos de la pantalla de fin
;   0x7db2..0x7dc8  (22 bytes)
DATA_DIBUJOS_FINAL:
	defb 001h,002h,003h,004h,005h,006h	; 7db2
	defb 008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 7db8  ........
	defb 010h,011h,012h,013h,014h,015h,007h,000h	; 7dc0  ........

; ----------------------------------------------------------------------
; DATOS LIBRE_00: 0xFF hasta el final del banco
;   0x7dc8..0x8000  (568 bytes)
DATA_LIBRE_00:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7de8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ea8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ec8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ed8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ee8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ef8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff8  ........
