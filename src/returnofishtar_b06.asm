; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 06
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8009  (9 bytes)
; ======================================================================


v_cuadro:		; Un cuadro de musica
	jp suena		;8000   ; suena: Las tres voces de la musica y las dos de los efectos
v_empieza:		; Empezar la musica de 0xEE1B
	jp empieza_musica		;8003   ; empieza_musica: Prepara las voces, limpia el chip y a sonar
v_calla:		; Callar
	jp calla		;8006   ; calla: Volumen a cero y sin fundido

; ----------------------------------------------------------------------
; DATOS CEROS_06: Ceros
;   0x8009..0x801e  (21 bytes)
DATA_CEROS_06:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8009  ................
	defb 000h,000h,000h,000h,000h	; 8019

; ----------------------------------------------------------------------
; DATOS RAM_SONIDO: Lo que se copia a 0xED00 al encender: fichas a cero, nueve
;   registros, instrumentos y las 12 notas (b02:AF8A copia 0x200)
;   0x801e..0x8152  (308 bytes)
DATA_RAM_SONIDO:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 801e  ................
	defb 000h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 802e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,001h,000h	; 803e  ................
	defb 000h,000h,000h,000h,008h,009h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 804e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h	; 805e  ................
	defb 000h,001h,000h,000h,000h,000h,000h,008h,00ah,004h,000h,000h,000h,000h,000h,000h	; 806e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 807e  ................
	defb 006h,000h,000h,000h,001h,000h,000h,000h,000h,000h,008h,00ah,004h,000h,000h,000h	; 808e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 809e  ................
	defb 000h,000h,000h,006h,000h,000h,000h,001h,000h,000h,000h,000h,000h,008h,009h,002h	; 80ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80be  ................
	defb 000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h	; 80de  .............8..
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0c8h,000h,00ah,0ffh,0ffh,0ffh	; 80ee  ................
	defb 0c8h,001h,00ah,0ffh,0ffh,0ffh,0beh,000h,00ah,0ffh,0ffh,0ffh,0beh,001h,00ah,0ffh	; 80fe  ................
	defb 0ffh,0ffh,0aah,000h,0ffh,0ffh,0ffh,0ffh,0beh,00ah,00ah,0ffh,0ffh,0ffh,000h,0ffh	; 810e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,00ah,064h,064h,0ffh,0ffh,001h,00ah,028h,002h,0ffh	; 811e  .......dd....(..
	defb 0f0h,000h,00ah,0ffh,0ffh,0ffh,0c8h,001h,00ah,008h,000h,000h,00eh,0e8h,00eh,012h	; 812e  ................
	defb 00dh,048h,00ch,089h,00bh,0d5h,00bh,02bh,00ah,08ah,009h,0f3h,009h,064h,008h,0ddh	; 813e  .H.....+.....d..
	defb 008h,05eh,007h,0e6h	; 814e

; ----------------------------------------------------------------------
; DATOS SIN_USO_PRIORIDAD: Codigo que nadie llama: pide el efecto H si su
;   prioridad L no es menor que la del que suena (0xED03)
;   0x8152..0x8167  (21 bytes)
DATA_SIN_USO_PRIORIDAD:
	defb 0f5h,03ah,003h,0edh,0bdh,038h,004h,028h,002h,0f1h,0c9h,07dh,032h,003h,0edh,07ch,032h,002h,0edh,0f1h,0c9h	; 8152  .:...8.(...}2..|2....

; ======================================================================
; CODIGO 0x8167..0x8644  (1245 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== UN CUADRO DE MUSICA =====
; ----------------------------------------------------------------------
suena:		; Las tres voces de la musica y las dos de los efectos
	ld a,(0ed08h)		;8167   ; 0xED08 musica parada
	cp 001h		;816a   ; parada
	jp z,suena_parada		;816c   ; suena_parada: Volumen a cero
	xor a			;816f
	ld (0ed0ah),a		;8170   ; no son los efectos
	ld (0ed09h),a		;8173   ; al preparar, voz 0
	ld ix,0ed0bh		;8176   ; la voz 1
	call voz		;817a   ; voz: Un cuadro
	call vibrato		;817d   ; vibrato: Balancea el periodo de la nota
	ld a,001h		;8180
	ld (0ed09h),a		;8182   ; 0xED09 voz en curso, 0 los efectos
	ld ix,0ed2eh		;8185   ; 0xED2E voz 2 de la musica
	call voz		;8189   ; voz: Un cuadro
	call vibrato		;818c   ; vibrato: Balancea el periodo de la nota
	ld a,002h		;818f
	ld (0ed09h),a		;8191   ; 0xED09 voz en curso, 0 los efectos
	ld ix,0ed51h		;8194   ; la voz 3
	call voz		;8198   ; voz: Un cuadro
	call vibrato		;819b   ; vibrato: Balancea el periodo de la nota
	xor a			;819e
	ld (0ed09h),a		;819f   ; 0xED09 voz en curso, 0 los efectos
	inc a			;81a2   ; ahora los efectos
	ld (0ed0ah),a		;81a3   ; 0xED0A van los efectos
	call efectos		;81a6   ; efectos: Arranca el que se pida y mueve sus dos voces
suena_fin:		; Uno menos en la cuenta
	ld a,(0ed00h)		;81a9   ; 0xED00 cuenta de la interrupcion
	dec a			;81ac
	ld (0ed00h),a		;81ad   ; 0xED00 cuenta de la interrupcion
	ret			;81b0
suena_parada:		; Volumen a cero
	call volumen_cero		;81b1   ; volumen_cero: Los tres registros del volumen
	jp suena_fin		;81b4   ; suena_fin: Uno menos en la cuenta
calla:		; Volumen a cero y sin fundido
	call volumen_cero		;81b7   ; volumen_cero: Los tres registros del volumen
	xor a			;81ba
	ld (0ed01h),a		;81bb   ; 0xED01 velocidad del fundido
	ld (0edc7h),a		;81be   ; ninguna voz apagada
	ret			;81c1
escribe_psg:		; E al registro D, si la voz no la tiene tomada un efecto
	push af			;81c2
	push hl			;81c3
	push bc			;81c4
	ld a,(0ed09h)		;81c5   ; 0xED09 voz en curso, 0 los efectos
	or a			;81c8   ; 0: son los efectos
	jr z,escribe_psg_ya		;81c9   ; escribe_psg_ya: Al chip
	ld a,(0ed09h)		;81cb   ; 0xED09 voz en curso, 0 los efectos
	dec a			;81ce
	ld hl,0ed04h		;81cf   ; marca de efecto de su voz
	push bc			;81d2
	ld b,000h		;81d3
	ld c,a			;81d5
	add hl,bc			;81d6
	pop bc			;81d7
	ld a,(hl)			;81d8
	or a			;81d9
	jr nz,escribe_psg_b_81E9		;81da   ; tomada: no se escribe
escribe_psg_ya:		; Al chip
	ld a,d			;81dc
	out (0a0h),a		;81dd
	cp 007h		;81df   ; el mezclador lleva el bit 7 a 1
	ld a,e			;81e1
	jp nz,escribe_psg_b		;81e2   ; escribe_psg_b: Escrito
	or 080h		;81e5
escribe_psg_b:		; Escrito
	out (0a1h),a		;81e7
escribe_psg_b_81E9:
	pop bc			;81e9
	pop hl			;81ea
	pop af			;81eb
	ret			;81ec

; ----------------------------------------------------------------------
; ===== LAS ORDENES DE LAS PARTITURAS =====
; ----------------------------------------------------------------------
o_FF:		; 0xFF n: envolvente del PSG, su periodo o su forma
	ld a,(hl)			;81ed
	inc hl			;81ee
	and 00fh		;81ef   ; 0 a 15
	ld de,sub_FF_0		;81f1
	ld b,a			;81f4   ; tres bytes por salto
	add a,a			;81f5   ; x2
	add a,b			;81f6
	add a,e			;81f7
	ld e,a			;81f8
	adc a,d			;81f9
	sub e			;81fa
	ld d,a			;81fb
	push de			;81fc
	ret			;81fd
sub_FF_0:		; Salir del bucle en la ultima vuelta
	jp o_salto		;81fe   ; o_salto: 0xFF 0
sub_FF_1:		; Envolvente del PSG
	jp sub_env		;8201   ; sub_env: Forma de la envolvente del chip, y a usarla
sub_FF_2:		; Su periodo y su forma
	jp sub_env_periodo		;8204   ; sub_env_periodo: Su periodo
sub_FF_3:		; Nada
	jp o_nada		;8207   ; o_nada: 0xF9
o_nada:		; 0xF9: liga la nota con la siguiente
	ret			;820a
o_F4:		; 0xF4 0: el vibrato entero; 0xF4 n: solo una parte
	ld a,(hl)			;820b
	inc hl			;820c
	or a			;820d   ; n
	jr nz,o_F4_a		;820e   ; o_F4_a: Seis partes
	call vib_espera		;8210   ; vib_espera: Cuadros antes de empezar
	call vib_velocidad		;8213   ; vib_velocidad: Cuadros por paso
	call vib_paso		;8216   ; vib_paso: Cuanto cambia el periodo en cada paso
	call vib_ancho		;8219   ; vib_ancho: Pasos por lado
	call vib_si		;821c   ; vib_si: Con vibrato
	ld a,(hl)			;821f
	inc hl			;8220
	set 6,(ix+01fh)		;8221   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ret			;8225
o_F4_a:		; Seis partes
	dec a			;8226
	ld c,a			;8227   ; tres bytes por salto
	add a,a			;8228   ; x2
	add a,c			;8229
	ld de,sub_F4_1		;822a
	add a,e			;822d
	ld e,a			;822e
	adc a,d			;822f
	sub e			;8230
	ld d,a			;8231
	push de			;8232
	ret			;8233
sub_F4_1:		; Quitar el vibrato
	jp vib_no		;8234   ; vib_no: Sin vibrato
sub_F4_2:		; Ponerlo
	jp vib_si		;8237   ; vib_si: Con vibrato
sub_F4_3:		; La espera
	jp vib_espera		;823a   ; vib_espera: Cuadros antes de empezar
sub_F4_4:		; La velocidad
	jp vib_velocidad		;823d   ; vib_velocidad: Cuadros por paso
sub_F4_5:		; El paso
	jp vib_paso		;8240   ; vib_paso: Cuanto cambia el periodo en cada paso
sub_F4_6:		; La anchura
	jp vib_ancho		;8243   ; vib_ancho: Pasos por lado
vib_espera:		; Cuadros antes de empezar
	ld a,(hl)			;8246
	inc hl			;8247
	ld (ix+013h),a		;8248   ; +0x13 vibrato: espera
	ld (ix+014h),a		;824b   ; +0x14 vibrato: espera que queda
	ret			;824e
vib_velocidad:		; Cuadros por paso
	ld a,(hl)			;824f
	inc hl			;8250
	ld (ix+015h),a		;8251   ; +0x15 vibrato: cuadros por paso
	ld (ix+016h),a		;8254   ; +0x16 vibrato: cuadros que quedan
	ret			;8257
vib_paso:		; Cuanto cambia el periodo en cada paso
	ld e,(hl)			;8258
	inc hl			;8259
	ld d,(hl)			;825a
	inc hl			;825b
	ld (ix+017h),e		;825c   ; +0x17 vibrato: paso (bajo)
	ld (ix+019h),e		;825f   ; +0x19 vibrato: paso en curso (bajo)
	ld (ix+018h),d		;8262   ; +0x18 vibrato: paso (alto)
	ld (ix+01ah),d		;8265   ; +0x1A vibrato: paso en curso (alto)
	ret			;8268
vib_ancho:		; Pasos por lado; el primero, la mitad
	ld a,(hl)			;8269
	inc hl			;826a
	ld (ix+01bh),a		;826b   ; +0x1B vibrato: pasos por lado
	srl a		;826e
	ld (ix+01ch),a		;8270   ; +0x1C vibrato: pasos que quedan
	ret			;8273
vib_si:		; Con vibrato
	set 7,(ix+01fh)		;8274   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ret			;8278
vib_no:		; Sin vibrato
	res 7,(ix+01fh)		;8279   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ret			;827d
o_F3:		; 0xF3 n: cuadros antes del final en que suelta la nota
	ld a,(hl)			;827e
	inc hl			;827f
	ld (ix+012h),a		;8280   ; +0x12 cuando suelta la nota
	ret			;8283
o_F2:		; 0xF2: desafinado, y se olvida la nota anterior
	ld (ix+020h),000h		;8284   ; +0x20 la nota anterior
	ld d,(hl)			;8288
	inc hl			;8289
	ld a,(hl)			;828a
	inc hl			;828b
	ld (ix+009h),a		;828c   ; +0x09 desafinado (alto)
	ld (ix+00ah),d		;828f   ; +0x0A desafinado (bajo)
	ret			;8292
o_salto:		; 0xFF 0: en la ultima vuelta de un bucle, se sale por aqui
	ld e,(hl)			;8293
	inc hl			;8294
	ld d,(hl)			;8295
	inc hl			;8296
	push hl			;8297
	dec hl			;8298   ; apunta a la cuenta
	dec hl			;8299
	add hl,de			;829a
	ld a,(hl)			;829b
	dec a			;829c
	jr z,o_salto_a		;829d   ; o_salto_a: Es la ultima
	pop hl			;829f
	ret			;82a0
o_salto_a:		; Es la ultima: a la salida del bucle
	ld de,00004h		;82a1
	add hl,de			;82a4
	pop de			;82a5
	ret			;82a6
o_F5:		; 0xF5: pone la cuenta de un bucle
	ld e,(hl)			;82a7   ; cuantos bytes atras
	inc hl			;82a8
	ld d,(hl)			;82a9
	inc hl			;82aa
	push hl			;82ab
	dec hl			;82ac
	dec hl			;82ad
	add hl,de			;82ae   ; ahi esta la cuenta
	ld a,(hl)			;82af   ; la copia de fabrica
	dec hl			;82b0
	ld (hl),a			;82b1   ; y detras, su copia
	pop hl			;82b2
	ret			;82b3
o_F6:		; 0xF6: cierra un bucle
	dec (hl)			;82b4
	jr z,o_F6_a		;82b5   ; o_F6_a: Acabado
	inc hl			;82b7
	inc hl			;82b8
	ld e,(hl)			;82b9
	inc hl			;82ba
	ld d,(hl)			;82bb
	dec hl			;82bc
	and a			;82bd   ; vuelve atras
	sbc hl,de		;82be
	ret			;82c0
o_F6_a:		; Acabado: repone la cuenta
	inc hl			;82c1   ; la copia de fabrica
	ld a,(hl)			;82c2
	dec hl			;82c3
	ld (hl),a			;82c4   ; repuesta
	ld de,00004h		;82c5   ; detras de la orden
	add hl,de			;82c8
	ret			;82c9
fundido:		; Cada ED01 cuadros, un punto menos de volumen
	ld a,(0ed01h)		;82ca   ; 0xED01 velocidad del fundido
	or a			;82cd   ; sin fundido
	ret z			;82ce
	dec (ix+021h)		;82cf   ; +0x21 cuenta del fundido
	ret nz			;82d2
	ld a,(0ed01h)		;82d3   ; 0xED01 velocidad del fundido
	ld (ix+021h),a		;82d6   ; +0x21 cuenta del fundido
	ld a,(ix+006h)		;82d9   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld c,a			;82dc
	and 00fh		;82dd   ; el volumen
	or a			;82df
	jr z,fundido_fin		;82e0   ; fundido_fin: Esta voz ya esta a cero
	dec a			;82e2
	ld b,a			;82e3
	ld a,c			;82e4
	and 0f0h		;82e5
	or b			;82e7
	ld (ix+006h),a		;82e8   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;82eb
fundido_fin:		; Esta voz ya esta a cero
	ld a,001h		;82ec
	ld (0ed08h),a		;82ee   ; 0xED08 musica parada
	ld a,(ix+01fh)		;82f1   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	and 007h		;82f4   ; que voz es
	ld c,001h		;82f6
	dec a			;82f8
	jr z,fundido_todas		;82f9   ; fundido_todas: Cuando estan todas, se para la musica
	ld b,a			;82fb
fundido_bit:		; Su bit
	sla c		;82fc
	djnz fundido_bit		;82fe   ; fundido_bit: Su bit
fundido_todas:		; Cuando estan todas, se para la musica
	ld a,(0edc7h)		;8300   ; 0xEDC7 voces ya apagadas
	or c			;8303
	ld (0edc7h),a		;8304   ; 0xEDC7 voces ya apagadas
	cp 03fh		;8307   ; las seis marcas
	ret nz			;8309
	pop hl			;830a   ; no vuelve a quien llamo
	pop hl			;830b
	call calla		;830c   ; calla: Volumen a cero y sin fundido
	ld a,001h		;830f
	ld (0ed08h),a		;8311   ; 0xED08 musica parada
	dec a			;8314
	ld (0ed01h),a		;8315   ; 0xED01 velocidad del fundido
	jp suena_fin		;8318   ; suena_fin: Uno menos en la cuenta
repone_registros:		; Al acabar un efecto, los registros de la musica
	ld b,009h		;831b
	ld d,002h		;831d
	ld hl,0edbeh		;831f   ; nueve, desde el 2
repone_reg_a:		; Uno
	ld e,(hl)			;8322
	call escribe_psg		;8323   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	inc hl			;8326
	inc d			;8327
	djnz repone_reg_a		;8328   ; repone_reg_a: Uno
	ret			;832a
chip_a_cero:		; Los once registros
	ld de,00000h		;832b
	ld b,006h		;832e
chip_a_cero_a:		; Tono
	call escribe_psg		;8330   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	inc d			;8333
	djnz chip_a_cero_a		;8334   ; chip_a_cero_a: Tono
	ld de,00800h		;8336
	ld b,003h		;8339
chip_a_cero_b:		; Volumen
	call escribe_psg		;833b   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	inc d			;833e
	djnz chip_a_cero_b		;833f   ; chip_a_cero_b: Volumen
	ld de,00738h		;8341   ; el mezclador: tres tonos y sin ruido
	call escribe_psg		;8344   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld hl,0edc8h		;8347   ; 0xEDC8 registros a cero
	ld de,0edbeh		;834a   ; 0xEDBE registros de la musica
	ld bc,00009h		;834d
	ldir		;8350
	ld a,008h		;8352
	ld (0ed06h),a		;8354
	ld (0ed07h),a		;8357
	ret			;835a
efectos:		; Arranca el que se pida y mueve sus dos voces
	push af			;835b
	push hl			;835c
	push de			;835d
	push bc			;835e
	push ix		;835f
	push iy		;8361
	ld a,(0ed02h)		;8363   ; 0xED02 efecto que se pide
	or a			;8366   ; ¿piden uno?
	call nz,empieza_efecto		;8367   ; empieza_efecto: Cuatro bytes por efecto
	ld a,(0ed05h)		;836a   ; 0xED05 efecto en la primera voz
	or a			;836d
	jr z,efectos_b		;836e   ; efectos_b: La segunda voz
	ld ix,0ed74h		;8370   ; 0xED74 voz 1 de los efectos
	call voz		;8374   ; voz: Un cuadro
	call vibrato		;8377   ; vibrato: Balancea el periodo de la nota
efectos_b:		; La segunda voz
	ld a,(0ed04h)		;837a   ; 0xED04 efecto en la segunda voz
	or a			;837d
	jr z,efectos_fin		;837e   ; efectos_fin: Ya
	ld ix,0ed97h		;8380   ; 0xED97 voz 2 de los efectos
	call voz		;8384   ; voz: Un cuadro
	call vibrato		;8387   ; vibrato: Balancea el periodo de la nota
efectos_fin:		; Ya
	pop iy		;838a   ; repone los registros
	pop ix		;838c
	pop bc			;838e
	pop de			;838f
	pop hl			;8390
	pop af			;8391
	ret			;8392
vibrato:		; Balancea el periodo de la nota
	bit 7,(ix+01fh)		;8393   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ret z			;8397   ; sin vibrato
	ld l,(ix+002h)		;8398   ; +0x02 por donde va (bajo)
	ld h,(ix+003h)		;839b   ; +0x03 por donde va (alto)
	dec hl			;839e   ; la orden que se esta tocando
	ld a,(hl)			;839f
	cp 0f0h		;83a0   ; un silencio no vibra
	ret z			;83a2
	bit 5,(ix+01fh)		;83a3   ; al empezar la nota
	jr nz,vibrato_a		;83a7   ; vibrato_a: La espera
	ld a,(ix+013h)		;83a9   ; +0x13 vibrato: espera
	ld (ix+014h),a		;83ac   ; +0x14 vibrato: espera que queda
	ld a,(ix+015h)		;83af   ; +0x15 vibrato: cuadros por paso
	ld (ix+016h),a		;83b2   ; +0x16 vibrato: cuadros que quedan
	ld a,(ix+017h)		;83b5   ; +0x17 vibrato: paso (bajo)
	ld (ix+019h),a		;83b8   ; +0x19 vibrato: paso en curso (bajo)
	ld a,(ix+018h)		;83bb   ; +0x18 vibrato: paso (alto)
	ld (ix+01ah),a		;83be   ; +0x1A vibrato: paso en curso (alto)
	ld a,(ix+01bh)		;83c1   ; +0x1B vibrato: pasos por lado
	srl a		;83c4   ; la primera vez, media anchura
	ld (ix+01ch),a		;83c6   ; +0x1C vibrato: pasos que quedan
	set 5,(ix+01fh)		;83c9   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
vibrato_a:		; La espera
	ld a,(ix+014h)		;83cd   ; +0x14 vibrato: espera que queda
	or a			;83d0
	jr z,vibrato_b		;83d1   ; vibrato_b: Cuadros por paso
	dec a			;83d3
	ld (ix+014h),a		;83d4   ; +0x14 vibrato: espera que queda
	ret			;83d7
vibrato_b:		; Cuadros por paso
	ld a,(ix+016h)		;83d8   ; +0x16 vibrato: cuadros que quedan
	dec a			;83db
	ld (ix+016h),a		;83dc   ; +0x16 vibrato: cuadros que quedan
	ret nz			;83df
	ld a,(ix+015h)		;83e0   ; +0x15 vibrato: cuadros por paso
	ld (ix+016h),a		;83e3   ; +0x16 vibrato: cuadros que quedan
	ld a,(ix+01ch)		;83e6   ; +0x1C vibrato: pasos que quedan
	or a			;83e9
	jr nz,vibrato_c		;83ea   ; vibrato_c: El paso de ahora
	and a			;83ec
	ld hl,00000h		;83ed   ; cambia de signo
	ld d,(ix+01ah)		;83f0   ; +0x1A vibrato: paso en curso (alto)
	ld e,(ix+019h)		;83f3   ; +0x19 vibrato: paso en curso (bajo)
	sbc hl,de		;83f6
	ld (ix+01ah),h		;83f8   ; +0x1A vibrato: paso en curso (alto)
	ld (ix+019h),l		;83fb   ; +0x19 vibrato: paso en curso (bajo)
	ld a,(ix+01bh)		;83fe   ; +0x1B vibrato: pasos por lado
	ld (ix+01ch),a		;8401   ; +0x1C vibrato: pasos que quedan
	jr vibrato_d		;8404   ; vibrato_d: Se suma al periodo
vibrato_c:		; El paso de ahora
	ld l,(ix+019h)		;8406   ; +0x19 vibrato: paso en curso (bajo)
	ld h,(ix+01ah)		;8409   ; +0x1A vibrato: paso en curso (alto)
vibrato_d:		; Se suma al periodo
	ld e,(ix+01dh)		;840c   ; +0x1D periodo (bajo)
	ld d,(ix+01eh)		;840f   ; +0x1E periodo (alto)
	add hl,de			;8412
	ld (ix+01dh),l		;8413   ; +0x1D periodo (bajo)
	ld (ix+01eh),h		;8416   ; +0x1E periodo (alto)
	dec (ix+01ch)		;8419   ; +0x1C vibrato: pasos que quedan
	ld a,(ix+020h)		;841c   ; +0x20 la nota anterior
	srl a		;841f   ; a la octava de la nota
	srl a		;8421
	srl a		;8423
	srl a		;8425
	or a			;8427
	jr z,vibrato_f		;8428   ; vibrato_f: A sus dos registros
	ld b,a			;842a
vibrato_e:		; Una octava
	srl h		;842b   ; HL un bit a la derecha...
	rr l		;842d
	djnz vibrato_e		;842f   ; vibrato_e: Una octava
vibrato_f:		; A sus dos registros
	ld e,l			;8431
	ld d,(ix+008h)		;8432   ; +0x08 registro del tono
	call escribe_psg		;8435   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	inc d			;8438
	ld e,h			;8439
	call escribe_psg		;843a   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ret			;843d

; ----------------------------------------------------------------------
; ===== UNA VOZ =====
; ----------------------------------------------------------------------
voz:		; Un cuadro: fundido, duracion, envolvente y, al acabar la nota, la siguiente
	call fundido		;843e   ; fundido: Cada ED01 cuadros, un punto menos de volumen
	ld a,(ix+000h)		;8441   ; +0x00 lo que le queda a la nota
	dec a			;8444
	ld (ix+000h),a		;8445   ; un cuadro menos
	jr z,lee_partitura		;8448   ; lee_partitura: La nota o la orden siguiente
	ld b,(ix+012h)		;844a   ; ¿toca soltarla?
	cp b			;844d
	jr nz,voz_envolvente		;844e   ; voz_envolvente: El volumen de este cuadro
	ld h,(ix+003h)		;8450   ; +0x03 por donde va (alto)
	ld l,(ix+002h)		;8453   ; +0x02 por donde va (bajo)
	ld a,(hl)			;8456   ; no, si la orden que viene la liga
	cp 0f9h		;8457
	jr z,voz_ligada		;8459   ; voz_ligada: Ligada
	cp 0fdh		;845b
	jr nz,voz_envolvente		;845d   ; voz_envolvente: El volumen de este cuadro
voz_ligada:		; Ligada: se queda como esta
	set 4,(ix+01fh)		;845f   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
voz_envolvente:		; El volumen de este cuadro
	bit 7,(ix+006h)		;8463   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret z			;8467
	call envolvente		;8468   ; envolvente: Bit 4 ataque, 5 caida, 6 sostenida, 7 en marcha
	ld e,a			;846b
	ld d,(ix+007h)		;846c   ; +0x07 registro del volumen
	call escribe_psg		;846f   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ret			;8472
sin_uso_8473:		; Nadie llega
	bit 7,(ix+006h)		;8473   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret z			;8477
	call lee_silencio		;8478   ; lee_silencio: Silencio
	ret			;847b
lee_partitura:		; La nota o la orden siguiente
	ld h,(ix+003h)		;847c   ; +0x03 por donde va (alto)
	ld l,(ix+002h)		;847f   ; +0x02 por donde va (bajo)
	ld a,(hl)			;8482
	cp 0f9h		;8483
	jr z,lee_ligada		;8485   ; lee_ligada: 0xF9 o 0xFD
	cp 0fdh		;8487
	jr nz,lee_normal		;8489   ; lee_normal: Suelta
lee_ligada:		; 0xF9 o 0xFD: ligada
	set 4,(ix+01fh)		;848b   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	inc hl			;848f
	jr lee_byte		;8490   ; lee_byte: Un 0 acaba la partitura
lee_normal:		; Suelta
	res 4,(ix+01fh)		;8492   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
lee_byte:		; Un 0 acaba la partitura
	ld a,(hl)			;8496
	or a			;8497
	jr nz,lee_dura		;8498   ; lee_dura: De 0x00 a 0xEF, los cuadros que dura
	ld h,(ix+005h)		;849a   ; a donde vuelve
	ld l,(ix+004h)		;849d   ; +0x04 a donde vuelve (bajo)
	ld a,h			;84a0   ; ¿HL = 0?
	or l			;84a1
	jr nz,lee_vuelve		;84a2   ; si no vuelve, es un efecto y se acabo
	xor a			;84a4
	ld (0ed03h),a		;84a5   ; 0xED03 ya no hay efecto
	res 7,(ix+01fh)		;84a8   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ld a,(0ed0ah)		;84ac   ; 0xED0A van los efectos
	or a			;84af
	jp z,apaga_voz		;84b0   ; la musica se apaga
	ld a,(ix+01fh)		;84b3   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	and 007h		;84b6
	sub 005h		;84b8
	ld hl,0ed04h		;84ba   ; 0xED04 efecto en la segunda voz
	add a,l			;84bd
	ld l,a			;84be
	ld (hl),000h		;84bf   ; la voz queda libre
	ld hl,0ed05h		;84c1   ; 0xED05 efecto en la primera voz
	ld a,(ix+008h)		;84c4   ; +0x08 registro del tono
	srl a		;84c7
	push bc			;84c9
	ld b,000h		;84ca
	ld c,a			;84cc
	add hl,bc			;84cd
	pop bc			;84ce
	call o_F7		;84cf   ; o_F7: 0xF7 n
	call repone_registros		;84d2   ; y repone los registros
	ret			;84d5
lee_vuelve:		; El primero de la vuelta
	ld a,(hl)			;84d6
lee_dura:		; De 0x00 a 0xEF, los cuadros que dura
	inc hl			;84d7
	cp 0f0h		;84d8   ; 0xF0 en adelante, una orden
	jp nc,lee_orden		;84da   ; lee_orden: 0xF0 a 0xFF
	rlca			;84dd   ; el bit 7: silencio
	srl a		;84de
	ld (ix+000h),a		;84e0   ; +0x00 lo que le queda a la nota
	jp c,lee_silencio		;84e3   ; lee_silencio: Silencio
lee_nota:		; Detras, la nota: octava y nota
	ld a,(hl)			;84e6
	inc hl			;84e7
	bit 4,(ix+01fh)		;84e8   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	jr z,lee_nota_a		;84ec   ; lee_nota_a: La nota
	ld c,a			;84ee   ; ligada a otra igual: no cambia nada
	ld b,(ix+020h)		;84ef   ; +0x20 la nota anterior
	sub b			;84f2
	jp z,lee_fin		;84f3   ; lee_fin: Por donde va
	ld a,c			;84f6
lee_nota_a:		; La nota
	ld (ix+020h),a		;84f7   ; +0x20 la nota anterior
	push hl			;84fa
	ld b,a			;84fb
	and 00fh		;84fc   ; las 12 notas, en 0xEE1C
	add a,a			;84fe   ; x2
	ld e,a			;84ff
	ld d,000h		;8500
	ld hl,0ee1ch		;8502   ; 0xEE1C periodos de las 12 notas
	add hl,de			;8505
	ld a,(hl)			;8506
	inc hl			;8507
	ld l,(hl)			;8508
	ld h,a			;8509
	ld e,(ix+00ah)		;850a   ; mas el desafinado
	ld d,(ix+009h)		;850d   ; +0x09 desafinado (alto)
	add hl,de			;8510
	ld (ix+01eh),h		;8511   ; +0x1E periodo (alto)
	ld (ix+01dh),l		;8514   ; +0x1D periodo (bajo)
	srl b		;8517   ; cada octava es la mitad del periodo
	srl b		;8519
	srl b		;851b
	srl b		;851d
	dec b			;851f
	inc b			;8520
	jr z,lee_apunta		;8521   ; lee_apunta: La musica apunta sus registros, por si un efecto se los quita
lee_octava:		; Una octava
	srl h		;8523   ; HL un bit a la derecha...
	rr l		;8525
	djnz lee_octava		;8527   ; lee_octava: Una octava
lee_apunta:		; La musica apunta sus registros, por si un efecto se los quita
	ld a,(0ed09h)		;8529   ; 0xED09 voz en curso, 0 los efectos
	or a			;852c
	jr z,lee_tono		;852d   ; lee_tono: A los dos registros del tono
	dec a			;852f
	add a,a			;8530   ; x2
	ld de,0edbeh		;8531   ; 0xEDBE registros de la musica
	add a,e			;8534
	ld e,a			;8535
	adc a,d			;8536
	sub e			;8537
	ld d,a			;8538
	ld a,l			;8539
	ld (de),a			;853a
	inc de			;853b
	ld a,h			;853c
	ld (de),a			;853d
lee_tono:		; A los dos registros del tono
	ld e,l			;853e
	ld d,(ix+008h)		;853f   ; +0x08 registro del tono
	call escribe_psg		;8542   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld e,h			;8545
	inc d			;8546
	call escribe_psg		;8547   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	bit 4,(ix+01fh)		;854a   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	jr z,lee_env_psg		;854e   ; lee_env_psg: Con la envolvente del chip
	call envolvente		;8550   ; envolvente: Bit 4 ataque, 5 caida, 6 sostenida, 7 en marcha
	jr lee_volumen		;8553   ; lee_volumen: El volumen, apuntado y al chip
lee_env_psg:		; Con la envolvente del chip
	bit 7,(ix+022h)		;8555   ; +0x22 bit 7: envolvente del PSG
	jr z,lee_env		;8559   ; lee_env: Con la suya
	ld e,010h		;855b   ; volumen 16
	ld d,(ix+007h)		;855d   ; +0x07 registro del volumen
	call escribe_psg		;8560   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld a,(ix+022h)		;8563   ; +0x22 bit 7: envolvente del PSG
	and 00fh		;8566   ; 0 a 15
	ld de,00d0ah		;8568   ; la forma de la envolvente
	call escribe_psg		;856b   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	jr lee_vibrato		;856e   ; lee_vibrato: El vibrato, desde el principio
lee_env:		; Con la suya: empieza el ataque
	ld a,(ix+006h)		;8570   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	and 00fh		;8573   ; 0 a 15
	or 090h		;8575
	ld (ix+006h),a		;8577   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld a,(ix+00ch)		;857a   ; +0x0C nivel inicial
	ld (ix+00bh),a		;857d   ; +0x0B nivel de la envolvente
	res 5,(ix+01fh)		;8580   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	call env_volumen		;8584   ; env_volumen: A = nivel x
lee_vibrato:		; El vibrato, desde el principio
	ld c,(ix+01bh)		;8587   ; +0x1B vibrato: pasos por lado
	srl c		;858a
	ld (ix+01ch),c		;858c   ; +0x1C vibrato: pasos que quedan
	ld c,(ix+013h)		;858f   ; +0x13 vibrato: espera
	ld (ix+014h),c		;8592   ; +0x14 vibrato: espera que queda
lee_volumen:		; El volumen, apuntado y al chip
	pop hl			;8595
lee_volumen_8596:
	bit 7,(ix+022h)		;8596   ; +0x22 bit 7: envolvente del PSG
	jr nz,lee_fin		;859a   ; lee_fin: Por donde va
	ld e,a			;859c
	ld a,(0ed0ah)		;859d   ; 0xED0A van los efectos
	or a			;85a0
	jr nz,lee_volumen_a		;85a1   ; lee_volumen_a: Al chip
	ld a,(0ed09h)		;85a3   ; 0xED09 voz en curso, 0 los efectos
	ld bc,0edc4h		;85a6   ; 0xEDC4 volumenes de la musica
	add a,c			;85a9   ; 0xEDC4 + la voz
	ld c,a			;85aa
	adc a,b			;85ab
	sub c			;85ac
	ld b,a			;85ad
	ld (bc),a			;85ae   ; fallo: A ya no es el volumen, es 0xED; al acabar un efecto las voces suenan un cuadro a volumen 13
lee_volumen_a:		; Al chip
	ld d,(ix+007h)		;85af   ; +0x07 registro del volumen
	call escribe_psg		;85b2   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
lee_fin:		; Por donde va
	ld (ix+003h),h		;85b5   ; +0x03 por donde va (alto)
	ld (ix+002h),l		;85b8   ; +0x02 por donde va (bajo)
	ret			;85bb
lee_silencio:		; Silencio
	bit 7,(ix+022h)		;85bc   ; +0x22 bit 7: envolvente del PSG
	jr z,lee_suelta		;85c0   ; lee_suelta: Suelta la envolvente
	ld e,000h		;85c2
	ld d,(ix+007h)		;85c4   ; +0x07 registro del volumen
	call escribe_psg		;85c7   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	jr lee_volumen_8596		;85ca   ; lee_volumen_8596
lee_suelta:		; Suelta la envolvente
	bit 7,(ix+006h)		;85cc   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld a,000h		;85d0
	jr z,lee_volumen_8596		;85d2   ; lee_volumen_8596
	ld a,(ix+006h)		;85d4   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	and 08fh		;85d7
	ld (ix+006h),a		;85d9   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	call env_suelta		;85dc   ; env_suelta: Soltada
	jr lee_volumen_8596		;85df   ; lee_volumen_8596
lee_orden:		; 0xF0 a 0xFF: a su rutina, y vuelve a leer
	and 00fh		;85e1   ; 0 a 15
	ld de,lee_byte		;85e3   ; vuelta empujada
	push de			;85e6
	ld de,t_F0		;85e7
	ld b,a			;85ea   ; tres bytes por salto
	add a,a			;85eb   ; x2
	add a,b			;85ec
	add a,e			;85ed
	ld e,a			;85ee
	adc a,d			;85ef
	sub e			;85f0
	ld d,a			;85f1
	push de			;85f2
	ret			;85f3
t_F0:		; A la orden 0xF0
	jp o_F0		;85f4   ; o_F0: 0xF0 n
t_F1:		; A la orden 0xF1
	jp o_F1		;85f7   ; o_F1: 0xF1 n
t_F2:		; A la orden 0xF2
	jp o_F2		;85fa   ; o_F2: 0xF2
t_F3:		; A la orden 0xF3
	jp o_F3		;85fd   ; o_F3: 0xF3 n
t_F4:		; A la orden 0xF4
	jp o_F4		;8600   ; o_F4: 0xF4 0
t_F5:		; A la orden 0xF5
	jp o_F5		;8603   ; o_F5: 0xF5
t_F6:		; A la orden 0xF6
	jp o_F6		;8606   ; o_F6: 0xF6
t_F7:		; A la orden 0xF7
	jp o_F7		;8609   ; o_F7: 0xF7 n
t_F8:		; A la orden 0xF8
	jp o_F8		;860c   ; o_F8: 0xF8 n
t_F9:		; A la orden 0xF9
	jp o_nada		;860f   ; o_nada: 0xF9
t_FA:		; A la orden 0xFA
	jp o_FA		;8612   ; o_FA: 0xFA
t_FB:		; A la orden 0xFB
	jp o_FB		;8615   ; o_FB: 0xFB
t_FC:		; A la orden 0xFC
	jp o_FC		;8618   ; o_FC: 0xFC
t_FD:		; A la orden 0xFD
	jp o_FD		;861b   ; o_FD: 0xFD
t_FE:		; A la orden 0xFE
	jp o_FE		;861e   ; o_FE: 0xFE
t_FF:		; A la orden 0xFF
	jp o_FF		;8621   ; o_FF: 0xFF n
sub_env:		; Forma de la envolvente del chip, y a usarla
	ld e,(hl)			;8624
	inc hl			;8625
	ld d,00dh		;8626
	call escribe_psg		;8628   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld a,e			;862b
	or 080h		;862c
	ld (ix+022h),a		;862e   ; +0x22 bit 7: envolvente del PSG
	ld (ix+006h),010h		;8631   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;8635
sub_env_periodo:		; Su periodo
	ld e,(hl)			;8636
	inc hl			;8637
	ld d,00bh		;8638
	call escribe_psg		;863a   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld e,(hl)			;863d
	inc hl			;863e
	inc d			;863f
	call escribe_psg		;8640   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ret			;8643

; ----------------------------------------------------------------------
; DATOS SIN_USO_8644: Un registro y su valor al PSG: nadie llega
;   0x8644..0x864c  (8 bytes)
DATA_SIN_USO_8644:
	defb 056h,023h,05eh,023h,0cdh,0c2h,081h,0c9h	; 8644  V#^#....

; ======================================================================
; CODIGO 0x864c..0x88b1  (613 bytes)
; ======================================================================


o_FD:		; 0xFD: duracion, y nota ligada
	ld a,(hl)			;864c
	inc hl			;864d
	ld (ix+000h),a		;864e   ; +0x00 lo que le queda a la nota
	and a			;8651
	pop de			;8652
	jp lee_nota		;8653   ; lee_nota: Detras, la nota
o_FE:		; 0xFE: duracion, sin nota
	ld a,(hl)			;8656
	inc hl			;8657
	ld (ix+000h),a		;8658   ; +0x00 lo que le queda a la nota
	scf			;865b
	pop de			;865c
	jp lee_volumen_8596		;865d   ; lee_volumen_8596
o_F7:		; 0xF7 n: tono y ruido de la voz
	ld d,007h		;8660
	ld c,(hl)			;8662   ; bit 0 tono, bit 3 ruido
	inc hl			;8663
	ld b,(ix+008h)		;8664   ; +0x08 registro del tono
	ld a,(0ed09h)		;8667   ; 0xED09 voz en curso, 0 los efectos
	or a			;866a
	jr z,o_F7_a		;866b   ; o_F7_a: Donde caen sus dos bits en el registro 7
	ld a,b			;866d
	srl a		;866e
	ld de,0ed05h		;8670   ; 0xED05 efecto en la primera voz
	ex de,hl			;8673
	push bc			;8674
	ld b,000h		;8675
	ld c,a			;8677
	add hl,bc			;8678
	pop bc			;8679
	ex de,hl			;867a
	ld a,c			;867b
	ld (de),a			;867c   ; apuntado, por si acaba el efecto
o_F7_a:		; Donde caen sus dos bits en el registro 7
	ld a,(0edc3h)		;867d   ; 0xEDC3 mezclador
	ld e,a			;8680
	srl b		;8681
	inc b			;8683
	ld d,b			;8684
	ld a,07bh		;8685
o_F7_b:		; Gira la mascara
	rlca			;8687
	djnz o_F7_b		;8688   ; o_F7_b: Gira la mascara
	and e			;868a
	ld e,a			;868b
	ld a,c			;868c
	ld b,d			;868d
	rrca			;868e
o_F7_c:		; Gira los suyos
	rlca			;868f
	djnz o_F7_c		;8690   ; o_F7_c: Gira los suyos
	or e			;8692
	ld d,007h		;8693
	and 03fh		;8695   ; los dos puertos van aparte
	ld e,a			;8697
	call escribe_psg		;8698   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld a,e			;869b
	ld (0edc3h),a		;869c   ; 0xEDC3 mezclador
	ret			;869f
o_F8:		; 0xF8 n: el ruido
	ld e,(hl)			;86a0
	inc hl			;86a1
	ld d,006h		;86a2   ; registro 6
	call escribe_psg		;86a4   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ld a,(0ed0ah)		;86a7   ; 0xED0A van los efectos
	or a			;86aa   ; el de un efecto no se apunta
	ret nz			;86ab
	ld a,e			;86ac
	ld (0edc2h),a		;86ad   ; 0xEDC2 ruido de la musica
	ret			;86b0
o_FA:		; 0xFA: seis bytes de envolvente
	ex de,hl			;86b1
	push ix		;86b2
	pop hl			;86b4
	ld bc,0000ch		;86b5   ; a su ficha
	add hl,bc			;86b8
	ex de,hl			;86b9
	ld bc,00006h		;86ba
	ldir		;86bd   ; seis bytes
	ld a,(ix+00ch)		;86bf   ; +0x0C nivel inicial
	ld (ix+00bh),a		;86c2   ; +0x0B nivel de la envolvente
	ld a,(ix+006h)		;86c5   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	or 090h		;86c8   ; empieza el ataque
	ld (ix+006h),a		;86ca   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;86cd
o_F0:		; 0xF0 n: el instrumento n
	ld a,(hl)			;86ce
	inc hl			;86cf
	push hl			;86d0
	ld hl,0edd1h		;86d1   ; los instrumentos, en 0xEDD1
	add a,a			;86d4   ; x2
	ld c,a			;86d5
	add a,a			;86d6   ; x2
	add a,c			;86d7
	add a,l			;86d8
	ld l,a			;86d9
	adc a,h			;86da
	sub l			;86db
	ld h,a			;86dc
	call o_FA		;86dd   ; o_FA: 0xFA
	pop hl			;86e0
	ret			;86e1
o_FB:		; 0xFB: un punto mas de volumen
	ld a,(ix+006h)		;86e2   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld e,a			;86e5
	and 00fh		;86e6   ; 0 a 15
	cp 00fh		;86e8   ; ya esta al maximo
	ret z			;86ea
	inc a			;86eb
	ld d,a			;86ec
	ld a,e			;86ed
	and 0f0h		;86ee
	or d			;86f0
	ld (ix+006h),a		;86f1   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;86f4
o_FC:		; 0xFC: uno menos
	ld a,(ix+006h)		;86f5   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld e,a			;86f8
	and 00fh		;86f9   ; 0 a 15
	or a			;86fb   ; ya esta a cero
	ret z			;86fc
	dec a			;86fd
	ld d,a			;86fe
	ld a,e			;86ff
	and 0f0h		;8700
	or d			;8702
	ld (ix+006h),a		;8703   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;8706
o_F1:		; 0xF1 n: volumen
	ld a,(0ed09h)		;8707   ; 0xED09 voz en curso, 0 los efectos
	or a			;870a   ; en un fundido no se sube el volumen
	jr z,o_F1_a		;870b   ; o_F1_a: Sin la envolvente del chip
	ld a,(0ed01h)		;870d   ; 0xED01 velocidad del fundido
	or a			;8710
	jr z,o_F1_a		;8711   ; o_F1_a: Sin la envolvente del chip
	inc hl			;8713
	ret			;8714
o_F1_a:		; Sin la envolvente del chip
	res 7,(ix+022h)		;8715   ; +0x22 bit 7: envolvente del PSG
	ld a,(ix+006h)		;8719   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	and 0f0h		;871c
	ld e,a			;871e
	ld a,(hl)			;871f
	or e			;8720
	inc hl			;8721
	ld (ix+006h),a		;8722   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ret			;8725
volumen_cero:		; Los tres registros del volumen
	ld b,003h		;8726
	ld de,00800h		;8728
volumen_cero_a:		; Uno
	call escribe_psg		;872b   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	inc d			;872e
	djnz volumen_cero_a		;872f   ; volumen_cero_a: Uno
	ret			;8731
voz_muda:		; Su volumen, a cero
	xor a			;8732
	ld (ix+006h),a		;8733   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	ld e,a			;8736
	ld d,(ix+007h)		;8737   ; +0x07 registro del volumen
	call escribe_psg		;873a   ; escribe_psg: E al registro D, si la voz no la tiene tomada un efecto
	ret			;873d

; ----------------------------------------------------------------------
; ===== LA ENVOLVENTE =====
; ----------------------------------------------------------------------
envolvente:		; Bit 4 ataque, 5 caida, 6 sostenida, 7 en marcha
	bit 4,(ix+006h)		;873e   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr z,env_cae		;8742   ; env_cae: Hasta su nivel
	ld a,(ix+00bh)		;8744   ; +0x0B nivel de la envolvente
	ld d,(ix+00dh)		;8747   ; +0x0D ataque
	add a,d			;874a
	jr nc,env_sube		;874b   ; env_sube: Hasta 255, y a la caida
	ld a,0ffh		;874d
env_sube:		; Hasta 255, y a la caida
	cp 0ffh		;874f
	ld (ix+00bh),a		;8751   ; +0x0B nivel de la envolvente
	jr nz,env_volumen		;8754   ; env_volumen: A = nivel x
	ld a,(ix+006h)		;8756   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	xor 030h		;8759
	ld (ix+006h),a		;875b   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr env_volumen		;875e   ; env_volumen: A = nivel x
env_cae:		; Hasta su nivel
	bit 5,(ix+006h)		;8760   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr z,env_sostiene		;8764   ; env_sostiene: Baja despacio
	ld a,(ix+00bh)		;8766   ; +0x0B nivel de la envolvente
	ld d,(ix+00eh)		;8769   ; +0x0E caida
	ld e,(ix+00fh)		;876c   ; +0x0F nivel en que se queda
	sub d			;876f
	jr c,env_cae_a		;8770   ; env_cae_a: No baja de ahi
	cp e			;8772
	jr nc,env_cae_b		;8773   ; env_cae_b: Y a sostenerse
env_cae_a:		; No baja de ahi
	ld a,e			;8775
env_cae_b:		; Y a sostenerse
	cp e			;8776
	ld (ix+00bh),a		;8777   ; +0x0B nivel de la envolvente
	jr nz,env_volumen		;877a   ; env_volumen: A = nivel x
	ld a,(ix+006h)		;877c   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	xor 060h		;877f
	ld (ix+006h),a		;8781   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr env_volumen		;8784   ; env_volumen: A = nivel x
env_sostiene:		; Baja despacio
	bit 6,(ix+006h)		;8786   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr z,env_suelta		;878a   ; env_suelta: Soltada
	ld a,(ix+00bh)		;878c   ; +0x0B nivel de la envolvente
	ld d,(ix+010h)		;878f   ; +0x10 bajada sostenida
	sub d			;8792
	jr nc,env_sostiene_a		;8793   ; env_sostiene_a: Hasta cero
	xor a			;8795
env_sostiene_a:		; Hasta cero
	or a			;8796
	ld (ix+00bh),a		;8797   ; +0x0B nivel de la envolvente
	jr nz,env_volumen		;879a   ; env_volumen: A = nivel x
	ld a,(ix+006h)		;879c   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	and 08fh		;879f
	ld (ix+006h),a		;87a1   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	jr env_volumen		;87a4   ; env_volumen: A = nivel x
env_suelta:		; Soltada: baja a su paso
	ld a,(ix+00bh)		;87a6   ; +0x0B nivel de la envolvente
	ld d,(ix+011h)		;87a9   ; +0x11 bajada al soltar
	sub d			;87ac
	jr nc,env_suelta_a		;87ad   ; env_suelta_a: Puesto
	xor a			;87af
env_suelta_a:		; Puesto
	ld (ix+00bh),a		;87b0   ; +0x0B nivel de la envolvente
env_volumen:		; A = nivel x (volumen + 1) / 256
	push hl			;87b3
	ld e,(ix+00bh)		;87b4   ; +0x0B nivel de la envolvente
	ld d,000h		;87b7
	ld hl,00000h		;87b9
	ld a,(ix+006h)		;87bc   ; +0x06 volumen, y fase de la envolvente en los bits 4 a 7
	and 00fh		;87bf   ; 0 a 15
	inc a			;87c1
	ld b,a			;87c2
env_volumen_a:		; Una suma por punto
	add hl,de			;87c3
	djnz env_volumen_a		;87c4   ; env_volumen_a: Una suma por punto
	ld a,h			;87c6
	pop hl			;87c7
	ret			;87c8

; ----------------------------------------------------------------------
; ===== EMPEZAR UN EFECTO O UNA MUSICA =====
; ----------------------------------------------------------------------
empieza_efecto:		; Cuatro bytes por efecto: las partituras de sus dos voces
	ld hl,08967h		;87c9
	dec a			;87cc
	add a,a			;87cd   ; x2
	add a,a			;87ce   ; x4
	add a,l			;87cf
	ld l,a			;87d0
	adc a,h			;87d1
	sub l			;87d2
	ld h,a			;87d3
	xor a			;87d4
	ld (0ed02h),a		;87d5   ; 0xED02 efecto que se pide
	ld e,(hl)			;87d8   ; la primera
	inc hl			;87d9
	ld d,(hl)			;87da
	inc hl			;87db
	ld a,001h		;87dc
	ld (0ed05h),a		;87de   ; 0xED05 efecto en la primera voz
	ld (0ed74h),a		;87e1   ; 0xED74 voz 1 de los efectos
	ld (0ed76h),de		;87e4   ; 0xED76 por donde va
	ld a,(hl)			;87e8
	ld e,a			;87e9
	inc hl			;87ea
	ld d,(hl)			;87eb
	or d			;87ec   ; sin segunda
	jr z,empieza_efecto_a		;87ed   ; empieza_efecto_a: El mezclador que tenia la musica
	ld a,001h		;87ef
	ld (0ed04h),a		;87f1   ; 0xED04 efecto en la segunda voz
	ld (0ed97h),a		;87f4   ; 0xED97 voz 2 de los efectos
	ld (0ed99h),de		;87f7   ; 0xED99 por donde va
empieza_efecto_a:		; El mezclador que tenia la musica
	ld ix,0ed74h		;87fb   ; 0xED74 voz 1 de los efectos
	ld hl,0ee19h		;87ff   ; 0xEE19 mezclador del efecto
	call o_F7		;8802   ; o_F7: 0xF7 n
	ret			;8805
apaga_voz:		; La voz de la musica se queda muda
	call voz_muda		;8806   ; voz_muda: Su volumen, a cero
	ret			;8809
prepara_voces:		; Las tres fichas de la musica
	ld a,003h		;880a
	ld (0ee1ah),a		;880c   ; 0xEE1A voz que se prepara
	xor a			;880f
	ld (0ed09h),a		;8810   ; 0xED09 voz en curso, 0 los efectos
	ld ix,0ed0bh		;8813   ; 0xED0B voz 1 de la musica
	call prepara_voz		;8817   ; prepara_voz: A cero, con sus registros y su partitura
	ld ix,0ed2eh		;881a   ; 0xED2E voz 2 de la musica
	call prepara_voz		;881e   ; prepara_voz: A cero, con sus registros y su partitura
	ld ix,0ed51h		;8821   ; 0xED51 voz 3 de la musica
	call prepara_voz		;8825   ; prepara_voz: A cero, con sus registros y su partitura
	ret			;8828
prepara_voz:		; A cero, con sus registros y su partitura
	call voz_a_cero		;8829   ; voz_a_cero: 35 bytes
	ld a,(0ee1ah)		;882c   ; 0xEE1A voz que se prepara
	add a,005h		;882f   ; 8, 9 y 10
	ld (ix+007h),a		;8831   ; +0x07 registro del volumen
	ld a,(0ee1ah)		;8834   ; 0xEE1A voz que se prepara
	sub 003h		;8837   ; 0, 2 y 4
	add a,a			;8839   ; x2
	ld (ix+008h),a		;883a   ; +0x08 registro del tono
	call voz_partitura		;883d   ; voz_partitura: 13 bytes por musica, 4 por voz
	ret			;8840
voz_a_cero:		; 35 bytes
	push ix		;8841
	pop hl			;8843
	ld e,l			;8844
	ld d,h			;8845
	inc de			;8846
	ld (hl),000h		;8847
	ld bc,00022h		;8849
	ldir		;884c
	ld (ix+000h),001h		;884e   ; +0x00 lo que le queda a la nota
	ret			;8852
voz_partitura:		; 13 bytes por musica, 4 por voz: donde empieza y a donde vuelve
	ld a,(0ee1ah)		;8853   ; 0xEE1A voz que se prepara
	sub 003h		;8856
	add a,a			;8858   ; x2
	add a,a			;8859   ; x4
	push af			;885a
	ld a,(0ee1bh)		;885b   ; 0xEE1B musica
	ld b,a			;885e
	add a,a			;885f   ; 13 x la musica
	ld c,a			;8860
	add a,a			;8861   ; x2
	add a,c			;8862
	add a,a			;8863   ; x2
	add a,b			;8864
	ld hl,088b1h		;8865
	add a,l			;8868
	ld l,a			;8869
	adc a,h			;886a
	sub l			;886b
	ld h,a			;886c
	pop af			;886d
	add a,l			;886e
	ld l,a			;886f
	adc a,h			;8870
	sub l			;8871
	ld h,a			;8872
	ld e,(hl)			;8873
	inc hl			;8874
	ld d,(hl)			;8875
	inc hl			;8876
	ld (ix+002h),e		;8877   ; +0x02 por donde va (bajo)
	ld (ix+003h),d		;887a   ; +0x03 por donde va (alto)
	ld e,(hl)			;887d   ; a donde vuelve
	inc hl			;887e
	ld d,(hl)			;887f
	inc hl			;8880
	ld (ix+004h),e		;8881   ; +0x04 a donde vuelve (bajo)
	ld (ix+005h),d		;8884   ; +0x05 a donde vuelve (alto)
	ld (ix+021h),014h		;8887   ; 20 para el fundido
	ld a,(0ee1ah)		;888b   ; 0xEE1A voz que se prepara
	inc a			;888e
	ld (ix+01fh),a		;888f   ; +0x1F voz (bits 0-2), 4 ligada, 5 vibra ya, 7 con vibrato
	ld (0ee1ah),a		;8892   ; 0xEE1A voz que se prepara
	ret			;8895
empieza_musica:		; Prepara las voces, limpia el chip y a sonar
	call prepara_voces		;8896   ; prepara_voces: Las tres fichas de la musica
	call chip_a_cero		;8899   ; chip_a_cero: Los once registros
	ld hl,0edbah		;889c   ; 0xEDBA lo que tapan los efectos
	ld (hl),000h		;889f
	ld de,0edbbh		;88a1
	ld bc,00007h		;88a4
	ldir		;88a7
	call calla		;88a9   ; calla: Volumen a cero y sin fundido
	xor a			;88ac
	ld (0ed08h),a		;88ad   ; 0xED08 musica parada
	ret			;88b0

; ----------------------------------------------------------------------
; DATOS MUSICAS: 14 musicas de 13 bytes: tres voces, cada una con su principio
;   y su vuelta, y un 0
;   0x88b1..0x8967  (182 bytes)
DATA_MUSICAS:
	defw 08b2bh,08b34h,089c3h,089d2h,08a7bh,08a86h	; 88b1
	defb 000h	; 88bd
	defb 0a3h	; 88be
	defb 090h	; 88bf
	defb 0afh	; 88c0
	defb 090h	; 88c1
	defb 02bh	; 88c2
	defb 08eh	; 88c3
	defb 03ch	; 88c4
	defb 08eh	; 88c5
	defb 03bh	; 88c6
	defb 08fh	; 88c7
	defb 04fh	; 88c8
	defb 08fh	; 88c9
	defb 000h	; 88ca
	defb 00bh	; 88cb
	defb 094h	; 88cc
	defb 01fh	; 88cd
	defb 094h	; 88ce
	defb 033h	; 88cf
	defb 093h	; 88d0
	defb 044h	; 88d1
	defb 093h	; 88d2
	defb 07bh	; 88d3
	defb 094h	; 88d4
	defb 08fh	; 88d5
	defb 094h	; 88d6
	defb 000h	; 88d7
	defb 083h	; 88d8
	defb 096h	; 88d9
	defb 0cbh	; 88da
	defb 096h	; 88db
	defb 003h	; 88dc
	defb 095h	; 88dd
	defb 014h	; 88de
	defb 095h	; 88df
	defb 0abh	; 88e0
	defb 095h	; 88e1
	defb 0bfh	; 88e2
	defb 095h	; 88e3
	defb 000h	; 88e4
	defb 053h	; 88e5
	defb 09ah	; 88e6
	defb 067h	; 88e7
	defb 09ah	; 88e8
	defb 043h	; 88e9
	defb 099h	; 88ea
	defb 054h	; 88eb
	defb 099h	; 88ec
	defb 0cbh	; 88ed
	defb 099h	; 88ee
	defb 0e0h	; 88ef
	defb 099h	; 88f0
	defb 000h	; 88f1
	defb 00bh	; 88f2
	defb 09dh	; 88f3
	defb 01fh	; 88f4
	defb 09dh	; 88f5
	defb 04bh	; 88f6
	defb 09bh	; 88f7
	defb 05ch	; 88f8
	defb 09bh	; 88f9
	defb 02bh	; 88fa
	defb 09ch	; 88fb
	defb 03fh	; 88fc
	defb 09ch	; 88fd
	defb 000h	; 88fe
	defb 083h	; 88ff
	defb 09dh	; 8900
	defb 000h	; 8901
	defb 000h	; 8902
	defb 053h	; 8903
	defb 09eh	; 8904
	defb 000h	; 8905
	defb 000h	; 8906
	defb 023h	; 8907
	defb 09fh	; 8908
	defb 000h	; 8909
	defb 000h	; 890a
	defb 000h	; 890b
	defb 03bh	; 890c
	defb 0a0h	; 890d
	defb 000h	; 890e
	defb 000h	; 890f
	defb 05bh	; 8910
	defb 0a0h	; 8911
	defb 000h	; 8912
	defb 000h	; 8913
	defb 07bh	; 8914
	defb 0a0h	; 8915
	defb 000h	; 8916
	defb 000h	; 8917
	defb 000h	; 8918
	defb 09bh	; 8919
	defb 0a0h	; 891a
	defb 000h	; 891b
	defb 000h	; 891c
	defb 03bh	; 891d
	defb 0a1h	; 891e
	defb 000h	; 891f
	defb 000h	; 8920
	defb 0dbh	; 8921
	defb 0a1h	; 8922
	defb 000h	; 8923
	defb 000h	; 8924
	defb 000h	; 8925
	defb 033h	; 8926
	defb 0a2h	; 8927
	defb 000h	; 8928
	defb 000h	; 8929
	defb 083h	; 892a
	defb 0a2h	; 892b
	defb 000h	; 892c
	defb 000h	; 892d
	defb 0dbh	; 892e
	defb 0a2h	; 892f
	defb 000h	; 8930
	defb 000h	; 8931
	defb 000h	; 8932
	defb 00bh	; 8933
	defb 0a3h	; 8934
	defb 000h	; 8935
	defb 000h	; 8936
	defb 023h	; 8937
	defb 0a3h	; 8938
	defb 000h	; 8939
	defb 000h	; 893a
	defb 043h	; 893b
	defb 0a3h	; 893c
	defb 000h	; 893d
	defb 000h	; 893e
	defb 000h	; 893f
	defb 05bh	; 8940
	defb 0a3h	; 8941
	defb 000h	; 8942
	defb 000h	; 8943
	defb 083h	; 8944
	defb 0a3h	; 8945
	defb 000h	; 8946
	defb 000h	; 8947
	defb 0b3h	; 8948
	defb 0a3h	; 8949
	defb 000h	; 894a
	defb 000h	; 894b
	defb 000h	; 894c
	defb 0e3h	; 894d
	defb 0a3h	; 894e
	defb 000h	; 894f
	defb 000h	; 8950
	defb 013h	; 8951
	defb 0a4h	; 8952
	defb 000h	; 8953
	defb 000h	; 8954
	defb 043h	; 8955
	defb 0a4h	; 8956
	defb 000h	; 8957
	defb 000h	; 8958
	defb 000h	; 8959
	defb 073h	; 895a
	defb 0a4h	; 895b
	defb 075h	; 895c
	defb 0a4h	; 895d
	defb 073h	; 895e
	defb 0a4h	; 895f
	defb 075h	; 8960
	defb 0a4h	; 8961
	defb 073h	; 8962
	defb 0a4h	; 8963
	defb 075h	; 8964
	defb 0a4h	; 8965
	defb 000h	; 8966

; ----------------------------------------------------------------------
; DATOS EFECTOS: 23 efectos de 4 bytes: las partituras de sus dos voces (0 si
;   no hay segunda)
;   0x8967..0x89c3  (92 bytes)
DATA_EFECTOS:
	defw 0a47bh,0a48bh	; 8967
	defw 0a49bh,0a4dbh	; 896b
	defw 0a51bh,0a54bh	; 896f
	defw 0a573h,0a5ebh	; 8973
	defw 0a663h,0a6abh	; 8977
	defw 0a6fbh,0a7fbh	; 897b
	defw 0a8ebh,0a923h	; 897f
	defw 0a95bh,0a973h	; 8983
	defw 0a98bh,00000h	; 8987
	defw 0a9bbh,0a9ebh	; 898b
	defw 0aa1bh,0aa5bh	; 898f
	defw 0aa93h,00000h	; 8993
	defw 0aabbh,0ab53h	; 8997
	defw 0abebh,0ac2bh	; 899b
	defw 0ac6bh,0acd3h	; 899f
	defw 0ad3bh,0ad6bh	; 89a3
	defw 0ad9bh,0addbh	; 89a7
	defw 0ae1bh,0ae4bh	; 89ab
	defw 0ae83h,0ae9bh	; 89af
	defw 0aebbh,0aefbh	; 89b3
	defw 0af33h,0af63h	; 89b7
	defw 0af8bh,0afa3h	; 89bb
	defw 0afbbh,0afd3h	; 89bf

; ----------------------------------------------------------------------
; DATOS PARTITURAS: Las partituras: ordenes 0xF0 a 0xFF, y notas de dos bytes
;   (cuadros, octava y nota)
;   0x89c3..0xafeb  (9768 bytes)
DATA_PARTITURAS:
	defb 0fah,0c8h,0fah,001h,000h,001h,0c8h,0f4h,000h,01eh,001h,0f6h,0ffh,003h,00fh,0f1h	; 89c3  ................
	defb 00dh,00ch,034h,00ch,037h,00ch,040h,060h,039h,0f9h,030h,039h,018h,040h,018h,042h	; 89d3  ..4.7.@`9.09.@.B
	defb 060h,044h,0f9h,030h,044h,08ch,00ch,034h,00ch,037h,00ch,040h,060h,039h,0f9h,030h	; 89e3  `D.0D..4.7.@`9.0
	defb 039h,012h,042h,006h,044h,018h,045h,00ch,045h,006h,044h,006h,042h,048h,040h,0f9h	; 89f3  9.B.D.E.E.D.BH@.
	defb 030h,040h,08ch,00ch,034h,00ch,037h,00ch,040h,060h,039h,0f9h,030h,039h,018h,040h	; 8a03  0@..4.7.@`9.09.@
	defb 018h,042h,060h,044h,0f9h,030h,044h,08ch,00ch,034h,00ch,037h,00ch,040h,060h,039h	; 8a13  .B`D.0D..4.7.@`9
	defb 0f9h,030h,039h,0fch,012h,045h,006h,047h,018h,049h,00ch,049h,006h,047h,006h,045h	; 8a23  .09..E.G.I.I.G.E
	defb 048h,044h,0f9h,030h,044h,08ch,0fbh,00ch,034h,00ch,037h,00ch,040h,012h,042h,006h	; 8a33  HD.0D...4.7.@.B.
	defb 044h,048h,045h,0f9h,030h,045h,018h,048h,018h,051h,00ch,045h,006h,044h,006h,042h	; 8a43  DHE.0E.H.Q.E.D.B
	defb 048h,044h,0f9h,030h,044h,08ch,00ch,034h,00ch,037h,00ch,040h,012h,042h,006h,044h	; 8a53  HD.0D..4.7.@.B.D
	defb 048h,045h,030h,043h,030h,048h,00ch,048h,006h,047h,006h,045h,048h,044h,0f9h,030h	; 8a63  HE0C0H.H.G.EHD.0
	defb 044h,08ch,000h,0f2h,0f6h,0ffh,0f4h,000h,0f2h,0f6h,0ffh,0f4h,000h,01eh,001h,0f6h	; 8a73  D...............
	defb 0ffh,003h,00fh,0fah,0c8h,050h,000h,000h,001h,0c8h,0f1h,00bh,0a4h,060h,025h,0f9h	; 8a83  .....P.......`%.
	defb 060h,025h,060h,027h,0f9h,060h,027h,060h,025h,0f9h,060h,025h,060h,027h,0f9h,060h	; 8a93  `%`'.`'`%.`%`'.`
	defb 027h,060h,025h,0f9h,060h,025h,060h,027h,0f9h,060h,027h,060h,025h,0f9h,030h,025h	; 8aa3  '`%.`%`'.`'`%.0%
	defb 0fbh,0fah,0fah,0c8h,001h,000h,001h,0c8h,012h,042h,006h,044h,018h,045h,0fah,0b4h	; 8ab3  .........B.D.E..
	defb 050h,004h,000h,001h,0c8h,012h,040h,006h,047h,018h,050h,018h,04ah,006h,049h,006h	; 8ac3  P.....@.G.P.J.I.
	defb 047h,006h,045h,006h,049h,012h,047h,006h,045h,024h,047h,0fah,0fah,0c8h,001h,000h	; 8ad3  G.E.I.G.E$G.....
	defb 001h,0c8h,00ch,030h,00ch,034h,00ch,037h,012h,039h,006h,03bh,048h,040h,0f9h,030h	; 8ae3  ...0.4.7.9..H@.0
	defb 040h,018h,045h,018h,048h,018h,040h,048h,040h,0f9h,030h,040h,08ch,00ch,030h,00ch	; 8af3  @.E.H.@H@.0@..0.
	defb 034h,00ch,037h,012h,039h,006h,03bh,048h,040h,030h,040h,030h,043h,018h,040h,030h	; 8b03  4.7.9..H@0@0C.@0
	defb 040h,0f9h,00ch,040h,0fch,0f0h,004h,018h,058h,006h,057h,006h,055h,018h,054h,08ch	; 8b13  @..@....X.W.U.T.
	defb 000h,0f1h,00fh,0fah,0ffh,0ffh,019h,0c8h,0f1h,00eh,0fah,0ffh,0ffh,019h,0c8h,005h	; 8b23  ................
	defb 0c8h,0a4h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8b33  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8b43  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8b53  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8b63  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8b73  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8b83  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8b93  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8ba3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8bb3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8bc3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8bd3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8be3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8bf3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8c03  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8c13  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8c23  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8c33  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8c43  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8c53  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8c63  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8c73  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8c83  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8c93  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8ca3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8cb3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8cc3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8cd3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8ce3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8cf3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8d03  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8d13  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8d23  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8d33  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8d43  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8d53  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8d63  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8d73  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8d83  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8d93  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8da3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8db3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8dc3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8dd3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8de3  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8df3  ................
	defb 004h,010h,00ch,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h,004h,010h	; 8e03  ................
	defb 00ch,010h,00ch,010h,004h,010h,004h,010h,004h,010h,00ch,010h,004h,010h,004h,010h	; 8e13  ................
	defb 004h,010h,00ch,010h,000h,000h,00ch,018h,0f1h,00eh,0fah,0ffh,0ffh,003h,000h,001h	; 8e23  ................
	defb 0c8h,0f4h,000h,00fh,001h,0f6h,0ffh,005h,00fh,00ch,030h,00ch,032h,00ch,034h,024h	; 8e33  ..........0.2.4$
	defb 035h,00ch,037h,060h,034h,0f9h,018h,034h,018h,030h,024h,032h,00ch,034h,060h,034h	; 8e43  5.7`4..4.0$2.4`4
	defb 08ch,00ch,030h,00ch,032h,00ch,034h,024h,035h,00ch,037h,060h,034h,0f9h,018h,034h	; 8e53  ..0.2.4$5.7`4..4
	defb 018h,030h,024h,035h,00ch,034h,060h,030h,08ch,00ch,030h,00ch,032h,00ch,034h,024h	; 8e63  .0$5.4`0..0.2.4$
	defb 035h,00ch,037h,060h,034h,0f9h,018h,034h,018h,030h,024h,032h,00ch,034h,060h,034h	; 8e73  5.7`4..4.0$2.4`4
	defb 08ch,00ch,030h,00ch,032h,00ch,034h,024h,035h,00ch,037h,060h,034h,0f9h,018h,034h	; 8e83  ..0.2.4$5.7`4..4
	defb 018h,030h,024h,035h,00ch,034h,060h,030h,098h,0fah,0ffh,0ffh,001h,000h,001h,0c8h	; 8e93  .0$5.4`0........
	defb 0fch,018h,03bh,048h,03ah,018h,043h,024h,043h,024h,042h,018h,040h,030h,03ah,030h	; 8ea3  ...H:.C$C$B.@0:0
	defb 038h,030h,037h,030h,035h,048h,033h,018h,033h,018h,038h,018h,037h,018h,035h,018h	; 8eb3  80705H3.3.8.7.5.
	defb 033h,048h,033h,0fah,0ffh,0ffh,003h,000h,001h,0c8h,0fch,018h,038h,030h,03ah,0fbh	; 8ec3  3H3.........80:.
	defb 0fah,0ffh,0ffh,001h,000h,001h,0c8h,030h,03ah,048h,03ah,018h,043h,024h,043h,024h	; 8ed3  .......0:H:.C$C$
	defb 042h,018h,040h,030h,03ah,030h,038h,030h,037h,030h,03ah,030h,040h,030h,042h,030h	; 8ee3  B.@0:08070:0@0B0
	defb 043h,030h,047h,060h,047h,030h,045h,08ch,0f1h,00eh,0fah,0ffh,0ffh,003h,000h,001h	; 8ef3  C0G`G0E.........
	defb 0c8h,00ch,033h,00ch,035h,00ch,037h,024h,038h,00ch,03ah,060h,037h,0f9h,018h,037h	; 8f03  ..3.5.7$8.:`7..7
	defb 018h,033h,024h,035h,00ch,037h,060h,033h,08ch,00ch,033h,00ch,035h,00ch,037h,024h	; 8f13  .3$5.7`3..3.5.7$
	defb 038h,00ch,03ah,060h,037h,0f9h,018h,037h,018h,033h,024h,035h,00ch,033h,060h,033h	; 8f23  8.:`7..7.3$5.3`3
	defb 08ch,000h,0f2h,0f6h,0ffh,0f1h,00dh,0fah,0f2h,0f6h,0ffh,0f1h,00dh,0fah,0ffh,0ffh	; 8f33  ................
	defb 003h,000h,001h,0c8h,0f4h,000h,00fh,001h,0f6h,0ffh,005h,00fh,00ch,024h,00ch,025h	; 8f43  .............$.%
	defb 00ch,027h,024h,029h,00ch,02bh,018h,027h,0fch,018h,037h,024h,042h,00ch,044h,018h	; 8f53  .'$).+.'..7$B.D.
	defb 044h,0fbh,018h,024h,024h,025h,00ch,027h,018h,027h,0fch,018h,037h,024h,042h,00ch	; 8f63  D..$$%.'.'..7$B.
	defb 040h,00ch,040h,0fbh,00ch,024h,00ch,025h,00ch,027h,024h,029h,00ch,02bh,018h,027h	; 8f73  @.@..$.%.'$).+.'
	defb 0fch,018h,037h,024h,042h,00ch,044h,018h,044h,0fbh,018h,024h,024h,029h,00ch,027h	; 8f83  ..7$B.D.D..$$).'
	defb 018h,024h,0fch,018h,037h,024h,042h,00ch,040h,00ch,040h,0fbh,00ch,024h,00ch,025h	; 8f93  .$..7$B.@.@..$.%
	defb 00ch,027h,024h,028h,00ch,028h,018h,027h,0fch,018h,040h,024h,049h,00ch,047h,018h	; 8fa3  .'$(.(.'..@$I.G.
	defb 047h,0fbh,018h,024h,024h,025h,00ch,027h,018h,027h,0fch,018h,047h,024h,045h,00ch	; 8fb3  G..$$%.'.'..G$E.
	defb 042h,00ch,044h,0fbh,00ch,024h,00ch,025h,00ch,027h,024h,028h,00ch,028h,018h,027h	; 8fc3  B.D..$.%.'$(.(.'
	defb 0fch,018h,040h,024h,049h,00ch,047h,018h,047h,0fbh,018h,024h,024h,028h,00ch,027h	; 8fd3  ..@$I.G.G..$$(.'
	defb 018h,024h,0fch,018h,047h,024h,045h,00ch,042h,030h,044h,098h,018h,03ah,018h,037h	; 8fe3  .$..G$E.B0D..:.7
	defb 018h,03ah,024h,040h,024h,03ah,018h,038h,018h,037h,018h,027h,018h,035h,018h,025h	; 8ff3  .:$@$:.8.7.'.5.%
	defb 018h,033h,018h,023h,018h,033h,018h,023h,018h,030h,018h,030h,018h,028h,018h,030h	; 9003  .3.#.3.#.0.0.(.0
	defb 018h,040h,018h,03ah,018h,038h,018h,037h,060h,037h,060h,035h,098h,018h,03ah,018h	; 9013  .@.:.8.7`7`5..:.
	defb 037h,018h,03ah,024h,047h,024h,045h,018h,043h,030h,042h,030h,040h,030h,03ah,030h	; 9023  7.:$G$E.C0B0@0:0
	defb 037h,030h,038h,030h,03ah,030h,040h,030h,043h,060h,043h,030h,042h,0f9h,00ch,042h	; 9033  7080:0@0C`C0B..B
	defb 0fah,0ffh,0ffh,003h,000h,001h,0c8h,0f1h,00dh,00ch,027h,00ch,028h,00ch,02ah,024h	; 9043  ..........'.(.*$
	defb 02bh,00ch,02bh,018h,02ah,0fch,018h,03ah,024h,048h,00ch,047h,018h,047h,0fbh,018h	; 9053  +.+.*..:$H.G.G..
	defb 027h,024h,028h,00ch,028h,018h,027h,0fch,018h,043h,024h,045h,00ch,047h,00ch,043h	; 9063  '$(.(.'..C$E.G.C
	defb 0fbh,00ch,027h,00ch,028h,00ch,02ah,024h,02bh,00ch,02bh,018h,02ah,0fch,018h,03ah	; 9073  ..'.(.*$+.+.*..:
	defb 024h,048h,00ch,047h,018h,047h,0fbh,018h,027h,024h,028h,00ch,027h,018h,027h,0fch	; 9083  $H.G.G..'$(.'.'.
	defb 018h,050h,024h,04ah,00ch,048h,00ch,047h,0fbh,000h,0f2h,00ah,000h,0f1h,00eh,0fah	; 9093  .P$J.H.G........
	defb 0f2h,00ah,000h,0f1h,00eh,0fah,0ffh,0ffh,008h,0c8h,005h,0c8h,00ch,010h,00ch,010h	; 90a3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 90b3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 90c3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 90d3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 90e3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 90f3  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9103  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9113  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9123  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9133  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9143  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9153  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9163  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9173  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9183  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 9193  ................
	defb 00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h,00ch,010h	; 91a3  ................
	defb 00ch,010h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 91b3  ................
	defb 00ch,013h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h	; 91c3  ................
	defb 00ch,018h,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 91d3  ................
	defb 00ch,01ah,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h	; 91e3  ... . . . . . .
	defb 00ch,020h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h	; 91f3  . ..............
	defb 00ch,018h,00ch,015h,00ch,015h,00ch,015h,00ch,015h,00ch,015h,00ch,015h,00ch,015h	; 9203  ................
	defb 00ch,015h,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 9213  ................
	defb 00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 9223  ................
	defb 00ch,01ah,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 9233  ................
	defb 00ch,013h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,018h	; 9243  ................
	defb 00ch,018h,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 9253  ................
	defb 00ch,01ah,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h,00ch,020h	; 9263  ... . . . . . .
	defb 00ch,020h,00ch,015h,00ch,015h,00ch,015h,00ch,015h,00ch,017h,00ch,017h,00ch,017h	; 9273  . ..............
	defb 00ch,017h,00ch,018h,00ch,018h,00ch,018h,00ch,018h,00ch,019h,00ch,019h,00ch,019h	; 9283  ................
	defb 00ch,019h,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 9293  ................
	defb 00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah,00ch,01ah	; 92a3  ................
	defb 00ch,01ah,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 92b3  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 92c3  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 92d3  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 92e3  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 92f3  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 9303  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h	; 9313  ................
	defb 00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,00ch,013h,000h,000h,000h,000h	; 9323  ................
	defb 0f1h,00dh,0fah,0c8h,0c8h,004h,000h,001h,0c8h,0f4h,000h,001h,001h,0f6h,0ffh,005h	; 9333  ................
	defb 00fh,00eh,029h,00eh,034h,00eh,037h,00eh,034h,00eh,029h,00eh,034h,00eh,037h,00eh	; 9343  ..).4.7.4.).4.7.
	defb 034h,00eh,029h,00eh,033h,00eh,036h,00eh,033h,00eh,029h,00eh,033h,00eh,036h,00eh	; 9353  4.).3.6.3.).3.6.
	defb 033h,00eh,028h,00eh,032h,00eh,035h,00eh,032h,00eh,028h,00eh,032h,00eh,035h,00eh	; 9363  3.(.2.5.2.(.2.5.
	defb 032h,00eh,031h,00eh,035h,00eh,039h,00eh,035h,00eh,031h,00eh,035h,00eh,039h,00eh	; 9373  2.1.5.9.5.1.5.9.
	defb 035h,00eh,044h,00eh,039h,00eh,039h,00eh,039h,00eh,039h,00eh,039h,00eh,039h,00eh	; 9383  5.D.9.9.9.9.9.9.
	defb 039h,00eh,029h,00eh,034h,00eh,037h,00eh,034h,00eh,029h,00eh,034h,00eh,037h,00eh	; 9393  9.).4.7.4.).4.7.
	defb 034h,00eh,029h,00eh,033h,00eh,036h,00eh,033h,00eh,029h,00eh,033h,00eh,036h,00eh	; 93a3  4.).3.6.3.).3.6.
	defb 033h,00eh,028h,00eh,032h,00eh,035h,00eh,032h,00eh,028h,00eh,032h,00eh,035h,00eh	; 93b3  3.(.2.5.2.(.2.5.
	defb 032h,00eh,031h,00eh,035h,00eh,039h,00eh,035h,00eh,031h,00eh,035h,00eh,039h,00eh	; 93c3  2.1.5.9.5.1.5.9.
	defb 035h,00eh,019h,00eh,029h,00eh,029h,00eh,031h,00eh,029h,00eh,029h,00eh,019h,00eh	; 93d3  5...).).1.).)...
	defb 029h,00eh,029h,00eh,031h,00eh,029h,00eh,029h,00eh,019h,00eh,029h,00eh,029h,00eh	; 93e3  ).).1.).)...).).
	defb 031h,00eh,029h,00eh,029h,00eh,044h,00eh,039h,00eh,039h,00eh,039h,00eh,039h,00eh	; 93f3  1.).).D.9.9.9.9.
	defb 039h,00eh,039h,00eh,039h,000h,0f2h,0f6h,0f2h,0f6h,0ffh,0f1h,00eh,0fah,0ffh,0ffh	; 9403  9.9.9...........
	defb 003h,000h,001h,0c8h,0f4h,000h,00ah,001h,0f6h,0ffh,00ah,00fh,02ah,020h,038h,020h	; 9413  ............* 8
	defb 0f9h,00eh,020h,02ah,020h,038h,020h,0f9h,00eh,020h,02ah,01bh,038h,01bh,0f9h,00eh	; 9423  .. * 8 .. *.8...
	defb 01bh,02ah,01bh,038h,01bh,0f9h,00eh,01bh,02ah,019h,038h,019h,0f9h,00eh,019h,02ah	; 9433  .*.8....*.8....*
	defb 020h,038h,020h,0f9h,00eh,020h,02ah,020h,038h,020h,0f9h,00eh,020h,02ah,01bh,038h	; 9443   8 .. * 8 .. *.8
	defb 01bh,0f9h,00eh,01bh,02ah,01bh,038h,01bh,0f9h,00eh,01bh,02ah,019h,01ch,019h,00eh	; 9453  ....*.8....*....
	defb 019h,02ah,019h,01ch,019h,00eh,019h,02ah,019h,01ch,019h,00eh,019h,02ah,019h,038h	; 9463  .*.....*.....*.8
	defb 019h,0f9h,00eh,019h,000h,0f2h,00ah,000h,0f2h,00ah,000h,0f1h,00bh,0fah,0ffh,0ffh	; 9473  ................
	defb 001h,000h,001h,0c8h,0f4h,000h,00ah,001h,0f6h,0ffh,005h,00fh,02ah,039h,038h,039h	; 9483  ............*989
	defb 0f9h,00eh,039h,02ah,046h,038h,046h,0f9h,00eh,046h,02ah,045h,038h,045h,0f9h,00eh	; 9493  ..9*F8F..F*E8E..
	defb 045h,02ah,049h,038h,049h,0f9h,00eh,049h,0fch,00eh,042h,00eh,049h,00eh,049h,00eh	; 94a3  E*I8I..I..B.I.I.
	defb 049h,00eh,049h,00eh,049h,00eh,049h,00eh,049h,0fbh,02ah,039h,038h,039h,0f9h,00eh	; 94b3  I.I.I.I.I.*989..
	defb 039h,02ah,046h,038h,046h,0f9h,00eh,046h,02ah,045h,038h,045h,0f9h,00eh,045h,02ah	; 94c3  9*F8F..F*E8E..E*
	defb 049h,038h,049h,0f9h,00eh,049h,08eh,01ch,046h,01ch,049h,00eh,046h,08eh,01ch,046h	; 94d3  I8I..I..F.I.F..F
	defb 01ch,049h,00eh,046h,08eh,01ch,046h,01ch,049h,00eh,046h,0fch,00eh,042h,00eh,049h	; 94e3  .I.F..F.I.F..B.I
	defb 00eh,049h,00eh,049h,00eh,049h,00eh,049h,00eh,049h,00eh,049h,0fbh,000h,000h,018h	; 94f3  .I.I.I.I.I.I....
	defb 0f1h,00dh,0fah,0c8h,0c8h,002h,000h,001h,0c8h,0f4h,000h,010h,001h,0f8h,0ffh,004h	; 9503  ................
	defb 00fh,018h,035h,018h,039h,018h,038h,00ch,03bh,024h,035h,018h,039h,018h,038h,00ch	; 9513  ..5.9.8..$5.9.8.
	defb 03bh,024h,035h,018h,039h,018h,038h,00ch,03bh,024h,035h,018h,039h,018h,038h,018h	; 9523  .$5.9.8..$5.9.8.
	defb 03bh,018h,035h,018h,039h,018h,038h,00ch,03bh,024h,035h,018h,039h,018h,038h,00ch	; 9533  ..5.9.8..$5.9.8.
	defb 03bh,024h,035h,018h,039h,018h,038h,00ch,03bh,024h,035h,018h,039h,018h,038h,00ch	; 9543  .$5.9.8..$5.9.8.
	defb 03bh,00ch,035h,018h,036h,018h,03ah,018h,038h,00ch,03ah,024h,036h,018h,03ah,018h	; 9553  ..5.6.:.8.:$6.:.
	defb 038h,018h,03ah,00ch,036h,00ch,03ah,00ch,03ah,018h,03ah,00ch,038h,018h,03ah,00ch	; 9563  8.:.6.:.:.:.8.:.
	defb 036h,018h,036h,018h,038h,00ch,038h,018h,036h,00ch,039h,018h,038h,00ch,039h,018h	; 9573  6.6.8.8.6.9.8.9.
	defb 038h,00ch,039h,018h,038h,00ch,039h,018h,038h,00ch,039h,018h,038h,00ch,039h,018h	; 9583  8.9.8.9.8.9.8.9.
	defb 038h,00ch,039h,018h,038h,00ch,039h,018h,038h,00ch,039h,018h,038h,00ch,039h,018h	; 9593  8.9.8.9.8.9.8.9.
	defb 038h,00ch,039h,00ch,038h,000h,0f2h,0eeh,0f2h,0eeh,0ffh,0f1h,00ch,0fah,0c8h,0c8h	; 95a3  8.9.8...........
	defb 002h,000h,001h,0c8h,0f4h,000h,010h,001h,0f8h,0ffh,004h,00fh,018h,030h,018h,033h	; 95b3  .............0.3
	defb 018h,032h,00ch,036h,024h,030h,018h,033h,018h,032h,00ch,036h,024h,030h,018h,033h	; 95c3  .2.6$0.3.2.6$0.3
	defb 018h,032h,00ch,036h,024h,030h,018h,033h,018h,032h,018h,035h,018h,030h,018h,033h	; 95d3  .2.6$0.3.2.5.0.3
	defb 018h,032h,00ch,036h,024h,030h,018h,033h,018h,032h,00ch,036h,024h,030h,018h,033h	; 95e3  .2.6$0.3.2.6$0.3
	defb 018h,032h,00ch,036h,024h,030h,018h,033h,018h,032h,00ch,035h,00ch,030h,018h,031h	; 95f3  .2.6$0.3.2.5.0.1
	defb 018h,031h,018h,031h,00ch,031h,024h,030h,018h,031h,018h,031h,018h,030h,00ch,031h	; 9603  .1.1.1$0.1.1.0.1
	defb 00ch,031h,00ch,031h,018h,031h,00ch,031h,018h,031h,00ch,030h,018h,030h,018h,030h	; 9613  .1.1.1.1.1.0.0.0
	defb 00ch,030h,018h,030h,00ch,035h,0fch,0fch,018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch	; 9623  .0.0.5...8...5..
	defb 018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch,018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch	; 9633  .8...5...8...5..
	defb 018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch,018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch	; 9643  .8...5...8...5..
	defb 018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch,018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch	; 9653  .8...5...8...5..
	defb 018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch,018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch	; 9663  .8...5...8...5..
	defb 018h,038h,0fbh,0fbh,00ch,035h,0fch,0fch,00ch,038h,0fbh,0fbh,000h,0f2h,00ah,000h	; 9673  .8...5...8......
	defb 0f2h,00ah,000h,0f1h,00ch,0fah,032h,03ch,000h,000h,005h,0c8h,0f4h,000h,014h,001h	; 9683  ......2<........
	defb 0f7h,0ffh,009h,00fh,048h,025h,0f9h,00ch,025h,060h,025h,060h,025h,048h,025h,0f9h	; 9693  ....H%..%`%`%H%.
	defb 00ch,025h,018h,026h,048h,022h,0f9h,00ch,022h,060h,022h,060h,022h,060h,022h,0f9h	; 96a3  .%.&H".."`"`"`".
	defb 00ch,022h,048h,023h,0f9h,00ch,023h,060h,023h,0f9h,00ch,023h,060h,023h,060h,023h	; 96b3  ."H#..#`#..#`#`#
	defb 060h,024h,060h,013h,060h,026h,060h,027h,0f7h,008h,018h,025h,0f9h,0fbh,0fbh,0f7h	; 96c3  `$`.`&`'...%....
	defb 000h,0f8h,000h,003h,025h,0f9h,0f7h,008h,0fch,0fch,012h,025h,0f9h,003h,025h,0f9h	; 96d3  ....%......%..%.
	defb 018h,025h,0f9h,0fbh,0fbh,0f7h,000h,003h,025h,0f9h,0f7h,008h,0fch,0fch,009h,025h	; 96e3  .%......%......%
	defb 00ch,025h,0f9h,018h,025h,0f9h,0fbh,0fbh,0f7h,000h,003h,025h,0f9h,0f7h,008h,0fch	; 96f3  .%..%......%....
	defb 0fch,012h,025h,0f9h,003h,025h,0f9h,018h,025h,0f9h,0fbh,0fbh,0f7h,000h,003h,025h	; 9703  ..%..%..%......%
	defb 0f9h,0f7h,008h,0fch,0fch,009h,025h,00ch,025h,0f9h,018h,025h,0f9h,0fbh,0fbh,0f7h	; 9713  ......%.%..%....
	defb 000h,003h,025h,0f9h,0f7h,008h,0fch,0fch,012h,025h,0f9h,003h,025h,0f9h,018h,025h	; 9723  ..%......%..%..%
	defb 0f9h,0fbh,0fbh,0f7h,000h,003h,025h,0f9h,0f7h,008h,0fch,0fch,009h,025h,00ch,025h	; 9733  ......%......%.%
	defb 0f9h,018h,025h,0f9h,0fbh,0fbh,0f7h,000h,003h,025h,0f9h,0f7h,008h,0fch,0fch,012h	; 9743  ..%......%......
	defb 025h,0f9h,003h,025h,018h,026h,0f9h,0fbh,0fbh,0f7h,000h,003h,026h,0f9h,0f7h,008h	; 9753  %..%.&......&...
	defb 0fch,0fch,012h,026h,0f9h,003h,026h,018h,022h,0f9h,0fbh,0fbh,0f7h,000h,003h,022h	; 9763  ...&..&."......"
	defb 0f9h,0f7h,008h,0fch,0fch,012h,022h,0f9h,003h,022h,0f9h,018h,022h,0f9h,0fbh,0fbh	; 9773  ......"..".."...
	defb 0f7h,000h,003h,022h,0f9h,0f7h,008h,0fch,0fch,009h,022h,00ch,022h,0f9h,018h,022h	; 9783  ..."......".".."
	defb 0f9h,0fbh,0fbh,0f7h,000h,003h,022h,0f9h,0f7h,008h,0fch,0fch,012h,022h,0f9h,003h	; 9793  ......"......"..
	defb 022h,0f9h,018h,022h,0f9h,0fbh,0fbh,0f7h,000h,003h,022h,0f9h,0f7h,008h,0fch,0fch	; 97a3  ".."......".....
	defb 009h,022h,00ch,022h,0f9h,018h,022h,0f9h,0fbh,0fbh,0f7h,000h,003h,022h,0f9h,0f7h	; 97b3  .".".."......"..
	defb 008h,0fch,0fch,012h,022h,0f9h,003h,022h,0f9h,018h,022h,0f9h,0fbh,0fbh,0f7h,000h	; 97c3  ....".."..".....
	defb 003h,022h,0f9h,0f7h,008h,0fch,0fch,009h,022h,00ch,022h,0f9h,018h,022h,0f9h,0fbh	; 97d3  ."......".".."..
	defb 0fbh,0f7h,000h,003h,022h,0f9h,0f7h,008h,0fch,0fch,012h,022h,0f9h,003h,022h,0f9h	; 97e3  ...."......"..".
	defb 018h,022h,0f9h,0fbh,0fbh,0f7h,000h,003h,022h,0f9h,0f7h,008h,0fch,0fch,012h,022h	; 97f3  ."......"......"
	defb 0f9h,003h,022h,018h,023h,0f9h,0fbh,0fbh,0f7h,000h,003h,023h,0f9h,0f7h,008h,0fch	; 9803  ..".#......#....
	defb 0fch,012h,023h,0f9h,003h,023h,0f9h,018h,023h,0f9h,0fbh,0fbh,0f7h,000h,003h,023h	; 9813  ..#..#..#......#
	defb 0f9h,0f7h,008h,0fch,0fch,012h,023h,0f9h,003h,023h,018h,023h,0f9h,0fbh,0fbh,0f7h	; 9823  ......#..#.#....
	defb 000h,003h,023h,0f9h,0f7h,008h,0fch,0fch,012h,023h,0f9h,003h,023h,0f9h,018h,023h	; 9833  ..#......#..#..#
	defb 0f9h,0fbh,0fbh,0f7h,000h,003h,023h,0f9h,0f7h,008h,0fch,0fch,012h,023h,0f9h,003h	; 9843  ......#......#..
	defb 023h,018h,023h,0f9h,0fbh,0fbh,0f7h,000h,003h,023h,0f9h,0f7h,008h,0fch,0fch,012h	; 9853  #.#......#......
	defb 023h,0f9h,003h,023h,0f9h,018h,023h,0f9h,0fbh,0fbh,0f7h,000h,003h,023h,0f9h,0f7h	; 9863  #..#..#......#..
	defb 008h,0fch,0fch,012h,023h,0f9h,003h,023h,018h,023h,0f9h,0fbh,0fbh,0f7h,000h,003h	; 9873  ....#..#.#......
	defb 023h,0f9h,0f7h,008h,0fch,0fch,012h,023h,0f9h,003h,023h,0f9h,018h,023h,0f9h,0fbh	; 9883  #......#..#..#..
	defb 0fbh,0f7h,000h,003h,023h,0f9h,0f7h,008h,0fch,0fch,012h,023h,0f9h,003h,023h,018h	; 9893  ....#......#..#.
	defb 015h,0f9h,0fbh,0fbh,0f7h,000h,003h,015h,0f9h,0f7h,008h,0fch,0fch,012h,015h,0f9h	; 98a3  ................
	defb 003h,015h,0f9h,018h,015h,0f9h,0fbh,0fbh,0f7h,000h,003h,015h,0f9h,0f7h,008h,0fch	; 98b3  ................
	defb 0fch,012h,015h,0f9h,003h,015h,018h,016h,0f9h,0fbh,0fbh,0f7h,000h,003h,016h,0f9h	; 98c3  ................
	defb 0f7h,008h,0fch,0fch,012h,016h,0f9h,003h,016h,0f9h,018h,016h,0f9h,0fbh,0fbh,0f7h	; 98d3  ................
	defb 000h,003h,016h,0f9h,0f7h,008h,0fch,0fch,012h,016h,0f9h,003h,016h,018h,019h,0f9h	; 98e3  ................
	defb 0fbh,0fbh,0f7h,000h,003h,019h,0f9h,0f7h,008h,0fch,0fch,012h,019h,0f9h,003h,019h	; 98f3  ................
	defb 0f9h,018h,019h,0f9h,0fbh,0fbh,0f7h,000h,003h,019h,0f9h,0f7h,008h,0fch,0fch,012h	; 9903  ................
	defb 019h,0f9h,003h,019h,018h,01ah,0f9h,0fbh,0fbh,0f7h,000h,003h,01ah,0f9h,0f7h,008h	; 9913  ................
	defb 0fch,0fch,012h,01ah,0f9h,003h,01ah,0f9h,018h,01ah,0f9h,0fbh,0fbh,0f7h,000h,003h	; 9923  ................
	defb 01ah,0f9h,0f7h,008h,0fch,0fch,012h,01ah,0f9h,003h,01ah,000h,000h,00ch,020h,00ch	; 9933  .............. .
	defb 0f1h,00eh,0fah,0a0h,0b4h,006h,012h,002h,003h,0f4h,000h,00ah,001h,0feh,0ffh,00ah	; 9943  ................
	defb 00fh,014h,043h,014h,046h,014h,046h,014h,043h,014h,043h,014h,046h,014h,046h,014h	; 9953  ..C.F.F.C.C.F.F.
	defb 043h,014h,043h,014h,046h,014h,046h,014h,043h,014h,043h,014h,046h,014h,046h,014h	; 9963  C.C.F.F.C.C.F.F.
	defb 043h,014h,043h,014h,046h,014h,046h,014h,043h,014h,043h,014h,046h,014h,046h,014h	; 9973  C.C.F.F.C.C.F.F.
	defb 043h,014h,043h,014h,046h,014h,046h,014h,043h,014h,042h,014h,046h,014h,046h,014h	; 9983  C.C.F.F.C.B.F.F.
	defb 042h,014h,042h,014h,046h,014h,046h,014h,042h,014h,042h,014h,046h,014h,046h,014h	; 9993  B.B.F.F.B.B.F.F.
	defb 042h,014h,042h,014h,046h,014h,046h,014h,042h,014h,042h,014h,046h,014h,046h,014h	; 99a3  B.B.F.F.B.B.F.F.
	defb 042h,014h,042h,014h,046h,014h,046h,014h,042h,014h,042h,014h,046h,014h,046h,014h	; 99b3  B.B.F.F.B.B.F.F.
	defb 042h,000h,0f2h,0f6h,0ffh,0f1h,00eh,08ah,0f2h,0f6h,0ffh,0f1h,00eh,08ah,0fah,0a0h	; 99c3  B...............
	defb 0b4h,006h,012h,002h,003h,0f4h,000h,00ah,001h,0feh,0ffh,00ah,00fh,014h,044h,014h	; 99d3  ..............D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 99e3  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 99f3  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 9a03  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 9a13  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 9a23  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,014h,044h,014h	; 9a33  K.D...D.K.D...D.
	defb 04bh,014h,044h,014h,03bh,014h,044h,014h,04bh,014h,044h,014h,03bh,000h,0f2h,00ah	; 9a43  K.D...D.K.D.....
	defb 0f2h,00ah,000h,0f1h,00ch,0fah,0a0h,0b4h,005h,014h,002h,003h,0f4h,000h,000h,001h	; 9a53  ................
	defb 0feh,0ffh,005h,00fh,00ah,026h,00ah,026h,00ah,026h,00ah,02bh,00ah,02bh,00ah,02bh	; 9a63  .....&.&.&.+.+.+
	defb 00ah,036h,00ah,036h,00ah,036h,00ah,03bh,00ah,03bh,00ah,03bh,00ah,036h,00ah,036h	; 9a73  .6.6.6.......6.6
	defb 00ah,02bh,00ah,02bh,00ah,026h,00ah,026h,00ah,026h,00ah,02bh,00ah,02bh,00ah,02bh	; 9a83  .+.+.&.&.&.+.+.+
	defb 00ah,036h,00ah,036h,00ah,02bh,00ah,02bh,00ah,026h,00ah,026h,00ah,024h,00ah,024h	; 9a93  .6.6.+.+.&.&.$.$
	defb 00ah,024h,00ah,029h,00ah,029h,00ah,029h,00ah,034h,00ah,034h,00ah,034h,00ah,039h	; 9aa3  .$.).).).4.4.4.9
	defb 00ah,039h,00ah,039h,00ah,034h,00ah,034h,00ah,029h,00ah,029h,00ah,024h,00ah,024h	; 9ab3  .9.9.4.4.).).$.$
	defb 00ah,024h,00ah,029h,00ah,029h,00ah,029h,00ah,034h,00ah,034h,00ah,029h,00ah,029h	; 9ac3  .$.).).).4.4.).)
	defb 00ah,024h,00ah,024h,00ah,022h,00ah,022h,00ah,022h,00ah,027h,00ah,027h,00ah,027h	; 9ad3  .$.$.".".".'.'.'
	defb 00ah,032h,00ah,032h,00ah,032h,00ah,037h,00ah,037h,00ah,037h,00ah,032h,00ah,032h	; 9ae3  .2.2.2.7.7.7.2.2
	defb 00ah,027h,00ah,027h,00ah,022h,00ah,022h,00ah,022h,00ah,027h,00ah,027h,00ah,027h	; 9af3  .'.'.".".".'.'.'
	defb 00ah,032h,00ah,032h,00ah,027h,00ah,027h,00ah,022h,00ah,022h,00ah,021h,00ah,021h	; 9b03  .2.2.'.'.".".!.!
	defb 00ah,021h,00ah,026h,00ah,026h,00ah,026h,00ah,031h,00ah,031h,00ah,031h,00ah,036h	; 9b13  .!.&.&.&.1.1.1.6
	defb 00ah,036h,00ah,036h,00ah,031h,00ah,031h,00ah,026h,00ah,026h,00ah,021h,00ah,021h	; 9b23  .6.6.1.1.&.&.!.!
	defb 00ah,021h,00ah,026h,00ah,026h,00ah,026h,00ah,031h,00ah,031h,00ah,026h,00ah,026h	; 9b33  .!.&.&.&.1.1.&.&
	defb 00ah,021h,00ah,021h,000h,000h,0f9h,003h,0f1h,00ch,0fah,0fah,0fah,009h,005h,006h	; 9b43  .!.!............
	defb 0c8h,0f4h,000h,000h,001h,0f6h,0ffh,003h,00fh,009h,029h,009h,029h,009h,029h,009h	; 9b53  ..........).).).
	defb 029h,009h,029h,009h,029h,009h,029h,009h,029h,009h,036h,009h,036h,009h,036h,009h	; 9b63  ).).).).).6.6.6.
	defb 036h,009h,036h,009h,036h,009h,036h,009h,036h,009h,035h,009h,035h,009h,035h,009h	; 9b73  6.6.6.6.6.5.5.5.
	defb 035h,009h,035h,009h,035h,009h,035h,009h,035h,009h,039h,009h,039h,009h,039h,009h	; 9b83  5.5.5.5.5.9.9.9.
	defb 039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,044h,009h,039h,009h,039h,009h	; 9b93  9.9.9.9.9.D.9.9.
	defb 039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,029h,009h,029h,009h,029h,009h	; 9ba3  9.9.9.9.9.).).).
	defb 029h,009h,029h,009h,029h,009h,029h,009h,029h,009h,036h,009h,036h,009h,036h,009h	; 9bb3  ).).).).).6.6.6.
	defb 036h,009h,036h,009h,036h,009h,036h,009h,036h,009h,035h,009h,035h,009h,035h,009h	; 9bc3  6.6.6.6.6.5.5.5.
	defb 035h,009h,035h,009h,035h,009h,035h,009h,035h,009h,039h,009h,039h,009h,039h,009h	; 9bd3  5.5.5.5.5.9.9.9.
	defb 039h,009h,039h,009h,039h,009h,039h,009h,039h,0fah,0fah,0fah,003h,003h,005h,0c8h	; 9be3  9.9.9.9.9.......
	defb 009h,029h,012h,036h,012h,039h,009h,036h,009h,029h,012h,036h,012h,039h,009h,036h	; 9bf3  .).6.9.6.).6.9.6
	defb 009h,029h,012h,036h,012h,039h,009h,036h,0fah,0fah,0fah,009h,005h,006h,0c8h,009h	; 9c03  .).6.9.6........
	defb 044h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,000h	; 9c13  D.9.9.9.9.9.9.9.
	defb 0f2h,0eeh,0ffh,0f1h,00ch,0fah,0fah,0fah,0f2h,0eeh,0ffh,0f1h,00ch,0fah,0fah,0fah	; 9c23  ................
	defb 009h,005h,006h,0c8h,0f4h,000h,000h,001h,0f6h,0ffh,003h,00fh,009h,024h,009h,024h	; 9c33  .............$.$
	defb 009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,033h,009h,033h	; 9c43  .$.$.$.$.$.$.3.3
	defb 009h,033h,009h,033h,009h,033h,009h,033h,009h,033h,009h,033h,009h,032h,009h,032h	; 9c53  .3.3.3.3.3.3.2.2
	defb 009h,032h,009h,032h,009h,032h,009h,032h,009h,032h,009h,032h,009h,035h,009h,035h	; 9c63  .2.2.2.2.2.2.5.5
	defb 009h,035h,009h,035h,009h,035h,009h,035h,009h,035h,009h,035h,009h,042h,009h,039h	; 9c73  .5.5.5.5.5.5.B.9
	defb 009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,024h,009h,024h	; 9c83  .9.9.9.9.9.9.$.$
	defb 009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,033h,009h,033h	; 9c93  .$.$.$.$.$.$.3.3
	defb 009h,033h,009h,033h,009h,033h,009h,033h,009h,033h,009h,033h,009h,032h,009h,032h	; 9ca3  .3.3.3.3.3.3.2.2
	defb 009h,032h,009h,032h,009h,032h,009h,032h,009h,032h,009h,032h,009h,035h,009h,035h	; 9cb3  .2.2.2.2.2.2.5.5
	defb 009h,035h,009h,035h,009h,035h,009h,035h,009h,035h,009h,035h,0fah,0fah,0fah,003h	; 9cc3  .5.5.5.5.5.5....
	defb 003h,005h,0c8h,009h,027h,012h,033h,012h,035h,009h,033h,009h,027h,012h,033h,012h	; 9cd3  ....'.3.5.3.'.3.
	defb 035h,009h,033h,009h,027h,012h,033h,012h,035h,009h,033h,0fah,0fah,0fah,009h,005h	; 9ce3  5.3.'.3.5.3.....
	defb 006h,0c8h,009h,042h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h,009h,039h	; 9cf3  ...B.9.9.9.9.9.9
	defb 009h,039h,000h,0f2h,00ah,000h,0f1h,00eh,0f2h,00ah,000h,0f1h,00eh,0fah,0fah,0fah	; 9d03  .9..............
	defb 003h,005h,006h,0c8h,0f4h,000h,007h,001h,0f8h,0ffh,008h,00fh,01bh,020h,024h,020h	; 9d13  ............. $
	defb 0f9h,009h,020h,01bh,020h,024h,020h,0f9h,009h,020h,01bh,01bh,024h,01bh,0f9h,009h	; 9d23  .. . $ .. ..$...
	defb 01bh,01bh,01bh,024h,01bh,0f9h,009h,01bh,01bh,019h,024h,019h,0f9h,009h,019h,01bh	; 9d33  ...$......$.....
	defb 020h,024h,020h,0f9h,009h,020h,01bh,020h,024h,020h,0f9h,009h,020h,01bh,01bh,024h	; 9d43   $ .. . $ .. ..$
	defb 01bh,0f9h,009h,01bh,01bh,01bh,024h,01bh,0f9h,009h,01bh,009h,019h,012h,019h,012h	; 9d53  ......$.........
	defb 019h,009h,019h,009h,019h,012h,019h,012h,019h,009h,019h,009h,019h,012h,019h,012h	; 9d63  ................
	defb 019h,009h,019h,01bh,019h,024h,019h,0f9h,009h,019h,000h,000h,025h,0f9h,018h,025h	; 9d73  .....$......%..%
	defb 0f1h,00dh,0fah,0fah,0fah,003h,000h,001h,0c8h,0f4h,000h,01ah,001h,0ffh,0ffh,00ah	; 9d83  ................
	defb 00fh,01ch,028h,02ah,031h,00eh,030h,01ch,031h,01ch,036h,02ah,035h,00eh,033h,01ch	; 9d93  ..(*1.0.1.6*5.3.
	defb 031h,01ch,038h,01ch,038h,007h,036h,007h,035h,007h,033h,007h,031h,01ch,03ah,01ch	; 9da3  1.8.8.6.5.3.1.:.
	defb 036h,038h,035h,01ch,033h,01ch,028h,02ah,031h,00eh,030h,01ch,031h,01ch,033h,038h	; 9db3  685.3.(*1.0.1.38
	defb 030h,01ch,031h,01ch,036h,01ch,035h,01ch,033h,01ch,031h,01ch,030h,054h,031h,01ch	; 9dc3  0.1.6.5.3.1.0T1.
	defb 031h,02ah,03ah,00eh,03ah,01ch,037h,01ch,033h,038h,038h,038h,038h,01ch,03ah,01ch	; 9dd3  1*:.:.7.38888.:.
	defb 03ah,00eh,038h,00eh,037h,00eh,035h,00eh,037h,054h,038h,01ch,038h,02ah,03ah,00eh	; 9de3  :.8.7.5.7T8.8*:.
	defb 03ah,01ch,037h,01ch,033h,01ch,038h,01ch,037h,01ch,038h,01ch,035h,038h,031h,01ch	; 9df3  :.7.3.8.7.8.581.
	defb 02ah,01ch,030h,054h,030h,01ch,038h,02ah,041h,00eh,040h,01ch,041h,01ch,046h,02ah	; 9e03  *.0T0.8*A.@.A.F*
	defb 045h,00eh,043h,01ch,041h,01ch,048h,01ch,048h,007h,046h,007h,045h,007h,043h,007h	; 9e13  E.C.A.H.H.F.E.C.
	defb 041h,01ch,04ah,01ch,046h,038h,045h,01ch,043h,01ch,038h,02ah,041h,00eh,040h,01ch	; 9e23  A.J.F8E.C.8*A.@.
	defb 041h,01ch,046h,01ch,045h,01ch,043h,01ch,041h,01ch,046h,01ch,045h,00eh,046h,00eh	; 9e33  A.F.E.C.A.F.E.F.
	defb 043h,01ch,041h,01ch,040h,054h,041h,000h,0f2h,0eeh,0ffh,0f1h,00dh,0fah,0fah,0fah	; 9e43  C.A.@TA.........
	defb 0f2h,0eeh,0ffh,0f1h,00dh,0fah,0fah,0fah,003h,000h,001h,0c8h,0f4h,000h,00ah,001h	; 9e53  ................
	defb 0fch,0ffh,005h,00fh,09ch,01ch,011h,01ch,021h,01ch,01ah,01ch,016h,01ch,018h,01ch	; 9e63  ........!.......
	defb 019h,01ch,01ah,01ch,020h,01ch,021h,01ch,011h,038h,016h,01ch,018h,01ch,01ah,01ch	; 9e73  .... .!..8......
	defb 018h,01ch,016h,01ch,015h,01ch,013h,01ch,011h,01ch,016h,01ch,018h,01ch,016h,01ch	; 9e83  ................
	defb 015h,01ch,013h,038h,018h,038h,018h,01ch,011h,01ch,013h,01ch,011h,01ch,010h,01ch	; 9e93  ...8.8..........
	defb 00ah,01ch,00ah,01ch,013h,01ch,013h,01ch,018h,01ch,017h,01ch,015h,01ch,013h,01ch	; 9ea3  ................
	defb 00ah,01ch,00ah,01ch,003h,01ch,003h,01ch,018h,01ch,017h,01ch,015h,01ch,013h,01ch	; 9eb3  ................
	defb 00ah,01ch,00ah,01ch,013h,01ch,013h,01ch,018h,01ch,017h,01ch,015h,01ch,013h,01ch	; 9ec3  ................
	defb 00ah,01ch,00ah,01ch,003h,01ch,003h,01ch,018h,01ch,01ah,01ch,016h,01ch,018h,01ch	; 9ed3  ................
	defb 011h,01ch,021h,01ch,01ah,01ch,016h,01ch,018h,01ch,019h,01ch,01ah,01ch,020h,01ch	; 9ee3  ..!........... .
	defb 021h,01ch,011h,038h,016h,01ch,018h,01ch,01ah,01ch,018h,01ch,016h,01ch,015h,01ch	; 9ef3  !..8............
	defb 011h,01ch,016h,01ch,016h,038h,018h,01ch,01ah,01ch,018h,01ch,016h,01ch,013h,01ch	; 9f03  .....8..........
	defb 018h,01ch,018h,01ch,011h,0fch,01ch,008h,01ch,001h,000h,0f2h,00ah,000h,0f1h,00ch	; 9f13  ................
	defb 0f2h,00ah,000h,0f1h,00ch,0fah,0fah,0fah,003h,000h,001h,0c8h,0f4h,000h,01ah,001h	; 9f23  ................
	defb 0ffh,0ffh,00ah,00fh,09ch,02ah,028h,00eh,028h,01ch,02ah,01ch,033h,02ah,031h,00eh	; 9f33  .....*(.(.*.3*1.
	defb 030h,01ch,02ah,01ch,030h,01ch,035h,007h,033h,007h,031h,007h,030h,007h,02ah,01ch	; 9f43  0.*.0.5.3.1.0.*.
	defb 036h,01ch,033h,038h,031h,01ch,030h,09ch,02ah,028h,00eh,028h,01ch,02ah,01ch,030h	; 9f53  6.381.0.*(.(.*.0
	defb 038h,028h,01ch,02ah,01ch,033h,01ch,031h,01ch,030h,01ch,028h,01ch,028h,054h,028h	; 9f63  8(.*.3.1.0.(.(T(
	defb 01ch,028h,0fch,0fch,0fah,0fah,0fah,002h,001h,002h,0c8h,02ah,041h,00eh,041h,038h	; 9f73  .(.........*A.A8
	defb 03ah,038h,040h,038h,040h,038h,041h,038h,03ah,070h,040h,0fbh,0fbh,0fah,0fah,0fah	; 9f83  :8@8@8A8:p@.....
	defb 003h,001h,002h,0c8h,02ah,051h,00eh,055h,01ch,053h,01ch,051h,01ch,050h,01ch,04ah	; 9f93  ....*Q.U.S.Q.P.J
	defb 01ch,050h,01ch,048h,01ch,045h,00eh,043h,00eh,045h,02ah,047h,00eh,048h,01ch,048h	; 9fa3  .P.H.E.C.E*G.H.H
	defb 0f4h,001h,0f0h,002h,007h,028h,007h,030h,007h,033h,007h,036h,007h,038h,007h,040h	; 9fb3  .....(.0.3.6.8.@
	defb 007h,043h,007h,046h,007h,048h,007h,050h,007h,053h,007h,056h,0f4h,002h,0fah,0fah	; 9fc3  .C.F.H.P.S.V....
	defb 0fah,003h,000h,001h,0c8h,0f1h,00ch,02ah,038h,00eh,038h,01ch,03ah,01ch,043h,02ah	; 9fd3  .......*8.8.:.C*
	defb 041h,00eh,040h,01ch,03ah,01ch,040h,01ch,045h,007h,043h,007h,041h,007h,040h,007h	; 9fe3  A.@.:.@.E.C.A.@.
	defb 03ah,01ch,046h,01ch,043h,038h,041h,01ch,040h,09ch,02ah,038h,00eh,038h,01ch,03ah	; 9ff3  :.F.C8A.@.*8.8.:
	defb 01ch,043h,0f0h,004h,0fbh,00eh,041h,0fch,00eh,045h,0fbh,00eh,040h,0fch,00eh,043h	; a003  .C....A..E..@..C
	defb 0fbh,00eh,03ah,0fch,00eh,041h,0fbh,00eh,043h,0fch,00eh,046h,0fah,0fah,0fah,003h	; a013  ..:..A..C..F....
	defb 000h,001h,0c8h,01ch,041h,00eh,043h,00eh,040h,01ch,038h,01ch,038h,054h,038h,000h	; a023  ....A.C.@.8.8T8.
	defb 000h,003h,022h,0f9h,0f7h,008h,0fch,0fch,0f1h,00ch,0fah,0fah,0fah,008h,002h,002h	; a033  ..".............
	defb 0c8h,012h,038h,006h,037h,006h,035h,006h,033h,0fch,0fah,0fah,0fah,003h,001h,001h	; a043  ..8.7.5.3.......
	defb 0c8h,024h,035h,000h,0f2h,0eeh,0ffh,0f1h,0f2h,0eeh,0ffh,0f1h,00bh,0fah,0fah,0fah	; a053  .$5.............
	defb 008h,002h,002h,0c8h,012h,033h,006h,033h,006h,032h,006h,030h,0fch,0fah,0fah,0fah	; a063  .....3.3.2.0....
	defb 003h,001h,001h,0c8h,024h,032h,000h,0f2h,0f2h,00ah,000h,0f1h,00bh,0fah,0fah,0fah	; a073  ....$2..........
	defb 008h,002h,002h,0c8h,012h,025h,006h,025h,006h,025h,006h,025h,0fch,0fah,0fah,0fah	; a083  .....%.%.%.%....
	defb 003h,001h,001h,0c8h,024h,025h,000h,000h,0f0h,002h,0f1h,00ch,0fah,0fah,0fah,007h	; a093  ....$%..........
	defb 000h,001h,0c8h,0f4h,000h,00ah,001h,0feh,0ffh,00ah,00fh,00eh,03ah,007h,035h,007h	; a0a3  ............:.5.
	defb 035h,0fch,0fah,0fah,0fah,000h,000h,001h,0c8h,0fbh,01ch,03ah,087h,0fah,0fah,0fah	; a0b3  5..........:....
	defb 007h,000h,001h,0c8h,007h,035h,007h,035h,007h,03ah,007h,038h,007h,033h,007h,033h	; a0c3  .....5.5.:.8.3.3
	defb 007h,038h,007h,037h,007h,035h,007h,033h,007h,037h,0fch,0fah,0fah,0fah,000h,000h	; a0d3  .8.7.5.3.7......
	defb 001h,0c8h,01ch,035h,0f9h,02ah,035h,0fah,0fah,0fah,007h,001h,001h,0c8h,0fbh,08eh	; a0e3  ...5.*5.........
	defb 00eh,03ah,007h,035h,007h,035h,0fah,0fah,0fah,000h,000h,001h,0c8h,0fch,01ch,03ah	; a0f3  .:.5.5.........:
	defb 0fbh,087h,0fah,0fah,0fah,007h,000h,001h,0c8h,007h,035h,007h,035h,007h,03ah,007h	; a103  ..........5.5.:.
	defb 038h,007h,033h,007h,033h,007h,038h,007h,040h,007h,03ah,007h,038h,007h,040h,0fch	; a113  8.3.3.8.@.:.8.@.
	defb 0fah,0fah,0fah,000h,000h,001h,0c8h,038h,042h,0f9h,01ch,042h,0f9h,00eh,042h,0fbh	; a123  .......8B..B..B.
	defb 000h,0f2h,0eeh,0ffh,0f0h,002h,0f1h,00ch,0f2h,0eeh,0ffh,0f0h,002h,0f1h,00ch,0fah	; a133  ................
	defb 0fah,0fah,007h,000h,001h,0c8h,0f4h,000h,00ah,001h,0fch,0ffh,00ah,00fh,00eh,035h	; a143  ...............5
	defb 007h,032h,007h,032h,0fah,0fah,0fah,000h,000h,001h,0c8h,0fch,01ch,035h,0fbh,087h	; a153  .2.2.........5..
	defb 0fah,0fah,0fah,007h,000h,001h,0c8h,007h,032h,007h,032h,007h,035h,007h,033h,007h	; a163  ........2.2.5.3.
	defb 030h,007h,030h,007h,033h,007h,033h,007h,032h,007h,030h,007h,033h,0fah,0fah,0fah	; a173  0.0.3.3.2.0.3...
	defb 000h,000h,001h,0c8h,0fch,01ch,032h,0f9h,02ah,032h,0fbh,0fah,0fah,0fah,007h,000h	; a183  ......2.*2......
	defb 001h,0c8h,08eh,00eh,035h,007h,032h,007h,032h,0fah,0fah,0fah,000h,000h,001h,0c8h	; a193  ....5.2.2.......
	defb 0fch,01ch,035h,087h,0fbh,0fah,0fah,0fah,007h,000h,001h,0c8h,007h,032h,007h,032h	; a1a3  ..5..........2.2
	defb 007h,035h,007h,033h,007h,030h,007h,030h,007h,033h,007h,037h,007h,035h,007h,033h	; a1b3  .5.3.0.0.3.7.5.3
	defb 007h,038h,0fah,0fah,0fah,000h,000h,001h,0c8h,0fch,01ch,03bh,0f9h,02ah,03bh,0f9h	; a1c3  .8...........*..
	defb 01ch,03bh,000h,0f2h,00ah,000h,0f0h,002h,0f2h,00ah,000h,0f0h,002h,0f1h,00dh,0fah	; a1d3  ................
	defb 0fah,0fah,007h,000h,001h,0c8h,00eh,01ah,00eh,015h,00eh,01ah,00eh,015h,00eh,01ah	; a1e3  ................
	defb 00eh,015h,00eh,018h,00eh,013h,00eh,01ah,00eh,015h,00eh,01ah,00eh,015h,00eh,01ah	; a1f3  ................
	defb 00eh,015h,00eh,01ah,00eh,015h,00eh,01ah,00eh,015h,00eh,01ah,00eh,015h,00eh,01ah	; a203  ................
	defb 00eh,015h,00eh,018h,00eh,013h,00eh,018h,00eh,013h,00eh,017h,00eh,012h,00eh,017h	; a213  ................
	defb 00eh,012h,00eh,017h,00eh,012h,00eh,017h,000h,000h,013h,01ch,018h,01ch,018h,01ch	; a223  ................
	defb 0f1h,00dh,0fah,0fah,0fah,006h,000h,001h,0c8h,0f4h,000h,00fh,001h,0fbh,0ffh,00ah	; a233  ................
	defb 00fh,009h,036h,009h,03bh,009h,03ah,0fah,0fah,0fah,002h,000h,001h,0c8h,01bh,03bh	; a243  ..6...:.........
	defb 0f9h,012h,03bh,0fah,0fah,0fah,006h,000h,001h,0c8h,009h,03bh,009h,042h,009h,042h	; a253  .............B.B
	defb 009h,042h,00dh,044h,004h,044h,009h,047h,012h,046h,0fah,0fah,0fah,016h,000h,001h	; a263  .B.D.D.G.F......
	defb 0c8h,004h,046h,004h,046h,0fah,0fah,0fah,002h,000h,001h,0c8h,036h,046h,000h,0f2h	; a273  ..F.F.......6F..
	defb 0f2h,0eeh,0ffh,0f1h,00dh,0fah,0fah,0fah,006h,000h,001h,0c8h,0f4h,000h,00fh,001h	; a283  ................
	defb 005h,000h,00ah,00fh,009h,033h,009h,036h,009h,036h,0fah,0fah,0fah,002h,000h,001h	; a293  .....3.6.6......
	defb 0c8h,01bh,036h,0f9h,012h,036h,0fah,0fah,0fah,006h,000h,001h,0c8h,009h,036h,009h	; a2a3  ..6..6........6.
	defb 03bh,009h,03bh,009h,03bh,00dh,041h,004h,041h,009h,044h,012h,043h,0fah,0fah,0fah	; a2b3  ......A.A.D.C...
	defb 016h,000h,001h,0c8h,004h,043h,004h,043h,0fah,0fah,0fah,002h,000h,001h,0c8h,036h	; a2c3  .....C.C.......6
	defb 043h,000h,0f2h,00ah,000h,0f1h,00eh,0fah,0f2h,00ah,000h,0f1h,00eh,0fah,0fah,0fah	; a2d3  C...............
	defb 006h,000h,001h,0c8h,01bh,01bh,01bh,016h,01bh,013h,009h,012h,009h,00bh,009h,012h	; a2e3  ................
	defb 009h,014h,009h,00bh,009h,014h,009h,016h,009h,00bh,009h,016h,009h,00bh,009h,016h	; a2f3  ................
	defb 009h,00bh,01bh,016h,000h,000h,033h,007h,0f1h,00ch,0fah,0a0h,0c8h,006h,014h,002h	; a303  ......3.........
	defb 003h,086h,018h,03bh,018h,042h,018h,048h,00ch,047h,000h,0f2h,0f6h,0ffh,0f1h,00ch	; a313  .....B.H.G......
	defb 0f2h,0f6h,0ffh,0f1h,00ch,0fah,0a0h,0c8h,006h,014h,002h,003h,08ch,006h,032h,012h	; a323  ..............2.
	defb 027h,006h,037h,012h,034h,006h,03bh,012h,034h,018h,04bh,000h,0f2h,000h,000h,0f1h	; a333  '.7.4...4.K.....
	defb 0f2h,000h,000h,0f1h,00ch,0fah,0a0h,0c8h,006h,016h,002h,003h,018h,027h,018h,02bh	; a343  .............'.+
	defb 018h,034h,018h,037h,000h,000h,0fah,0fah,0f1h,00dh,0fah,064h,078h,003h,000h,001h	; a353  .4.7.......dx...
	defb 0c8h,0f4h,000h,012h,001h,0fah,0ffh,00ch,00fh,014h,02bh,00ah,034h,01eh,038h,0f9h	; a363  ..........+.4.8.
	defb 014h,038h,00ah,034h,00ah,02bh,00ah,034h,00ah,041h,03ch,03bh,000h,0f2h,0f6h,0ffh	; a373  .8.4.+.4.A<.....
	defb 0f2h,0f6h,0ffh,0f1h,00ch,0fah,064h,078h,003h,000h,001h,0c8h,0f4h,000h,012h,001h	; a383  ......dx........
	defb 0fah,0ffh,00ch,00fh,014h,028h,00ah,02bh,01eh,034h,0f9h,014h,034h,00ah,02bh,00ah	; a393  .....(.+.4..4.+.
	defb 028h,00ah,02bh,00ah,034h,03ch,034h,000h,0f2h,00ah,000h,0f1h,00ah,08ah,0fah,064h	; a3a3  (.+.4<4........d
	defb 0f2h,00ah,000h,0f1h,00ah,08ah,0fah,064h,078h,003h,000h,001h,0c8h,0f4h,000h,012h	; a3b3  .......dx.......
	defb 001h,0f8h,0ffh,00ch,00fh,014h,02bh,00ah,034h,01eh,038h,0f9h,014h,038h,00ah,034h	; a3c3  ......+.4.8..8.4
	defb 00ah,02bh,00ah,034h,00ah,041h,03ch,03bh,000h,000h,0fah,006h,000h,001h,0c8h,009h	; a3d3  .+.4.A<.........
	defb 0f1h,00dh,0fah,0c8h,0dch,003h,000h,001h,0c8h,0f4h,000h,014h,001h,0f8h,0ffh,00ah	; a3e3  ................
	defb 00fh,02ah,024h,007h,024h,007h,024h,01ch,027h,00eh,027h,00eh,026h,007h,024h,007h	; a3f3  .*$.$.$.'.'.&.$.
	defb 024h,0fch,0fah,0c8h,0c8h,001h,000h,001h,0c8h,054h,024h,000h,0f1h,00dh,0fah,0c8h	; a403  $........T$.....
	defb 0f1h,00dh,0fah,0c8h,0dch,003h,000h,001h,0c8h,0f4h,000h,014h,001h,0f8h,0ffh,00ah	; a413  ................
	defb 00fh,02ah,01bh,007h,01bh,007h,01bh,01ch,022h,00eh,022h,00eh,022h,007h,01bh,007h	; a423  .*......"."."...
	defb 01bh,0fch,0fah,0c8h,0c8h,001h,000h,001h,0c8h,054h,01bh,000h,0f2h,012h,000h,0f1h	; a433  .........T......
	defb 0f2h,012h,000h,0f1h,00eh,0fah,0c8h,0dch,003h,000h,001h,0c8h,0f4h,000h,014h,001h	; a443  ................
	defb 0f8h,0ffh,00ah,00fh,02ah,014h,007h,014h,007h,014h,01ch,017h,00eh,017h,00eh,019h	; a453  ....*...........
	defb 007h,01bh,007h,01bh,0fch,0fah,0c8h,0c8h,001h,000h,001h,0c8h,054h,01bh,000h,000h	; a463  ............T...
	defb 0f0h,003h,088h,000h,000h,000h,001h,0f0h,0f2h,000h,000h,0f1h,00dh,0fah,0fah,0fah	; a473  ................
	defb 002h,000h,001h,0c8h,004h,056h,000h,0f2h,0f2h,000h,000h,0f1h,00ch,0fah,0fah,0fah	; a483  .....V..........
	defb 002h,000h,001h,0c8h,004h,052h,000h,000h,0f2h,000h,000h,0f1h,008h,0fah,0fah,0fah	; a493  .....R..........
	defb 002h,000h,001h,0c8h,001h,060h,001h,05ah,001h,060h,001h,05ah,001h,060h,001h,05ah	; a4a3  .....`.Z.`.Z.`.Z
	defb 001h,060h,001h,05ah,001h,060h,001h,05ah,001h,060h,001h,05ah,001h,060h,001h,05ah	; a4b3  .`.Z.`.Z.`.Z.`.Z
	defb 001h,060h,001h,05ah,001h,060h,001h,05ah,001h,060h,001h,05ah,001h,060h,001h,05ah	; a4c3  .`.Z.`.Z.`.Z.`.Z
	defb 001h,060h,001h,05ah,000h,0f2h,000h,000h,0f2h,000h,000h,0f1h,009h,0fah,0fah,0fah	; a4d3  .`.Z............
	defb 002h,000h,001h,0c8h,001h,066h,001h,062h,001h,066h,001h,062h,001h,066h,001h,062h	; a4e3  .....f.b.f.b.f.b
	defb 001h,066h,001h,062h,001h,066h,001h,062h,001h,066h,001h,062h,001h,066h,001h,062h	; a4f3  .f.b.f.b.f.b.f.b
	defb 001h,066h,001h,062h,001h,066h,001h,062h,001h,066h,001h,062h,001h,066h,001h,062h	; a503  .f.b.f.b.f.b.f.b
	defb 001h,066h,001h,062h,000h,000h,0fch,0fah,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah	; a513  .f.b............
	defb 002h,000h,001h,0c8h,0f7h,000h,0f8h,000h,001h,014h,001h,015h,001h,014h,081h,001h	; a523  ................
	defb 021h,001h,022h,001h,023h,001h,025h,001h,028h,001h,02bh,001h,033h,001h,036h,001h	; a533  !.".#.%.(.+.3.6.
	defb 03ah,000h,0f2h,000h,000h,0f1h,00dh,0fah,0f2h,000h,000h,0f1h,00dh,0fah,0fah,0fah	; a543  :...............
	defb 002h,000h,001h,0c8h,001h,016h,001h,017h,001h,016h,081h,001h,023h,001h,024h,001h	; a553  ............#.$.
	defb 025h,001h,027h,001h,02ah,001h,031h,001h,035h,001h,038h,001h,040h,000h,000h,001h	; a563  %.'.*.1.5.8.@...
	defb 0f2h,000h,000h,0f1h,00ch,0f0h,000h,0f7h,000h,0f8h,000h,083h,001h,01ah,001h,020h	; a573  ...............
	defb 001h,022h,001h,024h,001h,028h,001h,02ah,001h,030h,001h,032h,001h,034h,001h,038h	; a583  .".$.(.*.0.2.4.8
	defb 001h,03ah,001h,040h,001h,042h,001h,044h,001h,048h,001h,02ah,001h,030h,001h,032h	; a593  .:.@.B.D.H.*.0.2
	defb 001h,034h,001h,038h,001h,03ah,001h,040h,001h,042h,001h,044h,001h,048h,001h,04ah	; a5a3  .4.8.:.@.B.D.H.J
	defb 001h,050h,001h,052h,001h,054h,001h,058h,0fch,001h,03ah,001h,040h,001h,042h,001h	; a5b3  .P.R.T.X..:.@.B.
	defb 044h,001h,048h,001h,04ah,001h,050h,001h,052h,001h,054h,001h,058h,001h,05ah,001h	; a5c3  D.H.J.P.R.T.X.Z.
	defb 060h,001h,062h,001h,064h,0fch,001h,068h,001h,06ah,001h,070h,001h,072h,001h,074h	; a5d3  `.b.d..h.j.p.r.t
	defb 001h,078h,000h,0f2h,000h,000h,0f1h,00dh,0f2h,000h,000h,0f1h,00dh,0f0h,000h,0f7h	; a5e3  .x..............
	defb 000h,0f8h,000h,001h,020h,001h,022h,001h,024h,001h,026h,001h,02ah,001h,030h,001h	; a5f3  .... .".$.&.*.0.
	defb 032h,001h,034h,001h,036h,001h,03ah,001h,040h,001h,042h,001h,044h,001h,046h,001h	; a603  2.4.6.:.@.B.D.F.
	defb 04ah,0fch,001h,030h,001h,032h,001h,034h,001h,036h,001h,03ah,001h,040h,001h,042h	; a613  J..0.2.4.6.:.@.B
	defb 001h,044h,001h,046h,001h,04ah,001h,050h,001h,052h,001h,054h,001h,056h,001h,05ah	; a623  .D.F.J.P.R.T.V.Z
	defb 0fch,001h,040h,001h,042h,001h,044h,001h,046h,001h,04ah,001h,050h,001h,052h,001h	; a633  ..@.B.D.F.J.P.R.
	defb 054h,001h,056h,001h,05ah,001h,060h,001h,062h,001h,064h,001h,066h,001h,06ah,001h	; a643  T.V.Z.`.b.d.f.j.
	defb 070h,001h,072h,001h,074h,001h,076h,001h,07ah,000h,000h,000h,000h,000h,000h,000h	; a653  p.r.t.v.z.......
	defb 0f2h,000h,000h,0f1h,00ch,0f0h,000h,001h,030h,001h,031h,001h,032h,001h,033h,001h	; a663  ........0.1.2.3.
	defb 034h,001h,035h,001h,036h,001h,037h,001h,030h,001h,031h,001h,032h,001h,033h,001h	; a673  4.5.6.7.0.1.2.3.
	defb 034h,001h,035h,001h,036h,001h,037h,001h,030h,001h,031h,001h,032h,001h,033h,001h	; a683  4.5.6.7.0.1.2.3.
	defb 034h,001h,035h,001h,036h,001h,037h,001h,030h,001h,032h,0f9h,001h,035h,001h,037h	; a693  4.5.6.7.0.2..5.7
	defb 000h,0f2h,000h,000h,0f1h,00dh,0f0h,000h,0f2h,000h,000h,0f1h,00dh,0f0h,000h,001h	; a6a3  ................
	defb 020h,001h,022h,001h,024h,001h,025h,001h,027h,001h,029h,001h,02bh,001h,030h,0fch	; a6b3   .".$.%.'.).+.0.
	defb 001h,027h,001h,029h,001h,02bh,001h,030h,001h,032h,001h,034h,001h,035h,001h,037h	; a6c3  .'.).+.0.2.4.5.7
	defb 0fch,001h,030h,001h,032h,001h,034h,001h,035h,001h,037h,001h,039h,001h,03bh,001h	; a6d3  ..0.2.4.5.7.9...
	defb 040h,0fch,001h,037h,001h,039h,001h,03bh,001h,040h,001h,042h,001h,044h,001h,045h	; a6e3  @..7.9...@.B.D.E
	defb 001h,047h,000h,000h,026h,001h,02ah,001h,0f2h,000h,000h,0f1h,00ch,0f0h,000h,0fch	; a6f3  .G..&.*.........
	defb 0fch,0fch,0fch,0fch,001h,057h,0fbh,001h,058h,0fbh,001h,060h,001h,061h,0fbh,001h	; a703  .....W..X..`.a..
	defb 063h,001h,065h,001h,067h,0fbh,001h,068h,0fbh,001h,070h,001h,073h,0fch,0fch,0fch	; a713  c.e.g..h..p.s...
	defb 0fch,0fch,001h,057h,0fbh,001h,058h,0fbh,001h,060h,001h,061h,0fbh,001h,063h,001h	; a723  ...W..X..`.a..c.
	defb 065h,001h,067h,0fbh,001h,068h,0fbh,001h,070h,001h,073h,0fch,0fch,0fch,0fch,0fch	; a733  e.g..h..p.s.....
	defb 001h,057h,0fbh,001h,058h,0fbh,001h,060h,001h,061h,0fbh,001h,063h,001h,065h,001h	; a743  .W..X..`.a..c.e.
	defb 067h,0fbh,001h,068h,0fbh,001h,070h,001h,073h,0fch,0fch,0fch,0fch,0fch,001h,057h	; a753  g..h..p.s......W
	defb 0fbh,001h,058h,0fbh,001h,060h,001h,061h,0fbh,001h,063h,001h,065h,001h,067h,0fbh	; a763  ..X..`.a..c.e.g.
	defb 001h,068h,0fbh,001h,070h,001h,073h,0fch,0fch,0fch,0fch,0fch,001h,057h,0fbh,001h	; a773  .h..p.s......W..
	defb 058h,0fbh,001h,060h,001h,061h,0fbh,001h,063h,001h,065h,001h,067h,0fbh,001h,068h	; a783  X..`.a..c.e.g..h
	defb 0fbh,001h,070h,001h,073h,0fch,0fch,0fch,0fch,0fch,001h,057h,0fbh,001h,058h,0fbh	; a793  ..p.s......W..X.
	defb 001h,060h,001h,061h,0fbh,001h,063h,001h,065h,001h,067h,0fbh,001h,068h,0fbh,001h	; a7a3  .`.a..c.e.g..h..
	defb 070h,001h,073h,0fch,0fch,0fch,0fch,0fch,001h,057h,0fbh,001h,058h,0fbh,001h,060h	; a7b3  p.s......W..X..`
	defb 001h,061h,0fbh,001h,063h,001h,065h,001h,067h,0fbh,001h,068h,0fbh,001h,070h,001h	; a7c3  .a..c.e.g..h..p.
	defb 073h,0fch,0fch,0fch,0fch,0fch,001h,057h,0fbh,001h,058h,0fbh,001h,060h,001h,061h	; a7d3  s......W..X..`.a
	defb 0fbh,001h,063h,001h,065h,001h,067h,0fbh,001h,068h,0fbh,001h,070h,001h,073h,000h	; a7e3  ..c.e.g..h..p.s.
	defb 0f2h,000h,000h,0f1h,00dh,0f0h,000h,0fch,0f2h,000h,000h,0f1h,00dh,0f0h,000h,0fch	; a7f3  ................
	defb 0fch,0fch,001h,075h,001h,06bh,0fbh,001h,079h,001h,070h,0fbh,001h,075h,001h,070h	; a803  ...u.k..y.p..u.p
	defb 0fbh,001h,069h,0fch,0fch,0fch,001h,070h,001h,075h,001h,070h,0fbh,001h,079h,001h	; a813  ..i....p.u.p..y.
	defb 070h,001h,075h,001h,070h,0fbh,001h,079h,001h,070h,0fbh,001h,074h,0fch,0fch,0fch	; a823  p.u.p..y.p..t...
	defb 001h,075h,001h,06bh,0fbh,001h,079h,001h,070h,0fbh,001h,075h,001h,070h,0fbh,001h	; a833  .u.k..y.p..u.p..
	defb 069h,0fch,0fch,0fch,001h,070h,001h,075h,001h,070h,0fbh,001h,079h,001h,070h,001h	; a843  i....p.u.p..y.p.
	defb 075h,001h,070h,0fbh,001h,079h,001h,070h,0fbh,001h,074h,0fch,0fch,0fch,001h,075h	; a853  u.p..y.p..t....u
	defb 001h,06bh,0fbh,001h,079h,001h,070h,0fbh,001h,075h,001h,070h,0fbh,001h,069h,0fch	; a863  .k..y.p..u.p..i.
	defb 0fch,0fch,001h,070h,001h,075h,001h,070h,0fbh,001h,079h,001h,070h,001h,075h,001h	; a873  ...p.u.p..y.p.u.
	defb 070h,0fbh,001h,079h,001h,070h,0fbh,001h,074h,0fch,0fch,0fch,001h,075h,001h,06bh	; a883  p..y.p..t....u.k
	defb 0fbh,001h,079h,001h,070h,0fbh,001h,075h,001h,070h,0fbh,001h,069h,0fch,0fch,0fch	; a893  ..y.p..u.p..i...
	defb 001h,070h,001h,075h,001h,070h,0fbh,001h,079h,001h,070h,001h,075h,001h,070h,0fbh	; a8a3  .p.u.p..y.p.u.p.
	defb 001h,079h,001h,070h,0fbh,001h,074h,0fch,0fch,0fch,001h,075h,001h,06bh,0fbh,001h	; a8b3  .y.p..t....u.k..
	defb 079h,001h,070h,0fbh,001h,075h,001h,070h,0fbh,001h,069h,0fch,0fch,0fch,001h,070h	; a8c3  y.p..u.p..i....p
	defb 001h,075h,001h,070h,0fbh,001h,079h,001h,070h,001h,075h,001h,070h,0fbh,001h,079h	; a8d3  .u.p..y.p.u.p..y
	defb 001h,070h,0fbh,001h,074h,000h,000h,0fah,0f2h,000h,000h,0f1h,00dh,0f0h,000h,001h	; a8e3  .p..t...........
	defb 041h,0fch,001h,041h,0fch,001h,041h,0fch,001h,041h,0fch,001h,041h,0fch,001h,041h	; a8f3  A..A..A..A..A..A
	defb 0fch,001h,041h,0fch,0f1h,00ch,0fch,001h,041h,0fch,0fch,001h,041h,0fch,0fch,001h	; a903  ..A.....A...A...
	defb 041h,0fch,0fch,001h,041h,0fch,0fch,001h,041h,0fch,0fch,000h,0f2h,000h,000h,0f1h	; a913  A...A...A.......
	defb 0f2h,000h,000h,0f1h,00eh,0f0h,000h,001h,050h,0fch,001h,050h,0fch,001h,050h,0fch	; a923  ........P..P..P.
	defb 001h,050h,0fch,001h,050h,0fch,001h,050h,0fch,001h,050h,0fch,0f1h,00ch,0fch,001h	; a933  .P..P..P..P.....
	defb 050h,0fch,0fch,001h,050h,0fch,0fch,001h,050h,0fch,0fch,001h,050h,0fch,0fch,001h	; a943  P...P...P...P...
	defb 050h,0fch,0fch,000h,000h,001h,058h,0fbh,0f1h,00ch,0fah,0fah,0fah,007h,000h,001h	; a953  P.....X.........
	defb 0c8h,009h,044h,004h,042h,009h,044h,000h,0f1h,00ch,0fah,0fah,0fah,007h,000h,001h	; a963  ..D.B.D.........
	defb 0f1h,00ch,0fah,0fah,0fah,007h,000h,001h,0c8h,003h,038h,003h,03bh,003h,039h,00ch	; a973  ..........8...9.
	defb 038h,0f9h,002h,038h,000h,000h,000h,0fch,0f2h,000h,000h,0f1h,00dh,0f0h,000h,003h	; a983  8..8............
	defb 014h,003h,015h,001h,019h,001h,01bh,001h,021h,001h,024h,001h,027h,083h,081h,0fch	; a993  ........!.$.'...
	defb 0fch,001h,03ah,0fch,001h,041h,001h,03ah,0fch,001h,041h,001h,03ah,0fch,001h,041h	; a9a3  ..:..A.:..A.:..A
	defb 001h,03ah,0fch,001h,041h,000h,000h,041h,0f2h,000h,000h,0f1h,00dh,0f0h,000h,0f7h	; a9b3  .:..A..A........
	defb 001h,0f8h,001h,001h,075h,001h,075h,001h,075h,001h,075h,001h,075h,001h,075h,001h	; a9c3  ....u.u.u.u.u.u.
	defb 075h,001h,075h,001h,075h,001h,075h,001h,075h,001h,075h,001h,075h,001h,075h,001h	; a9d3  u.u.u.u.u.u.u.u.
	defb 075h,001h,075h,000h,0f2h,000h,000h,0f1h,0f2h,000h,000h,0f1h,00ch,0f0h,000h,0f7h	; a9e3  u.u.............
	defb 000h,0f8h,000h,001h,058h,001h,061h,001h,070h,001h,05ah,001h,068h,001h,065h,0fbh	; a9f3  ....X.a.p.Z.h.e.
	defb 0fbh,001h,06ah,001h,070h,001h,065h,0fch,001h,06ah,001h,070h,001h,065h,0fch,001h	; aa03  ..j.p.e..j.p.e..
	defb 06ah,001h,070h,001h,065h,000h,000h,001h,0f2h,000h,000h,0f1h,00ah,0f0h,000h,081h	; aa13  j.p.e...........
	defb 0f7h,000h,0f8h,006h,001h,039h,001h,036h,001h,03bh,0f7h,001h,0fch,0fch,001h,039h	; aa23  .....9.6.......9
	defb 001h,039h,0fbh,0fbh,0f7h,008h,001h,029h,001h,038h,0fch,0fch,001h,03bh,001h,042h	; aa33  .9.....).8.....B
	defb 0fch,001h,03bh,001h,042h,0fch,001h,03bh,001h,042h,0fch,001h,03bh,001h,042h,0fch	; aa43  ....B....B....B.
	defb 001h,03bh,001h,042h,000h,0f2h,000h,000h,0f2h,000h,000h,0f1h,00ch,0f0h,000h,0f7h	; aa53  ...B............
	defb 000h,001h,051h,001h,038h,001h,041h,081h,081h,001h,02bh,001h,03ah,0fbh,001h,041h	; aa63  ..Q.8.A...+.:..A
	defb 001h,03ah,0fch,001h,041h,001h,03ah,0fch,001h,041h,001h,03ah,0fch,001h,041h,001h	; aa73  .:..A.:..A.:..A.
	defb 03ah,0fch,001h,041h,001h,03ah,0fch,000h,000h,001h,061h,0fbh,001h,063h,001h,065h	; aa83  :..A.:....a..c.e
	defb 0f2h,000h,000h,0f1h,00ch,0f0h,000h,002h,030h,002h,031h,001h,032h,001h,034h,001h	; aa93  ........0.1.2.4.
	defb 035h,001h,037h,001h,03bh,001h,041h,086h,001h,036h,001h,03ah,001h,035h,001h,041h	; aaa3  5.7...A..6.:.5.A
	defb 000h,000h,000h,0fch,001h,03bh,001h,042h,0f2h,032h,000h,0f1h,00dh,0f0h,000h,0f4h	; aab3  .......B.2......
	defb 000h,000h,001h,001h,0ffh,003h,00fh,001h,038h,001h,038h,001h,038h,0fch,001h,038h	; aac3  ........8.8.8..8
	defb 001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h	; aad3  .8.8.8.8.8..8.8.
	defb 038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h	; aae3  8.8.8.8..8.8.8.8
	defb 001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h	; aaf3  .8.8..8.8.8.8.8.
	defb 038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h	; ab03  8..8.8.8.8.8.8..
	defb 038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h	; ab13  8.8.8.8.8.8..8.8
	defb 001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h	; ab23  .8.8.8.8..8.8.8.
	defb 038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h	; ab33  8.8.8..8.8.8.8.8
	defb 001h,038h,0fch,001h,038h,001h,038h,001h,038h,000h,0f2h,00ah,000h,0f1h,00ah,0f0h	; ab43  .8..8.8.8.......
	defb 0f2h,00ah,000h,0f1h,00ah,0f0h,000h,0f4h,000h,000h,001h,01fh,0ffh,018h,00fh,001h	; ab53  ................
	defb 038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h	; ab63  8.8.8..8.8.8.8.8
	defb 001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch	; ab73  .8..8.8.8.8.8.8.
	defb 001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h	; ab83  .8.8.8.8.8.8..8.
	defb 038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h	; ab93  8.8.8.8.8..8.8.8
	defb 001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h	; aba3  .8.8.8..8.8.8.8.
	defb 038h,001h,038h,0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h	; abb3  8.8..8.8.8.8.8.8
	defb 0fch,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h	; abc3  ..8.8.8.8.8.8..8
	defb 001h,038h,001h,038h,001h,038h,001h,038h,001h,038h,0fch,001h,038h,001h,038h,001h	; abd3  .8.8.8.8.8..8.8.
	defb 038h,000h,000h,000h,000h,000h,000h,000h,0f2h,000h,000h,0f1h,00dh,0f0h,000h,0f7h	; abe3  8...............
	defb 000h,0f8h,002h,001h,011h,001h,012h,001h,013h,001h,016h,001h,015h,001h,016h,001h	; abf3  ................
	defb 028h,001h,020h,001h,023h,001h,02ah,001h,030h,001h,035h,001h,040h,0fch,001h,03ah	; ac03  (. .#.*.0.5.@..:
	defb 001h,050h,001h,03ah,001h,046h,001h,044h,001h,03ah,001h,050h,001h,03ah,001h,046h	; ac13  .P.:.F.D.:.P.:.F
	defb 001h,044h,000h,0f2h,000h,000h,0f1h,00ch,0f2h,000h,000h,0f1h,00ch,0f0h,000h,082h	; ac23  .D..............
	defb 001h,017h,001h,018h,001h,019h,001h,020h,001h,01bh,001h,020h,001h,032h,001h,026h	; ac33  ....... ... .2.&
	defb 001h,029h,001h,034h,001h,036h,001h,03bh,001h,046h,0fch,0fch,001h,043h,001h,055h	; ac43  .).4.6...F...C.U
	defb 001h,043h,001h,04bh,001h,049h,001h,043h,001h,055h,001h,043h,001h,04bh,001h,049h	; ac53  .C.K.I.C.U.C.K.I
	defb 000h,000h,001h,067h,0fbh,001h,068h,0fbh,0f1h,00ch,0fah,0fah,0fah,001h,000h,001h	; ac63  ...g..h.........
	defb 0c8h,002h,049h,004h,04bh,0f9h,0f1h,005h,0f9h,010h,04bh,084h,082h,084h,0f1h,00ch	; ac73  ..I.K.....K.....
	defb 002h,040h,0f9h,002h,03bh,0f9h,001h,03ah,0f9h,001h,03bh,081h,002h,036h,0f9h,002h	; ac83  .@.....:.....6..
	defb 035h,0f9h,001h,034h,0f9h,001h,035h,081h,002h,039h,0f9h,002h,038h,0f9h,001h,037h	; ac93  5..4..5..9..8..7
	defb 0f9h,001h,038h,081h,002h,033h,0f9h,002h,032h,0f9h,001h,031h,0f9h,001h,032h,081h	; aca3  ..8..3..2..1..2.
	defb 002h,035h,0f9h,002h,034h,0f9h,001h,033h,0f9h,001h,035h,081h,002h,030h,0f9h,002h	; acb3  .5..4..3..5..0..
	defb 02bh,0f9h,001h,02ah,0f9h,001h,030h,081h,000h,0f2h,00dh,000h,0f1h,00ah,0fah,0fah	; acc3  +..*..0.........
	defb 0f2h,00dh,000h,0f1h,00ah,0fah,0fah,0fah,001h,000h,001h,0c8h,002h,049h,004h,04bh	; acd3  .............I.K
	defb 0f9h,0f1h,003h,0f9h,010h,04bh,084h,082h,084h,0f1h,00ah,002h,040h,0f9h,002h,03bh	; ace3  .....K......@...
	defb 0f9h,001h,03ah,0f9h,001h,03bh,081h,002h,036h,0f9h,002h,035h,0f9h,001h,034h,0f9h	; acf3  ..:.....6..5..4.
	defb 001h,035h,081h,002h,039h,0f9h,002h,038h,0f9h,001h,037h,0f9h,001h,038h,081h,002h	; ad03  .5..9..8..7..8..
	defb 033h,0f9h,002h,032h,0f9h,001h,031h,0f9h,001h,032h,081h,002h,035h,0f9h,002h,034h	; ad13  3..2..1..2..5..4
	defb 0f9h,001h,033h,0f9h,001h,035h,081h,002h,030h,0f9h,002h,02bh,0f9h,001h,02ah,0f9h	; ad23  ..3..5..0..+..*.
	defb 001h,030h,081h,000h,000h,000h,001h,060h,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah	; ad33  .0.....`........
	defb 002h,000h,001h,0c8h,0f7h,000h,0f8h,000h,001h,015h,001h,016h,001h,015h,081h,001h	; ad43  ................
	defb 022h,001h,023h,001h,024h,001h,026h,001h,029h,001h,030h,001h,034h,001h,037h,001h	; ad53  ".#.$.&.).0.4.7.
	defb 03bh,001h,042h,001h,045h,000h,0f2h,000h,0f2h,000h,000h,0f1h,00dh,0fah,0fah,0fah	; ad63  ..B.E...........
	defb 002h,000h,001h,0c8h,0f7h,000h,001h,017h,001h,018h,001h,017h,081h,001h,024h,001h	; ad73  ..............$.
	defb 025h,001h,026h,001h,028h,001h,02bh,001h,032h,001h,036h,001h,039h,0fch,001h,041h	; ad83  %.&.(.+.2.6.9..A
	defb 001h,044h,001h,047h,000h,000h,001h,030h,0f2h,000h,000h,0f1h,00dh,0f0h,000h,001h	; ad93  .D.G...0........
	defb 040h,001h,041h,001h,042h,001h,043h,001h,044h,001h,045h,001h,046h,002h,047h,001h	; ada3  @.A.B.C.D.E.F.G.
	defb 042h,001h,043h,001h,044h,001h,045h,001h,046h,001h,047h,001h,048h,002h,049h,001h	; adb3  B.C.D.E.F.G.H.I.
	defb 044h,001h,045h,001h,046h,001h,047h,001h,048h,001h,049h,001h,04ah,002h,04bh,000h	; adc3  D.E.F.G.H.I.J.K.
	defb 0f2h,00ah,000h,0f1h,00bh,0f0h,000h,001h,0f2h,00ah,000h,0f1h,00bh,0f0h,000h,001h	; add3  ................
	defb 03ah,001h,03bh,001h,040h,001h,041h,001h,042h,001h,043h,001h,044h,002h,045h,001h	; ade3  :...@.A.B.C.D.E.
	defb 040h,001h,041h,001h,042h,001h,043h,001h,044h,001h,045h,001h,046h,002h,047h,001h	; adf3  @.A.B.C.D.E.F.G.
	defb 042h,001h,043h,001h,044h,001h,045h,001h,046h,001h,047h,001h,048h,002h,049h,000h	; ae03  B.C.D.E.F.G.H.I.
	defb 000h,0f1h,003h,0f9h,010h,04bh,084h,082h,0f2h,0ceh,0ffh,0f1h,00dh,0f0h,000h,002h	; ae13  .....K..........
	defb 041h,002h,040h,002h,041h,002h,047h,002h,046h,002h,047h,002h,04ah,002h,049h,002h	; ae23  A.@.A.G.F.G.J.I.
	defb 04ah,0fch,003h,055h,003h,054h,003h,052h,0fch,003h,051h,003h,04bh,003h,04ah,003h	; ae33  J..U.T.R..Q.K.J.
	defb 048h,0fch,003h,047h,003h,046h,000h,0f2h,0f2h,00ah,000h,0f1h,00bh,0f0h,000h,082h	; ae43  H..G.F..........
	defb 002h,042h,002h,041h,002h,042h,002h,048h,002h,047h,002h,048h,002h,04bh,002h,04ah	; ae53  .B.A.B.H.G.H.K.J
	defb 002h,04bh,0fch,003h,056h,003h,055h,003h,053h,0fch,003h,052h,003h,050h,003h,04bh	; ae63  .K..V.U.S..R.P.K
	defb 003h,049h,0fch,003h,048h,003h,047h,000h,000h,042h,001h,043h,001h,044h,001h,045h	; ae73  .I..H.G..B.C.D.E
	defb 0f1h,00ch,0fah,0fah,0fah,008h,000h,001h,0c8h,006h,044h,006h,048h,006h,044h,006h	; ae83  ..........D.H.D.
	defb 03bh,00ch,044h,000h,0f1h,00ch,0fah,0fah,0f1h,00ch,0fah,0fah,0fah,008h,000h,001h	; ae93  ..D.............
	defb 0c8h,002h,03bh,002h,038h,002h,03bh,004h,041h,004h,03bh,004h,034h,00ch,038h,0f9h	; aea3  ....8...A...4.8.
	defb 006h,038h,000h,000h,000h,00ah,000h,0f1h,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah	; aeb3  .8..............
	defb 002h,000h,001h,0c8h,001h,064h,001h,062h,0fch,0fch,0fch,081h,081h,081h,0f1h,00eh	; aec3  .....d.b........
	defb 001h,066h,001h,067h,0fch,0fch,001h,066h,001h,067h,0fch,0fch,001h,066h,001h,067h	; aed3  .f.g...f.g...f.g
	defb 0fch,0fch,001h,066h,001h,067h,0fch,001h,066h,001h,067h,0fch,001h,066h,001h,067h	; aee3  ...f.g..f.g..f.g
	defb 000h,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah	; aef3  ................
	defb 002h,000h,001h,0c8h,081h,001h,065h,0fch,0fch,0fch,081h,081h,081h,0f1h,00eh,001h	; af03  ......e.........
	defb 073h,001h,075h,0fch,0fch,001h,073h,001h,075h,0fch,0fch,001h,073h,001h,075h,0fch	; af13  s.u...s.u...s.u.
	defb 0fch,001h,073h,001h,075h,0fch,0fch,001h,073h,001h,075h,0fch,0fch,000h,000h,000h	; af23  ..s.u...s.u.....
	defb 0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah,002h,000h,001h,0c8h,001h,060h,001h,064h	; af33  .............`.d
	defb 081h,081h,081h,0f1h,00eh,001h,060h,001h,064h,0fch,001h,060h,001h,064h,0fch,001h	; af43  ......`.d..`.d..
	defb 060h,001h,064h,001h,060h,001h,064h,000h,0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah	; af53  `.d.`.d.........
	defb 0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah,002h,000h,001h,0c8h,001h,072h,001h,076h	; af63  .............r.v
	defb 081h,081h,081h,0f1h,00eh,001h,072h,001h,076h,001h,072h,001h,076h,001h,072h,001h	; af73  ......r.v.r.v.r.
	defb 076h,001h,072h,001h,076h,000h,000h,00eh,0f2h,000h,000h,0f1h,00bh,0fah,0fah,0fah	; af83  v.r.v...........
	defb 002h,000h,001h,0c8h,001h,059h,001h,060h,0fch,001h,059h,001h,060h,000h,0f2h,000h	; af93  .....Y.`..Y.`...
	defb 0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah,002h,000h,001h,0c8h,001h,06bh,001h,072h	; afa3  .............k.r
	defb 0fch,001h,06bh,001h,072h,000h,000h,0fah,0f2h,000h,000h,0f1h,00bh,0fah,0fah,0fah	; afb3  ..k.r...........
	defb 002h,000h,001h,0c8h,001h,060h,001h,063h,0fch,001h,060h,001h,063h,000h,0f2h,000h	; afc3  .....`.c..`.c...
	defb 0f2h,000h,000h,0f1h,00eh,0fah,0fah,0fah,002h,000h,001h,0c8h,001h,073h,001h,076h	; afd3  .............s.v
	defb 0fch,001h,073h,001h,076h,000h,000h,0fah	; afe3  ..s.v...

; ----------------------------------------------------------------------
; DATOS LIBRE_06: 0xFF hasta el final del banco
;   0xafeb..0xc000  (4117 bytes)
DATA_LIBRE_06:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; affb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b00b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b01b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b02b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b03b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b04b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b05b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b06b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b07b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b08b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b09b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b10b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b11b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b12b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b13b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b14b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b15b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b16b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b17b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b18b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b19b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b20b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b21b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b22b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b23b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b24b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b25b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b26b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b27b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b28b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b29b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b30b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b31b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b32b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b33b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b34b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b35b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b36b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b37b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b38b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b39b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b40b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b41b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b42b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b43b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b44b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b45b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b46b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b47b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b48b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b49b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b50b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b51b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b52b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b53b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b54b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b55b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b56b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b57b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b58b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b59b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b60b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b61b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b62b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b63b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b64b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b65b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b66b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b67b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b68b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b69b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b70b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b71b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b72b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b73b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b74b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b75b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b76b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b77b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b78b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b79b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b80b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b81b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b82b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b83b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b84b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b85b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b86b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b87b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b88b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b89b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b90b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b91b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b92b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b93b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b94b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b95b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b96b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b97b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b98b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b99b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; babb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bacb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; badb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bafb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bccb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bceb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bddb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bebb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; becb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bedb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; befb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; bffb
