; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x800c  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VECTORES =====
; ----------------------------------------------------------------------
j_nombre_hechizo:		; El dibujo del hechizo elegido
	jp nombre_hechizo		;8000   ; nombre_hechizo: Carga los sprites que usa, desde el dibujo 0x80
j_lanza:		; Lanza el hechizo elegido
	jp lanza		;8003   ; lanza: A la rutina del hechizo elegido
j_mueve:		; Mueve los sprites de los hechizos
	jp mueve		;8006   ; mueve: El disparo de un mago, y los sprites de los hechizos
j_alcanza:		; A quien alcanzan
	jp alcanza		;8009   ; alcanza: Cada sprite de hechizo, contra los muros y los enemigos

; ----------------------------------------------------------------------
; DATOS HUECO_800C: Nueve ceros donde cabrian tres vectores mas
;   0x800c..0x8015  (9 bytes)
DATA_HUECO_800C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 800c  .........

; ======================================================================
; CODIGO 0x8015..0x82b5  (672 bytes)
; ======================================================================


j_choque_ki:		; Los enemigos con Ki
	jp choque_ki		;8015   ; choque_ki: Los enemigos tocan a Ki
j_choque_gil:		; Los enemigos con Gil
	jp choque_gil		;8018   ; choque_gil: Gil toca a los enemigos
j_espada:		; ¿Gil saca la espada?
	jp espada		;801b   ; espada: Gil saca la espada con un enemigo a menos de seis casillas
j_ident_puerta:		; Identify Door
	jp ident_puerta		;801e   ; ident_puerta: Las ocho casillas de las cerraduras
j_llaves:		; Detect Key
	jp llaves		;8021   ; llaves: Las llaves, a la vista
j_pasadizo:		; Find Secret Passage
	jp pasadizo		;8024   ; pasadizo: Solo en los pisos 0x50 y 0x7D
j_escalera:		; Detect Magic Ladder
	jp escalera		;8027   ; escalera: Solo en el 0x70
j_monstruos:		; Detect Monster
	jp monstruos		;802a   ; monstruos: Las tres casillas de las llaves escondidas en los muros
j_borra_letrero:		; El letrero de la fila de arriba
	jp borra_letrero		;802d   ; borra_letrero: A los ocho pasos vuelve el nombre del piso
j_letrero_estado:		; Detect Magic
	jp letrero_estado		;8030   ; letrero_estado: Detect Magic
j_barro:		; Rock to Mud
	jp barro		;8033   ; barro: Rock to Mud
j_quita_vida:		; Le quita DE a Gil
	jp quita_vida		;8036   ; quita_vida: Le quita DE
j_abre_cofre:		; Los cofres
	jp abre_cofre		;8039   ; abre_cofre: Con la Blue Crystal Rod elegida y el boton A, debajo de un cofre
j_coge_adorno:		; Lo que coge Gil
	jp coge_adorno		;803c   ; coge_adorno: Gil se acerca a uno de los seis adornos que se pueden coger, y desapar
j_carga_comunes:		; Los dibujos de Ki, Gil y la entrada de los magos
	jp carga_iconos		;803f   ; carga_iconos: Banco 5
j_carga_comunes2:		; El resto de los dibujos
	jp carga_figuras		;8042   ; carga_figuras: Bancos 8 y 9
j_carga_entrada:		; Los de la entrada del piso 0
	jp carga_entrada		;8045   ; carga_entrada: Banco 8
j_hombre58:		; El hombre dormido del piso 0x58
	jp hombre58		;8048   ; hombre58: Duerme junto a su ordenador
j_carga58:		; Sus dibujos
	jp carga_58		;804b   ; carga_58: Banco 7
j_figuras64:		; Los cuatro bichos del piso 0x64
	jp figuras64		;804e   ; figuras64: Cuatro bichos que se mueven en la pared, seis pasos
j_carga64:		; Sus dibujos
	jp carga_64		;8051   ; carga_64: Un dibujo del banco 9 a la linea 0x3A0
j_carga_enemigos:		; Los enemigos del piso y sus dibujos
	jp carga_enemigos		;8054   ; carga_enemigos: Sus dibujos a la VRAM y sus fichas a la RAM

; ----------------------------------------------------------------------
; ===== EXPERIENCIA Y EFECTOS =====
; ----------------------------------------------------------------------
gana_experiencia:		; Suma DE a la experiencia de Ki y pide el efecto A
	push af			;8057
	ld a,d			;8058
	or a			;8059   ; si vale mas de 255, cuenta siempre
	jr nz,gana_experiencia_a		;805a   ; gana_experiencia_a: Suma
	ld a,(0e42fh)		;805c   ; si no, solo si pasa de la parte alta de su MP
	cp e			;805f
	jr c,gana_experiencia_a		;8060   ; un enemigo demasiado facil no da nada
	pop af			;8062
	jr pide_efecto		;8063   ; pide_efecto: Efecto A, si no es el que ya esta pedido
gana_experiencia_a:		; Suma
	pop af			;8065
	ld hl,(0e43bh)		;8066   ; 0xE43B experiencia ganada en el piso
	add hl,de			;8069
	jr nc,gana_experiencia_a_806F		;806a   ; gana_experiencia_a_806F
	ld hl,0ffffh		;806c   ; como mucho 65.535
gana_experiencia_a_806F:
	ld (0e43bh),hl		;806f   ; 0xE43B experiencia ganada en el piso
pide_efecto:		; Efecto A, si no es el que ya esta pedido
	ld hl,0ed02h		;8072   ; 0xED02 efecto que se pide
	cp (hl)			;8075
	ret z			;8076
	ld (hl),a			;8077
	ret			;8078

; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS DEL PISO =====
; ----------------------------------------------------------------------
carga_enemigos:		; Sus dibujos a la VRAM y sus fichas a la RAM
	di			;8079
	ld a,002h		;807a   ; los datos del banco 2
	ld (067ffh),a		;807c   ; 0x67FF mapper: ventana 0x4000
	ld hl,00010h		;807f
	ld (0e70dh),hl		;8082   ; 0xE70D X de destino
	ld (0e70fh),hl		;8085   ; 0xE70F Y de destino
	ld hl,(0e300h)		;8088   ; un puntero por piso, en b02:8000
	ld h,000h		;808b
	add hl,hl			;808d   ; x2
	ld de,04000h		;808e
	add hl,de			;8091
	ld e,(hl)			;8092
	inc hl			;8093
	ld d,(hl)			;8094
	push de			;8095
	pop ix		;8096
	ld de,0c000h		;8098   ; los punteros son de la ventana 0x8000 y aqui se leen en 0x4000
	add ix,de		;809b
	call carga_dibujos_enemigos		;809d   ; los dibujos
	inc ix		;80a0   ; al siguiente
	inc ix		;80a2
	ld iy,0e466h		;80a4   ; las fichas
carga_ficha:		; Tres bytes por enemigo: X, Y y clase; 0xFFFF acaba
	ld a,(ix+000h)		;80a8   ; +0x00 X
	and (ix+001h)		;80ab   ; +0x01 Y
	inc a			;80ae
	jr z,carga_ficha_fin		;80af   ; carga_ficha_fin: Ya
	ld (iy+005h),005h		;80b1   ; mirando abajo
	ld (iy+000h),001h		;80b5   ; +0x00 vive
	ld a,(ix+000h)		;80b9   ; +0x00 X
	ld (iy+001h),a		;80bc   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+001h)		;80bf   ; +0x01 Y
	ld (iy+002h),a		;80c2   ; +0x02 Y, en casillas (0 a 63)
	ld a,(ix+002h)		;80c5   ; +0x02 clase
	ld (iy+00bh),a		;80c8   ; +0x0B clase
	cp 029h		;80cb   ; los tres Super Roper, despiertos desde el principio
	jr c,carga_ficha_a		;80cd   ; carga_ficha_a: Seis bytes por clase, en b02
	cp 02ch		;80cf
	jr nc,carga_ficha_a		;80d1   ; carga_ficha_a: Seis bytes por clase, en b02
	ld (iy+00eh),001h		;80d3   ; +0x0E despierto
carga_ficha_a:		; Seis bytes por clase, en b02:A816
	ld l,a			;80d7
	ld h,000h		;80d8
	add hl,hl			;80da   ; x2
	ld e,l			;80db
	ld d,h			;80dc
	add hl,hl			;80dd   ; x2
	add hl,de			;80de
	ld de,06816h		;80df
	add hl,de			;80e2
	ld a,(hl)			;80e3
	ld (iy+009h),a		;80e4   ; la vida
	inc hl			;80e7
	ld a,(hl)			;80e8
	ld (iy+008h),a		;80e9   ; +0x08 vida, BCD alto
	inc hl			;80ec
	ld a,(hl)			;80ed
	ld (iy+011h),a		;80ee   ; +0x11 vida que da a Gil, BCD bajo
	inc hl			;80f1
	ld a,(hl)			;80f2
	ld (iy+010h),a		;80f3   ; la vida que da a Gil
	inc hl			;80f6
	ld a,(hl)			;80f7
	ld (iy+012h),a		;80f8   ; +0x12 experiencia, bajo
	inc hl			;80fb   ; la experiencia
	ld a,(hl)			;80fc
	ld (iy+013h),a		;80fd   ; +0x13 experiencia, alto
	ld (iy+00dh),0ffh		;8100   ; +0x0D turno (0 a 3)
	ld (iy+003h),080h		;8104   ; +0x03 columna en la ventana
	ld (iy+004h),080h		;8108   ; fuera de la ventana
	ld de,00003h		;810c
	add ix,de		;810f
	ld de,00020h		;8111
	add iy,de		;8114
	jr carga_ficha		;8116   ; carga_ficha: Tres bytes por enemigo
carga_ficha_fin:		; Ya
	xor a			;8118   ; banco 0
	ld (067ffh),a		;8119   ; 0x67FF mapper: ventana 0x4000
	ret			;811c
carga_dibujos_enemigos:		; Cinco bytes por clase del piso: Y en la VRAM, clase y lista de dibujos
	ld a,002h		;811d   ; banco 2
	ld (067ffh),a		;811f   ; 0x67FF mapper: ventana 0x4000
	ld a,(ix+000h)		;8122   ; +0x00 Y de sus dibujos (bajo)
	and (ix+001h)		;8125   ; 0xFFFF acaba
	inc a			;8128
	ret z			;8129
	ld hl,00000h		;812a
	ld (0e709h),hl		;812d   ; 0xE709 orden del VDP: X de origen
	ld e,(ix+000h)		;8130   ; +0x00 Y de sus dibujos (bajo)
	ld d,(ix+001h)		;8133   ; +0x01 Y de sus dibujos (alto)
	ld (0e70bh),de		;8136   ; 0xE70B Y de origen
	ld a,(ix+002h)		;813a   ; +0x02 clase
	ld l,a			;813d
	ld h,000h		;813e
	add hl,hl			;8140   ; x2
	ld bc,0e844h		;8141   ; donde se han cargado los de esa clase
	add hl,bc			;8144
	ld (hl),e			;8145
	inc hl			;8146
	ld (hl),d			;8147
	ld l,(ix+003h)		;8148   ; +0x03 lista de dibujos (bajo)
	ld h,(ix+004h)		;814b   ; +0x04 lista de dibujos (alto)
	ld de,0c000h		;814e
	add hl,de			;8151
	ex de,hl			;8152
	cp 02ch		;8153   ; por debajo de la 0x2C, en los bancos 0x0C y 0x0D
	jr nc,carga_dib_a		;8155   ; carga_dib_a: De 0x2C en adelante
	call lista_bancos_CD		;8157   ; lista_bancos_CD: De 0x80 en adelante, en el banco 0x0D
	jr carga_dib_c		;815a   ; carga_dib_c: La clase siguiente
carga_dib_a:		; De 0x2C en adelante
	cp 03eh		;815c
	jr nc,carga_dib_b		;815e   ; caballeros, en el 0x0E y el 0x0F
	call lista_bancos_EF		;8160   ; lista_bancos_EF: Numero de dibujo
	jr carga_dib_c		;8163   ; carga_dib_c: La clase siguiente
carga_dib_b:		; De 0x3E en adelante, en el 0x0A
	call lista_banco_A		;8165   ; lista_banco_A: Todos sus dibujos, del banco 0x0A
carga_dib_c:		; La clase siguiente
	ld bc,00005h		;8168
	add ix,bc		;816b
	jr carga_dibujos_enemigos		;816d   ; carga_dibujos_enemigos: Cinco bytes por clase del piso
lista_banco_A:		; Todos sus dibujos, del banco 0x0A
	ld a,002h		;816f   ; banco 2
	ld (067ffh),a		;8171   ; 0x67FF mapper: ventana 0x4000
	ld a,(de)			;8174
	ld h,a			;8175
	inc de			;8176
	ld a,(de)			;8177
	and h			;8178
	inc a			;8179
	ret z			;817a
	ld a,00ah		;817b
	ex af,af'			;817d
	call manda_dibujo_color		;817e   ; manda_dibujo_color: El dibujo H
	jr lista_banco_A		;8181   ; lista_banco_A: Todos sus dibujos, del banco 0x0A
lista_bancos_EF:		; Numero de dibujo: de 0x80 en adelante, en el banco 0x0F
	ld a,002h		;8183   ; banco 2
	ld (067ffh),a		;8185   ; 0x67FF mapper: ventana 0x4000
	ld a,(de)			;8188
	ld h,a			;8189
	inc de			;818a
	ld a,(de)			;818b
	and h			;818c
	inc a			;818d
	ret z			;818e
	ld a,h			;818f
	sub 080h		;8190
	ld l,00fh		;8192
	jr nc,lista_bancos_EF_a		;8194   ; lista_bancos_EF_a: Manda uno
	ld a,h			;8196
	dec l			;8197
lista_bancos_EF_a:		; Manda uno
	ld h,a			;8198
	ld a,l			;8199
	ex af,af'			;819a
	call manda_dibujo_color		;819b   ; manda_dibujo_color: El dibujo H
	jr lista_bancos_EF		;819e   ; lista_bancos_EF: Numero de dibujo
lista_bancos_CD:		; De 0x80 en adelante, en el banco 0x0D
	ld a,002h		;81a0   ; banco 2
	ld (067ffh),a		;81a2   ; 0x67FF mapper: ventana 0x4000
	ld a,(de)			;81a5
	ld h,a			;81a6
	inc de			;81a7
	ld a,(de)			;81a8
	and h			;81a9
	inc a			;81aa
	ret z			;81ab
	ld a,h			;81ac
	sub 080h		;81ad
	ld l,00dh		;81af
	jr nc,lista_bancos_CD_a		;81b1   ; lista_bancos_CD_a: Manda uno
	ld a,h			;81b3
	dec l			;81b4
lista_bancos_CD_a:		; Manda uno
	ld h,a			;81b5
	ld a,l			;81b6
	ex af,af'			;81b7
	call manda_dibujo_color		;81b8   ; manda_dibujo_color: El dibujo H
	jr lista_bancos_CD		;81bb   ; lista_bancos_CD: De 0x80 en adelante, en el banco 0x0D
manda_dibujo_color:		; El dibujo H (128 bytes), con cada punto pasado por la paleta de la clase
	ld l,000h		;81bd
	srl h		;81bf   ; 128 bytes por dibujo
	rr l		;81c1
	push de			;81c3
	ld de,04000h		;81c4
	add hl,de			;81c7
	push hl			;81c8
	pop iy		;81c9
	ld de,0e7c1h		;81cb   ; 0xE7C1 un dibujo de 16 x 16 ya pasado a color
	ld a,002h		;81ce   ; banco 2
	ld (067ffh),a		;81d0   ; 0x67FF mapper: ventana 0x4000
	ld l,(ix+002h)		;81d3   ; +0x02 clase
	ld h,000h		;81d6
	add hl,hl			;81d8   ; x2
	add hl,hl			;81d9   ; x4
	add hl,hl			;81da   ; x8
	add hl,hl			;81db   ; x16
	ld bc,0bbc8h		;81dc   ; 16 colores por clase
	add hl,bc			;81df
	ld c,l			;81e0
	ld b,h			;81e1
	ex af,af'			;81e2
	ld (067ffh),a		;81e3   ; 0x67FF mapper: ventana 0x4000
	ld a,080h		;81e6   ; 128 bytes
manda_dib_color_a:		; Dos puntos
	push af			;81e8
	ld a,(iy+000h)		;81e9
	ld l,a			;81ec
	and 00fh		;81ed   ; el de la derecha
	ex af,af'			;81ef
	srl l		;81f0   ; el de la izquierda
	srl l		;81f2
	srl l		;81f4
	srl l		;81f6
	ld h,000h		;81f8
	add hl,bc			;81fa
	ld a,(hl)			;81fb
	rla			;81fc
	rla			;81fd
	rla			;81fe
	rla			;81ff
	and 0f0h		;8200
	ex af,af'			;8202
	ld l,a			;8203
	ld h,000h		;8204
	add hl,bc			;8206
	ex af,af'			;8207
	or (hl)			;8208   ; los dos juntos
	ld (de),a			;8209
	inc de			;820a
	inc iy		;820b
	pop af			;820d
	dec a			;820e
	jp nz,manda_dib_color_a		;820f   ; manda_dib_color_a: Dos puntos
	ld de,0e7c1h		;8212   ; 0xE7C1 un dibujo de 16 x 16 ya pasado a color
	call manda_dibujo_b1		;8215   ; a la VRAM
	ld a,(0e709h)		;8218   ; 16 puntos mas alla
	add a,010h		;821b
	ld (0e709h),a		;821d   ; 0xE709 orden del VDP: X de origen
	jr nz,manda_dib_color_b		;8220   ; manda_dib_color_b: Listo
	ld hl,(0e70bh)		;8222   ; 0xE70B Y de origen
	ld de,00010h		;8225
	add hl,de			;8228
	ld (0e70bh),hl		;8229   ; 0xE70B Y de origen
manda_dib_color_b:		; Listo
	pop de			;822c
	ret			;822d
carga_64:		; Un dibujo del banco 9 a la linea 0x3A0: los bichos del piso 0x64
	ld a,009h		;822e   ; banco 9
	ld (067ffh),a		;8230   ; 0x67FF mapper: ventana 0x4000
	ld hl,00000h		;8233
	ld (0e709h),hl		;8236   ; 0xE709 orden del VDP: X de origen
	ld hl,003a0h		;8239
	ld (0e70bh),hl		;823c   ; 0xE70B Y de origen
	ld hl,00010h		;823f
	ld (0e70dh),hl		;8242   ; 0xE70D X de destino
	ld (0e70fh),hl		;8245   ; 0xE70F Y de destino
	ld de,07900h		;8248
	ld c,001h		;824b   ; una fila de 16
	jp manda_filas		;824d   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE

; ----------------------------------------------------------------------
; ===== LOS CUATRO BICHOS DEL PISO 0x64 =====
; ----------------------------------------------------------------------
figuras64:		; Cuatro bichos que se mueven en la pared, seis pasos
	ld a,(0e300h)		;8250   ; 0xE300 piso
	cp 064h		;8253
	ret nz			;8255
	ld ix,0ea4ah		;8256   ; 0xEA4A los cuatro bichos del piso 0x64
	ld b,004h		;825a   ; cuatro
figuras64_a:		; Una
	push bc			;825c
	call situa_b1		;825d   ; situa_b1: ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	jr c,figuras64_e		;8260   ; figuras64_e: La siguiente
	ld a,(ix+008h)		;8262   ; +0x08 vida, BCD alto
	inc a			;8265
	cp 006h		;8266   ; seis pasos
	jr c,figuras64_b		;8268   ; figuras64_b: La Y de este paso
	xor a			;826a
figuras64_b:		; La Y de este paso
	ld (ix+008h),a		;826b   ; +0x08 vida, BCD alto
	ld l,a			;826e
	ld h,000h		;826f
	ld bc,082b7h		;8271
	add hl,bc			;8274
	ld a,(hl)			;8275
	ld (ix+002h),a		;8276   ; +0x02 Y, en casillas (0 a 63)
	ld hl,0e71dh		;8279   ; 0xE71D las 8 casillas de debajo
	ld de,0e71eh		;827c   ; debajo, todo suelo: nada las tapa
	ld bc,00007h		;827f
	ld (hl),00bh		;8282
	ldir		;8284
	bit 0,(ix+008h)		;8286   ; +0x08 vida, BCD alto
	ld de,082b5h		;828a   ; dos dibujos
	jr z,figuras64_c		;828d   ; figuras64_c: Solo su cuarto de arriba a la izquierda
	ld de,082b6h		;828f
figuras64_c:		; Solo su cuarto de arriba a la izquierda
	call cabe_arriba_izq_b1		;8292   ; cabe_arriba_izq_b1: Recorte del primer trozo
	jr c,figuras64_d		;8295   ; figuras64_d: Marca lo que ocupa
	call trozo_1_b1		;8297   ; trozo_1_b1: Origen y tamano del trozo de arriba a la izquierda
	jr c,figuras64_d		;829a   ; figuras64_d: Marca lo que ocupa
	ld hl,(0e70bh)		;829c   ; 0xE70B Y de origen
	ld bc,001a0h		;829f   ; desde la linea 0x3A0
	add hl,bc			;82a2
	ld (0e70bh),hl		;82a3   ; 0xE70B Y de origen
	call pinta_trozo_b1		;82a6   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
figuras64_d:		; Marca lo que ocupa
	call marca_arriba_izq_b1		;82a9   ; marca_arriba_izq_b1: Marca las 2 x 2 casillas del primer trozo
figuras64_e:		; La siguiente
	pop bc			;82ac
	ld de,00020h		;82ad
	add ix,de		;82b0
	djnz figuras64_a		;82b2   ; figuras64_a: Una
	ret			;82b4

; ----------------------------------------------------------------------
; DATOS FIGURAS64: Sus dos dibujos y la Y de cada uno de los seis pasos
;   0x82b5..0x82bd  (8 bytes)
DATA_FIGURAS64:
	defb 000h,001h	; 82b5
	defb 008h,009h,009h,00ah,009h,009h	; 82b7

; ======================================================================
; CODIGO 0x82bd..0x840e  (337 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL HOMBRE DORMIDO DEL PISO 0x58 =====
; ----------------------------------------------------------------------
hombre58:		; Duerme junto a su ordenador; con la Blue Crystal Rod elegida y el boton A, delante, se despierta
	ld a,(0e300h)		;82bd   ; 0xE300 piso
	cp 058h		;82c0
	ret nz			;82c2
	ld a,(0ea48h)		;82c3   ; 0xEA48 el hombre del 0x58 se despierta
	or a			;82c6
	jr nz,hombre58_paso		;82c7   ; hombre58_paso: Un paso, 23 en total
	ld a,(0e40eh)		;82c9   ; 0xE40E hechizo elegido
	cp 035h		;82cc   ; el hechizo 0x35
	jr nz,hombre58_duerme		;82ce   ; hombre58_duerme: Aun no
	ld a,(0e717h)		;82d0   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	and 010h		;82d3
	jr nz,hombre58_duerme		;82d5   ; hombre58_duerme: Aun no
	ld a,(0e427h)		;82d7   ; 0xE427 Ki: X, en casillas
	sub 012h		;82da   ; X entre 0x12 y 0x16
	cp 005h		;82dc
	jr nc,hombre58_duerme		;82de   ; hombre58_duerme: Aun no
	ld a,(0e428h)		;82e0   ; 0xE428 Ki: Y, en casillas
	sub 01ah		;82e3   ; Y entre 0x1A y 0x1E
	cp 005h		;82e5
	jr nc,hombre58_duerme		;82e7   ; hombre58_duerme: Aun no
	ld a,001h		;82e9
	ld (0ea48h),a		;82eb   ; se despierta
	ld ix,0ea28h		;82ee   ; 0xEA28 el hombre del piso 0x58: paso
	ld (ix+000h),0ffh		;82f2   ; paso -1
	ld (ix+001h),013h		;82f6   ; +0x01 X, en casillas (0 a 127)
	ld (ix+002h),01ch		;82fa   ; +0x02 Y, en casillas (0 a 63)
	ld (ix+008h),012h		;82fe   ; +0x08 vida, BCD alto
	ld (ix+009h),01bh		;8302   ; +0x09 vida, BCD bajo
	jr hombre58_paso		;8306   ; hombre58_paso: Un paso, 23 en total
hombre58_duerme:		; Aun no: tumbado
	ld ix,0ea28h		;8308   ; 0xEA28 el hombre del piso 0x58: paso
	ld (ix+000h),0ffh		;830c   ; +0x00 vive
	ld (ix+001h),013h		;8310   ; +0x01 X, en casillas (0 a 127)
	ld (ix+002h),01ch		;8314   ; +0x02 Y, en casillas (0 a 63)
	ld (ix+008h),012h		;8318   ; +0x08 vida, BCD alto
	ld (ix+009h),01bh		;831c   ; +0x09 vida, BCD bajo
hombre58_paso:		; Un paso, 23 en total
	ld a,001h		;8320
	ld (0e72ah),a		;8322   ; 0xE72A se pinta un enemigo
	ld ix,0ea28h		;8325   ; 0xEA28 el hombre del piso 0x58: paso
	ld a,(ix+000h)		;8329   ; +0x00 vive
	inc a			;832c
	cp 017h		;832d   ; 0x17: ya esta sentado a la maquina
	jp z,hombre58_fin		;832f   ; hombre58_fin: THANK YOU, y a la puerta del piso 0x5A
	cp 008h		;8332   ; en el 8 se incorpora
	jr nz,hombre58_a		;8334   ; hombre58_a: En el 15 y el 16 anda
	dec (ix+001h)		;8336   ; +0x01 X, en casillas (0 a 127)
hombre58_a:		; En el 15 y el 16 anda
	cp 00fh		;8339
	jr nz,hombre58_b		;833b   ; hombre58_b: En el 16
	inc (ix+008h)		;833d   ; +0x08 vida, BCD alto
hombre58_b:		; En el 16
	cp 010h		;8340
	jr nz,hombre58_c		;8342   ; hombre58_c: En el 17
	inc (ix+008h)		;8344   ; +0x08 vida, BCD alto
hombre58_c:		; En el 17
	cp 011h		;8347
	jr nz,hombre58_d		;8349   ; hombre58_d: El y su silla, cuatro dibujos cada uno
	dec (ix+002h)		;834b   ; +0x02 Y, en casillas (0 a 63)
hombre58_d:		; El y su silla, cuatro dibujos cada uno
	ld (ix+000h),a		;834e   ; +0x00 vive
	ld l,a			;8351
	ld h,000h		;8352
	add hl,hl			;8354   ; x2
	add hl,hl			;8355   ; x4
	add hl,hl			;8356   ; x8
	push hl			;8357
	ld de,00004h		;8358
	add hl,de			;835b
	ld de,(0ea29h)		;835c   ; 0xEA29 el: X, Y
	push de			;8360
	ld de,(0ea30h)		;8361   ; 0xEA30 su silla: X, Y
	ld (0ea29h),de		;8365   ; 0xEA29 el: X, Y
	call pinta_hombre58		;8369   ; uno
	pop de			;836c
	ld (0ea29h),de		;836d   ; 0xEA29 el: X, Y
	pop hl			;8371
	call pinta_hombre58		;8372   ; el otro
	xor a			;8375
	ld (0e72ah),a		;8376   ; 0xE72A se pinta un enemigo
	ret			;8379
hombre58_fin:		; THANK YOU, y a la puerta del piso 0x5A
	pop de			;837a
	di			;837b
	xor a			;837c   ; banco 0
	ld (067ffh),a		;837d   ; 0x67FF mapper: ventana 0x4000
	inc a			;8380
	ld (0ea49h),a		;8381   ; no se vuelve por donde se vino
	ld hl,00002h		;8384
hombre58_espera:		; Un rato
	dec de			;8387
	ld a,d			;8388   ; ¿DE = 0?
	or e			;8389
	jr nz,hombre58_espera		;838a   ; hombre58_espera: Un rato
	dec hl			;838c
	ld a,h			;838d   ; ¿HL = 0?
	or l			;838e
	jr nz,hombre58_espera		;838f   ; hombre58_espera: Un rato
	jp 04010h		;8391   ; v_piso: Cargar el piso al que lleva IX
pinta_hombre58:		; El o la silla: cuatro trozos
	ld de,0bb10h		;8394
	add hl,de			;8397
	ex de,hl			;8398
	call situa_b1		;8399   ; ¿esta en la ventana?
	ret c			;839c
	ld (0e728h),hl		;839d   ; 0xE728 Y de destino guardada
	ld hl,(0e70dh)		;83a0   ; 0xE70D X de destino
	ld (0e726h),hl		;83a3   ; 0xE726 X de destino guardada
	call mira_debajo_b1		;83a6   ; mira_debajo_b1: Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	call cabe_arriba_izq_b1		;83a9   ; cabe_arriba_izq_b1: Recorte del primer trozo
	jr c,pinta_hombre58_b		;83ac   ; pinta_hombre58_b: Arriba a la derecha
	call trozo_1_b1		;83ae   ; trozo_1_b1: Origen y tamano del trozo de arriba a la izquierda
	call y_del_hombre		;83b1   ; y_del_hombre: 0x150 lineas mas abajo
	call pinta_trozo_b1		;83b4   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
pinta_hombre58_b:		; Arriba a la derecha
	call marca_arriba_izq_b1		;83b7   ; marca_arriba_izq_b1: Marca las 2 x 2 casillas del primer trozo
	inc de			;83ba
	call cabe_arriba_der_b1		;83bb   ; cabe_arriba_der_b1: Del segundo
	jr c,pinta_hombre58_c		;83be   ; pinta_hombre58_c: Abajo a la izquierda
	call trozo_2_b1		;83c0   ; trozo_2_b1: Del de arriba a la derecha
	call y_del_hombre		;83c3   ; y_del_hombre: 0x150 lineas mas abajo
	call pinta_trozo_b1		;83c6   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
pinta_hombre58_c:		; Abajo a la izquierda
	ld hl,(0e726h)		;83c9   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;83cc   ; 0xE70D X de destino
	call marca_arriba_der_b1		;83cf   ; marca_arriba_der_b1: Las del segundo
	inc de			;83d2
	call cabe_abajo_izq_b1		;83d3   ; cabe_abajo_izq_b1: Del tercero
	jr c,pinta_hombre58_d		;83d6   ; pinta_hombre58_d: Abajo a la derecha
	call trozo_3_b1		;83d8   ; trozo_3_b1: Del de abajo a la izquierda, sin lo que tapa el muro
	jr c,pinta_hombre58_d		;83db   ; pinta_hombre58_d: Abajo a la derecha
	call y_del_hombre		;83dd   ; y_del_hombre: 0x150 lineas mas abajo
	call pinta_trozo_b1		;83e0   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
pinta_hombre58_d:		; Abajo a la derecha
	ld hl,(0e726h)		;83e3   ; 0xE726 X de destino guardada
	ld (0e70dh),hl		;83e6   ; 0xE70D X de destino
	ld hl,(0e728h)		;83e9   ; 0xE728 Y de destino guardada
	ld (0e70fh),hl		;83ec   ; 0xE70F Y de destino
	call marca_abajo_izq_b1		;83ef   ; marca_abajo_izq_b1: Las del tercero
	inc de			;83f2
	call cabe_abajo_der_b1		;83f3   ; cabe_abajo_der_b1: Del cuarto
	jr c,pinta_hombre58_e		;83f6   ; pinta_hombre58_e: Marca lo que ocupa
	call trozo_4_b1		;83f8   ; trozo_4_b1: Del de abajo a la derecha, sin lo que tapa el muro
	jr c,pinta_hombre58_e		;83fb   ; pinta_hombre58_e: Marca lo que ocupa
	call y_del_hombre		;83fd   ; y_del_hombre: 0x150 lineas mas abajo
	call pinta_trozo_b1		;8400   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
pinta_hombre58_e:		; Marca lo que ocupa
	call marca_abajo_der_b1		;8403   ; marca_abajo_der_b1: Las del cuarto
	ret			;8406
suma_x_b1:		; A + B, en 128 columnas
	add a,b			;8407
	cp 080h		;8408   ; ¿pasa del borde?
	ret c			;840a
	sub 080h		;840b   ; da la vuelta: 128 casillas de ancho
	ret			;840d

; ----------------------------------------------------------------------
; DATOS SIN_USO_RESTA_X: `sub b / ret nc / add a,80 / ret`: nadie llega
;   0x840e..0x8413  (5 bytes)
DATA_SIN_USO_RESTA_X:
	defb 090h,0d0h,0c6h,080h,0c9h	; 840e

; ======================================================================
; CODIGO 0x8413..0x841a  (7 bytes)
; ======================================================================


suma_y_b1:		; A + B, en 64 filas
	add a,b			;8413
	cp 040h		;8414   ; ¿pasa del borde?
	ret c			;8416
	sub 040h		;8417   ; da la vuelta: 64 casillas de alto
	ret			;8419

; ----------------------------------------------------------------------
; DATOS SIN_USO_RESTA_Y: Lo mismo con 64: nadie llega
;   0x841a..0x841f  (5 bytes)
DATA_SIN_USO_RESTA_Y:
	defb 090h,0d0h,0c6h,040h,0c9h	; 841a

; ======================================================================
; CODIGO 0x841f..0x8d88  (2409 bytes)
; ======================================================================


y_de_gil_b1:		; Los dibujos de Gil, 0x50 lineas mas abajo
	ld hl,(0e70bh)		;841f   ; 0xE70B Y de origen
	ld bc,00050h		;8422
	add hl,bc			;8425
	ld (0e70bh),hl		;8426   ; 0xE70B Y de origen
	ret			;8429

; ----------------------------------------------------------------------
; --- copia de b00:5C10 ---
; ----------------------------------------------------------------------
y_de_su_clase_b1:		; La Y de origen, segun donde se cargaron los dibujos de su clase
	ld l,(ix+00bh)		;842a   ; +0x0B clase
	ld h,000h		;842d
	add hl,hl			;842f   ; x2
	ld bc,0e844h		;8430   ; 0xE844 Y de los dibujos de cada clase
	add hl,bc			;8433   ; dos bytes por clase
	ld c,(hl)			;8434
	inc hl			;8435
	ld b,(hl)			;8436
	ld hl,(0e70bh)		;8437   ; 0xE70B Y de origen
	add hl,bc			;843a
	ld bc,0fe00h		;843b
	add hl,bc			;843e
	ld (0e70bh),hl		;843f   ; 0xE70B Y de origen
	ret			;8442
pinta_trozo_b1:		; La orden de 0xE709, sin el color 0
	di			;8443
	call espera_vdp_b1		;8444   ; espera_vdp_b1: Hasta que acabe la orden anterior
	ld a,020h		;8447
	ld b,011h		;8449   ; R#32
	call wrtvdp_b1		;844b   ; wrtvdp_b1: A al registro B
	ld c,09bh		;844e
	ld hl,0e709h		;8450   ; 0xE709 orden del VDP: X de origen
	outi		;8453   ; once registros
	outi		;8455
	outi		;8457
	outi		;8459
	outi		;845b
	outi		;845d
	outi		;845f
	outi		;8461
	outi		;8463
	outi		;8465
	outi		;8467
	outi		;8469
	xor a			;846b   ; S#0
	out (09bh),a		;846c   ; R#44: 0
	out (09bh),a		;846e   ; R#45: a la derecha y abajo
	ld a,098h		;8470   ; LMMM con TIMP: el color 0 no se copia
	out (09bh),a		;8472   ; en marcha
	ei			;8474
	ret			;8475

; ----------------------------------------------------------------------
; --- copia de b00:6BDB ---
; ----------------------------------------------------------------------
marca_arriba_izq_b1:		; Marca las 2 x 2 casillas del primer trozo
	ld c,(ix+003h)		;8476   ; +0x03 columna en la ventana
	ld b,000h		;8479
	ld l,(ix+004h)		;847b   ; +0x04 fila en la ventana
	ld h,b			;847e
	jr marca_4_b1		;847f   ; marca_4_b1: Cuatro casillas desde C, L
marca_arriba_der_b1:		; Las del segundo
	ld c,(ix+003h)		;8481   ; +0x03 columna en la ventana
	ld b,000h		;8484
	ld l,(ix+004h)		;8486   ; +0x04 fila en la ventana
	ld h,b			;8489
	inc c			;848a
	inc c			;848b
	jr marca_4_b1		;848c   ; marca_4_b1: Cuatro casillas desde C, L
marca_abajo_izq_b1:		; Las del tercero
	ld c,(ix+003h)		;848e   ; +0x03 columna en la ventana
	ld b,000h		;8491
	ld l,(ix+004h)		;8493   ; +0x04 fila en la ventana
	ld h,b			;8496
	inc l			;8497
	inc l			;8498
	jr marca_4_b1		;8499   ; marca_4_b1: Cuatro casillas desde C, L
marca_abajo_der_b1:		; Las del cuarto
	ld c,(ix+003h)		;849b   ; +0x03 columna en la ventana
	ld b,000h		;849e
	ld l,(ix+004h)		;84a0   ; +0x04 fila en la ventana
	ld h,b			;84a3
	inc c			;84a4
	inc c			;84a5
	inc l			;84a6
	inc l			;84a7
marca_4_b1:		; Cuatro casillas desde C, L
	call marca_1_b1		;84a8   ; marca_1_b1: Una, si cae en la ventana de 32 x 24
	inc c			;84ab
	call marca_1_b1		;84ac   ; marca_1_b1: Una, si cae en la ventana de 32 x 24
	dec c			;84af
	inc l			;84b0
	call marca_1_b1		;84b1   ; marca_1_b1: Una, si cae en la ventana de 32 x 24
	inc c			;84b4
marca_1_b1:		; Una, si cae en la ventana de 32 x 24
	ld a,c			;84b5
	cp 020h		;84b6   ; 32 de ancho
	ret nc			;84b8
	ld a,l			;84b9
	cp 018h		;84ba   ; 24 de alto
	ret nc			;84bc
	push hl			;84bd
	push bc			;84be
	add hl,hl			;84bf   ; x2
	add hl,hl			;84c0   ; x4
	add hl,hl			;84c1   ; x8
	add hl,hl			;84c2   ; x16
	add hl,hl			;84c3   ; x32
	add hl,bc			;84c4
	ld bc,0e000h		;84c5   ; la lista de casillas por pintar
	add hl,bc			;84c8
	ld (hl),001h		;84c9
	pop bc			;84cb
	pop hl			;84cc
	ret			;84cd

; ----------------------------------------------------------------------
; --- copia de b00:6D22 ---
; ----------------------------------------------------------------------
trozo_1_b1:		; Origen y tamano del trozo de arriba a la izquierda
	call ancho_izq_b1		;84ce   ; ancho_izq_b1: X de origen y ancho del trozo izquierdo, segun el recorte
	ret c			;84d1
	jp alto_arriba_b1		;84d2   ; alto_arriba_b1: Y de origen y alto del trozo de arriba
trozo_2_b1:		; Del de arriba a la derecha
	call ancho_der_b1		;84d5   ; ancho_der_b1: Lo mismo del derecho
	ret c			;84d8
	jp alto_arriba_b1		;84d9   ; alto_arriba_b1: Y de origen y alto del trozo de arriba
trozo_3_b1:		; Del de abajo a la izquierda, sin lo que tapa el muro
	call ancho_izq_b1		;84dc   ; ancho_izq_b1: X de origen y ancho del trozo izquierdo, segun el recorte
	ret c			;84df
	call alto_abajo_b1		;84e0   ; alto_abajo_b1: Lo mismo del de abajo
	ret c			;84e3
	ld a,(ix+00bh)		;84e4   ; +0x0B clase
	cp 03bh		;84e7   ; los fuegos fatuos van por encima
	ret z			;84e9
	cp 03ch		;84ea
	ret z			;84ec
	ld a,(0ea0ch)		;84ed   ; y todos, con el Detect Monster
	or a			;84f0
	ret nz			;84f1
	ld iy,0e71dh		;84f2   ; 0xE71D las 8 casillas de debajo
	ld a,(0e71bh)		;84f6   ; 0xE71B recorte a lo ancho
	cp 003h		;84f9   ; recortado a la izquierda
	jr z,trozo_3_izq_b1		;84fb   ; trozo_3_izq_b1: Solo se ve su columna derecha
	cp 006h		;84fd   ; recortado a la derecha
	jr z,trozo_3_der_b1		;84ff   ; trozo_3_der_b1: Solo la izquierda
	jr trozo_3_entero_b1		;8501   ; trozo_3_entero_b1: Se ve entero a lo ancho
trozo_3_izq_b1:		; Solo se ve su columna derecha
	ld a,(0e71ch)		;8503   ; 0xE71C recorte a lo alto
	cp 001h		;8506
	jp z,trozo_3_m_b1		;8508   ; trozo_3_m_b1: Cuarto 5
	cp 004h		;850b
	jp z,trozo_3_k_b1		;850d   ; trozo_3_k_b1: Cuarto 1
	jp trozo_3_t_b1		;8510   ; trozo_3_t_b1: Solo la columna derecha
trozo_3_der_b1:		; Solo la izquierda
	ld a,(0e71ch)		;8513   ; 0xE71C recorte a lo alto
	cp 001h		;8516
	jp z,trozo_3_l_b1		;8518   ; trozo_3_l_b1: Cuarto 4
	cp 004h		;851b
	jp z,trozo_3_j_b1		;851d   ; trozo_3_j_b1: Una esquina
	jp trozo_3_x_b1		;8520   ; trozo_3_x_b1: Solo la columna izquierda
trozo_3_entero_b1:		; Se ve entero a lo ancho
	ld a,(0e71ch)		;8523   ; 0xE71C recorte a lo alto
	cp 001h		;8526
	jp z,trozo_3_r_b1		;8528   ; trozo_3_r_b1: Solo la de abajo
	cp 004h		;852b
	jp z,trozo_3_n_b1		;852d   ; trozo_3_n_b1: Solo la fila de arriba
	ld a,(iy+000h)		;8530   ; sus cuatro cuartos: 0, 1, 4 y 5
	cp 00bh		;8533   ; menos de 0x0B: muro
	jr nc,trozo_3_b_b1		;8535   ; trozo_3_b_b1: Arriba a la izquierda hay suelo
	ld a,(iy+001h)		;8537   ; +0x01 casilla 1 de debajo
	cp 00bh		;853a   ; menos de 0x0B: muro
	jp c,trozo_tapado_b1		;853c   ; trozo_tapado_b1: Lo tapa el muro entero
	ld hl,(0e70dh)		;853f   ; 0xE70D X de destino
	ld bc,00008h		;8542
	add hl,bc			;8545
	ld (0e70dh),hl		;8546   ; 0xE70D X de destino
	ld hl,(0e709h)		;8549   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;854c
	ld (0e709h),hl		;854d   ; 0xE709 orden del VDP: X de origen
	ld a,008h		;8550
	ld (0e711h),a		;8552   ; 0xE711 ancho
	ld a,(iy+005h)		;8555   ; +0x05 casilla 5 de debajo
	cp 00bh		;8558   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;855a   ; trozo_se_ve_b1: Hay algo que pintar
	ld a,008h		;855d
	ld (0e713h),a		;855f   ; 0xE713 alto
	jp trozo_se_ve_b1		;8562   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_b_b1:		; Arriba a la izquierda hay suelo
	ld a,(iy+001h)		;8565   ; +0x01 casilla 1 de debajo
	cp 00bh		;8568   ; menos de 0x0B: muro
	jr nc,trozo_3_c_b1		;856a   ; trozo_3_c_b1: La mitad de arriba, libre
	ld a,008h		;856c
	ld (0e711h),a		;856e   ; 0xE711 ancho
	jp trozo_se_ve_b1		;8571   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_c_b1:		; La mitad de arriba, libre
	ld a,(iy+004h)		;8574   ; +0x04 casilla 4 de debajo
	cp 00bh		;8577   ; menos de 0x0B: muro
	jr nc,trozo_3_g_b1		;8579   ; trozo_3_g_b1: Falta el de abajo a la derecha
	ld a,(iy+005h)		;857b   ; +0x05 casilla 5 de debajo
	cp 00bh		;857e   ; menos de 0x0B: muro
	jr nc,trozo_3_d_b1		;8580   ; trozo_3_d_b1: Falta el cuarto de abajo a la izquierda
	ld a,008h		;8582
	ld (0e713h),a		;8584   ; 0xE713 alto
	jp trozo_se_ve_b1		;8587   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_d_b1:		; Falta el cuarto de abajo a la izquierda: el otro, aparte
	ld a,008h		;858a
	ld (0e711h),a		;858c   ; 0xE711 ancho
	ld (0e713h),a		;858f   ; 0xE713 alto
	ld bc,00008h		;8592
	ld hl,(0e709h)		;8595   ; 0xE709 orden del VDP: X de origen
	push hl			;8598
	add hl,bc			;8599
	ld (0e709h),hl		;859a   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;859d   ; 0xE70B Y de origen
	push hl			;85a0
	add hl,bc			;85a1
	ld (0e70bh),hl		;85a2   ; 0xE70B Y de origen
	ld hl,(0e70dh)		;85a5   ; 0xE70D X de destino
	push hl			;85a8
	add hl,bc			;85a9
	ld (0e70dh),hl		;85aa   ; 0xE70D X de destino
	ld hl,(0e70fh)		;85ad   ; 0xE70F Y de destino
	push hl			;85b0
	add hl,bc			;85b1
	ld (0e70fh),hl		;85b2   ; 0xE70F Y de destino
	ld a,(0e72ah)		;85b5   ; 0xE72A se pinta un enemigo
	or a			;85b8
	jr z,trozo_3_f_b1		;85b9   ; trozo_3_f_b1: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;85bb   ; 0xE8C6 el dibujo es de un enemigo
	or a			;85be
	jr z,trozo_3_e_b1		;85bf   ; los enemigos y Gil, de sitios distintos
	call y_de_su_clase_b1		;85c1   ; y_de_su_clase_b1: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_3_f_b1		;85c4   ; trozo_3_f_b1: Pinta el cuarto suelto y repone la orden
trozo_3_e_b1:		; Es Gil
	call y_de_gil_b1		;85c6   ; y_de_gil_b1: Los dibujos de Gil, 0x50 lineas mas abajo
trozo_3_f_b1:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo_b1		;85c9   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
	pop hl			;85cc
	ld (0e70fh),hl		;85cd   ; 0xE70F Y de destino
	pop hl			;85d0
	ld (0e70dh),hl		;85d1   ; 0xE70D X de destino
	pop hl			;85d4
	ld (0e70bh),hl		;85d5   ; 0xE70B Y de origen
	pop hl			;85d8
	ld (0e709h),hl		;85d9   ; 0xE709 orden del VDP: X de origen
	ld a,010h		;85dc   ; y la mitad de arriba
	ld (0e711h),a		;85de   ; 0xE711 ancho
	jp trozo_se_ve_b1		;85e1   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_g_b1:		; Falta el de abajo a la derecha
	ld a,(iy+005h)		;85e4   ; +0x05 casilla 5 de debajo
	cp 00bh		;85e7   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;85e9   ; trozo_se_ve_b1: Hay algo que pintar
	ld a,008h		;85ec
	ld (0e711h),a		;85ee   ; 0xE711 ancho
	ld (0e713h),a		;85f1   ; 0xE713 alto
	ld bc,00008h		;85f4
	ld hl,(0e70bh)		;85f7   ; 0xE70B Y de origen
	push hl			;85fa
	add hl,bc			;85fb
	ld (0e70bh),hl		;85fc   ; 0xE70B Y de origen
	ld hl,(0e70fh)		;85ff   ; 0xE70F Y de destino
	push hl			;8602
	add hl,bc			;8603
	ld (0e70fh),hl		;8604   ; 0xE70F Y de destino
	ld a,(0e72ah)		;8607   ; 0xE72A se pinta un enemigo
	or a			;860a
	jr z,trozo_3_i_b1		;860b   ; trozo_3_i_b1: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;860d   ; 0xE8C6 el dibujo es de un enemigo
	or a			;8610
	jr z,trozo_3_h_b1		;8611   ; trozo_3_h_b1: Es Gil
	call y_de_su_clase_b1		;8613   ; y_de_su_clase_b1: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_3_i_b1		;8616   ; trozo_3_i_b1: Pinta el cuarto suelto y repone la orden
trozo_3_h_b1:		; Es Gil
	call y_de_gil_b1		;8618   ; y_de_gil_b1: Los dibujos de Gil, 0x50 lineas mas abajo
trozo_3_i_b1:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo_b1		;861b   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
	pop hl			;861e
	ld (0e70fh),hl		;861f   ; 0xE70F Y de destino
	pop hl			;8622
	ld (0e70bh),hl		;8623   ; 0xE70B Y de origen
	ld a,010h		;8626
	ld (0e711h),a		;8628   ; 0xE711 ancho
	jp trozo_se_ve_b1		;862b   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_j_b1:		; Una esquina: cuarto 0
	ld a,(iy+000h)		;862e   ; +0x00 casilla 0 de debajo
	cp 00bh		;8631   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;8633   ; trozo_se_ve_b1: Hay algo que pintar
	jp trozo_tapado_b1		;8636   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_k_b1:		; Cuarto 1
	ld a,(iy+001h)		;8639   ; +0x01 casilla 1 de debajo
	cp 00bh		;863c   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;863e   ; trozo_se_ve_b1: Hay algo que pintar
	jp trozo_tapado_b1		;8641   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_l_b1:		; Cuarto 4
	ld a,(iy+004h)		;8644   ; +0x04 casilla 4 de debajo
	cp 00bh		;8647   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;8649   ; trozo_se_ve_b1: Hay algo que pintar
	jp trozo_tapado_b1		;864c   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_m_b1:		; Cuarto 5
	ld a,(iy+005h)		;864f   ; +0x05 casilla 5 de debajo
	cp 00bh		;8652   ; menos de 0x0B: muro
	jp nc,trozo_se_ve_b1		;8654   ; trozo_se_ve_b1: Hay algo que pintar
	jp trozo_tapado_b1		;8657   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_n_b1:		; Solo la fila de arriba
	ld a,(iy+000h)		;865a   ; +0x00 casilla 0 de debajo
	cp 00bh		;865d   ; menos de 0x0B: muro
	jr nc,trozo_3_p_b1		;865f   ; trozo_3_p_b1: El izquierdo se ve
	ld a,(iy+001h)		;8661   ; +0x01 casilla 1 de debajo
	cp 00bh		;8664   ; menos de 0x0B: muro
	jp c,trozo_tapado_b1		;8666   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_o_b1:		; Sin su cuarto izquierdo
	ld hl,(0e70dh)		;8669   ; 0xE70D X de destino
	ld bc,00008h		;866c
	add hl,bc			;866f
	ld (0e70dh),hl		;8670   ; 0xE70D X de destino
	ld hl,(0e709h)		;8673   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;8676
	ld (0e709h),hl		;8677   ; 0xE709 orden del VDP: X de origen
	jr trozo_3_q_b1		;867a   ; trozo_3_q_b1: 8 de ancho
trozo_3_p_b1:		; El izquierdo se ve
	ld a,(iy+001h)		;867c   ; +0x01 casilla 1 de debajo
	cp 00bh		;867f   ; menos de 0x0B: muro
	jr nc,trozo_se_ve_b1		;8681   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_q_b1:		; 8 de ancho
	ld a,008h		;8683
	ld (0e711h),a		;8685   ; 0xE711 ancho
	jr trozo_se_ve_b1		;8688   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_r_b1:		; Solo la de abajo
	ld a,(iy+004h)		;868a   ; +0x04 casilla 4 de debajo
	cp 00bh		;868d   ; menos de 0x0B: muro
	jr nc,trozo_3_s_b1		;868f   ; trozo_3_s_b1: El izquierdo se ve
	ld a,(iy+005h)		;8691   ; +0x05 casilla 5 de debajo
	cp 00bh		;8694   ; menos de 0x0B: muro
	jr c,trozo_tapado_b1		;8696   ; trozo_tapado_b1: Lo tapa el muro entero
	jr trozo_3_o_b1		;8698   ; trozo_3_o_b1: Sin su cuarto izquierdo
trozo_3_s_b1:		; El izquierdo se ve
	ld a,(iy+005h)		;869a   ; +0x05 casilla 5 de debajo
	cp 00bh		;869d   ; menos de 0x0B: muro
	jr nc,trozo_se_ve_b1		;869f   ; trozo_se_ve_b1: Hay algo que pintar
	jr trozo_3_q_b1		;86a1   ; trozo_3_q_b1: 8 de ancho
trozo_3_t_b1:		; Solo la columna derecha
	ld a,(iy+001h)		;86a3   ; +0x01 casilla 1 de debajo
	cp 00bh		;86a6   ; menos de 0x0B: muro
	jr nc,trozo_3_v_b1		;86a8   ; trozo_3_v_b1: El de arriba se ve
	ld a,(iy+005h)		;86aa   ; +0x05 casilla 5 de debajo
	cp 00bh		;86ad   ; menos de 0x0B: muro
	jr c,trozo_tapado_b1		;86af   ; trozo_tapado_b1: Lo tapa el muro entero
trozo_3_u_b1:		; Sin su cuarto de arriba
	ld hl,(0e70fh)		;86b1   ; 0xE70F Y de destino
	ld bc,00008h		;86b4
	add hl,bc			;86b7
	ld (0e70fh),hl		;86b8   ; 0xE70F Y de destino
	ld hl,(0e70bh)		;86bb   ; 0xE70B Y de origen
	add hl,bc			;86be
	ld (0e70bh),hl		;86bf   ; 0xE70B Y de origen
	jr trozo_3_w_b1		;86c2   ; trozo_3_w_b1: 8 de alto
trozo_3_v_b1:		; El de arriba se ve
	ld a,(iy+005h)		;86c4   ; +0x05 casilla 5 de debajo
	cp 00bh		;86c7   ; menos de 0x0B: muro
	jr nc,trozo_se_ve_b1		;86c9   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_w_b1:		; 8 de alto
	ld a,008h		;86cb
	ld (0e713h),a		;86cd   ; 0xE713 alto
	jr trozo_se_ve_b1		;86d0   ; trozo_se_ve_b1: Hay algo que pintar
trozo_3_x_b1:		; Solo la columna izquierda
	ld a,(iy+000h)		;86d2   ; +0x00 casilla 0 de debajo
	cp 00bh		;86d5   ; menos de 0x0B: muro
	jr nc,trozo_3_y_b1		;86d7   ; trozo_3_y_b1: El de arriba se ve
	ld a,(iy+004h)		;86d9   ; +0x04 casilla 4 de debajo
	cp 00bh		;86dc   ; menos de 0x0B: muro
	jr c,trozo_tapado_b1		;86de   ; trozo_tapado_b1: Lo tapa el muro entero
	jr trozo_3_u_b1		;86e0   ; trozo_3_u_b1: Sin su cuarto de arriba
trozo_3_y_b1:		; El de arriba se ve
	ld a,(iy+004h)		;86e2   ; +0x04 casilla 4 de debajo
	cp 00bh		;86e5   ; menos de 0x0B: muro
	jr nc,trozo_se_ve_b1		;86e7   ; trozo_se_ve_b1: Hay algo que pintar
	jr trozo_3_w_b1		;86e9   ; trozo_3_w_b1: 8 de alto
trozo_se_ve_b1:		; Hay algo que pintar
	or a			;86eb
	ret			;86ec
trozo_tapado_b1:		; Lo tapa el muro entero
	scf			;86ed
	ret			;86ee
trozo_4_b1:		; Del de abajo a la derecha, sin lo que tapa el muro
	call ancho_der_b1		;86ef   ; ancho_der_b1: Lo mismo del derecho
	ret c			;86f2
	call alto_abajo_b1		;86f3   ; alto_abajo_b1: Lo mismo del de abajo
	ret c			;86f6
	ld a,(ix+00bh)		;86f7   ; +0x0B clase
	cp 03bh		;86fa   ; los fuegos fatuos van por encima
	ret z			;86fc
	cp 03ch		;86fd
	ret z			;86ff
	ld a,(0ea0ch)		;8700   ; 0xEA0C Detect Monster
	or a			;8703
	ret nz			;8704
	ld iy,0e71dh		;8705   ; 0xE71D las 8 casillas de debajo
	ld a,(0e71bh)		;8709   ; 0xE71B recorte a lo ancho
	cp 001h		;870c
	jr z,trozo_4_izq_b1		;870e   ; trozo_4_izq_b1: Recortado a la izquierda
	cp 004h		;8710
	jr z,trozo_4_der_b1		;8712   ; trozo_4_der_b1: Recortado a la derecha
	jr trozo_4_entero_b1		;8714   ; trozo_4_entero_b1: Sus cuartos
trozo_4_izq_b1:		; Recortado a la izquierda
	ld a,(0e71ch)		;8716   ; 0xE71C recorte a lo alto
	cp 001h		;8719
	jp z,trozo_4_m_b1		;871b   ; trozo_4_m_b1: Cuarto 7
	cp 004h		;871e
	jp z,trozo_4_k_b1		;8720   ; trozo_4_k_b1: Cuarto 3
	jp trozo_4_t_b1		;8723   ; trozo_4_t_b1: Solo la columna izquierda
trozo_4_der_b1:		; Recortado a la derecha
	ld a,(0e71ch)		;8726   ; 0xE71C recorte a lo alto
	cp 001h		;8729
	jp z,trozo_4_l_b1		;872b   ; trozo_4_l_b1: Cuarto 6
	cp 004h		;872e
	jp z,trozo_4_j_b1		;8730   ; trozo_4_j_b1: Una esquina
	jp trozo_4_x_b1		;8733   ; trozo_4_x_b1: Solo la columna derecha
trozo_4_entero_b1:		; Sus cuartos: 2, 3, 6 y 7
	ld a,(0e71ch)		;8736   ; 0xE71C recorte a lo alto
	cp 001h		;8739
	jp z,trozo_4_r_b1		;873b   ; trozo_4_r_b1: Solo la de abajo
	cp 004h		;873e
	jp z,trozo_4_n_b1		;8740   ; trozo_4_n_b1: Solo la fila de arriba
	ld a,(iy+002h)		;8743   ; +0x02 casilla 2 de debajo
	cp 00bh		;8746   ; menos de 0x0B: muro
	jr nc,trozo_4_b_b1		;8748   ; trozo_4_b_b1: El 2 se ve
	ld a,(iy+003h)		;874a   ; +0x03 casilla 3 de debajo
	cp 00bh		;874d   ; menos de 0x0B: muro
	jp c,trozo_4_no_b1		;874f   ; trozo_4_no_b1: Lo tapa el muro entero
	ld hl,(0e70dh)		;8752   ; 0xE70D X de destino
	ld bc,00008h		;8755
	add hl,bc			;8758
	ld (0e70dh),hl		;8759   ; 0xE70D X de destino
	ld hl,(0e709h)		;875c   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;875f
	ld (0e709h),hl		;8760   ; 0xE709 orden del VDP: X de origen
	ld a,008h		;8763
	ld (0e711h),a		;8765   ; 0xE711 ancho
	jp trozo_4_ve_b1		;8768   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_b_b1:		; El 2 se ve
	ld a,(iy+003h)		;876b   ; +0x03 casilla 3 de debajo
	cp 00bh		;876e   ; menos de 0x0B: muro
	jr nc,trozo_4_c_b1		;8770   ; trozo_4_c_b1: La mitad de arriba, libre
	ld a,008h		;8772
	ld (0e711h),a		;8774   ; 0xE711 ancho
	ld a,(iy+006h)		;8777   ; +0x06 casilla 6 de debajo
	cp 00bh		;877a   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;877c   ; trozo_4_ve_b1: Hay algo que pintar
	ld a,008h		;877f
	ld (0e713h),a		;8781   ; 0xE713 alto
	jp trozo_4_ve_b1		;8784   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_c_b1:		; La mitad de arriba, libre
	ld a,(iy+006h)		;8787   ; +0x06 casilla 6 de debajo
	cp 00bh		;878a   ; menos de 0x0B: muro
	jr nc,trozo_4_g_b1		;878c   ; trozo_4_g_b1: Falta el de abajo a la derecha
	ld a,(iy+007h)		;878e   ; +0x07 casilla 7 de debajo
	cp 00bh		;8791   ; menos de 0x0B: muro
	jr nc,trozo_4_d_b1		;8793   ; trozo_4_d_b1: Falta el de abajo a la izquierda
	ld a,008h		;8795
	ld (0e713h),a		;8797   ; 0xE713 alto
	jp trozo_4_ve_b1		;879a   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_d_b1:		; Falta el de abajo a la izquierda
	ld a,008h		;879d
	ld (0e711h),a		;879f   ; 0xE711 ancho
	ld (0e713h),a		;87a2   ; 0xE713 alto
	ld bc,00008h		;87a5
	ld hl,(0e709h)		;87a8   ; 0xE709 orden del VDP: X de origen
	push hl			;87ab
	add hl,bc			;87ac
	ld (0e709h),hl		;87ad   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;87b0   ; 0xE70B Y de origen
	push hl			;87b3
	add hl,bc			;87b4
	ld (0e70bh),hl		;87b5   ; 0xE70B Y de origen
	ld hl,(0e70dh)		;87b8   ; 0xE70D X de destino
	push hl			;87bb
	add hl,bc			;87bc
	ld (0e70dh),hl		;87bd   ; 0xE70D X de destino
	ld hl,(0e70fh)		;87c0   ; 0xE70F Y de destino
	push hl			;87c3
	add hl,bc			;87c4
	ld (0e70fh),hl		;87c5   ; 0xE70F Y de destino
	ld a,(0e72ah)		;87c8   ; 0xE72A se pinta un enemigo
	or a			;87cb
	jr z,trozo_4_f_b1		;87cc   ; trozo_4_f_b1: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;87ce   ; 0xE8C6 el dibujo es de un enemigo
	or a			;87d1   ; los enemigos y Gil, de sitios distintos
	jr z,trozo_4_e_b1		;87d2   ; trozo_4_e_b1: Es Gil
	call y_de_su_clase_b1		;87d4   ; y_de_su_clase_b1: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_4_f_b1		;87d7   ; trozo_4_f_b1: Pinta el cuarto suelto y repone la orden
trozo_4_e_b1:		; Es Gil
	call y_de_gil_b1		;87d9   ; y_de_gil_b1: Los dibujos de Gil, 0x50 lineas mas abajo
trozo_4_f_b1:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo_b1		;87dc   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
	pop hl			;87df
	ld (0e70fh),hl		;87e0   ; 0xE70F Y de destino
	pop hl			;87e3
	ld (0e70dh),hl		;87e4   ; 0xE70D X de destino
	pop hl			;87e7
	ld (0e70bh),hl		;87e8   ; 0xE70B Y de origen
	pop hl			;87eb
	ld (0e709h),hl		;87ec   ; 0xE709 orden del VDP: X de origen
	ld a,010h		;87ef
	ld (0e711h),a		;87f1   ; 0xE711 ancho
	jp trozo_4_ve_b1		;87f4   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_g_b1:		; Falta el de abajo a la derecha
	ld a,(iy+007h)		;87f7   ; +0x07 casilla 7 de debajo
	cp 00bh		;87fa   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;87fc   ; trozo_4_ve_b1: Hay algo que pintar
	ld a,008h		;87ff
	ld (0e711h),a		;8801   ; 0xE711 ancho
	ld (0e713h),a		;8804   ; 0xE713 alto
	ld bc,00008h		;8807
	ld hl,(0e70bh)		;880a   ; 0xE70B Y de origen
	push hl			;880d
	add hl,bc			;880e
	ld (0e70bh),hl		;880f   ; 0xE70B Y de origen
	ld hl,(0e70fh)		;8812   ; 0xE70F Y de destino
	push hl			;8815
	add hl,bc			;8816
	ld (0e70fh),hl		;8817   ; 0xE70F Y de destino
	ld a,(0e72ah)		;881a   ; 0xE72A se pinta un enemigo
	or a			;881d
	jr z,trozo_4_i_b1		;881e   ; trozo_4_i_b1: Pinta el cuarto suelto y repone la orden
	ld a,(0e8c6h)		;8820   ; 0xE8C6 el dibujo es de un enemigo
	or a			;8823
	jr z,trozo_4_h_b1		;8824   ; trozo_4_h_b1: Es Gil
	call y_de_su_clase_b1		;8826   ; y_de_su_clase_b1: La Y de origen, segun donde se cargaron los dibujos de su clase
	jr trozo_4_i_b1		;8829   ; trozo_4_i_b1: Pinta el cuarto suelto y repone la orden
trozo_4_h_b1:		; Es Gil
	call y_de_gil_b1		;882b   ; y_de_gil_b1: Los dibujos de Gil, 0x50 lineas mas abajo
trozo_4_i_b1:		; Pinta el cuarto suelto y repone la orden
	call pinta_trozo_b1		;882e   ; pinta_trozo_b1: La orden de 0xE709, sin el color 0
	pop hl			;8831
	ld (0e70fh),hl		;8832   ; 0xE70F Y de destino
	pop hl			;8835
	ld (0e70bh),hl		;8836   ; 0xE70B Y de origen
	ld a,010h		;8839
	ld (0e711h),a		;883b   ; 0xE711 ancho
	jp trozo_4_ve_b1		;883e   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_j_b1:		; Una esquina: cuarto 2
	ld a,(iy+002h)		;8841   ; +0x02 casilla 2 de debajo
	cp 00bh		;8844   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;8846   ; trozo_4_ve_b1: Hay algo que pintar
	jp trozo_4_no_b1		;8849   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_k_b1:		; Cuarto 3
	ld a,(iy+003h)		;884c   ; +0x03 casilla 3 de debajo
	cp 00bh		;884f   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;8851   ; trozo_4_ve_b1: Hay algo que pintar
	jp trozo_4_no_b1		;8854   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_l_b1:		; Cuarto 6
	ld a,(iy+006h)		;8857   ; +0x06 casilla 6 de debajo
	cp 00bh		;885a   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;885c   ; trozo_4_ve_b1: Hay algo que pintar
	jp trozo_4_no_b1		;885f   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_m_b1:		; Cuarto 7
	ld a,(iy+007h)		;8862   ; +0x07 casilla 7 de debajo
	cp 00bh		;8865   ; menos de 0x0B: muro
	jp nc,trozo_4_ve_b1		;8867   ; trozo_4_ve_b1: Hay algo que pintar
	jp trozo_4_no_b1		;886a   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_n_b1:		; Solo la fila de arriba
	ld a,(iy+002h)		;886d   ; +0x02 casilla 2 de debajo
	cp 00bh		;8870   ; menos de 0x0B: muro
	jr nc,trozo_4_p_b1		;8872   ; trozo_4_p_b1: El izquierdo se ve
	ld a,(iy+003h)		;8874   ; +0x03 casilla 3 de debajo
	cp 00bh		;8877   ; menos de 0x0B: muro
	jp c,trozo_4_no_b1		;8879   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_o_b1:		; Sin su cuarto izquierdo
	ld hl,(0e70dh)		;887c   ; 0xE70D X de destino
	ld bc,00008h		;887f
	add hl,bc			;8882
	ld (0e70dh),hl		;8883   ; 0xE70D X de destino
	ld hl,(0e709h)		;8886   ; 0xE709 orden del VDP: X de origen
	add hl,bc			;8889
	ld (0e709h),hl		;888a   ; 0xE709 orden del VDP: X de origen
	jr trozo_4_q_b1		;888d   ; trozo_4_q_b1: 8 de ancho
trozo_4_p_b1:		; El izquierdo se ve
	ld a,(iy+003h)		;888f   ; +0x03 casilla 3 de debajo
	cp 00bh		;8892   ; menos de 0x0B: muro
	jr nc,trozo_4_ve_b1		;8894   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_q_b1:		; 8 de ancho
	ld a,008h		;8896
	ld (0e711h),a		;8898   ; 0xE711 ancho
	jr trozo_4_ve_b1		;889b   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_r_b1:		; Solo la de abajo
	ld a,(iy+006h)		;889d   ; +0x06 casilla 6 de debajo
	cp 00bh		;88a0   ; menos de 0x0B: muro
	jr nc,trozo_4_s_b1		;88a2   ; trozo_4_s_b1: El izquierdo se ve
	ld a,(iy+007h)		;88a4   ; +0x07 casilla 7 de debajo
	cp 00bh		;88a7   ; menos de 0x0B: muro
	jr c,trozo_4_no_b1		;88a9   ; trozo_4_no_b1: Lo tapa el muro entero
	jr trozo_4_o_b1		;88ab   ; trozo_4_o_b1: Sin su cuarto izquierdo
trozo_4_s_b1:		; El izquierdo se ve
	ld a,(iy+007h)		;88ad   ; +0x07 casilla 7 de debajo
	cp 00bh		;88b0   ; menos de 0x0B: muro
	jr nc,trozo_4_ve_b1		;88b2   ; trozo_4_ve_b1: Hay algo que pintar
	jr trozo_4_q_b1		;88b4   ; trozo_4_q_b1: 8 de ancho
trozo_4_t_b1:		; Solo la columna izquierda
	ld a,(iy+003h)		;88b6   ; +0x03 casilla 3 de debajo
	cp 00bh		;88b9   ; menos de 0x0B: muro
	jr nc,trozo_4_v_b1		;88bb   ; trozo_4_v_b1: El de arriba se ve
	ld a,(iy+007h)		;88bd   ; +0x07 casilla 7 de debajo
	cp 00bh		;88c0   ; menos de 0x0B: muro
	jr c,trozo_4_no_b1		;88c2   ; trozo_4_no_b1: Lo tapa el muro entero
trozo_4_u_b1:		; Sin su cuarto de arriba
	ld hl,(0e70fh)		;88c4   ; 0xE70F Y de destino
	ld bc,00008h		;88c7
	add hl,bc			;88ca
	ld (0e70fh),hl		;88cb   ; 0xE70F Y de destino
	ld hl,(0e70bh)		;88ce   ; 0xE70B Y de origen
	add hl,bc			;88d1
	ld (0e70bh),hl		;88d2   ; 0xE70B Y de origen
	jr trozo_4_w_b1		;88d5   ; trozo_4_w_b1: 8 de alto
trozo_4_v_b1:		; El de arriba se ve
	ld a,(iy+007h)		;88d7   ; +0x07 casilla 7 de debajo
	cp 00bh		;88da   ; menos de 0x0B: muro
	jr nc,trozo_4_ve_b1		;88dc   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_w_b1:		; 8 de alto
	ld a,008h		;88de
	ld (0e713h),a		;88e0   ; 0xE713 alto
	jr trozo_4_ve_b1		;88e3   ; trozo_4_ve_b1: Hay algo que pintar
trozo_4_x_b1:		; Solo la columna derecha
	ld a,(iy+002h)		;88e5   ; +0x02 casilla 2 de debajo
	cp 00bh		;88e8   ; menos de 0x0B: muro
	jr nc,trozo_4_y_b1		;88ea   ; trozo_4_y_b1: El de arriba se ve
	ld a,(iy+006h)		;88ec   ; +0x06 casilla 6 de debajo
	cp 00bh		;88ef   ; menos de 0x0B: muro
	jr c,trozo_4_no_b1		;88f1   ; trozo_4_no_b1: Lo tapa el muro entero
	jr trozo_4_u_b1		;88f3   ; trozo_4_u_b1: Sin su cuarto de arriba
trozo_4_y_b1:		; El de arriba se ve
	ld a,(iy+006h)		;88f5   ; +0x06 casilla 6 de debajo
	cp 00bh		;88f8   ; menos de 0x0B: muro
	jr nc,trozo_4_ve_b1		;88fa   ; trozo_4_ve_b1: Hay algo que pintar
	jr trozo_4_w_b1		;88fc   ; trozo_4_w_b1: 8 de alto
trozo_4_ve_b1:		; Hay algo que pintar
	or a			;88fe
	ret			;88ff
trozo_4_no_b1:		; Lo tapa el muro entero
	scf			;8900
	ret			;8901
ancho_izq_b1:		; X de origen y ancho del trozo izquierdo, segun el recorte
	ld a,(0e71bh)		;8902   ; 0xE71B recorte a lo ancho
	or a			;8905
	jr z,ancho_16_b1		;8906   ; ancho_16_b1: Entero
	cp 003h		;8908
	jp c,trozo_no_vale_b1		;890a   ; trozo_no_vale_b1: No se ve
	jr z,ancho_8_der_b1		;890d   ; ancho_8_der_b1: Su mitad derecha
	cp 006h		;890f
	jr z,ancho_8_izq_b1		;8911   ; ancho_8_izq_b1: Su mitad izquierda
	jr ancho_16_b1		;8913   ; ancho_16_b1: Entero
ancho_der_b1:		; Lo mismo del derecho
	ld a,(0e71bh)		;8915   ; 0xE71B recorte a lo ancho
	or a			;8918
	jr z,ancho_16_b1		;8919   ; ancho_16_b1: Entero
	cp 001h		;891b
	jr z,ancho_8_der_b1		;891d   ; ancho_8_der_b1: Su mitad derecha
	cp 004h		;891f
	jr z,ancho_8_izq_b1		;8921   ; ancho_8_izq_b1: Su mitad izquierda
	jr nc,trozo_no_vale_b1		;8923   ; trozo_no_vale_b1: No se ve
ancho_16_b1:		; Entero
	ld hl,00010h		;8925
	ld (0e711h),hl		;8928   ; 0xE711 ancho
	call origen_x_b1		;892b   ; origen_x_b1: La cifra baja del dibujo
	ld (0e709h),hl		;892e   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale_b1		;8931   ; trozo_vale_b1: Se ve
ancho_8_der_b1:		; Su mitad derecha
	ld hl,00008h		;8933
	ld (0e711h),hl		;8936   ; 0xE711 ancho
	call origen_x_b1		;8939   ; origen_x_b1: La cifra baja del dibujo
	ld bc,00008h		;893c
	add hl,bc			;893f
	ld (0e709h),hl		;8940   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale_b1		;8943   ; trozo_vale_b1: Se ve
ancho_8_izq_b1:		; Su mitad izquierda
	ld hl,00008h		;8945
	ld (0e711h),hl		;8948   ; 0xE711 ancho
	call origen_x_b1		;894b   ; origen_x_b1: La cifra baja del dibujo
	ld (0e709h),hl		;894e   ; 0xE709 orden del VDP: X de origen
	jr trozo_vale_b1		;8951   ; trozo_vale_b1: Se ve
alto_arriba_b1:		; Y de origen y alto del trozo de arriba
	ld a,(0e71ch)		;8953   ; 0xE71C recorte a lo alto
	or a			;8956
	jr z,alto_16_b1		;8957   ; alto_16_b1: Entero
	cp 003h		;8959
	jr c,trozo_no_vale_b1		;895b   ; trozo_no_vale_b1: No se ve
	jr z,alto_8_abajo_b1		;895d   ; alto_8_abajo_b1: Su mitad de abajo
	cp 006h		;895f
	jr z,alto_8_arriba_b1		;8961   ; alto_8_arriba_b1: Su mitad de arriba
	jr alto_16_b1		;8963   ; alto_16_b1: Entero
alto_abajo_b1:		; Lo mismo del de abajo
	ld a,(0e71ch)		;8965   ; 0xE71C recorte a lo alto
	or a			;8968
	jr z,alto_16_b1		;8969   ; alto_16_b1: Entero
	cp 001h		;896b
	jr z,alto_8_abajo_b1		;896d   ; alto_8_abajo_b1: Su mitad de abajo
	cp 004h		;896f
	jr z,alto_8_arriba_b1		;8971   ; alto_8_arriba_b1: Su mitad de arriba
	jr nc,trozo_no_vale_b1		;8973   ; trozo_no_vale_b1: No se ve
alto_16_b1:		; Entero
	ld hl,00010h		;8975
	ld (0e713h),hl		;8978   ; 0xE713 alto
	call origen_y_b1		;897b   ; origen_y_b1: La alta, desde la linea 0x200 de la VRAM
	ld (0e70bh),hl		;897e   ; 0xE70B Y de origen
	jr trozo_vale_b1		;8981   ; trozo_vale_b1: Se ve
alto_8_abajo_b1:		; Su mitad de abajo
	ld hl,00008h		;8983
	ld (0e713h),hl		;8986   ; 0xE713 alto
	call origen_y_b1		;8989   ; origen_y_b1: La alta, desde la linea 0x200 de la VRAM
	ld bc,00008h		;898c
	add hl,bc			;898f
	ld (0e70bh),hl		;8990   ; 0xE70B Y de origen
	jr trozo_vale_b1		;8993   ; trozo_vale_b1: Se ve
alto_8_arriba_b1:		; Su mitad de arriba
	ld hl,00008h		;8995
	ld (0e713h),hl		;8998   ; 0xE713 alto
	call origen_y_b1		;899b   ; origen_y_b1: La alta, desde la linea 0x200 de la VRAM
	ld (0e70bh),hl		;899e   ; 0xE70B Y de origen
trozo_vale_b1:		; Se ve
	or a			;89a1
	ret			;89a2
trozo_no_vale_b1:		; No se ve
	scf			;89a3
	ret			;89a4
origen_x_b1:		; La cifra baja del dibujo: 16 por fila
	ld a,(de)			;89a5
	and 00fh		;89a6   ; 0 a 15
	add a,a			;89a8   ; x2
	add a,a			;89a9   ; x4
	add a,a			;89aa   ; x8
	add a,a			;89ab   ; x16
	ld l,a			;89ac
	ld h,000h		;89ad
	ret			;89af
origen_y_b1:		; La alta, desde la linea 0x200 de la VRAM
	ld a,(de)			;89b0
	and 0f0h		;89b1   ; 16 lineas por fila
	ld l,a			;89b3
	ld h,000h		;89b4
	ld bc,00200h		;89b6   ; la linea 0x200
	add hl,bc			;89b9
	ret			;89ba

; ----------------------------------------------------------------------
; --- copia de b00:6C33 ---
; ----------------------------------------------------------------------
cabe_arriba_izq_b1:		; Recorte del primer trozo; acarreo si no se ve
	call cabe_izquierda_b1		;89bb   ; cabe_izquierda_b1: 1 y 2
	ret c			;89be
	jr cabe_encima_b1		;89bf   ; cabe_encima_b1: La mitad de arriba
cabe_arriba_der_b1:		; Del segundo
	call cabe_derecha_b1		;89c1   ; cabe_derecha_b1: La mitad derecha
	ret c			;89c4
	jr cabe_encima_b1		;89c5   ; cabe_encima_b1: La mitad de arriba
cabe_abajo_izq_b1:		; Del tercero
	call cabe_izquierda_b1		;89c7   ; cabe_izquierda_b1: 1 y 2
	ret c			;89ca
	jr cabe_debajo_b1		;89cb   ; cabe_debajo_b1: La de abajo
cabe_abajo_der_b1:		; Del cuarto
	call cabe_derecha_b1		;89cd   ; cabe_derecha_b1: La mitad derecha
	ret c			;89d0
	jr cabe_debajo_b1		;89d1   ; cabe_debajo_b1: La de abajo
cabe_izquierda_b1:		; 1 y 2: la mitad izquierda no se ve
	ld a,(0e71bh)		;89d3   ; 0xE71B recorte a lo ancho
	or a			;89d6
	jr z,cabe_si_b1		;89d7   ; cabe_si_b1: Se ve
	cp 003h		;89d9   ; 3 a 6
	jr c,cabe_no_b1		;89db   ; cabe_no_b1: No se ve
	jr cabe_si_b1		;89dd   ; cabe_si_b1: Se ve
cabe_derecha_b1:		; La mitad derecha
	ld a,(0e71bh)		;89df   ; 0xE71B recorte a lo ancho
	or a			;89e2
	jr z,cabe_derecha_16_b1		;89e3   ; cabe_derecha_16_b1: 16 puntos mas alla
	cp 003h		;89e5
	jr z,cabe_derecha_8_b1		;89e7   ; cabe_derecha_8_b1: 8
	jr c,cabe_si_b1		;89e9   ; cabe_si_b1: Se ve
	cp 004h		;89eb
	jr z,cabe_derecha_16_b1		;89ed   ; cabe_derecha_16_b1: 16 puntos mas alla
	jr cabe_no_b1		;89ef   ; cabe_no_b1: No se ve
cabe_derecha_16_b1:		; 16 puntos mas alla
	ld hl,(0e70dh)		;89f1   ; 0xE70D X de destino
	ld bc,00010h		;89f4
	add hl,bc			;89f7
	ld (0e70dh),hl		;89f8   ; 0xE70D X de destino
	jr cabe_si_b1		;89fb   ; cabe_si_b1: Se ve
cabe_derecha_8_b1:		; 8: el borde se come medio trozo
	ld hl,(0e70dh)		;89fd   ; 0xE70D X de destino
	ld bc,00008h		;8a00
	add hl,bc			;8a03
	ld (0e70dh),hl		;8a04   ; 0xE70D X de destino
	jr cabe_si_b1		;8a07   ; cabe_si_b1: Se ve
cabe_encima_b1:		; La mitad de arriba
	ld a,(0e71ch)		;8a09   ; 0xE71C recorte a lo alto
	or a			;8a0c
	jr z,cabe_si_b1		;8a0d   ; cabe_si_b1: Se ve
	cp 003h		;8a0f
	jr c,cabe_no_b1		;8a11   ; cabe_no_b1: No se ve
	jr cabe_si_b1		;8a13   ; cabe_si_b1: Se ve
cabe_debajo_b1:		; La de abajo
	ld a,(0e71ch)		;8a15   ; 0xE71C recorte a lo alto
	or a			;8a18
	jr z,cabe_debajo_16_b1		;8a19   ; cabe_debajo_16_b1: 16 lineas mas abajo
	cp 003h		;8a1b
	jr z,cabe_debajo_8_b1		;8a1d   ; cabe_debajo_8_b1: 8
	jr c,cabe_si_b1		;8a1f   ; cabe_si_b1: Se ve
	cp 004h		;8a21
	jr z,cabe_debajo_16_b1		;8a23   ; cabe_debajo_16_b1: 16 lineas mas abajo
	jr cabe_no_b1		;8a25   ; cabe_no_b1: No se ve
cabe_debajo_16_b1:		; 16 lineas mas abajo
	ld hl,(0e70fh)		;8a27   ; 0xE70F Y de destino
	ld bc,00010h		;8a2a
	add hl,bc			;8a2d
	ld (0e70fh),hl		;8a2e   ; 0xE70F Y de destino
	jr cabe_si_b1		;8a31   ; cabe_si_b1: Se ve
cabe_debajo_8_b1:		; 8
	ld hl,(0e70fh)		;8a33   ; 0xE70F Y de destino
	ld bc,00008h		;8a36
	add hl,bc			;8a39
	ld (0e70fh),hl		;8a3a   ; 0xE70F Y de destino
cabe_si_b1:		; Se ve
	or a			;8a3d
	ret			;8a3e
cabe_no_b1:		; No se ve
	scf			;8a3f
	ret			;8a40

; ----------------------------------------------------------------------
; --- copia de b00:6CB9 ---
; ----------------------------------------------------------------------
mira_debajo_b1:		; Las 4 x 2 casillas que tiene a los pies, a 0xE71D
	push de			;8a41
	ld l,(ix+001h)		;8a42   ; +0x01 X, en casillas (0 a 127)
	ld a,(ix+002h)		;8a45   ; +0x02 Y, en casillas (0 a 63)
	ld b,002h		;8a48   ; dos filas mas abajo
	call suma_y_b1		;8a4a   ; suma_y_b1: A + B, en 64 filas
	ld h,a			;8a4d
	ld de,0e71dh		;8a4e   ; 0xE71D las 8 casillas de debajo
	ld c,002h		;8a51
mira_debajo_a_b1:		; Una fila
	push hl			;8a53
	ld b,004h		;8a54
mira_debajo_b_b1:		; Una casilla
	push bc			;8a56
	call casilla_b1		;8a57   ; casilla_b1: A = la casilla L, H del mapa
	ld (de),a			;8a5a
	inc de			;8a5b
	ld a,l			;8a5c
	ld b,001h		;8a5d
	call suma_x_b1		;8a5f   ; suma_x_b1: A + B, en 128 columnas
	ld l,a			;8a62
	pop bc			;8a63
	djnz mira_debajo_b_b1		;8a64   ; mira_debajo_b_b1: Una casilla
	pop hl			;8a66
	ld a,h			;8a67
	ld b,001h		;8a68
	call suma_y_b1		;8a6a   ; suma_y_b1: A + B, en 64 filas
	ld h,a			;8a6d
	dec c			;8a6e
	jr nz,mira_debajo_a_b1		;8a6f   ; mira_debajo_a_b1: Una fila
	pop de			;8a71
	ret			;8a72
casilla_b1:		; A = la casilla L, H del mapa
	push hl			;8a73
	ld c,l			;8a74
	ld b,000h		;8a75
	ld l,b			;8a77
	srl h		;8a78   ; Y x 128 + X
	rr l		;8a7a
	add hl,bc			;8a7c
	ld bc,0c000h		;8a7d   ; el mapa del piso
	add hl,bc			;8a80
	ld a,(hl)			;8a81
	pop hl			;8a82
	ret			;8a83
situa_b1:		; ¿IX esta en la ventana? Si lo esta, su sitio en la pantalla
	push de			;8a84
	call en_ventana_b1		;8a85   ; en_ventana_b1: Con la casilla de IX
	pop de			;8a88
	ret c			;8a89
	ld (ix+003h),c		;8a8a   ; su columna
	ld (ix+004h),b		;8a8d   ; +0x04 fila en la ventana
	ld a,c			;8a90
	add a,a			;8a91   ; x2
	add a,a			;8a92   ; x 8
	add a,a			;8a93   ; x8: puntos
	ld l,a			;8a94
	ld h,000h		;8a95
	ld (0e70dh),hl		;8a97   ; 0xE70D X de destino
	ld a,b			;8a9a
	add a,a			;8a9b   ; x2
	add a,a			;8a9c   ; x4
	add a,a			;8a9d   ; x8: puntos
	ld l,a			;8a9e
	ld a,(0e708h)		;8a9f   ; 0xE708 pagina que se ve (0 o 1)
	inc a			;8aa2   ; en la pagina que no se ve
	and 001h		;8aa3
	ld h,a			;8aa5
	ld (0e70fh),hl		;8aa6   ; 0xE70F Y de destino
	ret			;8aa9

; ----------------------------------------------------------------------
; --- copia de b00:720F ---
; ----------------------------------------------------------------------
en_ventana_b1:		; Con la casilla de IX
	ld e,(ix+001h)		;8aaa   ; +0x01 X, en casillas (0 a 127)
	ld d,(ix+002h)		;8aad   ; +0x02 Y, en casillas (0 a 63)
en_ventana_de_b1:		; Casilla E, D: acarreo si esta fuera; si no, C y B su sitio, y el recorte en 0xE71B y 0xE71C
	ld hl,(0e706h)		;8ab0   ; 0xE706 ventana: X, en casillas
	ld a,l			;8ab3
	sub 003h		;8ab4   ; tres casillas de margen a la izquierda
	jr c,en_ventana_cero_b1		;8ab6   ; en_ventana_cero_b1: La ventana empieza en las tres primeras
	ld a,l			;8ab8
	add a,020h		;8ab9   ; ¿la ventana llega al borde del piso?
	cp 080h		;8abb
	jr nc,en_ventana_borde_b1		;8abd   ; en_ventana_borde_b1: La ventana da la vuelta por la derecha
	ld a,l			;8abf
	sub 003h		;8ac0
	ld c,a			;8ac2
	ld a,e			;8ac3
	sub c			;8ac4
	cp 023h		;8ac5   ; 32 de ancho y tres de margen
	jp nc,en_ventana_no_b1		;8ac7   ; en_ventana_no_b1: Fuera
	sub 003h		;8aca
	jr nc,en_ventana_mas_b1		;8acc   ; en_ventana_mas_b1: Asoma por la derecha
	jr en_ventana_menos_b1		;8ace   ; en_ventana_menos_b1: Asoma por la izquierda
en_ventana_borde_b1:		; La ventana da la vuelta por la derecha
	ld a,l			;8ad0
	sub 003h		;8ad1
	ld c,a			;8ad3
	ld a,080h		;8ad4
	sub c			;8ad6
	ld b,a			;8ad7
	ld a,080h		;8ad8
	sub b			;8ada
	ld a,e			;8adb
	sub c			;8adc
	cp b			;8add
	jr nc,en_ventana_otro_b1		;8ade   ; en_ventana_otro_b1: Al otro lado del borde
	sub 003h		;8ae0
	jr nc,en_ventana_mas_b1		;8ae2   ; en_ventana_mas_b1: Asoma por la derecha
	jr en_ventana_menos_b1		;8ae4   ; en_ventana_menos_b1: Asoma por la izquierda
en_ventana_otro_b1:		; Al otro lado del borde
	ld a,023h		;8ae6
	sub b			;8ae8
	ld c,a			;8ae9
	ld a,e			;8aea
	cp c			;8aeb
	jp nc,en_ventana_no_b1		;8aec   ; en_ventana_no_b1: Fuera
	add a,b			;8aef
	sub 003h		;8af0
	jr en_ventana_mas_b1		;8af2   ; en_ventana_mas_b1: Asoma por la derecha
en_ventana_cero_b1:		; La ventana empieza en las tres primeras
	add a,080h		;8af4
	ld c,a			;8af6
	ld a,080h		;8af7
	sub c			;8af9
	ld b,a			;8afa
	ld a,e			;8afb
	sub c			;8afc
	cp b			;8afd
	jr nc,en_ventana_cero_b_b1		;8afe   ; en_ventana_cero_b_b1: Dentro
	ld b,001h		;8b00
	or a			;8b02
	jr z,en_ventana_cero_a_b1		;8b03   ; en_ventana_cero_a_b1: Columna 0
	ld b,002h		;8b05
	cp 001h		;8b07
	jr z,en_ventana_cero_a_b1		;8b09   ; en_ventana_cero_a_b1: Columna 0
	ld b,003h		;8b0b
en_ventana_cero_a_b1:		; Columna 0
	jr en_ventana_x0_b1		;8b0d   ; en_ventana_x0_b1: Columna 0
en_ventana_cero_b_b1:		; Dentro
	ld a,023h		;8b0f
	sub b			;8b11
	ld c,a			;8b12
	ld a,e			;8b13
	cp c			;8b14
	jp nc,en_ventana_no_b1		;8b15   ; en_ventana_no_b1: Fuera
	ld c,a			;8b18
	ld a,003h		;8b19
	sub b			;8b1b
	ld b,a			;8b1c
	ld a,c			;8b1d
	sub b			;8b1e
	jr nc,en_ventana_mas_b1		;8b1f   ; en_ventana_mas_b1: Asoma por la derecha
	ld b,002h		;8b21
	cp 0feh		;8b23
	jr z,en_ventana_x0_b1		;8b25   ; en_ventana_x0_b1: Columna 0
	ld b,003h		;8b27
en_ventana_x0_b1:		; Columna 0
	xor a			;8b29
	jr en_ventana_y_b1		;8b2a   ; en_ventana_y_b1: Y lo mismo a lo alto
en_ventana_menos_b1:		; Asoma por la izquierda: 1, 2 o 3 casillas fuera
	cp 0fdh		;8b2c
	ld b,001h		;8b2e
	jr z,en_ventana_menos_a_b1		;8b30   ; en_ventana_menos_a_b1: Columna 0
	cp 0feh		;8b32
	ld b,002h		;8b34
	jr z,en_ventana_menos_a_b1		;8b36   ; en_ventana_menos_a_b1: Columna 0
	ld b,003h		;8b38
en_ventana_menos_a_b1:		; Columna 0
	xor a			;8b3a
	jr en_ventana_y_b1		;8b3b   ; en_ventana_y_b1: Y lo mismo a lo alto
en_ventana_mas_b1:		; Asoma por la derecha: 4, 5 o 6
	cp 01dh		;8b3d
	ld b,004h		;8b3f
	jr z,en_ventana_y_b1		;8b41   ; en_ventana_y_b1: Y lo mismo a lo alto
	cp 01eh		;8b43
	ld b,005h		;8b45
	jr z,en_ventana_y_b1		;8b47   ; en_ventana_y_b1: Y lo mismo a lo alto
	cp 01fh		;8b49
	ld b,006h		;8b4b
	jr z,en_ventana_y_b1		;8b4d   ; en_ventana_y_b1: Y lo mismo a lo alto
	ld b,000h		;8b4f
en_ventana_y_b1:		; Y lo mismo a lo alto
	ex af,af'			;8b51
	ld a,b			;8b52
	ld (0e71bh),a		;8b53   ; 0xE71B recorte a lo ancho
	ld a,h			;8b56
	sub 003h		;8b57
	jr c,en_ventana_y_cero_b1		;8b59   ; en_ventana_y_cero_b1: Empieza en las tres primeras
	ld a,h			;8b5b
	add a,018h		;8b5c   ; 24 de alto
	cp 040h		;8b5e
	jr nc,en_ventana_y_borde_b1		;8b60   ; en_ventana_y_borde_b1: La ventana da la vuelta por abajo
	ld a,h			;8b62
	sub 003h		;8b63
	ld c,a			;8b65
	ld a,d			;8b66
	sub c			;8b67
	cp 01bh		;8b68
	jp nc,en_ventana_no_b1		;8b6a   ; en_ventana_no_b1: Fuera
	sub 003h		;8b6d
	jr nc,en_ventana_y_mas_b1		;8b6f   ; en_ventana_y_mas_b1: Asoma por abajo
	jr en_ventana_y_menos_b1		;8b71   ; en_ventana_y_menos_b1: Asoma por arriba
en_ventana_y_borde_b1:		; La ventana da la vuelta por abajo
	ld a,h			;8b73
	sub 003h		;8b74
	ld c,a			;8b76
	ld a,040h		;8b77
	sub c			;8b79
	ld b,a			;8b7a
	ld a,040h		;8b7b
	sub b			;8b7d
	ld a,d			;8b7e
	sub c			;8b7f
	cp b			;8b80
	jr nc,en_ventana_y_otro_b1		;8b81   ; en_ventana_y_otro_b1: Al otro lado
	sub 003h		;8b83
	jr nc,en_ventana_y_mas_b1		;8b85   ; en_ventana_y_mas_b1: Asoma por abajo
	jr en_ventana_y_menos_b1		;8b87   ; en_ventana_y_menos_b1: Asoma por arriba
en_ventana_y_otro_b1:		; Al otro lado
	ld a,01bh		;8b89
	sub b			;8b8b
	ld c,a			;8b8c
	ld a,d			;8b8d
	cp c			;8b8e
	jr nc,en_ventana_no_b1		;8b8f   ; en_ventana_no_b1: Fuera
	add a,b			;8b91
	sub 003h		;8b92
	jr en_ventana_y_mas_b1		;8b94   ; en_ventana_y_mas_b1: Asoma por abajo
en_ventana_y_cero_b1:		; Empieza en las tres primeras
	add a,040h		;8b96
	ld c,a			;8b98
	ld a,040h		;8b99
	sub c			;8b9b
	ld b,a			;8b9c
	ld a,d			;8b9d
	sub c			;8b9e
	cp b			;8b9f
	jr nc,en_ventana_y_cero_b_b1		;8ba0   ; en_ventana_y_cero_b_b1: Dentro
	ld b,001h		;8ba2
	or a			;8ba4
	jr z,en_ventana_y_cero_a_b1		;8ba5   ; en_ventana_y_cero_a_b1: Fila 0
	ld b,002h		;8ba7
	cp 001h		;8ba9
	jr z,en_ventana_y_cero_a_b1		;8bab   ; en_ventana_y_cero_a_b1: Fila 0
	ld b,003h		;8bad
en_ventana_y_cero_a_b1:		; Fila 0
	jr en_ventana_y0_b1		;8baf   ; en_ventana_y0_b1: Fila 0
en_ventana_y_cero_b_b1:		; Dentro
	ld a,01bh		;8bb1
	sub b			;8bb3
	ld c,a			;8bb4
	ld a,d			;8bb5
	cp c			;8bb6
	jr nc,en_ventana_no_b1		;8bb7   ; en_ventana_no_b1: Fuera
	ld c,a			;8bb9
	ld a,003h		;8bba
	sub b			;8bbc
	ld b,a			;8bbd
	ld a,c			;8bbe
	sub b			;8bbf
	jr nc,en_ventana_y_mas_b1		;8bc0   ; en_ventana_y_mas_b1: Asoma por abajo
	ld b,002h		;8bc2
	cp 0feh		;8bc4
	jr z,en_ventana_y0_b1		;8bc6   ; en_ventana_y0_b1: Fila 0
	ld b,003h		;8bc8
en_ventana_y0_b1:		; Fila 0
	xor a			;8bca
	jr en_ventana_si_b1		;8bcb   ; en_ventana_si_b1: C columna, B fila
en_ventana_y_menos_b1:		; Asoma por arriba
	cp 0fdh		;8bcd
	ld b,001h		;8bcf
	jr z,en_ventana_y_menos_a_b1		;8bd1   ; en_ventana_y_menos_a_b1: Fila 0
	cp 0feh		;8bd3
	ld b,002h		;8bd5
	jr z,en_ventana_y_menos_a_b1		;8bd7   ; en_ventana_y_menos_a_b1: Fila 0
	ld b,003h		;8bd9
en_ventana_y_menos_a_b1:		; Fila 0
	xor a			;8bdb
	jr en_ventana_si_b1		;8bdc   ; en_ventana_si_b1: C columna, B fila
en_ventana_y_mas_b1:		; Asoma por abajo
	cp 015h		;8bde
	ld b,004h		;8be0
	jr z,en_ventana_si_b1		;8be2   ; en_ventana_si_b1: C columna, B fila
	cp 016h		;8be4
	ld b,005h		;8be6
	jr z,en_ventana_si_b1		;8be8   ; en_ventana_si_b1: C columna, B fila
	cp 017h		;8bea
	ld b,006h		;8bec
	jr z,en_ventana_si_b1		;8bee   ; en_ventana_si_b1: C columna, B fila
	ld b,000h		;8bf0
en_ventana_si_b1:		; C columna, B fila
	ld c,a			;8bf2
	ld a,b			;8bf3
	ld (0e71ch),a		;8bf4   ; 0xE71C recorte a lo alto
	ld b,c			;8bf7
	ex af,af'			;8bf8
	ld c,a			;8bf9
	or a			;8bfa
	ret			;8bfb
en_ventana_no_b1:		; Fuera
	scf			;8bfc
	ret			;8bfd
y_del_hombre:		; 0x150 lineas mas abajo
	ld hl,(0e70bh)		;8bfe   ; 0xE70B Y de origen
	ld bc,00150h		;8c01
	add hl,bc			;8c04
	ld (0e70bh),hl		;8c05   ; 0xE70B Y de origen
	ret			;8c08

; ----------------------------------------------------------------------
; ===== DIBUJOS A LA VRAM =====
; ----------------------------------------------------------------------
carga_58:		; Banco 7: seis filas de 16 dibujos a la linea 0x350
	ld a,007h		;8c09   ; banco 7
	ld (067ffh),a		;8c0b   ; 0x67FF mapper: ventana 0x4000
	ld hl,00000h		;8c0e
	ld (0e709h),hl		;8c11   ; 0xE709 orden del VDP: X de origen
	ld hl,00350h		;8c14
	ld (0e70bh),hl		;8c17   ; 0xE70B Y de origen
	ld hl,00010h		;8c1a
	ld (0e70dh),hl		;8c1d   ; 0xE70D X de destino
	ld (0e70fh),hl		;8c20   ; 0xE70F Y de destino
	ld de,04000h		;8c23
	ld c,006h		;8c26
	jp manda_filas		;8c28   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
carga_entrada:		; Banco 8: tres filas a la linea 0x330
	ld a,008h		;8c2b   ; banco 8
	ld (067ffh),a		;8c2d   ; 0x67FF mapper: ventana 0x4000
	ld hl,00000h		;8c30
	ld (0e709h),hl		;8c33   ; 0xE709 orden del VDP: X de origen
	ld hl,00330h		;8c36
	ld (0e70bh),hl		;8c39   ; 0xE70B Y de origen
	ld hl,00010h		;8c3c
	ld (0e70dh),hl		;8c3f   ; 0xE70D X de destino
	ld (0e70fh),hl		;8c42   ; 0xE70F Y de destino
	ld de,04000h		;8c45
	ld c,003h		;8c48
	jp manda_filas		;8c4a   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
carga_iconos:		; Banco 5: cuatro filas a la linea 0x1C0, los dibujos de los hechizos
	ld a,005h		;8c4d   ; banco 5
	ld (067ffh),a		;8c4f   ; 0x67FF mapper: ventana 0x4000
	ld hl,00000h		;8c52
	ld (0e709h),hl		;8c55   ; 0xE709 orden del VDP: X de origen
	ld hl,001c0h		;8c58
	ld (0e70bh),hl		;8c5b   ; 0xE70B Y de origen
	ld hl,00010h		;8c5e
	ld (0e70dh),hl		;8c61   ; 0xE70D X de destino
	ld (0e70fh),hl		;8c64   ; 0xE70F Y de destino
	ld de,06000h		;8c67
	ld c,004h		;8c6a
	jr manda_filas		;8c6c   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
carga_figuras:		; Bancos 8 y 9: Ki y Gil a la linea 0x200 y los que no cambian
	ld hl,00000h		;8c6e
	ld (0e709h),hl		;8c71   ; 0xE709 orden del VDP: X de origen
	ld hl,00200h		;8c74
	ld (0e70bh),hl		;8c77   ; 0xE70B Y de origen
	ld hl,00010h		;8c7a
	ld (0e70dh),hl		;8c7d   ; 0xE70D X de destino
	ld (0e70fh),hl		;8c80   ; 0xE70F Y de destino
	ld a,008h		;8c83   ; banco 8
	ld (067ffh),a		;8c85   ; 0x67FF mapper: ventana 0x4000
	ld de,05180h		;8c88
	ld c,005h		;8c8b   ; cinco filas
	call manda_filas		;8c8d   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
	ld a,008h		;8c90   ; banco 8
	ld (067ffh),a		;8c92   ; 0x67FF mapper: ventana 0x4000
	ld hl,00000h		;8c95
	ld (0e709h),hl		;8c98   ; 0xE709 orden del VDP: X de origen
	ld hl,00250h		;8c9b
	ld (0e70bh),hl		;8c9e   ; 0xE70B Y de origen
	ld de,07800h		;8ca1
	ld c,001h		;8ca4   ; una mas a la linea 0x250
	call manda_filas		;8ca6   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
	ld a,009h		;8ca9   ; banco 9
	ld (067ffh),a		;8cab   ; 0x67FF mapper: ventana 0x4000
	ld de,04000h		;8cae
	ld c,008h		;8cb1   ; y ocho del banco 9
manda_filas:		; C filas de 16 dibujos de 16 x 16 desde DE
	ld b,010h		;8cb3
manda_filas_a:		; Uno
	push bc			;8cb5
	call manda_dibujo_b1		;8cb6   ; manda_dibujo_b1: DE a la VRAM con una HMMC
	ld hl,(0e709h)		;8cb9   ; 0xE709 orden del VDP: X de origen
	ld bc,00010h		;8cbc   ; 16 puntos mas alla
	add hl,bc			;8cbf
	ld (0e709h),hl		;8cc0   ; 0xE709 orden del VDP: X de origen
	pop bc			;8cc3
	djnz manda_filas_a		;8cc4   ; manda_filas_a: Uno
	ld hl,00000h		;8cc6
	ld (0e709h),hl		;8cc9   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;8ccc   ; 0xE70B Y de origen
	push bc			;8ccf
	ld bc,00010h		;8cd0   ; 16 lineas mas abajo
	add hl,bc			;8cd3
	pop bc			;8cd4
	ld (0e70bh),hl		;8cd5   ; 0xE70B Y de origen
	dec c			;8cd8
	jr nz,manda_filas		;8cd9   ; manda_filas: C filas de 16 dibujos de 16 x 16 desde DE
	xor a			;8cdb   ; banco 0
	ld (067ffh),a		;8cdc   ; 0x67FF mapper: ventana 0x4000
	ret			;8cdf

; ----------------------------------------------------------------------
; ===== LO QUE COGE GIL =====
; ----------------------------------------------------------------------
coge_adorno:		; Gil se acerca a uno de los seis adornos que se pueden coger, y desaparece
	ld a,(0ea27h)		;8ce0   ; 0xEA27 adorno cogido
	or a			;8ce3
	ret nz			;8ce4
	ld hl,08de8h		;8ce5   ; cuatro bytes por adorno
	ld a,(0e300h)		;8ce8   ; 0xE300 piso
	ld de,00004h		;8ceb
	ld b,006h		;8cee   ; seis
adorno_busca:		; ¿Es este piso?
	cp (hl)			;8cf0
	jr z,adorno_cerca		;8cf1   ; adorno_cerca: Gil a menos de tres columnas y dos filas
	add hl,de			;8cf3
	djnz adorno_busca		;8cf4   ; adorno_busca: ¿Es este piso?
	ret			;8cf6
adorno_cerca:		; Gil a menos de tres columnas y dos filas
	inc hl			;8cf7
	ld a,(0e447h)		;8cf8   ; 0xE447 Gil: X, en casillas (0 a 127)
	sub (hl)			;8cfb
	cp 003h		;8cfc
	ret nc			;8cfe
	inc hl			;8cff
	ld a,(0e448h)		;8d00   ; 0xE448 Gil: Y, en casillas (0 a 63)
	sub (hl)			;8d03
	cp 002h		;8d04
	ret nc			;8d06
	dec hl			;8d07
	ld c,(hl)			;8d08
	inc hl			;8d09
	ld d,(hl)			;8d0a
	ld e,000h		;8d0b
	ld b,e			;8d0d
	ex de,hl			;8d0e
	srl h		;8d0f   ; HL un bit a la derecha...
	rr l		;8d11
	add hl,bc			;8d13
	ld bc,0c000h		;8d14
	add hl,bc			;8d17
	inc de			;8d18
	push de			;8d19
	push hl			;8d1a   ; A = cual es
	ld a,(de)			;8d1b
	ld l,a			;8d1c
	ld h,000h		;8d1d
	add hl,hl			;8d1f   ; 16 casillas por adorno
	add hl,hl			;8d20   ; x4
	add hl,hl			;8d21   ; x8
	add hl,hl			;8d22   ; x16
	ld de,08d88h		;8d23
	add hl,de			;8d26
	ex de,hl			;8d27
	pop hl			;8d28
	ld c,004h		;8d29   ; 4 x 4 casillas
adorno_fila:		; Cuatro
	ld b,004h		;8d2b
adorno_una:		; Una
	ld a,(de)			;8d2d
	ld (hl),a			;8d2e
	inc de			;8d2f
	inc hl			;8d30
	djnz adorno_una		;8d31   ; adorno_una: Una
	push bc			;8d33
	ld bc,0007ch		;8d34
	add hl,bc			;8d37
	pop bc			;8d38
	dec c			;8d39
	jp nz,adorno_fila		;8d3a   ; adorno_fila: Cuatro
	ld hl,0e000h		;8d3d   ; todo por repintar
	ld de,0e001h		;8d40
	ld bc,002ffh		;8d43
	ld (hl),001h		;8d46
	ldir		;8d48
	pop hl			;8d4a
	ld a,013h		;8d4b   ; efecto 0x13
	ld (0ed02h),a		;8d4d   ; 0xED02 efecto que se pide
	ld a,001h		;8d50
	ld (0ea27h),a		;8d52   ; 0xEA27 adorno cogido
	ld a,(hl)			;8d55
	cp 001h		;8d56   ; el cetro del piso 0x35: paralisis
	jr z,adorno_paraliza		;8d58   ; adorno_paraliza: Paralizado
	cp 002h		;8d5a   ; la estatua del 0x39: veneno y paralisis
	jr z,adorno_veneno		;8d5c   ; adorno_veneno: Envenenado
	cp 004h		;8d5e   ; la botella del 0x51: 400 menos de vida maxima; los otros, nada
	ret nz			;8d60
	ld de,00400h		;8d61
quita_maxima:		; Le quita DE a la vida maxima de Gil
	ld hl,(0e44eh)		;8d64   ; 0xE44E vida maxima de Gil (BCD)
	ld a,h			;8d67
	sub e			;8d68
	daa			;8d69   ; en BCD
	ld h,a			;8d6a
	ld a,l			;8d6b
	sbc a,d			;8d6c
	daa			;8d6d   ; en BCD
	ld l,a			;8d6e
	jr nc,quita_maxima_a		;8d6f   ; quita_maxima_a: Y la de ahora, igual
	ld hl,01500h		;8d71   ; si no le queda, 15
quita_maxima_a:		; Y la de ahora, igual
	ld (0e44eh),hl		;8d74   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e453h),hl		;8d77   ; 0xE453 vida de Gil (BCD, alto)
	jp escribe_vidas		;8d7a   ; escribe_vidas: Las dos vidas, al marcador
adorno_veneno:		; Envenenado
	ld a,001h		;8d7d
	ld (0ea1fh),a		;8d7f   ; 0xEA1F Gil envenenado
adorno_paraliza:		; Paralizado
	ld a,001h		;8d82
	ld (0ea20h),a		;8d84   ; 0xEA20 Gil paralizado
	ret			;8d87

; ----------------------------------------------------------------------
; DATOS SIN_ADORNO: Las 16 casillas que quedan donde estaba cada uno
;   0x8d88..0x8de8  (96 bytes)
DATA_SIN_ADORNO:
	defb 016h,016h,00bh,00bh	; 8d88
	defb 016h,016h,00bh,00bh	; 8d8c
	defb 016h,017h,00bh,00bh	; 8d90
	defb 017h,00bh,00bh,00bh	; 8d94
	defb 016h,016h,00bh,00bh	; 8d98
	defb 016h,016h,00bh,00bh	; 8d9c
	defb 016h,016h,00bh,00bh	; 8da0
	defb 016h,016h,00bh,00bh	; 8da4
	defb 00bh,00bh,00bh,00bh	; 8da8
	defb 00bh,00bh,00bh,00bh	; 8dac
	defb 00bh,00bh,00bh,00bh	; 8db0
	defb 00bh,00bh,00bh,00bh	; 8db4
	defb 00bh,00bh,00bh,00bh	; 8db8
	defb 00bh,00bh,00bh,00bh	; 8dbc
	defb 00bh,00bh,00bh,00bh	; 8dc0
	defb 00bh,00bh,00bh,00bh	; 8dc4
	defb 01ch,021h,01ch,021h	; 8dc8
	defb 01eh,023h,01eh,023h	; 8dcc
	defb 00bh,00bh,00bh,00bh	; 8dd0
	defb 00bh,00bh,00bh,00bh	; 8dd4
	defb 010h,00dh,010h,00dh	; 8dd8
	defb 012h,00fh,012h,00fh	; 8ddc
	defb 01ch,021h,01ch,021h	; 8de0
	defb 01eh,023h,01eh,023h	; 8de4

; ----------------------------------------------------------------------
; DATOS ADORNOS_COGIBLES: Piso, X, Y y cual de los seis
;   0x8de8..0x8e00  (24 bytes)
DATA_ADORNOS_COGIBLES:
	defb 00eh,044h,034h,000h	; 8de8
	defb 035h,00ch,014h,001h	; 8dec
	defb 039h,05ch,018h,002h	; 8df0
	defb 03ch,048h,008h,003h	; 8df4
	defb 051h,04ch,006h,004h	; 8df8
	defb 076h,02eh,020h,005h	; 8dfc

; ======================================================================
; CODIGO 0x8e00..0x8f39  (313 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS COFRES =====
; ----------------------------------------------------------------------
abre_cofre:		; Con la Blue Crystal Rod elegida y el boton A, debajo de un cofre: se abre y da algo
	ld a,(0e40eh)		;8e00   ; 0xE40E hechizo elegido
	cp 035h		;8e03   ; el hechizo 0x35
	ret nz			;8e05
	ld a,(0e717h)		;8e06   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	and 010h		;8e09
	ret nz			;8e0b
	ld a,(0ea26h)		;8e0c   ; 0xEA26 cofre abierto
	or a			;8e0f
	ret nz			;8e10
	ld hl,08f49h		;8e11
	ld a,(0e300h)		;8e14   ; 0xE300 piso
	ld de,00005h		;8e17   ; cinco bytes por cofre
	ld b,00ah		;8e1a   ; diez
cofre_busca:		; ¿Es este piso?
	cp (hl)			;8e1c
	jr z,cofre_aqui		;8e1d   ; cofre_aqui: Ki a menos de tres columnas y justo debajo
	add hl,de			;8e1f
	djnz cofre_busca		;8e20   ; cofre_busca: ¿Es este piso?
	ret			;8e22
cofre_aqui:		; Ki a menos de tres columnas y justo debajo
	inc hl			;8e23
	ld a,(0e427h)		;8e24   ; 0xE427 Ki: X, en casillas
	sub (hl)			;8e27
	cp 003h		;8e28
	ret nc			;8e2a
	inc hl			;8e2b
	ld a,(0e428h)		;8e2c   ; 0xE428 Ki: Y, en casillas
	sub (hl)			;8e2f
	dec a			;8e30
	ret nz			;8e31
	dec hl			;8e32
	ld c,(hl)			;8e33
	inc hl			;8e34
	ld d,(hl)			;8e35
	ld e,000h		;8e36
	ld b,e			;8e38
	ex de,hl			;8e39
	srl h		;8e3a   ; HL un bit a la derecha...
	rr l		;8e3c
	add hl,bc			;8e3e
	ld bc,0c000h		;8e3f
	add hl,bc			;8e42
	push de			;8e43
	ld de,08f39h		;8e44   ; el cofre abierto
	ld c,004h		;8e47
cofre_fila:		; Cuatro
	ld b,004h		;8e49
cofre_una:		; Una
	ld a,(de)			;8e4b
	ld (hl),a			;8e4c
	inc de			;8e4d
	inc hl			;8e4e
	djnz cofre_una		;8e4f   ; cofre_una: Una
	push bc			;8e51
	ld bc,0007ch		;8e52
	add hl,bc			;8e55
	pop bc			;8e56
	dec c			;8e57
	jp nz,cofre_fila		;8e58   ; cofre_fila: Cuatro
	ld hl,0e000h		;8e5b   ; todo por repintar
	ld de,0e001h		;8e5e
	ld bc,002ffh		;8e61
	ld (hl),001h		;8e64
	ldir		;8e66
	pop hl			;8e68
	ld a,001h		;8e69
	ld (0ea26h),a		;8e6b   ; 0xEA26 cofre abierto
	ld a,013h		;8e6e   ; el efecto 0x13
	ld (0ed02h),a		;8e70   ; 0xED02 efecto que se pide
	inc hl			;8e73
	ld a,(hl)			;8e74
	cp 040h		;8e75   ; 0x40 en adelante no es un hechizo
	jr nc,premio		;8e77   ; premio: 0x40 a 0x43
	ld de,(0e42eh)		;8e79   ; la MP no se toca
	push de			;8e7d
	ld de,(0e433h)		;8e7e   ; 0xE433 MP que le queda a Ki en el piso
	push de			;8e82
	push hl			;8e83
	add a,a			;8e84   ; x2
	ld l,a			;8e85   ; el hechizo que regala
	ld h,000h		;8e86
	ld de,0b4c2h		;8e88
	add hl,de			;8e8b
	ld e,(hl)			;8e8c
	inc hl			;8e8d
	ld d,(hl)			;8e8e
	ex de,hl			;8e8f
	ld de,cofre_otro		;8e90
	push de			;8e93
	jp (hl)			;8e94
cofre_otro:		; ¿Regala otro?
	pop hl			;8e95
	inc hl			;8e96   ; el segundo
	ld a,(hl)			;8e97
	cp 0ffh		;8e98   ; 0xFF: no hay mas
	jr z,cofre_fin		;8e9a   ; cofre_fin: Repone la MP
	add a,a			;8e9c   ; x2
	ld l,a			;8e9d
	ld h,000h		;8e9e
	ld de,0b4c2h		;8ea0
	add hl,de			;8ea3
	ld e,(hl)			;8ea4
	inc hl			;8ea5
	ld d,(hl)			;8ea6
	ex de,hl			;8ea7
	ld de,cofre_fin		;8ea8
	push de			;8eab   ; vuelve a la salida
	jp (hl)			;8eac
cofre_fin:		; Repone la MP
	pop hl			;8ead
	ld (0e42eh),hl		;8eae   ; 0xE42E MP de Ki, la suya
	pop hl			;8eb1
	ld (0e433h),hl		;8eb2   ; 0xE433 MP que le queda a Ki en el piso
	jp sin_efecto		;8eb5   ; sin_efecto: Fin de todos
premio:		; 0x40 a 0x43: vida maxima o MP
	sub 040h		;8eb8
	jr z,premio_vida100		;8eba   ; premio_vida100: 100 al menos
	dec a			;8ebc
	jr z,premio_mp800		;8ebd   ; premio_mp800: La MP de Ki, 800 al menos
	dec a			;8ebf
	jr z,premio_vida400		;8ec0   ; premio_vida400: La vida maxima de Gil, 400 al menos
	ld hl,009c4h		;8ec2   ; 2.500
	jr premio_mp		;8ec5   ; premio_mp: Si tenia menos
premio_mp800:		; La MP de Ki, 800 al menos
	ld hl,00320h		;8ec7
premio_mp:		; Si tenia menos
	push hl			;8eca
	ld de,(0e42eh)		;8ecb   ; 0xE42E MP de Ki, la suya
	or a			;8ecf   ; sin acarreo
	sbc hl,de		;8ed0
	pop hl			;8ed2
	ret c			;8ed3
	ld (0e42eh),hl		;8ed4   ; 0xE42E MP de Ki, la suya
	ret			;8ed7
premio_vida400:		; La vida maxima de Gil, 400 al menos
	ld hl,00400h		;8ed8
	jr premio_vida		;8edb   ; premio_vida: Si tenia menos
premio_vida100:		; 100 al menos
	ld hl,00100h		;8edd
premio_vida:		; Si tenia menos
	push hl			;8ee0
	ld de,(0e44eh)		;8ee1   ; 0xE44E vida maxima de Gil (BCD)
	ld a,e			;8ee5
	ld e,d			;8ee6
	ld d,a			;8ee7
	or a			;8ee8   ; sin acarreo
	sbc hl,de		;8ee9
	pop hl			;8eeb
	ret c			;8eec
	ld a,h			;8eed
	ld h,l			;8eee
	ld l,a			;8eef
	ld (0e44eh),hl		;8ef0   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e453h),hl		;8ef3   ; 0xE453 vida de Gil (BCD, alto)
escribe_vidas:		; Las dos vidas, al marcador
	ld hl,(0e453h)		;8ef6   ; 0xE453 vida de Gil (BCD, alto)
	call cifras_3		;8ef9   ; cifras_3: HL en BCD
	ld hl,0e7b2h		;8efc   ; 0xE7B2 la vida, en letras
	ld (hl),b			;8eff
	inc hl			;8f00
	ld (hl),c			;8f01
	inc hl			;8f02
	ld (hl),a			;8f03
	inc hl			;8f04
	inc hl			;8f05
	push hl			;8f06
	ld hl,(0e44eh)		;8f07   ; 0xE44E vida maxima de Gil (BCD)
	call cifras_3		;8f0a   ; cifras_3: HL en BCD
	pop hl			;8f0d
	ld (hl),b			;8f0e
	inc hl			;8f0f
	ld (hl),c			;8f10
	inc hl			;8f11
	ld (hl),a			;8f12
	ret			;8f13
cifras_3:		; HL en BCD (L las centenas) a tres letras: B, C y A
	ld d,001h		;8f14
	ld a,l			;8f16
	or a			;8f17
	jr nz,cifras_3_a		;8f18   ; cifras_3_a: La primera
	ld d,000h		;8f1a   ; sin ceros delante
	ld a,0f0h		;8f1c
cifras_3_a:		; La primera
	add a,030h		;8f1e   ; a ASCII
	ld b,a			;8f20
	ld a,h			;8f21
	rra			;8f22   ; la cifra alta
	rra			;8f23
	rra			;8f24
	rra			;8f25
	and 00fh		;8f26
	jr nz,cifras_3_b		;8f28   ; cifras_3_b: La segunda
	bit 0,d		;8f2a
	jr nz,cifras_3_b		;8f2c   ; cifras_3_b: La segunda
	ld a,0f0h		;8f2e
cifras_3_b:		; La segunda
	add a,030h		;8f30   ; a ASCII
	ld c,a			;8f32
	ld a,h			;8f33   ; la tercera
	and 00fh		;8f34   ; 0 a 15
	add a,030h		;8f36   ; a ASCII
	ret			;8f38

; ----------------------------------------------------------------------
; DATOS COFRE_ABIERTO: Sus 4 x 4 casillas
;   0x8f39..0x8f49  (16 bytes)
DATA_COFRE_ABIERTO:
	defb 08fh,090h,093h,094h	; 8f39
	defb 091h,092h,095h,096h	; 8f3d
	defb 097h,098h,09bh,09ch	; 8f41
	defb 099h,09ah,09dh,09eh	; 8f45

; ----------------------------------------------------------------------
; DATOS COFRES: Piso, X, Y y lo que da: uno o dos hechizos, o 0x40 a 0x43
;   0x8f49..0x8f7b  (50 bytes)
DATA_COFRES:
	defb 003h,028h,010h,012h,0ffh	; 8f49
	defb 006h,070h,00ch,022h,0ffh	; 8f4e
	defb 008h,07ch,000h,022h,0ffh	; 8f53
	defb 00dh,070h,03ch,022h,0ffh	; 8f58
	defb 019h,040h,004h,00ch,0ffh	; 8f5d
	defb 01eh,03ch,018h,040h,0ffh	; 8f62
	defb 02dh,014h,034h,041h,0ffh	; 8f67
	defb 034h,060h,02ch,031h,032h	; 8f6c
	defb 03fh,008h,038h,042h,0ffh	; 8f71
	defb 04fh,008h,03ch,043h,0ffh	; 8f76

; ======================================================================
; CODIGO 0x8f7b..0x9176  (507 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VIDA, BARRO Y LETREROS =====
; ----------------------------------------------------------------------
quita_vida:		; Le quita DE (BCD) a la vida de Gil y la escribe
	ld hl,(0e453h)		;8f7b   ; 0xE453 vida de Gil (BCD, alto)
	ld a,h			;8f7e
	sub e			;8f7f
	daa			;8f80   ; en BCD
	ld h,a			;8f81
	ld a,l			;8f82
	sbc a,d			;8f83
	daa			;8f84   ; en BCD
	ld l,a			;8f85
	jr nc,quita_vida_a		;8f86   ; quita_vida_a: Al marcador
	ld a,00ah		;8f88   ; muere
	ld (0e464h),a		;8f8a   ; 0xE464 que ha pasado con Gil (0x0A muere)
	ld hl,00000h		;8f8d
quita_vida_a:		; Al marcador
	ld (0e453h),hl		;8f90   ; 0xE453 vida de Gil (BCD, alto)
	ld de,0e7b2h		;8f93   ; 0xE7B2 la vida, en letras
	ld b,001h		;8f96
	ld a,l			;8f98
	or a			;8f99
	jr nz,quita_vida_b		;8f9a   ; quita_vida_b: La segunda cifra
	ld b,000h		;8f9c
	ld a,0f0h		;8f9e
quita_vida_b:		; La segunda cifra
	add a,030h		;8fa0   ; a ASCII
	ld (de),a			;8fa2
	inc de			;8fa3
	ld a,h			;8fa4
	rra			;8fa5   ; la cifra alta
	rra			;8fa6
	rra			;8fa7
	rra			;8fa8
	and 00fh		;8fa9
	jr nz,quita_vida_c		;8fab   ; quita_vida_c: La tercera
	bit 0,b		;8fad
	jr nz,quita_vida_c		;8faf   ; quita_vida_c: La tercera
	ld a,0f0h		;8fb1
quita_vida_c:		; La tercera
	add a,030h		;8fb3   ; a ASCII
	ld (de),a			;8fb5
	inc de			;8fb6
	ld a,h			;8fb7
	and 00fh		;8fb8   ; 0 a 15
	add a,030h		;8fba   ; a ASCII
	ld (de),a			;8fbc
	ret			;8fbd
barro:		; Rock to Mud: borra a los clavados que se ven
	ld a,(0ea09h)		;8fbe   ; 0xEA09 Rock to Mud
	or a			;8fc1
	ret z			;8fc2
	ld a,(0ea21h)		;8fc3   ; 0xEA21 Rock Hold I
	ld hl,0ea22h		;8fc6   ; 0xEA22 Rock Hold II
	or (hl)			;8fc9   ; sin un Rock Hold no hace nada
	ret z			;8fca
	ld iy,0e466h		;8fcb   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,00020h		;8fcf
	ld b,015h		;8fd2
barro_a:		; Uno de los 21
	ld a,(iy+000h)		;8fd4   ; +0x00 vive
	or a			;8fd7
	jr z,barro_d		;8fd8   ; barro_d: El siguiente
	ld a,(iy+00fh)		;8fda   ; +0x0F fuera de la ventana
	or a			;8fdd
	jr nz,barro_d		;8fde   ; barro_d: El siguiente
	ld a,(iy+00bh)		;8fe0   ; +0x0B clase
	cp 00ch		;8fe3   ; vampiros y slimes
	jr c,barro_c		;8fe5   ; barro_c: Fuera
	cp 014h		;8fe7
	jr c,barro_d		;8fe9   ; barro_d: El siguiente
	cp 01ch		;8feb   ; oozes
	jr c,barro_b		;8fed   ; barro_b: Estos, solo con el Rock Hold II
	cp 02ch		;8fef   ; Blue Knight
	jr nz,barro_d		;8ff1   ; barro_d: El siguiente
barro_b:		; Estos, solo con el Rock Hold II
	ld a,(0ea22h)		;8ff3   ; 0xEA22 Rock Hold II
	or a			;8ff6
	jr z,barro_d		;8ff7   ; barro_d: El siguiente
barro_c:		; Fuera
	ld (iy+000h),000h		;8ff9   ; +0x00 vive
barro_d:		; El siguiente
	add iy,de		;8ffd
	djnz barro_a		;8fff   ; barro_a: Uno de los 21
	ret			;9001
borra_letrero:		; A los ocho pasos vuelve el nombre del piso
	ld a,(0ea1eh)		;9002   ; 0xEA1E cuadros del letrero
	dec a			;9005
	ret m			;9006
	ld (0ea1eh),a		;9007   ; 0xEA1E cuadros del letrero
	ret nz			;900a
	ld de,07400h		;900b   ; los colores del nombre
	di			;900e
	call pon_vram_b1		;900f   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02fh		;9012
	ld b,080h		;9014
borra_letrero_a:		; Uno
	out (c),a		;9016
	djnz borra_letrero_a		;9018   ; borra_letrero_a: Uno
	ld de,07600h		;901a
	call pon_vram_b1		;901d   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld hl,0e72bh		;9020   ; los ocho primeros sprites
	ld b,020h		;9023
borra_letrero_b:		; Ocho bytes
	outi		;9025
	outi		;9027
	outi		;9029
	outi		;902b
	outi		;902d
	outi		;902f
	outi		;9031
	outi		;9033
	jp nz,borra_letrero_b		;9035   ; borra_letrero_b: Ocho bytes
	ld hl,(0e300h)		;9038   ; el nombre del piso
	ld h,000h		;903b
	add hl,hl			;903d   ; x2
	add hl,hl			;903e   ; x4
	add hl,hl			;903f   ; x8
	add hl,hl			;9040   ; x16
	ld de,04ce2h		;9041
	add hl,de			;9044
	push hl			;9045
	pop ix		;9046
	ld de,07800h		;9048
	call pon_vram_b1		;904b   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld b,010h		;904e
borra_letrero_c:		; Una letra
	push bc			;9050
	ld a,003h		;9051   ; banco 3
	ld (067ffh),a		;9053   ; 0x67FF mapper: ventana 0x4000
	ld l,(ix+000h)		;9056
	ld h,000h		;9059
	add hl,hl			;905b   ; x2
	add hl,hl			;905c   ; x4
	add hl,hl			;905d   ; x8
	ld de,07280h		;905e
	add hl,de			;9061
	ld a,00bh		;9062   ; banco b
	ld (067ffh),a		;9064   ; 0x67FF mapper: ventana 0x4000
	outi		;9067
	outi		;9069
	outi		;906b
	outi		;906d
	outi		;906f
	outi		;9071
	outi		;9073
	outi		;9075
	xor a			;9077
	ld b,008h		;9078
borra_letrero_d:		; Media vacia
	out (c),a		;907a
	djnz borra_letrero_d		;907c   ; borra_letrero_d: Media vacia
	inc ix		;907e
	pop bc			;9080
	djnz borra_letrero_c		;9081   ; borra_letrero_c: Una letra
	xor a			;9083   ; banco 0
	ld (067ffh),a		;9084   ; 0x67FF mapper: ventana 0x4000
	ei			;9087
	ret			;9088
letrero_estado:		; Detect Magic: POISON, PARALYZE o las dos cosas
	ld a,(0ea0eh)		;9089   ; 0xEA0E Detect Magic
	or a			;908c
	ret z			;908d
	ld a,(0ea1eh)		;908e   ; 0xEA1E cuadros del letrero
	or a			;9091
	ret nz			;9092
	xor a			;9093
	ld (0ea0eh),a		;9094   ; 0xEA0E Detect Magic
	ld e,044h		;9097   ; las dos: 0x44
	ld a,(0ea1fh)		;9099   ; 0xEA1F Gil envenenado
	ld d,a			;909c
	ld hl,0ea20h		;909d   ; 0xEA20 Gil paralizado
	and (hl)			;90a0
	jr nz,letrero_estado_a		;90a1   ; letrero_estado_a: Ese
	dec e			;90a3   ; solo la paralisis: 0x43
	ld a,(hl)			;90a4
	or a			;90a5
	jr nz,letrero_estado_a		;90a6   ; letrero_estado_a: Ese
	dec e			;90a8   ; solo el veneno: 0x42
	ld a,d			;90a9
	or a			;90aa
	ret z			;90ab
letrero_estado_a:		; Ese
	ld l,e			;90ac
	jp letrero		;90ad   ; letrero: El letrero L
letrero_enemigo:		; El nombre del enemigo que se toca, con el Identify Monster
	ld a,(0ea1eh)		;90b0   ; 0xEA1E cuadros del letrero
	or a			;90b3   ; aun esta el de antes
	ret nz			;90b4
	ld a,(0ea0bh)		;90b5   ; 0xEA0B Identify Monster I
	ld hl,0ea0fh		;90b8   ; el II los sabe todos
	or (hl)			;90bb
	ret z			;90bc
	ld a,(hl)			;90bd
	or a			;90be
	jr nz,letrero_enemigo_a		;90bf   ; letrero_enemigo_a: Su clase
	ld l,(ix+00bh)		;90c1   ; +0x0B clase
	ld h,000h		;90c4
	ld de,09176h		;90c6   ; el I, solo los que marca la tabla
	add hl,de			;90c9
	ld a,(hl)			;90ca
	or a			;90cb
	jr nz,letrero_enemigo_a		;90cc   ; letrero_enemigo_a: Su clase
	ld l,041h		;90ce   ; y de los demas dice "Un Identified"
	jp letrero		;90d0   ; letrero: El letrero L
letrero_enemigo_a:		; Su clase
	ld l,(ix+00bh)		;90d3   ; +0x0B clase
letrero:		; El letrero L: dos lineas de 16 letras de b0A:AA80
	ld h,000h		;90d6
	add hl,hl			;90d8   ; x2
	add hl,hl			;90d9   ; x4
	add hl,hl			;90da   ; x8
	add hl,hl			;90db   ; x16
	add hl,hl			;90dc   ; x32
	ld de,06a80h		;90dd
	add hl,de			;90e0
	push hl			;90e1
	pop iy		;90e2
	ld de,07800h		;90e4   ; a los dibujos de los sprites
	di			;90e7
	call pon_vram_b1		;90e8   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld b,010h		;90eb
letrero_a:		; Una letra de cada linea
	push bc			;90ed
	ld a,00ah		;90ee   ; banco a
	ld (067ffh),a		;90f0   ; 0x67FF mapper: ventana 0x4000
	ld l,(iy+000h)		;90f3
	ld h,000h		;90f6
	add hl,hl			;90f8   ; x2
	add hl,hl			;90f9   ; x4
	add hl,hl			;90fa   ; x8
	ld de,07280h		;90fb
	add hl,de			;90fe
	ld a,00bh		;90ff   ; banco b
	ld (067ffh),a		;9101   ; 0x67FF mapper: ventana 0x4000
	outi		;9104
	outi		;9106
	outi		;9108
	outi		;910a
	outi		;910c
	outi		;910e
	outi		;9110
	outi		;9112
	ld a,00ah		;9114   ; banco a
	ld (067ffh),a		;9116   ; 0x67FF mapper: ventana 0x4000
	ld l,(iy+010h)		;9119
	ld h,000h		;911c
	add hl,hl			;911e   ; x2
	add hl,hl			;911f   ; x4
	add hl,hl			;9120   ; x8
	ld de,07280h		;9121
	add hl,de			;9124
	ld a,00bh		;9125   ; banco b
	ld (067ffh),a		;9127   ; 0x67FF mapper: ventana 0x4000
	outi		;912a
	outi		;912c
	outi		;912e
	outi		;9130
	outi		;9132
	outi		;9134
	outi		;9136
	outi		;9138
	inc iy		;913a
	pop bc			;913c
	djnz letrero_a		;913d   ; letrero_a: Una letra de cada linea
	ld de,07400h		;913f
	call pon_vram_b1		;9142   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02bh		;9145   ; en otro color
	ld b,080h		;9147
letrero_b:		; Una linea
	out (c),a		;9149
	djnz letrero_b		;914b   ; letrero_b: Una linea
	ld de,07600h		;914d
	call pon_vram_b1		;9150   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld hl,091b7h		;9153
	ld b,020h		;9156   ; ocho sprites, juntos
letrero_c:		; Ocho bytes
	outi		;9158
	outi		;915a
	outi		;915c
	outi		;915e
	outi		;9160
	outi		;9162
	outi		;9164
	outi		;9166
	jp nz,letrero_c		;9168   ; letrero_c: Ocho bytes
	xor a			;916b   ; banco 0
	ld (067ffh),a		;916c   ; 0x67FF mapper: ventana 0x4000
	ei			;916f
	ld a,008h		;9170   ; ocho pasos
	ld (0ea1eh),a		;9172   ; 0xEA1E cuadros del letrero
	ret			;9175

; ----------------------------------------------------------------------
; DATOS IDENTIFICA_I: Un 1 por cada clase que conoce el Identify Monster I
;   0x9176..0x91b7  (65 bytes)
DATA_IDENTIFICA_I:
	defb 001h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,000h	; 9176  ................
	defb 001h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9186  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,000h,000h,000h,001h,000h,001h,000h	; 9196  ................
	defb 000h,001h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,001h,000h,001h,000h	; 91a6  ................
	defb 000h	; 91b6

; ----------------------------------------------------------------------
; DATOS SPRITES_LETRERO: Los ocho sprites del letrero
;   0x91b7..0x91d7  (32 bytes)
DATA_SPRITES_LETRERO:
	defb 08ch,080h,000h,000h	; 91b7
	defb 08ch,090h,004h,000h	; 91bb
	defb 08ch,0a0h,008h,000h	; 91bf
	defb 08ch,0b0h,00ch,000h	; 91c3
	defb 08ch,0c0h,010h,000h	; 91c7
	defb 08ch,0d0h,014h,000h	; 91cb
	defb 08ch,0e0h,018h,000h	; 91cf
	defb 08ch,0f0h,01ch,000h	; 91d3

; ======================================================================
; CODIGO 0x91d7..0x9c54  (2685 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS HECHIZOS QUE CAMBIAN EL FONDO =====
; ----------------------------------------------------------------------
monstruos:		; Las tres casillas de las llaves escondidas en los muros
	ld a,004h		;91d7   ; banco 4
	ld (067ffh),a		;91d9   ; 0x67FF mapper: ventana 0x4000
	ld hl,000a8h		;91dc
	ld (0e709h),hl		;91df   ; columna 21, fila 26 de casillas
	ld hl,000d0h		;91e2
	ld (0e70bh),hl		;91e5   ; 0xE70B Y de origen
	ld hl,00008h		;91e8
	ld (0e70dh),hl		;91eb   ; 0xE70D X de destino
	ld (0e70fh),hl		;91ee   ; 0xE70F Y de destino
	ld a,(0ea1ah)		;91f1   ; 0xEA1A Detect Key
	or a			;91f4
	jr z,monstruos_a		;91f5   ; con el Detect Key hecho, de su color
	ld b,003h		;91f7
	ld de,06aa0h		;91f9
	call manda_casillas_b1		;91fc   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	jp todo_por_pintar		;91ff   ; todo_por_pintar: Las 768 casillas de la ventana
monstruos_a:		; Tres iguales
	ld c,003h		;9202
monstruos_b:		; Una
	ld b,001h		;9204
	ld de,06aa0h		;9206
	call manda_casillas_b1		;9209   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	dec c			;920c
	jr nz,monstruos_b		;920d   ; monstruos_b: Una
	jp todo_por_pintar		;920f   ; todo_por_pintar: Las 768 casillas de la ventana
pasadizo:		; Solo en los pisos 0x50 y 0x7D
	ld a,(0e300h)		;9212   ; 0xE300 piso
	cp 050h		;9215
	jr z,destapa		;9217   ; destapa: Las casillas de verdad del adorno, donde se cargo un muro
	cp 07dh		;9219
	jr z,destapa		;921b   ; destapa: Las casillas de verdad del adorno, donde se cargo un muro
	jp destapa_no		;921d   ; destapa_no: No es este piso
escalera:		; Solo en el 0x70
	ld a,(0e300h)		;9220   ; 0xE300 piso
	cp 070h		;9223
	jp nz,destapa_no		;9225   ; destapa_no: No es este piso
destapa:		; Las casillas de verdad del adorno, donde se cargo un muro
	ld a,003h		;9228   ; banco 3
	ld (067ffh),a		;922a   ; 0x67FF mapper: ventana 0x4000
	ld hl,000f8h		;922d
	ld (0e709h),hl		;9230   ; 0xE709 orden del VDP: X de origen
	ld hl,000d0h		;9233
	ld (0e70bh),hl		;9236   ; 0xE70B Y de origen
	ld hl,00008h		;9239
	ld (0e70dh),hl		;923c   ; 0xE70D X de destino
	ld (0e70fh),hl		;923f   ; 0xE70F Y de destino
	ld hl,(0e300h)		;9242   ; 0xE300 piso
	ld h,000h		;9245
	add hl,hl			;9247   ; x2
	ld de,040a0h		;9248
	add hl,de			;924b   ; los objetos del piso
	ld e,(hl)			;924c
	inc hl			;924d
	ld d,(hl)			;924e
	ex de,hl			;924f
	ld de,04000h		;9250
	or a			;9253   ; sin acarreo
	sbc hl,de		;9254
	ex de,hl			;9256
destapa_a:		; El primer adorno
	ld a,(de)			;9257
	cp 080h		;9258
	jr z,destapa_no		;925a   ; destapa_no: No es este piso
	inc de			;925c
	inc de			;925d
	ld a,(de)			;925e
	cp 047h		;925f
	jr z,destapa_b		;9261   ; destapa_b: No es
	sub 02fh		;9263
	jr nc,destapa_c		;9265   ; destapa_c: Como en b00
destapa_b:		; No es
	inc de			;9267
	jr destapa_a		;9268   ; destapa_a: El primer adorno
destapa_c:		; Como en b00:4BB3
	cp 00ah		;926a
	ld de,06c00h		;926c
	ld c,004h		;926f
	jr c,destapa_d		;9271   ; destapa_d: 32 casillas
	sub 00ah		;9273
	ld de,04000h		;9275
	ld c,005h		;9278
destapa_d:		; 32 casillas
	ld h,a			;927a
	ld l,000h		;927b
	add hl,hl			;927d   ; x2
	add hl,de			;927e
	ld a,c			;927f
	ld (067ffh),a		;9280   ; 0x67FF mapper: ventana 0x4000
	ex de,hl			;9283
	ld b,001h		;9284
	call manda_casillas_b1		;9286   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	call fila_siguiente_b1		;9289   ; fila_siguiente_b1: 8 lineas mas abajo, X = 0
	ld b,01fh		;928c
	call manda_casillas_b1		;928e   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	jp todo_por_pintar		;9291   ; todo_por_pintar: Las 768 casillas de la ventana
destapa_no:		; No es este piso
	xor a			;9294   ; banco 0
	ld (067ffh),a		;9295   ; 0x67FF mapper: ventana 0x4000
	ei			;9298
	ret			;9299
ident_puerta:		; Las ocho casillas de las cerraduras
	ld a,004h		;929a   ; banco 4
	ld (067ffh),a		;929c   ; 0x67FF mapper: ventana 0x4000
	ld hl,000a0h		;929f
	ld (0e709h),hl		;92a2   ; 0xE709 orden del VDP: X de origen
	ld hl,000c8h		;92a5
	ld (0e70bh),hl		;92a8   ; 0xE70B Y de origen
	ld hl,00008h		;92ab
	ld (0e70dh),hl		;92ae   ; 0xE70D X de destino
	ld (0e70fh),hl		;92b1   ; 0xE70F Y de destino
	ld b,008h		;92b4
	ld de,06680h		;92b6
	call manda_casillas_b1		;92b9   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	jp todo_por_pintar		;92bc   ; todo_por_pintar: Las 768 casillas de la ventana
llaves:		; Las llaves, a la vista
	ld a,004h		;92bf   ; banco 4
	ld (067ffh),a		;92c1   ; 0x67FF mapper: ventana 0x4000
	ld hl,00058h		;92c4
	ld (0e709h),hl		;92c7   ; 0xE709 orden del VDP: X de origen
	ld hl,000d0h		;92ca
	ld (0e70bh),hl		;92cd   ; 0xE70B Y de origen
	ld hl,00008h		;92d0
	ld (0e70dh),hl		;92d3   ; 0xE70D X de destino
	ld (0e70fh),hl		;92d6   ; 0xE70F Y de destino
	ld b,00dh		;92d9   ; con el Detect Monster, 13
	ld a,(0ea0ch)		;92db   ; 0xEA0C Detect Monster
	or a			;92de
	jr nz,llaves_a		;92df   ; llaves_a: Sin el, 10
	ld b,00ah		;92e1
llaves_a:		; Sin el, 10
	ld de,06960h		;92e3
	call manda_casillas_b1		;92e6   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
todo_por_pintar:		; Las 768 casillas de la ventana
	xor a			;92e9   ; banco 0
	ld (067ffh),a		;92ea   ; 0x67FF mapper: ventana 0x4000
	ei			;92ed
	ld hl,0e000h		;92ee
	ld de,0e001h		;92f1
	ld bc,002ffh		;92f4
	ld (hl),001h		;92f7
	ldir		;92f9
	ret			;92fb
fila_siguiente_b1:		; 8 lineas mas abajo, X = 0
	ld hl,00000h		;92fc
	ld (0e709h),hl		;92ff   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;9302   ; 0xE70B Y de origen
	ld bc,00008h		;9305
	add hl,bc			;9308
	ld (0e70bh),hl		;9309   ; 0xE70B Y de origen
	ret			;930c
manda_casillas_b1:		; B casillas de 8 x 8 desde DE
	push bc			;930d
	call manda_dibujo_b1		;930e   ; manda_dibujo_b1: DE a la VRAM con una HMMC
	ld hl,(0e709h)		;9311   ; 0xE709 orden del VDP: X de origen
	ld bc,00008h		;9314
	add hl,bc			;9317
	ld (0e709h),hl		;9318   ; 0xE709 orden del VDP: X de origen
	pop bc			;931b
	djnz manda_casillas_b1		;931c   ; manda_casillas_b1: B casillas de 8 x 8 desde DE
	ret			;931e
manda_dibujo_b1:		; DE a la VRAM con una HMMC
	call espera_vdp_b1		;931f   ; espera_vdp_b1: Hasta que acabe la orden anterior
	ld a,024h		;9322   ; R#36, el destino
	ld b,011h		;9324
	call wrtvdp_b1		;9326   ; wrtvdp_b1: A al registro B
	ld c,09bh		;9329
	ld hl,0e709h		;932b   ; 0xE709 orden del VDP: X de origen
	outi		;932e
	outi		;9330
	outi		;9332
	outi		;9334
	outi		;9336
	outi		;9338
	outi		;933a
	outi		;933c
	ex de,hl			;933e
	outi		;933f   ; el primer byte va en R#44
	xor a			;9341   ; 0
	out (09bh),a		;9342   ; R#45: a la derecha y abajo
	ld a,0f0h		;9344   ; HMMC: del Z80 a la VRAM
	out (09bh),a		;9346   ; en marcha
	ld a,0ach		;9348   ; R#17 = 44, sin avanzar
	ld b,011h		;934a
	call wrtvdp_b1		;934c   ; wrtvdp_b1: A al registro B
	ld c,09bh		;934f
	ld e,080h		;9351   ; bit 7: pide otro
manda_dibujo_b1_a:		; Mientras la orden siga
	ld a,002h		;9353   ; S#2
	out (099h),a		;9355
	ld a,08fh		;9357   ; R#15
	out (099h),a		;9359
	in a,(099h)		;935b   ; el estado
	bit 0,a		;935d
	jr z,manda_dibujo_b1_b		;935f   ; manda_dibujo_b1_b: Ya
	and e			;9361
	jr z,manda_dibujo_b1_a		;9362   ; manda_dibujo_b1_a: Mientras la orden siga
	outi		;9364
	jp manda_dibujo_b1_a		;9366   ; manda_dibujo_b1_a: Mientras la orden siga
manda_dibujo_b1_b:		; Ya
	ex de,hl			;9369
	xor a			;936a
	jp lee_s0_b1		;936b   ; lee_s0_b1: Deja S#0 elegido

; ----------------------------------------------------------------------
; --- copia de b00:4CEF ---
; ----------------------------------------------------------------------
espera_vdp_b1:		; Hasta que acabe la orden anterior
	ld bc,00201h		;936e   ; B = 2, C = la mascara
	ld hl,0008fh		;9371   ; R#15
espera_vdp_b1_a:		; Mira otra vez
	ld a,b			;9374
	out (099h),a		;9375
	ld a,l			;9377
	out (099h),a		;9378
	in a,(099h)		;937a
	and c			;937c   ; la mascara
	ld a,h			;937d   ; S#0 otra vez
	out (099h),a		;937e
	ld a,l			;9380
	out (099h),a		;9381
	ret z			;9383
	jp espera_vdp_b1_a		;9384   ; aun sigue
lee_s0_b1:		; Deja S#0 elegido
	out (099h),a		;9387
	ld a,08fh		;9389
	out (099h),a		;938b
	in a,(099h)		;938d
	ret			;938f

; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; ----------------------------------------------------------------------
espada:		; Gil saca la espada con un enemigo a menos de seis casillas
	ld a,(0e455h)		;9390   ; 0xE455 Gil esta fuera de la ventana
	or a			;9393
	ret nz			;9394
	ld iy,0e466h		;9395   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,00020h		;9399
	ld b,015h		;939c
espada_a:		; Uno
	ld a,(iy+000h)		;939e   ; uno de los 21
	or a			;93a1
	jr z,espada_c		;93a2   ; espada_c: El siguiente
	ld a,(iy+00fh)		;93a4   ; +0x0F fuera de la ventana
	or a			;93a7
	jr nz,espada_c		;93a8   ; espada_c: El siguiente
	ld a,(0e449h)		;93aa   ; 0xE449 Gil: columna en la ventana
	sub (iy+003h)		;93ad   ; +0x03 columna en la ventana
	cp 006h		;93b0   ; seis columnas
	jr c,espada_b		;93b2   ; espada_b: Seis filas
	cp 0fbh		;93b4
	jr c,espada_c		;93b6   ; espada_c: El siguiente
espada_b:		; Seis filas
	ld a,(0e44ah)		;93b8   ; 0xE44A Gil: fila en la ventana
	sub (iy+004h)		;93bb   ; +0x04 fila en la ventana
	cp 006h		;93be
	jr c,espada_d		;93c0   ; espada_d: La saca, y suena si no la tenia fuera
	cp 0fbh		;93c2
	jr nc,espada_d		;93c4   ; espada_d: La saca, y suena si no la tenia fuera
espada_c:		; El siguiente
	add iy,de		;93c6
	djnz espada_a		;93c8   ; espada_a: Uno
	xor a			;93ca   ; nadie cerca: la guarda
	ld (0e44dh),a		;93cb   ; 0xE44D Gil: espada en alto
	ret			;93ce
espada_d:		; La saca, y suena si no la tenia fuera
	ld a,(0e44dh)		;93cf   ; 0xE44D Gil: espada en alto
	or a			;93d2
	ret nz			;93d3
	ld a,001h		;93d4
	ld (0e44dh),a		;93d6   ; 0xE44D Gil: espada en alto
	ld a,010h		;93d9
	jp pide_efecto		;93db   ; pide_efecto: Efecto A, si no es el que ya esta pedido
choque_gil:		; Gil toca a los enemigos: los hiere y le hieren
	ld a,(0e464h)		;93de   ; 0xE464 que ha pasado con Gil (0x0A muere)
	or a			;93e1
	ret nz			;93e2
	ld a,(0e455h)		;93e3   ; 0xE455 Gil esta fuera de la ventana
	or a			;93e6   ; fuera de la ventana no pasa nada
	jp nz,toca_fin		;93e7   ; toca_fin: Ya
	ld a,(0e9fch)		;93ea   ; 0xE9FC Heat Body: destello
	or a			;93ed   ; sin el Heat Body
	jp z,toca		;93ee   ; toca: Sin Heat Body
	ld hl,(0e449h)		;93f1   ; con el, tocar mata
	ld de,00020h		;93f4
	ld ix,0e466h		;93f7   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;93fb
heat_a:		; Uno de los 21
	push bc			;93fd
	ld a,(ix+000h)		;93fe   ; +0x00 vive
	or a			;9401
	jp z,heat_h		;9402   ; heat_h: El siguiente
	ld a,(ix+00fh)		;9405   ; +0x0F fuera de la ventana
	or a			;9408
	jp nz,heat_h		;9409   ; heat_h: El siguiente
	ld a,(ix+00bh)		;940c   ; +0x0B clase
	cp 040h		;940f
	jr z,heat_h		;9411   ; el Akynd Knight no
	cp 03eh		;9413
	jr nc,heat_b		;9415   ; los fuegos fatuos y el Land Archin tampoco
	cp 03bh		;9417
	jr nc,heat_h		;9419   ; heat_h: El siguiente
heat_b:		; Los de dos casillas y los de una
	cp 00ch		;941b
	jr c,heat_c		;941d   ; heat_c: Una casilla de margen
	cp 01ch		;941f
	jr c,heat_e		;9421   ; heat_e: Los pequenos
heat_c:		; Una casilla de margen
	ld a,(ix+004h)		;9423   ; +0x04 fila en la ventana
	sub h			;9426
	cp 002h		;9427
	jr c,heat_d		;9429   ; heat_d: Y de columnas
	cp 0ffh		;942b
	jr c,heat_h		;942d   ; heat_h: El siguiente
heat_d:		; Y de columnas
	ld a,(ix+003h)		;942f   ; +0x03 columna en la ventana
	sub l			;9432
	cp 002h		;9433
	jr c,heat_g		;9435   ; heat_g: Muerto
	cp 0ffh		;9437
	jr c,heat_h		;9439   ; heat_h: El siguiente
	jp heat_g		;943b   ; heat_g: Muerto
heat_e:		; Los pequenos
	ld a,(ix+004h)		;943e   ; +0x04 fila en la ventana
	sub h			;9441
	cp 002h		;9442
	jr c,heat_f		;9444   ; heat_f: Su columna o la de al lado
	cp 0ffh		;9446
	jr c,heat_h		;9448   ; heat_h: El siguiente
heat_f:		; Su columna o la de al lado
	ld a,(ix+003h)		;944a   ; +0x03 columna en la ventana
	sub l			;944d
	jr z,heat_g		;944e   ; heat_g: Muerto
	cp 0feh		;9450
	jr c,heat_h		;9452   ; heat_h: El siguiente
heat_g:		; Muerto
	ld (ix+000h),000h		;9454   ; +0x00 vive
	ld e,(ix+012h)		;9458   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;945b   ; +0x13 experiencia, alto
	ld a,00bh		;945e
	call gana_experiencia		;9460   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call letrero_enemigo		;9463   ; letrero_enemigo: El nombre del enemigo que se toca, con el Identify Monster
heat_h:		; El siguiente
	pop bc			;9466
	ld de,00020h		;9467
	add ix,de		;946a
	djnz heat_a		;946c   ; heat_a: Uno de los 21
	jp toca_fin		;946e   ; toca_fin: Ya
toca:		; Sin Heat Body
	ld ix,0e466h		;9471   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;9475
toca_a:		; Uno de los 21
	push bc			;9477
	ld a,(ix+000h)		;9478   ; +0x00 vive
	or a			;947b
	jp z,toca_sig		;947c   ; toca_sig: El siguiente
	ld a,(ix+00fh)		;947f   ; +0x0F fuera de la ventana
	or a			;9482
	jp nz,toca_sig		;9483   ; toca_sig: El siguiente
	ld hl,(0e449h)		;9486   ; 0xE449 Gil: columna en la ventana
	ld a,(ix+00bh)		;9489   ; +0x0B clase
	cp 00ch		;948c
	jr c,toca_b		;948e   ; toca_b: Una fila de margen
	cp 01ch		;9490
	jr c,toca_d		;9492   ; toca_d: Los pequenos, del 0x0C al 0x1B
toca_b:		; Una fila de margen
	ld a,(ix+004h)		;9494   ; +0x04 fila en la ventana
	sub h			;9497
	cp 002h		;9498
	jr c,toca_c		;949a   ; toca_c: Y una columna
	cp 0ffh		;949c
	jp c,toca_sig		;949e   ; toca_sig: El siguiente
toca_c:		; Y una columna
	ld a,(ix+003h)		;94a1   ; +0x03 columna en la ventana
	sub l			;94a4
	cp 002h		;94a5
	jr c,toca_f		;94a7   ; toca_f: Tocado
	cp 0ffh		;94a9
	jp c,toca_sig		;94ab   ; toca_sig: El siguiente
	jp toca_f		;94ae   ; toca_f: Tocado
toca_d:		; Los pequenos, del 0x0C al 0x1B
	ld a,(ix+004h)		;94b1   ; +0x04 fila en la ventana
	sub h			;94b4
	cp 002h		;94b5
	jr c,toca_e		;94b7   ; toca_e: Tres columnas
	cp 0ffh		;94b9
	jp c,toca_sig		;94bb   ; toca_sig: El siguiente
toca_e:		; Tres columnas
	ld a,(ix+003h)		;94be   ; +0x03 columna en la ventana
	sub l			;94c1
	jr z,toca_f		;94c2   ; toca_f: Tocado
	cp 003h		;94c4
	jp nc,toca_sig		;94c6   ; toca_sig: El siguiente
toca_f:		; Tocado
	ld a,(ix+00bh)		;94c9   ; +0x0B clase
	cp 03eh		;94cc
	jr nc,toca_g		;94ce   ; toca_g: A las serpientes solo las hiere si Gil esta quieto
	cp 03bh		;94d0   ; los fuegos fatuos y el Land Archin matan
	jr c,toca_g		;94d2   ; toca_g: A las serpientes solo las hiere si Gil esta quieto
	ld a,00ah		;94d4
	ld (0e464h),a		;94d6   ; 0xE464 que ha pasado con Gil (0x0A muere)
toca_g:		; A las serpientes solo las hiere si Gil esta quieto
	ld a,(ix+00bh)		;94d9   ; +0x0B clase
	cp 010h		;94dc
	jr c,toca_h		;94de   ; toca_h: Y a los murcielagos, si no vuelan
	cp 014h		;94e0
	jr nc,toca_h		;94e2   ; toca_h: Y a los murcielagos, si no vuelan
	ld a,(0e719h)		;94e4   ; 0xE719 rumbo del mando de Gil
	or a			;94e7
	jr nz,toca_i		;94e8   ; toca_i: No los hiere
	jp toca_hiere		;94ea   ; toca_hiere: Gil quita 12
toca_h:		; Y a los murcielagos, si no vuelan
	cp 00ch		;94ed
	jr c,toca_hiere		;94ef   ; toca_hiere: Gil quita 12
	cp 010h		;94f1
	jr nc,toca_hiere		;94f3   ; toca_hiere: Gil quita 12
	ld a,(ix+007h)		;94f5   ; +0x07 estado
	or a			;94f8
	jr z,toca_hiere		;94f9   ; toca_hiere: Gil quita 12
toca_i:		; No los hiere: su vida se queda igual
	ld h,(ix+008h)		;94fb   ; +0x08 vida, BCD alto
	ld l,(ix+009h)		;94fe   ; +0x09 vida, BCD bajo
	push hl			;9501
	jp toca_dano		;9502   ; toca_dano: Gil pierde lo que le quede al enemigo menos 1, y como mucho 12, 6, 4 o
toca_hiere:		; Gil quita 12
	ld hl,00012h		;9505
	ld a,(ix+009h)		;9508   ; su vida menos 12
	sub l			;950b
	daa			;950c   ; en BCD
	ld l,a			;950d
	ld a,(ix+008h)		;950e   ; +0x08 vida, BCD alto
	sbc a,h			;9511
	daa			;9512   ; en BCD
	ld h,a			;9513
	jr c,toca_mata		;9514   ; toca_mata: Muerto
	or l			;9516
	jr nz,toca_vive		;9517   ; toca_vive: Le queda vida
toca_mata:		; Muerto: Gil gana vida y Ki experiencia
	ld (ix+000h),000h		;9519   ; +0x00 vive
	ld d,(ix+010h)		;951d   ; +0x10 vida que da a Gil, BCD alto
	ld e,(ix+011h)		;9520   ; +0x11 vida que da a Gil, BCD bajo
	ld a,(0e454h)		;9523   ; 0xE454 vida de Gil (BCD, bajo)
	add a,e			;9526
	daa			;9527   ; en BCD
	ld h,a			;9528
	ld a,(0e453h)		;9529   ; 0xE453 vida de Gil (BCD, alto)
	adc a,d			;952c
	daa			;952d   ; en BCD
	ld l,a			;952e
	ex de,hl			;952f   ; vida que da el enemigo
	ld hl,(0e44eh)		;9530   ; sin pasar de la maxima
	ld a,l			;9533
	ld l,h			;9534
	ld h,a			;9535
	ld c,d			;9536
	ld b,e			;9537
	or a			;9538   ; sin acarreo
	sbc hl,bc		;9539
	ex de,hl			;953b
	jr nc,toca_mata_a		;953c   ; toca_mata_a: Apuntada
	ld hl,(0e44eh)		;953e   ; 0xE44E vida maxima de Gil (BCD)
toca_mata_a:		; Apuntada
	ld (0e453h),hl		;9541   ; 0xE453 vida de Gil (BCD, alto)
	ld e,(ix+012h)		;9544   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;9547   ; +0x13 experiencia, alto
	ld a,00bh		;954a
	call gana_experiencia		;954c   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	ld hl,00000h		;954f
	push hl			;9552
	jp toca_dano		;9553   ; toca_dano: Gil pierde lo que le quede al enemigo menos 1, y como mucho 12, 6, 4 o
toca_vive:		; Le queda vida
	push hl			;9556
toca_dano:		; Gil pierde lo que le quede al enemigo menos 1, y como mucho 12, 6, 4 o 3
	ld hl,00001h		;9557
	ld a,(ix+009h)		;955a   ; +0x09 vida, BCD bajo
	sub l			;955d
	daa			;955e   ; en BCD
	ld d,a			;955f
	ld a,(ix+008h)		;9560   ; +0x08 vida, BCD alto
	sbc a,h			;9563
	daa			;9564   ; en BCD
	ld e,a			;9565
	pop hl			;9566
	ld (ix+008h),h		;9567   ; la vida que le queda
	ld (ix+009h),l		;956a   ; +0x09 vida, BCD bajo
	jr c,toca_sig		;956d   ; toca_sig: El siguiente
	jr nz,toca_escudo		;956f   ; toca_escudo: El tope segun el escudo
	ld a,d			;9571   ; si le quedan menos de 12
	cp 012h		;9572
	jr c,toca_resta		;9574   ; toca_resta: Se lo quita
toca_escudo:		; El tope segun el escudo
	ld a,(0ea04h)		;9576   ; 0xEA04 Shield Blueline
	or a			;9579
	ld de,00300h		;957a   ; Shield Blueline: 3
	jr nz,toca_resta		;957d   ; toca_resta: Se lo quita
	ld a,(0ea02h)		;957f   ; 0xEA02 Shield Redline
	or a			;9582
	ld de,00400h		;9583   ; Shield Redline: 4
	jr nz,toca_resta		;9586   ; toca_resta: Se lo quita
	ld a,(0ea00h)		;9588   ; 0xEA00 Shield
	or a			;958b
	ld de,00600h		;958c   ; Shield: 6
	jr nz,toca_resta		;958f   ; toca_resta: Se lo quita
	ld de,01200h		;9591   ; sin escudo, 12
toca_resta:		; Se lo quita
	ld a,(0e454h)		;9594   ; 0xE454 vida de Gil (BCD, bajo)
	sub d			;9597
	daa			;9598   ; en BCD
	ld h,a			;9599
	ld a,(0e453h)		;959a   ; 0xE453 vida de Gil (BCD, alto)
	sbc a,e			;959d
	daa			;959e   ; en BCD
	ld l,a			;959f
	jr nc,toca_escribe		;95a0   ; toca_escribe: La vida, al marcador
	ld a,00ah		;95a2   ; muere
	ld (0e464h),a		;95a4   ; 0xE464 que ha pasado con Gil (0x0A muere)
	ld hl,00000h		;95a7
toca_escribe:		; La vida, al marcador
	ld (0e453h),hl		;95aa   ; 0xE453 vida de Gil (BCD, alto)
	ex de,hl			;95ad
	ld hl,0e7b2h		;95ae   ; 0xE7B2 la vida, en letras
	ld a,e			;95b1
	or a			;95b2
	jr nz,toca_escribe_a		;95b3   ; toca_escribe_a: La primera cifra
	ld (hl),020h		;95b5
	inc hl			;95b7
	ld a,d			;95b8
	rra			;95b9   ; la cifra alta
	rra			;95ba
	rra			;95bb
	rra			;95bc
	and 00fh		;95bd
	jr nz,toca_escribe_b		;95bf   ; toca_escribe_b: La segunda
	ld (hl),020h		;95c1
	inc hl			;95c3
	jr toca_escribe_c		;95c4   ; toca_escribe_c: Y la tercera
toca_escribe_a:		; La primera cifra
	add a,030h		;95c6   ; a ASCII
	ld (hl),a			;95c8
	inc hl			;95c9
	ld a,d			;95ca
	rra			;95cb   ; la cifra alta
	rra			;95cc
	rra			;95cd
	rra			;95ce
	and 00fh		;95cf
toca_escribe_b:		; La segunda
	add a,030h		;95d1   ; a ASCII
	ld (hl),a			;95d3
	inc hl			;95d4
toca_escribe_c:		; Y la tercera; y el nombre del enemigo
	ld a,d			;95d5
	and 00fh		;95d6   ; 0 a 15
	add a,030h		;95d8   ; a ASCII
	ld (hl),a			;95da
	call letrero_enemigo		;95db   ; letrero_enemigo: El nombre del enemigo que se toca, con el Identify Monster
toca_sig:		; El siguiente
	pop bc			;95de
	ld de,00020h		;95df
	add ix,de		;95e2
	dec b			;95e4
	jp nz,toca_a		;95e5   ; toca_a: Uno de los 21
toca_fin:		; Ya
	ret			;95e8
choque_ki:		; Los enemigos tocan a Ki: muere, si no lleva escudo
	ld a,(0e444h)		;95e9   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	or a			;95ec   ; ya esta muerta
	ret nz			;95ed
	ld ix,0e466h		;95ee   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;95f2
ki_a:		; Uno de los 21
	push bc			;95f4
	ld a,(ix+000h)		;95f5   ; +0x00 vive
	or a			;95f8
	jp z,ki_sig		;95f9   ; ki_sig: El siguiente
	ld a,(ix+00fh)		;95fc   ; +0x0F fuera de la ventana
	or a			;95ff
	jp nz,ki_sig		;9600   ; ki_sig: El siguiente
	ld a,(ix+00bh)		;9603   ; +0x0B clase
	cp 00ch		;9606   ; los pequenos, un paso mas a la derecha
	jr c,ki_b		;9608   ; ki_b: Los demas
	cp 01ch		;960a
	jr nc,ki_b		;960c   ; ki_b: Los demas
	ld a,(ix+003h)		;960e   ; Ki esta siempre en la columna 15
	cp 00eh		;9611
	jp c,ki_sig		;9613   ; ki_sig: El siguiente
	cp 011h		;9616
	jp nc,ki_sig		;9618   ; ki_sig: El siguiente
	jr ki_c		;961b   ; ki_c: Y en la fila 10
ki_b:		; Los demas
	ld a,(ix+003h)		;961d   ; +0x03 columna en la ventana
	cp 00dh		;9620
	jp c,ki_sig		;9622   ; ki_sig: El siguiente
	cp 010h		;9625
	jp nc,ki_sig		;9627   ; ki_sig: El siguiente
ki_c:		; Y en la fila 10
	ld a,(ix+004h)		;962a   ; +0x04 fila en la ventana
	cp 009h		;962d
	jp c,ki_sig		;962f   ; ki_sig: El siguiente
	cp 00ch		;9632
	jp nc,ki_sig		;9634   ; ki_sig: El siguiente
	call letrero_enemigo		;9637   ; su nombre
	ld a,(0ea24h)		;963a   ; 0xEA24 Metamorphose
	or a			;963d
	jr nz,ki_d		;963e   ; ki_d: Convertida solo le hacen dano los fuegos fatuos
	ld a,(0e9fah)		;9640   ; 0xE9FA escudo en marcha
	or a			;9643
	jr z,ki_muere		;9644   ; ki_muere: Muere
	ld a,(ix+00bh)		;9646   ; los fuegos fatuos no hacen caso del escudo
	cp 03bh		;9649
	jr c,ki_escudo		;964b   ; ki_escudo: El escudo le quita 3 al enemigo, o lo que le quede
	cp 03eh		;964d
	jr c,ki_muere		;964f   ; ki_muere: Muere
	jp ki_escudo		;9651   ; ki_escudo: El escudo le quita 3 al enemigo, o lo que le quede
ki_d:		; Convertida solo le hacen dano los fuegos fatuos
	ld a,(ix+00bh)		;9654   ; +0x0B clase
	cp 03bh		;9657
	jr z,ki_muere		;9659   ; ki_muere: Muere
	cp 03ch		;965b
	jp nz,ki_sig		;965d   ; ki_sig: El siguiente
ki_muere:		; Muere
	ld a,00ah		;9660
	ld (0e444h),a		;9662   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
ki_escudo:		; El escudo le quita 3 al enemigo, o lo que le quede
	ld hl,00003h		;9665
	ld a,(0e435h)		;9668   ; 0xE435 aguante del escudo (BCD alto)
	or a			;966b
	jr nz,ki_escudo_a		;966c   ; ki_escudo_a: Su vida menos eso
	ld a,(0e436h)		;966e   ; aguante bajo
	cp l			;9671
	jr nc,ki_escudo_a		;9672   ; ki_escudo_a: Su vida menos eso
	ld l,a			;9674
ki_escudo_a:		; Su vida menos eso
	ld a,(ix+009h)		;9675   ; +0x09 vida, BCD bajo
	sub l			;9678
	daa			;9679   ; en BCD
	ld l,a			;967a
	ld a,(ix+008h)		;967b   ; +0x08 vida, BCD alto
	sbc a,h			;967e
	daa			;967f   ; en BCD
	ld h,a			;9680
	jr c,ki_escudo_mata		;9681   ; ki_escudo_mata: Muerto, y Ki gana experiencia
	or l			;9683
	jr nz,ki_escudo_vive		;9684   ; ki_escudo_vive: Le queda vida
ki_escudo_mata:		; Muerto, y Ki gana experiencia
	ld (ix+000h),000h		;9686   ; +0x00 vive
	ld e,(ix+012h)		;968a   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;968d   ; +0x13 experiencia, alto
	ld a,003h		;9690
	call gana_experiencia		;9692   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	jp ki_escudo_gasta		;9695   ; ki_escudo_gasta: Y el escudo pierde lo que le quede al enemigo, hasta 5
ki_escudo_vive:		; Le queda vida
	ld (ix+008h),h		;9698   ; +0x08 vida, BCD alto
	ld (ix+009h),l		;969b   ; +0x09 vida, BCD bajo
ki_escudo_gasta:		; Y el escudo pierde lo que le quede al enemigo, hasta 5
	ld e,(ix+009h)		;969e   ; +0x09 vida, BCD bajo
	ld d,(ix+008h)		;96a1   ; +0x08 vida, BCD alto
	ld hl,00005h		;96a4   ; 5
	or a			;96a7   ; sin acarreo
	sbc hl,de		;96a8
	jr c,ki_escudo_5		;96aa   ; ki_escudo_5: 5
	ld a,e			;96ac
	ld e,d			;96ad
	ld d,a			;96ae
	jp ki_escudo_b		;96af   ; ki_escudo_b: Se le resta
ki_escudo_5:		; 5
	ld de,00500h		;96b2
ki_escudo_b:		; Se le resta
	ld a,(0e436h)		;96b5   ; 0xE436 aguante del escudo (BCD bajo)
	sub d			;96b8
	daa			;96b9   ; en BCD
	ld h,a			;96ba
	ld a,(0e435h)		;96bb   ; 0xE435 aguante del escudo (BCD alto)
	sbc a,e			;96be
	daa			;96bf   ; en BCD
	ld l,a			;96c0
	jr nc,ki_escudo_c		;96c1   ; ki_escudo_c: ¿Se ha acabado?
	ld a,00ah		;96c3   ; si no le llega, muere
	ld (0e444h),a		;96c5   ; 0xE444 que ha pasado con Ki (9 sale, 0x0A muere)
	jr ki_escudo_fin		;96c8   ; ki_escudo_fin: Fuera el escudo
ki_escudo_c:		; ¿Se ha acabado?
	or h			;96ca
	jr nz,ki_escudo_apunta		;96cb   ; ki_escudo_apunta: Lo que aguanta
ki_escudo_fin:		; Fuera el escudo: busca sus cuatro sprites
	xor a			;96cd
	ld (0e9fah),a		;96ce   ; 0xE9FA escudo en marcha
	ld iy,0e8d1h		;96d1   ; 0xE8D1 los ocho sprites de los hechizos
	ld b,008h		;96d5
	ld de,00010h		;96d7
ki_escudo_busca:		; Una ficha
	ld a,(iy+000h)		;96da   ; +0x00 en marcha
	or a			;96dd
	jr z,ki_escudo_sig		;96de   ; ki_escudo_sig: La siguiente
	ld a,(iy+005h)		;96e0   ; +0x05 hechizo
	cp 00eh		;96e3   ; el hechizo 0x0E
	jr nc,ki_escudo_borra		;96e5   ; ki_escudo_borra: Los cuatro, fuera de la vista
ki_escudo_sig:		; La siguiente
	add iy,de		;96e7
	djnz ki_escudo_busca		;96e9   ; ki_escudo_busca: Una ficha
ki_escudo_borra:		; Los cuatro, fuera de la vista
	ld (iy+001h),0d8h		;96eb   ; +0x01 Y
	ld (iy+011h),0d8h		;96ef   ; Y = 0xD8: fuera de la vista
	ld (iy+021h),0d8h		;96f3   ; Y = 0xD8: fuera de la vista
	ld (iy+031h),0d8h		;96f7   ; Y = 0xD8: fuera de la vista
	ld hl,00000h		;96fb
ki_escudo_apunta:		; Lo que aguanta
	ld (0e435h),hl		;96fe   ; 0xE435 aguante del escudo (BCD alto)
ki_sig:		; El siguiente
	pop bc			;9701
	ld de,00020h		;9702
	add ix,de		;9705
	dec b			;9707
	jp nz,ki_a		;9708   ; ki_a: Uno de los 21
	ret			;970b

; ----------------------------------------------------------------------
; ===== A QUIEN ALCANZAN LOS HECHIZOS =====
; ----------------------------------------------------------------------
alcanza:		; Cada sprite de hechizo, contra los muros y los enemigos
	ld ix,0e8d1h		;970c   ; 0xE8D1 los ocho sprites de los hechizos
	ld b,008h		;9710
alcanza_a:		; Uno de los ocho
	push bc			;9712
	ld a,(ix+000h)		;9713   ; +0x00 en marcha
	or a			;9716
	jp z,alcanza_otro		;9717   ; alcanza_otro: El sprite siguiente
	ld a,(ix+006h)		;971a   ; +0x06 que trozo es
	or a			;971d   ; solo el primer trozo de cada hechizo
	jp nz,alcanza_otro		;971e   ; alcanza_otro: El sprite siguiente
	ld a,(ix+005h)		;9721   ; +0x05 hechizo
	cp 00ah		;9724   ; las nubes, sueltas otra vez
	jr z,alcanza_nube		;9726   ; alcanza_nube: Sus cuatro trozos
	cp 01bh		;9728
	jr nz,alcanza_b		;972a   ; alcanza_b: Los que no vuelan no cuentan
alcanza_nube:		; Sus cuatro trozos
	ld (ix+009h),000h		;972c   ; +0x09 quieto en su sitio
	ld (ix+019h),000h		;9730
	ld (ix+029h),000h		;9734
	ld (ix+039h),000h		;9738
alcanza_b:		; Los que no vuelan no cuentan
	cp 01bh		;973c
	jr z,alcanza_c		;973e   ; alcanza_c: Su casilla, redondeada
	cp 00dh		;9740
	jp nc,alcanza_otro		;9742   ; alcanza_otro: El sprite siguiente
alcanza_c:		; Su casilla, redondeada
	ld d,(ix+001h)		;9745   ; +0x01 Y
	ld e,(ix+002h)		;9748   ; +0x02 X
	srl d		;974b
	rra			;974d
	srl d		;974e
	rra			;9750
	srl d		;9751
	rra			;9753
	rlca			;9754   ; lo que pasa de la casilla
	rlca			;9755
	rlca			;9756
	and 007h		;9757   ; los tres bits que sobran de la casilla
	cp 004h		;9759
	jr c,alcanza_d		;975b   ; alcanza_d: La X igual
	inc d			;975d
alcanza_d:		; La X igual
	srl e		;975e
	rra			;9760
	srl e		;9761
	rra			;9763
	srl e		;9764   ; cada desplazamiento deja un bit en A
	rra			;9766
	rlca			;9767
	rlca			;9768
	rlca			;9769
	and 007h		;976a   ; los tres bits que sobran
	cp 004h		;976c
	jr c,alcanza_e		;976e   ; alcanza_e: Los que se miran por delante, segun el rumbo
	inc e			;9770
alcanza_e:		; Los que se miran por delante, segun el rumbo
	ld a,(ix+005h)		;9771   ; +0x05 hechizo
	cp 006h		;9774
	jr c,alcanza_muro		;9776   ; alcanza_muro: Un muro macizo lo para
	cp 008h		;9778
	jr z,alcanza_muro		;977a   ; alcanza_muro: Un muro macizo lo para
	cp 00bh		;977c   ; menos de 0x0B: muro
	jr z,alcanza_muro		;977e   ; alcanza_muro: Un muro macizo lo para
	ld a,(ix+004h)		;9780   ; +0x04 rumbo
	dec a			;9783
	jr z,alcanza_1		;9784   ; alcanza_1: Arriba
	dec a			;9786
	jr z,alcanza_2		;9787   ; alcanza_2: Arriba y derecha
	dec a			;9789
	jr z,alcanza_3		;978a   ; alcanza_3: Derecha
	dec a			;978c
	jr z,alcanza_4		;978d   ; alcanza_4: Abajo y derecha
	dec a			;978f
	jr z,alcanza_5		;9790   ; alcanza_5: Abajo
	dec a			;9792
	jr z,alcanza_6		;9793   ; alcanza_6: Abajo e izquierda
	dec a			;9795
	jr z,alcanza_7		;9796   ; alcanza_7: Izquierda
	jp alcanza_muro		;9798   ; alcanza_muro: Un muro macizo lo para
alcanza_1:		; Arriba
	inc e			;979b
	jp alcanza_muro		;979c   ; alcanza_muro: Un muro macizo lo para
alcanza_2:		; Arriba y derecha
	inc e			;979f
	inc e			;97a0
	inc e			;97a1
	jp alcanza_muro		;97a2   ; alcanza_muro: Un muro macizo lo para
alcanza_3:		; Derecha
	inc e			;97a5
	inc e			;97a6
	inc e			;97a7
	inc d			;97a8
	jp alcanza_muro		;97a9   ; alcanza_muro: Un muro macizo lo para
alcanza_4:		; Abajo y derecha
	inc e			;97ac
	inc e			;97ad
	inc e			;97ae
	inc d			;97af
	inc d			;97b0
	inc d			;97b1
	jp alcanza_muro		;97b2   ; alcanza_muro: Un muro macizo lo para
alcanza_5:		; Abajo
	inc d			;97b5
	inc d			;97b6
	inc d			;97b7
	inc e			;97b8
	jp alcanza_muro		;97b9   ; alcanza_muro: Un muro macizo lo para
alcanza_6:		; Abajo e izquierda
	inc d			;97bc
	inc d			;97bd
	inc d			;97be
	jp alcanza_muro		;97bf   ; alcanza_muro: Un muro macizo lo para
alcanza_7:		; Izquierda
	inc d			;97c2
	jp alcanza_muro		;97c3   ; alcanza_muro: Un muro macizo lo para
alcanza_muro:		; Un muro macizo lo para
	ld hl,(0e706h)		;97c6   ; 0xE706 ventana: X, en casillas
	ld a,d			;97c9   ; a casillas del piso
	add a,h			;97ca
	cp 040h		;97cb   ; ¿pasa del borde?
	jr c,alcanza_muro_a		;97cd   ; alcanza_muro_a: Con la vuelta
	sub 040h		;97cf   ; da la vuelta: 64 casillas de alto
alcanza_muro_a:		; Con la vuelta
	ld b,a			;97d1
	ld a,e			;97d2
	add a,l			;97d3
	cp 080h		;97d4   ; ¿pasa del borde?
	jr c,alcanza_muro_b		;97d6   ; alcanza_muro_b: La casilla de debajo
	sub 080h		;97d8   ; da la vuelta: 128 casillas de ancho
alcanza_muro_b:		; La casilla de debajo
	ld c,a			;97da
	ld l,000h		;97db
	ld h,b			;97dd
	ld b,l			;97de
	srl h		;97df   ; HL un bit a la derecha...
	rr l		;97e1
	add hl,bc			;97e3
	ld bc,0c000h		;97e4
	add hl,bc			;97e7
	ld a,(hl)			;97e8
	or a			;97e9   ; 0: macizo
	jr nz,alcanza_enemigos		;97ea   ; alcanza_enemigos: Su casilla en la ventana, contra los 21
	ld a,(ix+005h)		;97ec   ; +0x05 hechizo
	cp 003h		;97ef   ; la Fire Element, dos trozos; las nubes, cuatro
	jr z,alcanza_muro_2		;97f1   ; alcanza_muro_2: Los dos fuera
	cp 006h		;97f3
	jr z,alcanza_muro_4		;97f5   ; alcanza_muro_4: Los cuatro fuera
	cp 008h		;97f7
	jr z,alcanza_muro_4		;97f9   ; alcanza_muro_4: Los cuatro fuera
	cp 00ah		;97fb
	jr z,alcanza_muro_4		;97fd   ; alcanza_muro_4: Los cuatro fuera
	cp 01bh		;97ff
	jr z,alcanza_muro_4		;9801   ; alcanza_muro_4: Los cuatro fuera
	ld (ix+001h),0d8h		;9803   ; +0x01 Y
	jp alcanza_otro		;9807   ; alcanza_otro: El sprite siguiente
alcanza_muro_2:		; Los dos fuera
	ld (ix+001h),0d8h		;980a   ; +0x01 Y
	ld (ix+011h),0d8h		;980e   ; Y = 0xD8: fuera de la vista
	jp alcanza_otro		;9812   ; alcanza_otro: El sprite siguiente
alcanza_muro_4:		; Los cuatro fuera
	ld (ix+001h),0d8h		;9815   ; +0x01 Y
	ld (ix+011h),0d8h		;9819   ; Y = 0xD8: fuera de la vista
	ld (ix+021h),0d8h		;981d   ; Y = 0xD8: fuera de la vista
	ld (ix+031h),0d8h		;9821   ; Y = 0xD8: fuera de la vista
	jp alcanza_otro		;9825   ; alcanza_otro: El sprite siguiente
alcanza_enemigos:		; Su casilla en la ventana, contra los 21
	ld d,(ix+001h)		;9828   ; +0x01 Y
	ld e,(ix+002h)		;982b   ; +0x02 X
	srl d		;982e
	srl d		;9830
	srl d		;9832
	srl e		;9834
	srl e		;9836
	srl e		;9838
	ld iy,0e466h		;983a   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	exx			;983e
	ld de,00020h		;983f   ; con el otro juego de registros
	ld b,015h		;9842
alcanza_en:		; Uno
	exx			;9844
	ld a,(iy+000h)		;9845   ; +0x00 vive
	or a			;9848
	jp z,alcanza_sig		;9849   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+00fh)		;984c   ; +0x0F fuera de la ventana
	or a			;984f
	jp nz,alcanza_sig		;9850   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+00bh)		;9853   ; +0x0B clase
	cp 00ch		;9856   ; los pequenos, con otra caja
	jr c,alcanza_en_gr		;9858   ; alcanza_en_gr: Grande
	cp 01ch		;985a
	jr c,alcanza_en_peq		;985c   ; alcanza_en_peq: Pequeno
	cp 03dh		;985e
	jr c,alcanza_en_gr		;9860   ; alcanza_en_gr: Grande
	jr z,alcanza_en_peq		;9862   ; alcanza_en_peq: Pequeno
	jp alcanza_en_gr		;9864   ; alcanza_en_gr: Grande
alcanza_en_peq:		; Pequeno
	ld a,(ix+005h)		;9867   ; +0x05 hechizo
	cp 006h		;986a
	jr z,alcanza_en_peq_nube		;986c   ; alcanza_en_peq_nube: Contra una nube
	cp 00ah		;986e
	jr z,alcanza_en_peq_nube		;9870   ; alcanza_en_peq_nube: Contra una nube
	cp 01bh		;9872
	jr z,alcanza_en_peq_nube		;9874   ; alcanza_en_peq_nube: Contra una nube
	ld a,(iy+004h)		;9876   ; +0x04 fila en la ventana
	sub d			;9879
	jp z,alcanza_sig		;987a   ; alcanza_sig: El enemigo siguiente
	cp 0fdh		;987d
	jp c,alcanza_sig		;987f   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+003h)		;9882   ; +0x03 columna en la ventana
	sub e			;9885
	cp 002h		;9886
	jr c,alcanza_da		;9888   ; alcanza_da: Le da
	cp 0ffh		;988a
	jp nz,alcanza_sig		;988c   ; alcanza_sig: El enemigo siguiente
	jp alcanza_da		;988f   ; alcanza_da: Le da
alcanza_en_peq_nube:		; Contra una nube
	ld a,(iy+004h)		;9892   ; +0x04 fila en la ventana
	sub d			;9895
	jr z,alcanza_en_peq_b		;9896   ; alcanza_en_peq_b: Tres columnas
	cp 0feh		;9898
	jp c,alcanza_sig		;989a   ; alcanza_sig: El enemigo siguiente
alcanza_en_peq_b:		; Tres columnas
	ld a,(iy+003h)		;989d   ; +0x03 columna en la ventana
	sub e			;98a0
	cp 003h		;98a1
	jp nc,alcanza_sig		;98a3   ; alcanza_sig: El enemigo siguiente
	jp alcanza_da		;98a6   ; alcanza_da: Le da
alcanza_en_gr:		; Grande
	ld a,(ix+005h)		;98a9   ; +0x05 hechizo
	cp 006h		;98ac
	jr z,alcanza_en_gr_nube		;98ae   ; alcanza_en_gr_nube: Contra una nube
	cp 00ah		;98b0
	jr z,alcanza_en_gr_nube		;98b2   ; alcanza_en_gr_nube: Contra una nube
	cp 01bh		;98b4
	jr z,alcanza_en_gr_nube		;98b6   ; alcanza_en_gr_nube: Contra una nube
	ld a,(iy+004h)		;98b8   ; +0x04 fila en la ventana
	sub d			;98bb
	cp 0fdh		;98bc
	jp c,alcanza_sig		;98be   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+003h)		;98c1   ; +0x03 columna en la ventana
	sub e			;98c4
	jp z,alcanza_da		;98c5   ; alcanza_da: Le da
	cp 0feh		;98c8
	jp c,alcanza_sig		;98ca   ; alcanza_sig: El enemigo siguiente
	jp alcanza_da		;98cd   ; alcanza_da: Le da
alcanza_en_gr_nube:		; Contra una nube
	ld a,(iy+004h)		;98d0   ; +0x04 fila en la ventana
	sub d			;98d3
	cp 003h		;98d4
	jp c,alcanza_en_gr_b		;98d6   ; alcanza_en_gr_b: Tres columnas
	cp 0feh		;98d9
	jp c,alcanza_sig		;98db   ; alcanza_sig: El enemigo siguiente
alcanza_en_gr_b:		; Tres columnas
	ld a,(iy+003h)		;98de   ; +0x03 columna en la ventana
	sub e			;98e1
	cp 003h		;98e2
	jr c,alcanza_da		;98e4   ; alcanza_da: Le da
	cp 0feh		;98e6
	jp c,alcanza_sig		;98e8   ; alcanza_sig: El enemigo siguiente
alcanza_da:		; Le da: lo que haga cada hechizo, con A = la clase
	ld l,(ix+005h)		;98eb   ; +0x05 hechizo
	ld h,000h		;98ee
	add hl,hl			;98f0   ; x2
	ld de,09c54h		;98f1
	add hl,de			;98f4
	ld e,(hl)			;98f5
	inc hl			;98f6
	ld d,(hl)			;98f7
	ex de,hl			;98f8
	ld a,(iy+00bh)		;98f9   ; +0x0B clase
	jp (hl)			;98fc   ; a la rutina del hechizo
da_fire_ball:		; Quita 1, y solo a vampiros y slimes
	cp 00ch		;98fd   ; de 0x0C en adelante, nada
	jp nc,alcanza_sig		;98ff   ; alcanza_sig: El enemigo siguiente
	ld hl,00001h		;9902
	ld a,(iy+009h)		;9905   ; +0x09 vida, BCD bajo
	sub l			;9908
	daa			;9909   ; en BCD
	ld l,a			;990a
	ld (iy+009h),a		;990b   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;990e   ; +0x08 vida, BCD alto
	sbc a,h			;9911
	daa			;9912   ; en BCD
	ld (iy+008h),a		;9913   ; +0x08 vida, BCD alto
	jr c,da_fire_ball_mata		;9916   ; da_fire_ball_mata: Muerto
	or l			;9918
	jp nz,da_fire_ball_fin		;9919   ; da_fire_ball_fin: Se gasta
da_fire_ball_mata:		; Muerto
	ld (iy+000h),000h		;991c   ; +0x00 vive
	ld e,(iy+012h)		;9920   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9923   ; +0x13 experiencia, alto
	ld a,003h		;9926
	call gana_experiencia		;9928   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
da_fire_ball_fin:		; Se gasta
	ld (ix+001h),0d8h		;992b   ; +0x01 Y
	jp alcanza_sig		;992f   ; alcanza_sig: El enemigo siguiente
da_disk:		; Quita 10 a vampiros, slimes y murcielagos
	cp 010h		;9932
	jp nc,alcanza_sig		;9934   ; alcanza_sig: El enemigo siguiente
	ld hl,00010h		;9937
	ld a,(iy+009h)		;993a   ; +0x09 vida, BCD bajo
	sub l			;993d
	daa			;993e   ; en BCD
	ld l,a			;993f
	ld (iy+009h),a		;9940   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;9943   ; +0x08 vida, BCD alto
	sbc a,h			;9946
	daa			;9947   ; en BCD
	ld (iy+008h),a		;9948   ; +0x08 vida, BCD alto
	jr c,da_disk_mata		;994b   ; da_disk_mata: Muerto
	or l			;994d
	jr nz,da_disk_fin		;994e   ; da_disk_fin: Se gasta
da_disk_mata:		; Muerto
	ld (iy+000h),000h		;9950   ; +0x00 vive
	ld e,(iy+012h)		;9954   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9957   ; +0x13 experiencia, alto
	ld a,003h		;995a
	call gana_experiencia		;995c   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
da_disk_fin:		; Se gasta
	ld (ix+001h),0d8h		;995f   ; +0x01 Y
	jp alcanza_sig		;9963   ; alcanza_sig: El enemigo siguiente
da_bolt:		; Quita 23, y tambien al Blue Knight
	cp 02ch		;9966
	jr z,da_bolt_a		;9968   ; da_bolt_a: Su vida
	cp 010h		;996a
	jp nc,alcanza_sig		;996c   ; alcanza_sig: El enemigo siguiente
da_bolt_a:		; Su vida
	ld hl,00023h		;996f
	ld a,(iy+009h)		;9972   ; +0x09 vida, BCD bajo
	sub l			;9975
	daa			;9976   ; en BCD
	ld l,a			;9977
	ld (iy+009h),a		;9978   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;997b   ; +0x08 vida, BCD alto
	sbc a,h			;997e
	daa			;997f   ; en BCD
	ld (iy+008h),a		;9980   ; +0x08 vida, BCD alto
	jr c,da_bolt_mata		;9983   ; da_bolt_mata: Muerto
	or l			;9985
	jr nz,da_bolt_fin		;9986   ; da_bolt_fin: Se gasta
da_bolt_mata:		; Muerto
	ld (iy+000h),000h		;9988   ; +0x00 vive
	ld e,(iy+012h)		;998c   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;998f   ; +0x13 experiencia, alto
	ld a,003h		;9992
	call gana_experiencia		;9994   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
da_bolt_fin:		; Se gasta
	ld (ix+001h),0d8h		;9997   ; +0x01 Y
	jp alcanza_sig		;999b   ; alcanza_sig: El enemigo siguiente
da_element:		; Quita 50, y tambien a serpientes y Blue Knight
	cp 02ch		;999e
	jr z,da_element_a		;99a0   ; da_element_a: Su vida
	cp 014h		;99a2
	jp nc,alcanza_sig		;99a4   ; alcanza_sig: El enemigo siguiente
da_element_a:		; Su vida
	ld hl,00050h		;99a7
	ld a,(iy+009h)		;99aa   ; +0x09 vida, BCD bajo
	sub l			;99ad
	daa			;99ae   ; en BCD
	ld l,a			;99af
	ld (iy+009h),a		;99b0   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;99b3   ; +0x08 vida, BCD alto
	sbc a,h			;99b6
	daa			;99b7   ; en BCD
	ld (iy+008h),a		;99b8   ; +0x08 vida, BCD alto
	jr c,da_element_mata		;99bb   ; da_element_mata: Muerto
	or l			;99bd
	jr nz,da_element_fin		;99be   ; da_element_fin: Sus dos llamas se gastan
da_element_mata:		; Muerto
	ld (iy+000h),000h		;99c0   ; +0x00 vive
	ld e,(iy+012h)		;99c4   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;99c7   ; +0x13 experiencia, alto
	ld a,003h		;99ca
	call gana_experiencia		;99cc   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
da_element_fin:		; Sus dos llamas se gastan
	ld (ix+001h),0d8h		;99cf   ; +0x01 Y
	ld (ix+011h),0d8h		;99d3   ; Y = 0xD8: fuera de la vista
	jp alcanza_sig		;99d7   ; alcanza_sig: El enemigo siguiente
da_spark:		; Quita 150: hasta los oozes, Green Roper y cuatro caballeros
	cp 031h		;99da   ; Mirror Knight, Black Knight, Blue Captain y Blue Knight
	jr z,da_spark_a		;99dc   ; da_spark_a: Su vida
	cp 02eh		;99de
	jr z,da_spark_a		;99e0   ; da_spark_a: Su vida
	cp 02dh		;99e2
	jr z,da_spark_a		;99e4   ; da_spark_a: Su vida
	cp 02ch		;99e6
	jr z,da_spark_a		;99e8   ; da_spark_a: Su vida
	cp 024h		;99ea
	jr z,da_spark_a		;99ec   ; da_spark_a: Su vida
	cp 01ch		;99ee
	jp nc,alcanza_sig		;99f0   ; alcanza_sig: El enemigo siguiente
da_spark_a:		; Su vida
	ld hl,00150h		;99f3
	ld a,(iy+009h)		;99f6   ; +0x09 vida, BCD bajo
	sub l			;99f9
	daa			;99fa   ; en BCD
	ld l,a			;99fb
	ld (iy+009h),a		;99fc   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;99ff   ; +0x08 vida, BCD alto
	sbc a,h			;9a02
	daa			;9a03   ; en BCD
	ld (iy+008h),a		;9a04   ; +0x08 vida, BCD alto
	jr c,da_spark_mata		;9a07   ; da_spark_mata: Muerto
	or l			;9a09
	jr nz,da_spark_fin		;9a0a   ; da_spark_fin: Se gasta
da_spark_mata:		; Muerto
	ld (iy+000h),000h		;9a0c   ; +0x00 vive
	ld e,(iy+012h)		;9a10   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9a13   ; +0x13 experiencia, alto
	ld a,003h		;9a16
	call gana_experiencia		;9a18   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
da_spark_fin:		; Se gasta
	ld (ix+001h),0d8h		;9a1b   ; +0x01 Y
	jp alcanza_sig		;9a1f   ; alcanza_sig: El enemigo siguiente
da_ice:		; Mata: hasta los oozes, Green Roper y los caballeros 0x2C a 0x31
	cp 032h		;9a22
	jp nc,alcanza_sig		;9a24   ; alcanza_sig: El enemigo siguiente
	cp 02ch		;9a27
	jr nc,da_ice_mata		;9a29   ; da_ice_mata: Muerto
	cp 024h		;9a2b
	jr z,da_ice_mata		;9a2d   ; da_ice_mata: Muerto
	cp 01ch		;9a2f
	jp nc,alcanza_sig		;9a31   ; alcanza_sig: El enemigo siguiente
da_ice_mata:		; Muerto
	ld (iy+000h),000h		;9a34   ; +0x00 vive
	ld e,(iy+012h)		;9a38   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9a3b   ; +0x13 experiencia, alto
	ld a,003h		;9a3e
	call gana_experiencia		;9a40   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	ld a,(ix+004h)		;9a43   ; hacia abajo, ademas, se gasta
	cp 004h		;9a46
	jp c,alcanza_sig		;9a48   ; alcanza_sig: El enemigo siguiente
	cp 007h		;9a4b
	jp nc,alcanza_sig		;9a4d   ; alcanza_sig: El enemigo siguiente
	ld (ix+001h),0d8h		;9a50   ; +0x01 Y
	ld (ix+011h),0d8h		;9a54   ; Y = 0xD8: fuera de la vista
	ld (ix+021h),0d8h		;9a58   ; Y = 0xD8: fuera de la vista
	ld (ix+031h),0d8h		;9a5c   ; Y = 0xD8: fuera de la vista
	jp alcanza_sig		;9a60   ; alcanza_sig: El enemigo siguiente
da_explosion:		; Mata: hasta el Blue Roper y los caballeros 0x2C a 0x33
	cp 034h		;9a63
	jp nc,alcanza_sig		;9a65   ; alcanza_sig: El enemigo siguiente
	cp 02ch		;9a68
	jr nc,da_explosion_mata		;9a6a   ; da_explosion_mata: Se gasta y mata
	cp 027h		;9a6c
	jp nc,alcanza_sig		;9a6e   ; alcanza_sig: El enemigo siguiente
da_explosion_mata:		; Se gasta y mata
	ld (ix+001h),0d8h		;9a71   ; +0x01 Y
	ld (ix+011h),0d8h		;9a75   ; Y = 0xD8: fuera de la vista
	ld (ix+021h),0d8h		;9a79   ; Y = 0xD8: fuera de la vista
	ld (ix+031h),0d8h		;9a7d   ; Y = 0xD8: fuera de la vista
	ld (iy+000h),000h		;9a81   ; +0x00 vive
	ld e,(iy+012h)		;9a85   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9a88   ; +0x13 experiencia, alto
	ld a,003h		;9a8b
	call gana_experiencia		;9a8d   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	jp alcanza_sig		;9a90   ; alcanza_sig: El enemigo siguiente
da_cloud:		; Quita 7 en cada paso
	cp 03bh		;9a93
	jp nc,alcanza_sig		;9a95   ; alcanza_sig: El enemigo siguiente
	cp 02ch		;9a98
	jr nc,da_cloud_a		;9a9a   ; da_cloud_a: Su vida
	cp 027h		;9a9c
	jp nc,alcanza_sig		;9a9e   ; alcanza_sig: El enemigo siguiente
da_cloud_a:		; Su vida
	ld hl,00007h		;9aa1
	ld a,(iy+009h)		;9aa4   ; +0x09 vida, BCD bajo
	sub l			;9aa7
	daa			;9aa8   ; en BCD
	ld l,a			;9aa9
	ld (iy+009h),a		;9aaa   ; +0x09 vida, BCD bajo
	ld a,(iy+008h)		;9aad   ; +0x08 vida, BCD alto
	sbc a,h			;9ab0
	daa			;9ab1   ; en BCD
	ld (iy+008h),a		;9ab2   ; +0x08 vida, BCD alto
	jr c,da_cloud_mata		;9ab5   ; da_cloud_mata: Muerto
	or l			;9ab7
	jr nz,da_cloud_vive		;9ab8   ; da_cloud_vive: Sigue vivo
da_cloud_mata:		; Muerto: la nube se suelta
	ld (iy+000h),000h		;9aba   ; +0x00 vive
	ld e,(iy+012h)		;9abe   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9ac1   ; +0x13 experiencia, alto
	ld a,003h		;9ac4
	call gana_experiencia		;9ac6   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	ld (ix+009h),000h		;9ac9   ; +0x09 quieto en su sitio
	ld (ix+019h),000h		;9acd
	ld (ix+029h),000h		;9ad1
	ld (ix+039h),000h		;9ad5
	ld a,(iy+00bh)		;9ad9   ; +0x0B clase
	cp 02ch		;9adc   ; si era de los caballeros se queda 48 cuadros mas
	jr c,da_cloud_c		;9ade   ; da_cloud_c: Hacia abajo se gasta
	cp 03eh		;9ae0
	jr z,da_cloud_quieta		;9ae2   ; da_cloud_quieta: Y sigue con su rumbo
	cp 03bh		;9ae4
	jr nc,da_cloud_c		;9ae6   ; da_cloud_c: Hacia abajo se gasta
da_cloud_quieta:		; Y sigue con su rumbo
	ld (ix+00ah),030h		;9ae8   ; +0x0A cuadros quieto
	ld (ix+01ah),030h		;9aec
	ld (ix+02ah),030h		;9af0
	ld (ix+03ah),030h		;9af4
	ld a,(ix+00bh)		;9af8   ; +0x0B rumbo guardado
	ld (ix+004h),a		;9afb   ; +0x04 rumbo
	ld (ix+014h),a		;9afe
	ld (ix+024h),a		;9b01
	ld (ix+034h),a		;9b04
da_cloud_c:		; Hacia abajo se gasta
	ld a,(ix+00bh)		;9b07   ; +0x0B rumbo guardado
	cp 004h		;9b0a
	jp c,alcanza_sig		;9b0c   ; alcanza_sig: El enemigo siguiente
	cp 007h		;9b0f
	jp nc,alcanza_sig		;9b11   ; alcanza_sig: El enemigo siguiente
	ld (ix+001h),0d8h		;9b14   ; +0x01 Y
	ld (ix+011h),0d8h		;9b18   ; Y = 0xD8: fuera de la vista
	ld (ix+021h),0d8h		;9b1c   ; Y = 0xD8: fuera de la vista
	ld (ix+031h),0d8h		;9b20   ; Y = 0xD8: fuera de la vista
	jp alcanza_sig		;9b24   ; alcanza_sig: El enemigo siguiente
da_cloud_vive:		; Sigue vivo
	ld a,(ix+00bh)		;9b27   ; +0x0B rumbo guardado
	cp 004h		;9b2a
	jr c,da_cloud_pega		;9b2c   ; da_cloud_pega: La nube se pone encima
	cp 007h		;9b2e
	jr nc,da_cloud_pega		;9b30   ; da_cloud_pega: La nube se pone encima
	ld (ix+001h),0d8h		;9b32   ; +0x01 Y
	ld (ix+011h),0d8h		;9b36   ; Y = 0xD8: fuera de la vista
	ld (ix+021h),0d8h		;9b3a   ; Y = 0xD8: fuera de la vista
	ld (ix+031h),0d8h		;9b3e   ; Y = 0xD8: fuera de la vista
	jp alcanza_sig		;9b42   ; alcanza_sig: El enemigo siguiente
da_cloud_pega:		; La nube se pone encima
	ld a,(iy+004h)		;9b45   ; +0x04 fila en la ventana
	add a,a			;9b48   ; x2
	add a,a			;9b49   ; x4
	add a,a			;9b4a   ; x8: puntos
	ld d,a			;9b4b
	cp 0f0h		;9b4c   ; si cabe en la pantalla
	jr nc,da_cloud_x		;9b4e   ; da_cloud_x: Y a lo ancho
	cp 0b0h		;9b50
	jp nc,alcanza_sig		;9b52   ; alcanza_sig: El enemigo siguiente
da_cloud_x:		; Y a lo ancho
	ld a,(iy+003h)		;9b55   ; +0x03 columna en la ventana
	add a,a			;9b58   ; x2
	add a,a			;9b59   ; x4
	add a,a			;9b5a   ; x8: puntos
	ld e,a			;9b5b
	jp z,alcanza_sig		;9b5c   ; alcanza_sig: El enemigo siguiente
	cp 0dch		;9b5f
	jp nc,alcanza_sig		;9b61   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+00bh)		;9b64   ; +0x0B clase
	cp 02ch		;9b67   ; solo a los caballeros y a los de 0x3E en adelante
	jp c,alcanza_sig		;9b69   ; alcanza_sig: El enemigo siguiente
	cp 03eh		;9b6c
	jr z,da_cloud_pon		;9b6e   ; da_cloud_pon: Los cuatro trozos, sobre el enemigo
	cp 03bh		;9b70
	jp nc,alcanza_sig		;9b72   ; alcanza_sig: El enemigo siguiente
da_cloud_pon:		; Los cuatro trozos, sobre el enemigo
	ld a,d			;9b75
	ld (ix+001h),a		;9b76   ; +0x01 Y
	ld (ix+011h),a		;9b79
	add a,010h		;9b7c
	ld (ix+021h),a		;9b7e
	ld (ix+031h),a		;9b81
	ld a,e			;9b84
	ld (ix+002h),a		;9b85   ; +0x02 X
	ld (ix+022h),a		;9b88
	add a,010h		;9b8b
	ld (ix+012h),a		;9b8d
	ld (ix+032h),a		;9b90
	ld a,(iy+005h)		;9b93   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld (ix+004h),a		;9b96   ; +0x04 rumbo
	ld (ix+014h),a		;9b99
	ld (ix+024h),a		;9b9c
	ld (ix+034h),a		;9b9f
	ld (ix+009h),001h		;9ba2   ; no andan
	ld (ix+019h),001h		;9ba6
	ld (ix+029h),001h		;9baa
	ld (ix+039h),001h		;9bae
	jp alcanza_sig		;9bb2   ; alcanza_sig: El enemigo siguiente
da_death:		; Mata a cualquiera menos a los magos (0x1C a 0x23) y al Akynd Knight
	cp 040h		;9bb5
	jp z,alcanza_sig		;9bb7   ; alcanza_sig: El enemigo siguiente
	cp 024h		;9bba
	jr nc,da_death_mata		;9bbc   ; da_death_mata: Muerto
	cp 01ch		;9bbe
	jp nc,alcanza_sig		;9bc0   ; alcanza_sig: El enemigo siguiente
da_death_mata:		; Muerto
	ld e,(iy+012h)		;9bc3   ; +0x12 experiencia, bajo
	ld d,(iy+013h)		;9bc6   ; +0x13 experiencia, alto
	ld a,003h		;9bc9
	call gana_experiencia		;9bcb   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	ld (iy+000h),000h		;9bce   ; +0x00 vive
	jp alcanza_sig		;9bd2   ; alcanza_sig: El enemigo siguiente
da_smoke:		; El humo, solo a los caballeros y lagartos (0x2C a 0x3A)
	cp 03bh		;9bd5
	jp nc,alcanza_sig		;9bd7   ; alcanza_sig: El enemigo siguiente
	cp 02ch		;9bda   ; por debajo, nada
	jp c,alcanza_sig		;9bdc   ; alcanza_sig: El enemigo siguiente
	ld a,(iy+004h)		;9bdf   ; +0x04 fila en la ventana
	add a,a			;9be2   ; x2
	add a,a			;9be3   ; x4
	add a,a			;9be4   ; x8: puntos
	ld d,a			;9be5
	cp 0f0h		;9be6
	jr nc,da_smoke_x		;9be8   ; da_smoke_x: Si cabe en la pantalla
	cp 0b0h		;9bea
	jp nc,alcanza_sig		;9bec   ; alcanza_sig: El enemigo siguiente
da_smoke_x:		; Si cabe en la pantalla
	ld a,(iy+003h)		;9bef   ; +0x03 columna en la ventana
	add a,a			;9bf2   ; x2
	add a,a			;9bf3   ; x4
	add a,a			;9bf4   ; x8: puntos
	ld e,a			;9bf5
	jp z,alcanza_sig		;9bf6   ; alcanza_sig: El enemigo siguiente
	cp 0dch		;9bf9
	jp nc,alcanza_sig		;9bfb   ; alcanza_sig: El enemigo siguiente
	ld a,d			;9bfe
	ld (ix+001h),a		;9bff   ; +0x01 Y
	ld (ix+011h),a		;9c02
	add a,010h		;9c05
	ld (ix+021h),a		;9c07
	ld (ix+031h),a		;9c0a
	ld a,e			;9c0d
	ld (ix+002h),a		;9c0e   ; +0x02 X
	ld (ix+022h),a		;9c11
	add a,010h		;9c14
	ld (ix+012h),a		;9c16
	ld (ix+032h),a		;9c19
	ld a,(iy+005h)		;9c1c   ; +0x05 rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	ld (ix+004h),a		;9c1f   ; +0x04 rumbo
	ld (ix+014h),a		;9c22
	ld (ix+024h),a		;9c25
	ld (ix+034h),a		;9c28
	ld (ix+009h),001h		;9c2b   ; +0x09 quieto en su sitio
	ld (ix+019h),001h		;9c2f
	ld (ix+029h),001h		;9c33
	ld (ix+039h),001h		;9c37
	ld (iy+015h),001h		;9c3b   ; su bit 0 lo deberia torcer (b07:AF6C)
	jp alcanza_sig		;9c3f   ; alcanza_sig: El enemigo siguiente
alcanza_sig:		; El enemigo siguiente
	exx			;9c42
	add iy,de		;9c43
	dec b			;9c45
	jp nz,alcanza_en		;9c46   ; alcanza_en: Uno
alcanza_otro:		; El sprite siguiente
	ld bc,00010h		;9c49
	add ix,bc		;9c4c
	pop bc			;9c4e
	dec b			;9c4f
	jp nz,alcanza_a		;9c50   ; alcanza_a: Uno de los ocho
	ret			;9c53

; ----------------------------------------------------------------------
; DATOS DA_HECHIZOS: A donde va cada hechizo cuando alcanza a alguien (64)
;   0x9c54..0x9cd4  (128 bytes)
DATA_DA_HECHIZOS:
	defw 098fdh,09932h,09966h,0999eh,09c42h,099dah,09a22h,09c42h	; 9c54
	defw 09a63h,09c42h,09a93h,09bb5h,09c42h,09c42h,09c42h,09c42h	; 9c64
	defw 09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h	; 9c74
	defw 09c42h,09c42h,09c42h,09bd5h,09c42h,09c42h,09c42h,09c42h	; 9c84
	defw 09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h	; 9c94
	defw 09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h	; 9ca4
	defw 09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h	; 9cb4
	defw 09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h,09c42h	; 9cc4

; ======================================================================
; CODIGO 0x9cd4..0xa4f1  (2077 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL DISPARO DE LOS MAGOS =====
; ----------------------------------------------------------------------
mueve:		; El disparo de un mago, y los sprites de los hechizos
	ld a,(0ea15h)		;9cd4   ; 0xEA15 disparo en marcha
	or a			;9cd7
	jp z,mueve_hechizos		;9cd8   ; mueve_hechizos: Los ocho sprites
	ld a,(0ea18h)		;9cdb   ; 0xEA18 disparo: paso
	inc a			;9cde
	and 001h		;9cdf
	ld (0ea18h),a		;9ce1   ; 0xEA18 disparo: paso
	add a,a			;9ce4   ; dos dibujos que se alternan
	add a,a			;9ce5   ; x4
	add a,078h		;9ce6
	ld (0ea14h),a		;9ce8   ; 0xEA14 disparo de un mago: dibujo
	ld a,(0ea16h)		;9ceb   ; 0xEA16 disparo: rumbo
	cp 001h		;9cee   ; arriba
	jr z,disparo_arriba		;9cf0   ; disparo_arriba: 2 lineas
	cp 003h		;9cf2   ; derecha
	jr z,disparo_derecha		;9cf4   ; disparo_derecha: 2 puntos
	cp 005h		;9cf6   ; abajo
	jr z,disparo_abajo		;9cf8   ; disparo_abajo: 2 lineas
	ld a,(0ea13h)		;9cfa   ; izquierda: 2 puntos menos
	sub 002h		;9cfd
	jp z,disparo_fuera		;9cff   ; disparo_fuera: Se acaba
	ld (0ea13h),a		;9d02   ; 0xEA13 disparo de un mago: X
	jp disparo_gil		;9d05   ; disparo_gil: ¿Le da a Gil?
disparo_arriba:		; 2 lineas
	ld a,(0ea12h)		;9d08   ; 0xEA12 disparo de un mago: Y
	sub 002h		;9d0b
	jp disparo_y		;9d0d   ; disparo_y: Por el pie de la pantalla se pierde
disparo_derecha:		; 2 puntos
	ld a,(0ea13h)		;9d10   ; 0xEA13 disparo de un mago: X
	add a,002h		;9d13
	jp z,disparo_fuera		;9d15   ; disparo_fuera: Se acaba
	ld (0ea13h),a		;9d18   ; 0xEA13 disparo de un mago: X
	jp disparo_gil		;9d1b   ; disparo_gil: ¿Le da a Gil?
disparo_abajo:		; 2 lineas
	ld a,(0ea12h)		;9d1e   ; 0xEA12 disparo de un mago: Y
	add a,002h		;9d21
disparo_y:		; Por el pie de la pantalla se pierde
	cp 0c0h		;9d23
	jr c,disparo_y_a		;9d25   ; disparo_y_a: Su sitio
	cp 0efh		;9d27
	jp c,disparo_fuera		;9d29   ; disparo_fuera: Se acaba
disparo_y_a:		; Su sitio
	ld (0ea12h),a		;9d2c   ; 0xEA12 disparo de un mago: Y
disparo_gil:		; ¿Le da a Gil?
	ld a,(0e455h)		;9d2f   ; 0xE455 Gil esta fuera de la ventana
	inc a			;9d32   ; si esta en la ventana
	jp z,disparo_muro		;9d33   ; disparo_muro: Los cuatro primeros magos no atraviesan los muros
	ld a,(0ea05h)		;9d36   ; 0xEA05 High Speed
	or a			;9d39
	jp z,disparo_caja		;9d3a   ; disparo_caja: Dos columnas
	ld a,(0ea17h)		;9d3d   ; 0xEA17 disparo: de quien
	cp 004h		;9d40   ; el High Speed solo no vale con el Hyper Druid ni el Hyper Wizard
	jr z,disparo_caja		;9d42   ; disparo_caja: Dos columnas
	cp 009h		;9d44
	jp nz,disparo_muro		;9d46   ; disparo_muro: Los cuatro primeros magos no atraviesan los muros
disparo_caja:		; Dos columnas
	ld hl,(0ea12h)		;9d49   ; 0xEA12 disparo de un mago: Y
	srl h		;9d4c
	srl h		;9d4e
	srl h		;9d50
	srl l		;9d52
	srl l		;9d54
	srl l		;9d56
	ld a,(0e449h)		;9d58   ; 0xE449 Gil: columna en la ventana
	sub h			;9d5b
	cp 002h		;9d5c
	jr c,disparo_caja_y		;9d5e   ; disparo_caja_y: Tres filas
	cp 0ffh		;9d60
	jp c,disparo_muro		;9d62   ; disparo_muro: Los cuatro primeros magos no atraviesan los muros
disparo_caja_y:		; Tres filas
	ld a,(0e44ah)		;9d65   ; 0xE44A Gil: fila en la ventana
	sub l			;9d68
	cp 0fdh		;9d69
	jp c,disparo_muro		;9d6b   ; disparo_muro: Los cuatro primeros magos no atraviesan los muros
	ld a,(0ea16h)		;9d6e   ; 0xEA16 disparo: rumbo
	cp 001h		;9d71   ; segun de donde venga
	jr z,refleja_1		;9d73   ; refleja_1: Hacia arriba
	cp 003h		;9d75
	jp z,refleja_3		;9d77   ; refleja_3: Hacia la derecha
	cp 005h		;9d7a
	jp z,refleja_5		;9d7c   ; refleja_5: Hacia abajo
	ld a,(0ea03h)		;9d7f   ; viene de la derecha
	or a			;9d82
	jr nz,refleja_7		;9d83   ; refleja_7: Con el Reflect Spell II, de cualquier lado menos de espaldas
	ld a,(0ea01h)		;9d85   ; 0xEA01 Reflect Spell I
	or a			;9d88
	jr nz,refleja_7_I		;9d89   ; refleja_7_I: Con el I, de tres rumbos
	ld a,(0e44bh)		;9d8b   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 003h		;9d8e
	jp nz,disparo_da		;9d90   ; disparo_da: Le da a Gil
	jp rebota_7		;9d93   ; rebota_7: Rebota a la derecha
refleja_7:		; Con el Reflect Spell II, de cualquier lado menos de espaldas
	ld a,(0ea17h)		;9d96   ; 0xEA17 disparo: de quien
	cp 009h		;9d99
	jr z,refleja_7_hw		;9d9b   ; refleja_7_hw: El del Hyper Wizard pide mas punteria
	ld a,(0e44bh)		;9d9d   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 007h		;9da0
	jp z,disparo_da		;9da2   ; disparo_da: Le da a Gil
	jp rebota_7		;9da5   ; rebota_7: Rebota a la derecha
refleja_7_hw:		; El del Hyper Wizard pide mas punteria
	ld a,(0e44bh)		;9da8   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 006h		;9dab
	jp nc,disparo_da		;9dad   ; disparo_da: Le da a Gil
	jp rebota_7		;9db0   ; rebota_7: Rebota a la derecha
refleja_7_I:		; Con el I, de tres rumbos
	ld a,(0e44bh)		;9db3   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 001h		;9db6
	jp z,disparo_da		;9db8   ; disparo_da: Le da a Gil
	cp 005h		;9dbb
	jp nc,disparo_da		;9dbd   ; disparo_da: Le da a Gil
rebota_7:		; Rebota a la derecha
	ld a,007h		;9dc0   ; efecto 0x7
	call pide_efecto		;9dc2   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld a,003h		;9dc5
	ld (0ea16h),a		;9dc7   ; 0xEA16 disparo: rumbo
	jp rebota_dibujo		;9dca   ; rebota_dibujo: Su dibujo para el rumbo nuevo
refleja_1:		; Hacia arriba
	ld a,(0ea03h)		;9dcd   ; 0xEA03 Reflect Spell II
	or a			;9dd0
	jr nz,refleja_1_II		;9dd1   ; refleja_1_II: Con el II
	ld a,(0ea01h)		;9dd3   ; 0xEA01 Reflect Spell I
	or a			;9dd6
	jr nz,refleja_1_I		;9dd7   ; refleja_1_I: Con el I
	ld a,(0e44bh)		;9dd9   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 005h		;9ddc
	jp nz,disparo_da		;9dde   ; disparo_da: Le da a Gil
	jp rebota_1		;9de1   ; rebota_1: Rebota hacia abajo
refleja_1_II:		; Con el II
	ld a,(0ea17h)		;9de4   ; 0xEA17 disparo: de quien
	cp 009h		;9de7
	jr z,refleja_1_hw		;9de9   ; refleja_1_hw: El del Hyper Wizard
	ld a,(0e44bh)		;9deb   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 001h		;9dee
	jp z,disparo_da		;9df0   ; disparo_da: Le da a Gil
	jp rebota_1		;9df3   ; rebota_1: Rebota hacia abajo
refleja_1_hw:		; El del Hyper Wizard
	ld a,(0e44bh)		;9df6   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 008h		;9df9
	jp z,disparo_da		;9dfb   ; disparo_da: Le da a Gil
	cp 003h		;9dfe
	jp c,disparo_da		;9e00   ; disparo_da: Le da a Gil
	jp rebota_1		;9e03   ; rebota_1: Rebota hacia abajo
refleja_1_I:		; Con el I
	ld a,(0e44bh)		;9e06   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 007h		;9e09
	jp nc,disparo_da		;9e0b   ; disparo_da: Le da a Gil
	cp 004h		;9e0e
	jp c,disparo_da		;9e10   ; disparo_da: Le da a Gil
rebota_1:		; Rebota hacia abajo
	ld a,007h		;9e13   ; efecto 0x7
	call pide_efecto		;9e15   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld a,005h		;9e18
	ld (0ea16h),a		;9e1a   ; 0xEA16 disparo: rumbo
	jp rebota_dibujo		;9e1d   ; rebota_dibujo: Su dibujo para el rumbo nuevo
refleja_3:		; Hacia la derecha
	ld a,(0ea03h)		;9e20   ; 0xEA03 Reflect Spell II
	or a			;9e23
	jr nz,refleja_3_II		;9e24   ; refleja_3_II: Con el II
	ld a,(0ea01h)		;9e26   ; 0xEA01 Reflect Spell I
	or a			;9e29
	jr nz,refleja_3_I		;9e2a   ; refleja_3_I: Con el I
	ld a,(0e44bh)		;9e2c   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 007h		;9e2f
	jp nz,disparo_da		;9e31   ; disparo_da: Le da a Gil
	jp rebota_3		;9e34   ; rebota_3: Rebota a la izquierda
refleja_3_II:		; Con el II
	ld a,(0ea17h)		;9e37   ; 0xEA17 disparo: de quien
	cp 009h		;9e3a
	jr z,refleja_3_hw		;9e3c   ; refleja_3_hw: El del Hyper Wizard
	ld a,(0e44bh)		;9e3e   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 003h		;9e41
	jp z,disparo_da		;9e43   ; disparo_da: Le da a Gil
	jp rebota_3		;9e46   ; rebota_3: Rebota a la izquierda
refleja_3_hw:		; El del Hyper Wizard
	ld a,(0e44bh)		;9e49   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 001h		;9e4c
	jp z,rebota_3		;9e4e   ; rebota_3: Rebota a la izquierda
	cp 005h		;9e51
	jp c,disparo_da		;9e53   ; disparo_da: Le da a Gil
	jp rebota_3		;9e56   ; rebota_3: Rebota a la izquierda
refleja_3_I:		; Con el I
	ld a,(0e44bh)		;9e59   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 006h		;9e5c
	jr nc,rebota_3		;9e5e   ; rebota_3: Rebota a la izquierda
	jp disparo_da		;9e60   ; disparo_da: Le da a Gil
rebota_3:		; Rebota a la izquierda
	ld a,007h		;9e63   ; efecto 0x7
	call pide_efecto		;9e65   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld a,007h		;9e68
	ld (0ea16h),a		;9e6a   ; 0xEA16 disparo: rumbo
	jp rebota_dibujo		;9e6d   ; rebota_dibujo: Su dibujo para el rumbo nuevo
refleja_5:		; Hacia abajo
	ld a,(0ea03h)		;9e70   ; 0xEA03 Reflect Spell II
	or a			;9e73
	jr nz,refleja_5_II		;9e74   ; refleja_5_II: Con el II
	ld a,(0ea01h)		;9e76   ; 0xEA01 Reflect Spell I
	or a			;9e79
	jr nz,refleja_5_I		;9e7a   ; refleja_5_I: Con el I
	ld a,(0e44bh)		;9e7c   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 001h		;9e7f
	jp nz,disparo_da		;9e81   ; disparo_da: Le da a Gil
	jp rebota_5		;9e84   ; rebota_5: Rebota hacia arriba
refleja_5_II:		; Con el II
	ld a,(0ea17h)		;9e87   ; 0xEA17 disparo: de quien
	cp 009h		;9e8a
	jr z,refleja_5_hw		;9e8c   ; refleja_5_hw: El del Hyper Wizard
	ld a,(0e44bh)		;9e8e   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 005h		;9e91
	jp z,disparo_da		;9e93   ; disparo_da: Le da a Gil
	jp rebota_5		;9e96   ; rebota_5: Rebota hacia arriba
refleja_5_hw:		; El del Hyper Wizard
	ld a,(0e44bh)		;9e99   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 007h		;9e9c
	jp nc,rebota_5		;9e9e   ; rebota_5: Rebota hacia arriba
	cp 004h		;9ea1
	jp nc,disparo_da		;9ea3   ; disparo_da: Le da a Gil
	jp rebota_5		;9ea6   ; rebota_5: Rebota hacia arriba
refleja_5_I:		; Con el I
	ld a,(0e44bh)		;9ea9   ; 0xE44B Gil: rumbo (1 arriba, 3 derecha, 5 abajo, 7 izquierda)
	cp 008h		;9eac
	jr z,rebota_5		;9eae   ; rebota_5: Rebota hacia arriba
	cp 003h		;9eb0
	jr c,rebota_5		;9eb2   ; rebota_5: Rebota hacia arriba
	jp disparo_da		;9eb4   ; disparo_da: Le da a Gil
rebota_5:		; Rebota hacia arriba
	ld a,007h		;9eb7   ; efecto 0x7
	call pide_efecto		;9eb9   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld a,001h		;9ebc
	ld (0ea16h),a		;9ebe   ; 0xEA16 disparo: rumbo
rebota_dibujo:		; Su dibujo para el rumbo nuevo
	srl a		;9ec1
	ld l,a			;9ec3
	ld h,000h		;9ec4
	add hl,hl			;9ec6   ; 32 bytes... x 2: 16 palabras por rumbo
	add hl,hl			;9ec7   ; x4
	add hl,hl			;9ec8   ; x8
	add hl,hl			;9ec9   ; x16
	ld de,0bad0h		;9eca
	add hl,de			;9ecd
	push hl			;9ece
	pop iy		;9ecf
	ld de,07bc0h		;9ed1
	call pon_vram_b1		;9ed4   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,00ah		;9ed7   ; banco a
	ld (067ffh),a		;9ed9   ; 0x67FF mapper: ventana 0x4000
	ld b,040h		;9edc
rebota_dibujo_a:		; Ocho bytes
	ld l,(iy+000h)		;9ede
	ld h,(iy+001h)		;9ee1
	add hl,hl			;9ee4   ; x2
	add hl,hl			;9ee5   ; x4
	add hl,hl			;9ee6   ; x8
	ld de,05a80h		;9ee7
	add hl,de			;9eea
	outi		;9eeb
	outi		;9eed
	outi		;9eef
	outi		;9ef1
	outi		;9ef3
	outi		;9ef5
	outi		;9ef7
	outi		;9ef9
	inc iy		;9efb
	inc iy		;9efd
	jp nz,rebota_dibujo_a		;9eff   ; rebota_dibujo_a: Ocho bytes
	xor a			;9f02   ; banco 0
	ld (067ffh),a		;9f03   ; 0x67FF mapper: ventana 0x4000
disparo_muro:		; Los cuatro primeros magos no atraviesan los muros; los Hyper, si
	ld a,(0ea17h)		;9f06   ; 0xEA17 disparo: de quien
	cp 002h		;9f09   ; Hyper Mage
	jp z,disparo_pinta		;9f0b   ; disparo_pinta: Su sprite, el 31
	cp 004h		;9f0e   ; Hyper Druid
	jp z,disparo_pinta		;9f10   ; disparo_pinta: Su sprite, el 31
	cp 007h		;9f13   ; Hyper Sorcerer
	jp z,disparo_pinta		;9f15   ; disparo_pinta: Su sprite, el 31
	cp 009h		;9f18   ; Hyper Wizard
	jp z,disparo_pinta		;9f1a   ; disparo_pinta: Su sprite, el 31
	ld hl,(0e706h)		;9f1d   ; 0xE706 ventana: X, en casillas
	ld a,(0ea12h)		;9f20   ; 0xEA12 disparo de un mago: Y
	rra			;9f23
	rra			;9f24   ; a casillas del piso
	rra			;9f25
	and 01fh		;9f26
	add a,h			;9f28
	cp 040h		;9f29   ; ¿pasa del borde?
	jr c,disparo_muro_a		;9f2b   ; disparo_muro_a: Con la vuelta
	sub 040h		;9f2d   ; da la vuelta: 64 casillas de alto
disparo_muro_a:		; Con la vuelta
	ld h,a			;9f2f
	ld a,(0ea13h)		;9f30   ; 0xEA13 disparo de un mago: X
	rra			;9f33
	rra			;9f34
	rra			;9f35
	and 01fh		;9f36
	add a,l			;9f38
	cp 080h		;9f39   ; ¿pasa del borde?
	jr c,disparo_muro_b		;9f3b   ; disparo_muro_b: La casilla de debajo
	sub 080h		;9f3d   ; da la vuelta: 128 casillas de ancho
disparo_muro_b:		; La casilla de debajo
	ld c,a			;9f3f
	ld l,000h		;9f40
	ld b,l			;9f42
	srl h		;9f43   ; HL un bit a la derecha...
	rr l		;9f45
	add hl,bc			;9f47
	ld bc,0c000h		;9f48
	add hl,bc			;9f4b
	ld a,(hl)			;9f4c
	or a			;9f4d   ; 0: macizo
	jp nz,disparo_pinta		;9f4e   ; disparo_pinta: Su sprite, el 31
disparo_fuera:		; Se acaba
	xor a			;9f51
	ld (0ea15h),a		;9f52   ; 0xEA15 disparo en marcha
	ld a,0d2h		;9f55
	ld (0ea12h),a		;9f57   ; 0xEA12 disparo de un mago: Y
	jp disparo_pinta		;9f5a   ; disparo_pinta: Su sprite, el 31
disparo_da:		; Le da a Gil: segun de quien sea
	xor a			;9f5d
	ld (0ea15h),a		;9f5e   ; 0xEA15 disparo en marcha
	ld a,0d2h		;9f61
	ld (0ea12h),a		;9f63   ; 0xEA12 disparo de un mago: Y
	ld a,(0ea17h)		;9f66   ; 0xEA17 disparo: de quien
	cp 00fh		;9f69   ; Mage
	jr z,da_mage		;9f6b   ; da_mage: 10 de vida
	cp 008h		;9f6d   ; Sorcerer
	jr z,da_sorcerer		;9f6f   ; da_sorcerer: 10 y veneno
	cp 005h		;9f71   ; Druid
	jr z,da_druid		;9f73   ; da_druid: 10, y le quita los escudos y no le deja poner otros
	cp 006h		;9f75   ; Wizard
	jr z,da_wizard		;9f77   ; da_wizard: 10 y paralisis
	cp 002h		;9f79   ; Hyper Mage
	jr z,da_hyper_mage		;9f7b   ; da_hyper_mage: 50 menos de vida maxima
	cp 007h		;9f7d   ; Hyper Sorcerer
	jr z,da_hyper_sorcerer		;9f7f   ; da_hyper_sorcerer: 50, veneno y paralisis
	cp 004h		;9f81   ; Hyper Druid
	jr z,da_hyper_druid		;9f83   ; da_hyper_druid: 50 y sin escudos
	jp da_hyper_wizard		;9f85   ; da_hyper_wizard: 250
da_mage:		; 10 de vida
	ld de,00010h		;9f88
	call quita_vida		;9f8b   ; quita_vida: Le quita DE
	jp disparo_pinta		;9f8e   ; disparo_pinta: Su sprite, el 31
da_sorcerer:		; 10 y veneno
	ld de,00010h		;9f91
	call quita_vida		;9f94   ; quita_vida: Le quita DE
	ld a,001h		;9f97
	ld (0ea1fh),a		;9f99   ; 0xEA1F Gil envenenado
	jp disparo_pinta		;9f9c   ; disparo_pinta: Su sprite, el 31
da_druid:		; 10, y le quita los escudos y no le deja poner otros
	ld de,00010h		;9f9f
	call quita_vida		;9fa2   ; quita_vida: Le quita DE
	ld a,001h		;9fa5
	ld (0ea23h),a		;9fa7   ; 0xEA23 escudos anulados
	dec a			;9faa
	ld (0ea00h),a		;9fab   ; 0xEA00 Shield
	ld (0ea02h),a		;9fae   ; 0xEA02 Shield Redline
	ld (0ea04h),a		;9fb1   ; 0xEA04 Shield Blueline
	jp disparo_pinta		;9fb4   ; disparo_pinta: Su sprite, el 31
da_wizard:		; 10 y paralisis
	ld de,00010h		;9fb7
	call quita_vida		;9fba   ; quita_vida: Le quita DE
	ld a,001h		;9fbd
	ld (0ea20h),a		;9fbf   ; 0xEA20 Gil paralizado
	jp disparo_pinta		;9fc2   ; disparo_pinta: Su sprite, el 31
da_hyper_mage:		; 50 menos de vida maxima
	ld de,00050h		;9fc5
	call quita_maxima		;9fc8   ; quita_maxima: Le quita DE a la vida maxima de Gil
	jp disparo_pinta		;9fcb   ; disparo_pinta: Su sprite, el 31
da_hyper_sorcerer:		; 50, veneno y paralisis
	ld de,00050h		;9fce
	call quita_vida		;9fd1   ; quita_vida: Le quita DE
	ld a,001h		;9fd4
	ld (0ea1fh),a		;9fd6   ; 0xEA1F Gil envenenado
	ld (0ea20h),a		;9fd9   ; 0xEA20 Gil paralizado
	jp disparo_pinta		;9fdc   ; disparo_pinta: Su sprite, el 31
da_hyper_druid:		; 50 y sin escudos
	ld de,00050h		;9fdf
	call quita_vida		;9fe2   ; quita_vida: Le quita DE
	ld a,001h		;9fe5
	ld (0ea23h),a		;9fe7   ; 0xEA23 escudos anulados
	dec a			;9fea
	ld (0ea00h),a		;9feb   ; 0xEA00 Shield
	ld (0ea02h),a		;9fee   ; 0xEA02 Shield Redline
	ld (0ea04h),a		;9ff1   ; 0xEA04 Shield Blueline
	jp disparo_pinta		;9ff4   ; disparo_pinta: Su sprite, el 31
da_hyper_wizard:		; 250
	ld de,00250h		;9ff7
	call quita_vida		;9ffa   ; quita_vida: Le quita DE
disparo_pinta:		; Su sprite, el 31
	ld de,0767ch		;9ffd
	call pon_vram_b1		;a000   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld hl,0ea12h		;a003   ; 0xEA12 disparo de un mago: Y
	outi		;a006
	outi		;a008
	outi		;a00a

; ----------------------------------------------------------------------
; ===== EL MOVIMIENTO DE LOS HECHIZOS =====
; ----------------------------------------------------------------------
mueve_hechizos:		; Los ocho sprites
	ld ix,0e8d1h		;a00c   ; 0xE8D1 los ocho sprites de los hechizos
	ld hl,0e9d1h		;a010   ; 0xE9D1 sprites de los hechizos, para la VRAM
	ld c,008h		;a013
	ld b,c			;a015   ; B sprites; C los que quedan a la vista
mueve_hechizos_a:		; Uno
	ld a,(ix+000h)		;a016   ; +0x00 en marcha
	or a			;a019
	jp nz,mueve_hechizos_b		;a01a   ; mueve_hechizos_b: A la rutina de su hechizo
	inc hl			;a01d
	inc hl			;a01e
	inc hl			;a01f
	inc hl			;a020
	dec c			;a021
	jp m_siguiente		;a022   ; m_siguiente: Su ficha
mueve_hechizos_b:		; A la rutina de su hechizo
	push bc			;a025
	ld a,(ix+005h)		;a026   ; +0x05 hechizo
	add a,a			;a029   ; x2
	defb 0fdh,06fh	;ld iyl,a		;a02a
	defb 0fdh,026h,000h	;ld iyh,000h		;a02c
	ld de,0a4f1h		;a02f
	add iy,de		;a032
	ld e,(iy+000h)		;a034   ; +0x00 vive
	ld d,(iy+001h)		;a037   ; +0x01 X, en casillas (0 a 127)
	push de			;a03a
	pop iy		;a03b
	jp (iy)		;a03d   ; vuelve por 0xA42D
m_fire_ball:		; Anda, con dos dibujos
	call hechizo_anda		;a03f   ; hechizo_anda: 2 puntos en su rumbo
	jp c,m_vuelve		;a042   ; m_vuelve: El siguiente
	ld a,(0e7bch)		;a045   ; 0xE7BC cuenta de cuadros
	and 007h		;a048
	jp nz,m_vuelve		;a04a   ; m_vuelve: El siguiente
	ld a,(ix+007h)		;a04d   ; +0x07 paso
	inc a			;a050
	and 001h		;a051
	ld (ix+007h),a		;a053   ; +0x07 paso
	ld e,084h		;a056
	jr z,m_fire_ball_a		;a058   ; m_fire_ball_a: Puesto
	ld e,080h		;a05a
m_fire_ball_a:		; Puesto
	ld (ix+003h),e		;a05c   ; +0x03 dibujo
	jp m_vuelve		;a05f   ; m_vuelve: El siguiente
m_bolt:		; Solo anda
	call hechizo_anda		;a062   ; hechizo_anda: 2 puntos en su rumbo
	jp m_vuelve		;a065   ; m_vuelve: El siguiente
m_disk:		; Anda, con tres dibujos
	call hechizo_anda		;a068   ; hechizo_anda: 2 puntos en su rumbo
	jp c,m_vuelve		;a06b   ; m_vuelve: El siguiente
	ld a,(0e7bch)		;a06e   ; 0xE7BC cuenta de cuadros
	and 007h		;a071
	jp nz,m_vuelve		;a073   ; m_vuelve: El siguiente
	ld a,(ix+007h)		;a076   ; +0x07 paso
	inc a			;a079
	cp 003h		;a07a
	jp c,m_disk_a		;a07c   ; m_disk_a: El que toca
	xor a			;a07f
m_disk_a:		; El que toca
	ld (ix+007h),a		;a080   ; +0x07 paso
	dec a			;a083
	ld e,088h		;a084
	jr z,m_disk_b		;a086   ; m_disk_b: Puesto
	dec a			;a088
	ld e,084h		;a089
	jr z,m_disk_b		;a08b   ; m_disk_b: Puesto
	ld e,080h		;a08d
m_disk_b:		; Puesto
	ld (ix+003h),e		;a08f   ; +0x03 dibujo
	jp m_vuelve		;a092   ; m_vuelve: El siguiente
m_element:		; La llama: anda hasta que se suelta el boton y se queda ardiendo
	ld a,(ix+007h)		;a095   ; +0x07 paso
	or a			;a098
	jr nz,m_element_arde		;a099   ; m_element_arde: Arde en su sitio
	call hechizo_anda		;a09b   ; hechizo_anda: 2 puntos en su rumbo
	jp c,m_vuelve		;a09e   ; m_vuelve: El siguiente
	ld a,(ix+008h)		;a0a1   ; +0x08 cuenta
	inc a			;a0a4
	ld (ix+008h),a		;a0a5   ; +0x08 cuenta
	cp 020h		;a0a8   ; o 32 cuadros
	jr nc,m_element_prende		;a0aa   ; m_element_prende: Se queda
	ld a,(0e9f2h)		;a0ac   ; 0xE9F2 el boton A
	or a			;a0af
	jp z,m_vuelve		;a0b0   ; m_vuelve: El siguiente
	ld a,(0eb80h)		;a0b3   ; 0xEB80 la barra
	or a			;a0b6
	jp z,m_vuelve		;a0b7   ; la barra tambien vale
m_element_prende:		; Se queda
	ld (ix+007h),001h		;a0ba   ; +0x07 paso
	ld (ix+008h),000h		;a0be   ; +0x08 cuenta
	jp m_vuelve		;a0c2   ; m_vuelve: El siguiente
m_element_arde:		; Arde en su sitio
	ld a,(ix+008h)		;a0c5   ; +0x08 cuenta
	inc a			;a0c8
	cp 004h		;a0c9
	jr c,m_element_arde_a		;a0cb   ; m_element_arde_a: Dos dibujos
	xor a			;a0cd
m_element_arde_a:		; Dos dibujos
	ld (ix+008h),a		;a0ce   ; +0x08 cuenta
	srl a		;a0d1
	add a,a			;a0d3   ; x2
	add a,a			;a0d4   ; x4
	add a,a			;a0d5   ; x8: puntos
	add a,084h		;a0d6
	ld e,a			;a0d8
	ld a,(ix+006h)		;a0d9   ; +0x06 que trozo es
	or a			;a0dc
	jr z,m_element_arde_b		;a0dd   ; m_element_arde_b: La otra llama
	ld a,004h		;a0df
m_element_arde_b:		; La otra llama
	add a,e			;a0e1
	ld (ix+003h),a		;a0e2   ; +0x03 dibujo
	ld a,(ix+007h)		;a0e5   ; +0x07 paso
	inc a			;a0e8
	ld (ix+007h),a		;a0e9   ; +0x07 paso
	cp 080h		;a0ec   ; 128 cuadros
	jp c,m_element_fondo		;a0ee   ; m_element_fondo: Si la ventana se mueve, ella con el suelo
	ld (ix+001h),0d8h		;a0f1   ; +0x01 Y
	jp m_element_pon		;a0f5   ; m_element_pon: Puesta
m_element_fondo:		; Si la ventana se mueve, ella con el suelo
	ld a,(0e71ah)		;a0f8   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;a0fb
	jp z,m_element_pon		;a0fc   ; m_element_pon: Puesta
	ld a,(0e9f7h)		;a0ff   ; 0xE9F7 rumbo en que se mueve el fondo
	dec a			;a102
	jr z,m_el_1		;a103   ; m_el_1: Ki sube
	dec a			;a105
	jr z,m_el_2		;a106   ; m_el_2: Arriba y derecha
	dec a			;a108
	jr z,m_el_3		;a109   ; m_el_3: Derecha
	dec a			;a10b
	jr z,m_el_4		;a10c   ; m_el_4: Abajo y derecha
	dec a			;a10e
	jr z,m_el_5		;a10f   ; m_el_5: Abajo
	dec a			;a111
	jr z,m_el_6		;a112   ; m_el_6: Abajo e izquierda
	dec a			;a114
	jr z,m_el_7		;a115   ; m_el_7: Izquierda
	dec a			;a117
	jr z,m_el_8		;a118   ; m_el_8: Arriba e izquierda
	jp m_element_pon		;a11a   ; m_element_pon: Puesta
m_el_1:		; Ki sube
	ld d,008h		;a11d
	ld e,000h		;a11f
	jr m_element_corre		;a121   ; m_element_corre: 8 puntos al contrario
m_el_2:		; Arriba y derecha
	ld d,008h		;a123
	ld e,0f8h		;a125
	jr m_element_corre		;a127   ; m_element_corre: 8 puntos al contrario
m_el_3:		; Derecha
	ld d,000h		;a129
	ld e,0f8h		;a12b
	jr m_element_corre		;a12d   ; m_element_corre: 8 puntos al contrario
m_el_4:		; Abajo y derecha
	ld d,0f8h		;a12f
	ld e,0f8h		;a131
	jr m_element_corre		;a133   ; m_element_corre: 8 puntos al contrario
m_el_5:		; Abajo
	ld d,0f8h		;a135
	ld e,000h		;a137
	jr m_element_corre		;a139   ; m_element_corre: 8 puntos al contrario
m_el_6:		; Abajo e izquierda
	ld d,0f8h		;a13b
	ld e,008h		;a13d
	jr m_element_corre		;a13f   ; m_element_corre: 8 puntos al contrario
m_el_7:		; Izquierda
	ld d,000h		;a141
	ld e,008h		;a143
	jr m_element_corre		;a145   ; m_element_corre: 8 puntos al contrario
m_el_8:		; Arriba e izquierda
	ld d,008h		;a147
	ld e,008h		;a149
m_element_corre:		; 8 puntos al contrario
	ld a,(ix+001h)		;a14b   ; +0x01 Y
	add a,d			;a14e
	ld (ix+001h),a		;a14f   ; +0x01 Y
	ld a,(ix+002h)		;a152   ; +0x02 X
	add a,e			;a155
	ld (ix+002h),a		;a156   ; +0x02 X
m_element_pon:		; Puesta
	ld d,(ix+001h)		;a159   ; +0x01 Y
	ld e,(ix+002h)		;a15c   ; +0x02 X
	call hechizo_pon		;a15f   ; hechizo_pon: A la tabla de sprites, si no se sale
	jp m_vuelve		;a162   ; m_vuelve: El siguiente
m_press:		; La huella del Press: 40 cuadros quieta en el suelo
	ld a,(ix+008h)		;a165   ; +0x08 cuenta
	inc a			;a168
	ld (ix+008h),a		;a169   ; +0x08 cuenta
	cp 028h		;a16c
	jp c,m_press_fondo		;a16e   ; m_press_fondo: Se mueve con el
	ld (ix+001h),0d8h		;a171   ; +0x01 Y
	jp m_press_pon		;a175   ; m_press_pon: Puesta
m_press_fondo:		; Se mueve con el
	ld a,(0e71ah)		;a178   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;a17b
	jp z,m_press_pon		;a17c   ; m_press_pon: Puesta
	ld a,(0e9f7h)		;a17f   ; 0xE9F7 rumbo en que se mueve el fondo
	dec a			;a182
	jr z,m_pr_1		;a183   ; m_pr_1: Ki sube
	dec a			;a185
	jr z,m_pr_2		;a186   ; m_pr_2: Arriba y derecha
	dec a			;a188
	jr z,m_pr_3		;a189   ; m_pr_3: Derecha
	dec a			;a18b
	jr z,m_pr_4		;a18c   ; m_pr_4: Abajo y derecha
	dec a			;a18e
	jr z,m_pr_5		;a18f   ; m_pr_5: Abajo
	dec a			;a191
	jr z,m_pr_6		;a192   ; m_pr_6: Abajo e izquierda
	dec a			;a194
	jr z,m_pr_7		;a195   ; m_pr_7: Izquierda
	dec a			;a197
	jr z,m_pr_8		;a198   ; m_pr_8: Arriba e izquierda
	jp m_press_pon		;a19a   ; m_press_pon: Puesta
m_pr_1:		; Ki sube
	ld d,008h		;a19d
	ld e,000h		;a19f
	jr m_press_corre		;a1a1   ; m_press_corre: 8 puntos al contrario
m_pr_2:		; Arriba y derecha
	ld d,008h		;a1a3
	ld e,0f8h		;a1a5
	jr m_press_corre		;a1a7   ; m_press_corre: 8 puntos al contrario
m_pr_3:		; Derecha
	ld d,000h		;a1a9
	ld e,0f8h		;a1ab
	jr m_press_corre		;a1ad   ; m_press_corre: 8 puntos al contrario
m_pr_4:		; Abajo y derecha
	ld d,0f8h		;a1af
	ld e,0f8h		;a1b1
	jr m_press_corre		;a1b3   ; m_press_corre: 8 puntos al contrario
m_pr_5:		; Abajo
	ld d,0f8h		;a1b5
	ld e,000h		;a1b7
	jr m_press_corre		;a1b9   ; m_press_corre: 8 puntos al contrario
m_pr_6:		; Abajo e izquierda
	ld d,0f8h		;a1bb
	ld e,008h		;a1bd
	jr m_press_corre		;a1bf   ; m_press_corre: 8 puntos al contrario
m_pr_7:		; Izquierda
	ld d,000h		;a1c1
	ld e,008h		;a1c3
	jr m_press_corre		;a1c5   ; m_press_corre: 8 puntos al contrario
m_pr_8:		; Arriba e izquierda
	ld d,008h		;a1c7
	ld e,008h		;a1c9
m_press_corre:		; 8 puntos al contrario
	ld a,(ix+001h)		;a1cb   ; +0x01 Y
	add a,d			;a1ce
	ld (ix+001h),a		;a1cf   ; +0x01 Y
	ld a,(ix+002h)		;a1d2   ; +0x02 X
	add a,e			;a1d5
	ld (ix+002h),a		;a1d6   ; +0x02 X
m_press_pon:		; Puesta
	ld d,(ix+001h)		;a1d9   ; +0x01 Y
	ld e,(ix+002h)		;a1dc   ; +0x02 X
	call hechizo_pon		;a1df   ; hechizo_pon: A la tabla de sprites, si no se sale
	jp m_vuelve		;a1e2   ; m_vuelve: El siguiente
m_cloud:		; La nube: quieta si esta pegada a alguien
	ld a,(ix+00ah)		;a1e5   ; +0x0A cuadros quieto
	dec a			;a1e8
	jp m,m_ice		;a1e9   ; m_ice: El hielo y el humo
	ld (ix+00ah),a		;a1ec   ; +0x0A cuadros quieto
	jp m_cloud_quieta		;a1ef   ; m_cloud_quieta: En su sitio
m_ice:		; El hielo y el humo: crecen a los 16, 32 y 48 cuadros
	ld a,(ix+009h)		;a1f2   ; +0x09 quieto en su sitio
	or a			;a1f5
	jr z,m_ice_anda		;a1f6   ; m_ice_anda: Anda
m_cloud_quieta:		; En su sitio
	ld d,(ix+001h)		;a1f8   ; +0x01 Y
	ld e,(ix+002h)		;a1fb   ; +0x02 X
	call hechizo_pon		;a1fe   ; hechizo_pon: A la tabla de sprites, si no se sale
	jp m_ice_a		;a201   ; m_ice_a: Fuera de la pantalla
m_ice_anda:		; Anda
	call hechizo_anda		;a204   ; hechizo_anda: 2 puntos en su rumbo
m_ice_a:		; Fuera de la pantalla
	jp c,m_vuelve		;a207   ; m_vuelve: El siguiente
	ld a,(ix+008h)		;a20a   ; +0x08 cuenta
	inc a			;a20d   ; 0x10, 0x20 y 0x30
	ld (ix+008h),a		;a20e   ; +0x08 cuenta
	cp 010h		;a211
	jr z,m_ice_crece		;a213   ; m_ice_crece: 16 dibujos mas alla
	cp 020h		;a215
	jr z,m_ice_crece		;a217   ; m_ice_crece: 16 dibujos mas alla
	cp 030h		;a219
	jr z,m_ice_crece		;a21b   ; m_ice_crece: 16 dibujos mas alla
	jr c,m_ice_b		;a21d   ; m_ice_b: Dos dibujos que se alternan
	ld (ix+008h),0e0h		;a21f   ; +0x08 cuenta
	jp m_ice_b		;a223   ; m_ice_b: Dos dibujos que se alternan
m_ice_crece:		; 16 dibujos mas alla
	ld a,(ix+003h)		;a226   ; +0x03 dibujo
	add a,010h		;a229
	ld (ix+003h),a		;a22b   ; +0x03 dibujo
m_ice_b:		; Dos dibujos que se alternan
	ld a,(ix+007h)		;a22e   ; +0x07 paso
	inc a			;a231
	and 001h		;a232
	ld (ix+007h),a		;a234   ; +0x07 paso
	ld a,(ix+003h)		;a237   ; +0x03 dibujo
	ld e,0c0h		;a23a
	jr z,m_ice_c		;a23c   ; m_ice_c: Puesto
	ld e,040h		;a23e
m_ice_c:		; Puesto
	add a,e			;a240
	ld (ix+003h),a		;a241   ; +0x03 dibujo
	jp m_vuelve		;a244   ; m_vuelve: El siguiente
m_explosion:		; La bola anda hasta que se suelta el boton; entonces estalla en cuatro
	ld a,(ix+007h)		;a247   ; +0x07 paso
	or a			;a24a
	jr nz,m_explosion_crece		;a24b   ; m_explosion_crece: Diez cuadros
	call hechizo_anda		;a24d   ; hechizo_anda: 2 puntos en su rumbo
	jp c,m_vuelve		;a250   ; m_vuelve: El siguiente
	ld a,(ix+008h)		;a253   ; +0x08 cuenta
	inc a			;a256
	ld (ix+008h),a		;a257   ; +0x08 cuenta
	cp 028h		;a25a   ; o 40 cuadros
	jr nc,m_explosion_ya		;a25c   ; m_explosion_ya: Cada trozo a su esquina
	ld a,(0e9f2h)		;a25e   ; 0xE9F2 el boton A
	or a			;a261
	jp z,m_vuelve		;a262   ; m_vuelve: El siguiente
	ld a,(0eb80h)		;a265   ; 0xEB80 la barra
	or a			;a268
	jp z,m_vuelve		;a269   ; m_vuelve: El siguiente
m_explosion_ya:		; Cada trozo a su esquina
	ld (ix+007h),001h		;a26c   ; +0x07 paso
	ld (ix+008h),002h		;a270   ; +0x08 cuenta
	ld a,(ix+006h)		;a274   ; +0x06 que trozo es
	ld d,(ix+001h)		;a277   ; +0x01 Y
	ld e,(ix+002h)		;a27a   ; +0x02 X
	dec a			;a27d
	jr z,m_ex_der		;a27e   ; m_ex_der: Arriba a la derecha
	dec a			;a280
	jr z,m_ex_abajo		;a281   ; m_ex_abajo: Abajo a la izquierda
	dec a			;a283
	jr z,m_ex_abajo_der		;a284   ; m_ex_abajo_der: Abajo a la derecha
	ld a,e			;a286
	sub 008h		;a287
	ld (ix+002h),a		;a289   ; +0x02 X
	ld a,d			;a28c
	sub 008h		;a28d
	ld (ix+001h),a		;a28f   ; +0x01 Y
	jp m_vuelve		;a292   ; m_vuelve: El siguiente
m_ex_der:		; Arriba a la derecha
	ld a,e			;a295
	add a,008h		;a296
	ld (ix+002h),a		;a298   ; +0x02 X
	ld a,d			;a29b
	sub 008h		;a29c
	ld (ix+001h),a		;a29e   ; +0x01 Y
	jp m_vuelve		;a2a1   ; m_vuelve: El siguiente
m_ex_abajo:		; Abajo a la izquierda
	ld a,e			;a2a4
	sub 008h		;a2a5
	ld (ix+002h),a		;a2a7   ; +0x02 X
	ld a,d			;a2aa
	add a,008h		;a2ab
	ld (ix+001h),a		;a2ad   ; +0x01 Y
	jp m_vuelve		;a2b0   ; m_vuelve: El siguiente
m_ex_abajo_der:		; Abajo a la derecha
	ld a,e			;a2b3
	add a,008h		;a2b4
	ld (ix+002h),a		;a2b6   ; +0x02 X
	ld a,d			;a2b9
	add a,008h		;a2ba
	ld (ix+001h),a		;a2bc   ; +0x01 Y
	jp m_vuelve		;a2bf   ; m_vuelve: El siguiente
m_explosion_crece:		; Diez cuadros
	ld a,(ix+008h)		;a2c2   ; +0x08 cuenta
	inc a			;a2c5
	ld (ix+008h),a		;a2c6   ; +0x08 cuenta
	cp 00ah		;a2c9
	jr z,m_explosion_fin		;a2cb   ; m_explosion_fin: Se acabo
	srl a		;a2cd
	add a,a			;a2cf   ; x2
	add a,a			;a2d0   ; x4
	add a,a			;a2d1   ; x8
	add a,a			;a2d2   ; x16
	add a,080h		;a2d3
	ld e,a			;a2d5
	ld a,(ix+006h)		;a2d6   ; +0x06 que trozo es
	dec a			;a2d9
	ld d,004h		;a2da
	jr z,m_explosion_a		;a2dc   ; m_explosion_a: El dibujo de su trozo
	dec a			;a2de
	ld d,008h		;a2df
	jr z,m_explosion_a		;a2e1   ; m_explosion_a: El dibujo de su trozo
	dec a			;a2e3
	ld d,00ch		;a2e4
	jr z,m_explosion_a		;a2e6   ; m_explosion_a: El dibujo de su trozo
	ld d,000h		;a2e8
m_explosion_a:		; El dibujo de su trozo
	ld a,d			;a2ea
	add a,e			;a2eb
	ld (ix+003h),a		;a2ec   ; +0x03 dibujo
	jp m_explosion_pon		;a2ef   ; m_explosion_pon: Puesto
m_explosion_fin:		; Se acabo
	ld (ix+001h),0d8h		;a2f2   ; +0x01 Y
m_explosion_pon:		; Puesto
	ld d,(ix+001h)		;a2f6   ; +0x01 Y
	ld e,(ix+002h)		;a2f9   ; +0x02 X
	call hechizo_pon		;a2fc   ; hechizo_pon: A la tabla de sprites, si no se sale
	jp m_vuelve		;a2ff   ; m_vuelve: El siguiente
m_thunder:		; El rayo ocupa los 32 sprites: 40 cuadros de cuatro pantallas
	pop af			;a302   ; no vuelve por donde los demas
	ld a,(ix+007h)		;a303   ; +0x07 paso
	inc a			;a306
	ld (ix+007h),a		;a307   ; +0x07 paso
	cp 028h		;a30a   ; 40
	jr nc,m_thunder_fin		;a30c   ; m_thunder_fin: Repone los colores y los sprites del pie
	ld a,(ix+008h)		;a30e   ; +0x08 cuenta
	inc a			;a311
	cp 004h		;a312
	jr c,m_thunder_a		;a314   ; m_thunder_a: Cuatro dibujos
	xor a			;a316
m_thunder_a:		; Cuatro dibujos
	ld (ix+008h),a		;a317   ; +0x08 cuenta
	ld l,a			;a31a
	ld h,000h		;a31b
	add hl,hl			;a31d   ; x2
	add hl,hl			;a31e   ; x4
	add hl,hl			;a31f   ; x8
	add hl,hl			;a320   ; x16
	add hl,hl			;a321   ; x32
	ld e,l			;a322
	ld d,h			;a323
	add hl,hl			;a324   ; 96 bytes cada uno
	add hl,de			;a325
	ld de,0b950h		;a326
	add hl,de			;a329
	ld de,07600h		;a32a
	call pon_vram_b1		;a32d   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld b,060h		;a330
m_thunder_b:		; Ocho bytes
	outi		;a332
	outi		;a334
	outi		;a336
	outi		;a338
	outi		;a33a
	outi		;a33c
	outi		;a33e
	outi		;a340
	jp nz,m_thunder_b		;a342   ; m_thunder_b: Ocho bytes
	ld a,(0e9f9h)		;a345   ; la primera vez, sus colores
	cp 001h		;a348
	jp nz,m_hay		;a34a   ; m_hay: Hay alguno
	inc a			;a34d
	ld (0e9f9h),a		;a34e   ; 0xE9F9 Thunder Bolt en marcha
	ld de,07400h		;a351
	call pon_vram_b1		;a354   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,025h		;a357
	ld c,002h		;a359
m_thunder_c:		; 384 bytes
	ld b,0c0h		;a35b
m_thunder_d:		; Uno
	out (098h),a		;a35d
	djnz m_thunder_d		;a35f   ; m_thunder_d: Uno
	dec c			;a361
	jr nz,m_thunder_c		;a362   ; m_thunder_c: 384 bytes
	jp m_hay		;a364   ; m_hay: Hay alguno
m_thunder_fin:		; Repone los colores y los sprites del pie
	ld (ix+000h),000h		;a367   ; +0x00 en marcha
	ld de,07400h		;a36b
	call pon_vram_b1		;a36e   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02fh		;a371
	ld b,080h		;a373
m_th_col_a:		; Como en b00:76CE
	out (c),a		;a375
	djnz m_th_col_a		;a377   ; m_th_col_a: Como en b00
	ld l,025h		;a379
	ld h,022h		;a37b
	ld e,004h		;a37d
m_th_col_b:		; Cuatro de dos colores
	ld b,008h		;a37f
m_th_col_c:		; Ocho lineas
	out (c),l		;a381
	djnz m_th_col_c		;a383   ; m_th_col_c: Ocho lineas
	ld b,008h		;a385
m_th_col_d:		; Y otras ocho
	out (c),h		;a387
	djnz m_th_col_d		;a389   ; m_th_col_d: Y otras ocho
	dec e			;a38b
	jp nz,m_th_col_b		;a38c   ; m_th_col_b: Cuatro de dos colores
	ld a,027h		;a38f
	ld b,080h		;a391
m_th_col_e:		; Los del hechizo
	out (c),a		;a393
	djnz m_th_col_e		;a395   ; m_th_col_e: Los del hechizo
	ld a,023h		;a397   ; color 23
	ld b,010h		;a399   ; 16 lineas
m_th_col_f:		; Uno mas
	out (c),a		;a39b
	djnz m_th_col_f		;a39d   ; m_th_col_f: Uno mas
	ld hl,0e72bh		;a39f   ; 0xE72B tabla de sprites del marcador
	ld e,004h		;a3a2
	ld a,040h		;a3a4
	ld d,000h		;a3a6
	ld b,008h		;a3a8
	call fila_de_sprites_b1		;a3aa   ; fila_de_sprites_b1: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,0ach		;a3ad
	ld a,0c4h		;a3af
	ld b,004h		;a3b1
	call fila_de_sprites_b1		;a3b3   ; fila_de_sprites_b1: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,09ch		;a3b6
	ld a,040h		;a3b8
	ld b,008h		;a3ba
	call fila_de_sprites_b1		;a3bc   ; fila_de_sprites_b1: B sprites a la altura E, desde X = A, de 16 en 16
	ld e,0c1h		;a3bf
	ld a,004h		;a3c1
	ld b,001h		;a3c3
	call fila_de_sprites_b1		;a3c5   ; fila_de_sprites_b1: B sprites a la altura E, desde X = A, de 16 en 16
	ld de,07600h		;a3c8
	call pon_vram_b1		;a3cb   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld hl,0e72bh		;a3ce   ; 0xE72B tabla de sprites del marcador
	ld b,054h		;a3d1
	otir		;a3d3
	ld a,0c8h		;a3d5
	ld b,02ch		;a3d7
m_th_col_g:		; 11 sprites fuera de la vista
	out (c),a		;a3d9
	djnz m_th_col_g		;a3db   ; m_th_col_g: 11 sprites fuera de la vista
	xor a			;a3dd
	ld (0e9f9h),a		;a3de   ; 0xE9F9 Thunder Bolt en marcha
	ld c,a			;a3e1
	jp m_a_la_vram		;a3e2   ; m_a_la_vram: Los 8 sprites a la VRAM, si hay alguno

; ----------------------------------------------------------------------
; --- copia de b00:777A ---
; ----------------------------------------------------------------------
fila_de_sprites_b1:		; B sprites a la altura E, desde X = A, de 16 en 16
	ld (hl),e			;a3e5
	inc hl			;a3e6   ; Y
	ld (hl),a			;a3e7
	inc hl			;a3e8   ; X
	ld (hl),d			;a3e9
	inc hl			;a3ea   ; dibujo
	inc hl			;a3eb   ; el cuarto byte no se toca
	add a,010h		;a3ec   ; 16 puntos mas alla
	inc d			;a3ee
	inc d			;a3ef
	inc d			;a3f0
	inc d			;a3f1
	djnz fila_de_sprites_b1		;a3f2   ; fila_de_sprites_b1: B sprites a la altura E, desde X = A, de 16 en 16
	ret			;a3f4
m_escudo:		; El escudo: sus cuatro trozos alrededor de Ki, quietos
	ld a,(ix+006h)		;a3f5   ; +0x06 que trozo es
	dec a			;a3f8
	ld e,058h		;a3f9
	jr z,m_escudo_a		;a3fb   ; m_escudo_a: El dibujo de su trozo
	dec a			;a3fd
	ld e,05ch		;a3fe
	jr z,m_escudo_a		;a400   ; m_escudo_a: El dibujo de su trozo
	dec a			;a402
	ld e,060h		;a403
	jr z,m_escudo_a		;a405   ; m_escudo_a: El dibujo de su trozo
	ld e,054h		;a407
m_escudo_a:		; El dibujo de su trozo
	ld a,(ix+008h)		;a409   ; +0x08 cuenta
	inc a			;a40c
	cp 004h		;a40d
	jr c,m_escudo_b		;a40f   ; m_escudo_b: Dos dibujos que se alternan
	xor a			;a411
m_escudo_b:		; Dos dibujos que se alternan
	ld (ix+008h),a		;a412   ; +0x08 cuenta
	srl a		;a415
	jr c,m_escudo_pon		;a417   ; m_escudo_pon: Puesto
	add a,a			;a419   ; x2
	add a,a			;a41a   ; x4
	add a,a			;a41b   ; x8
	add a,a			;a41c   ; x16
	add a,e			;a41d
	ld (ix+003h),a		;a41e   ; +0x03 dibujo
m_escudo_pon:		; Puesto
	ld d,(ix+001h)		;a421   ; +0x01 Y
	ld e,(ix+002h)		;a424   ; +0x02 X
	call hechizo_pon		;a427   ; hechizo_pon: A la tabla de sprites, si no se sale
	jp m_vuelve		;a42a   ; m_vuelve: El siguiente
m_vuelve:		; El siguiente
	pop bc			;a42d
m_siguiente:		; Su ficha
	ld de,00010h		;a42e
	add ix,de		;a431
	dec b			;a433
	jp nz,mueve_hechizos_a		;a434   ; mueve_hechizos_a: Uno
m_a_la_vram:		; Los 8 sprites a la VRAM, si hay alguno
	ld a,c			;a437
	or a			;a438
	ld (0e9f8h),a		;a439   ; 0xE9F8 hay sprites de hechizos
	jr z,m_fin		;a43c   ; m_fin: Repone el banco
	ld a,001h		;a43e   ; VRAM 0x17654: los sprites 21 a 28
	out (099h),a		;a440
	ld a,08eh		;a442
	out (099h),a		;a444
	ld a,054h		;a446
	out (099h),a		;a448
	ld a,076h		;a44a
	out (099h),a		;a44c
	ld c,098h		;a44e
	ld hl,0e9d1h		;a450   ; 0xE9D1 sprites de los hechizos, para la VRAM
	ld b,020h		;a453
m_a_la_vram_a:		; Ocho bytes
	outi		;a455
	outi		;a457
	outi		;a459
	outi		;a45b
	outi		;a45d
	outi		;a45f
	outi		;a461
	outi		;a463
	jp nz,m_a_la_vram_a		;a465   ; m_a_la_vram_a: Ocho bytes
m_hay:		; Hay alguno
	ld a,001h		;a468
	ld (0e9f8h),a		;a46a   ; 0xE9F8 hay sprites de hechizos
m_fin:		; Repone el banco
	xor a			;a46d   ; banco 0
	ld (067ffh),a		;a46e   ; 0x67FF mapper: ventana 0x4000
	ld a,(0e71ah)		;a471   ; 0xE71A hay cuadro nuevo que ensenar
	or a			;a474
	ret z			;a475
	xor a			;a476
	ld (0e9f7h),a		;a477   ; 0xE9F7 rumbo en que se mueve el fondo
	ret			;a47a
hechizo_anda:		; 2 puntos en su rumbo; acarreo si se ha salido
	ld d,(ix+001h)		;a47b   ; +0x01 Y
	ld e,(ix+002h)		;a47e   ; +0x02 X
	ld a,(ix+004h)		;a481   ; +0x04 rumbo
	dec a			;a484
	jr z,h_anda_1		;a485   ; h_anda_1: Arriba
	dec a			;a487
	jr z,h_anda_2		;a488   ; h_anda_2: Arriba y derecha
	dec a			;a48a
	jr z,h_anda_3		;a48b   ; h_anda_3: Derecha
	dec a			;a48d
	jr z,h_anda_4		;a48e   ; h_anda_4: Abajo y derecha
	dec a			;a490
	jr z,h_anda_5		;a491   ; h_anda_5: Abajo
	dec a			;a493
	jr z,h_anda_6		;a494   ; h_anda_6: Abajo e izquierda
	dec a			;a496
	jr z,h_anda_7		;a497   ; h_anda_7: Izquierda
	dec e			;a499
	dec e			;a49a
	dec d			;a49b
	dec d			;a49c
	jp h_anda_pon		;a49d   ; h_anda_pon: Su sitio nuevo
h_anda_1:		; Arriba
	dec d			;a4a0
	dec d			;a4a1
	jp h_anda_pon		;a4a2   ; h_anda_pon: Su sitio nuevo
h_anda_2:		; Arriba y derecha
	dec d			;a4a5
	dec d			;a4a6
	inc e			;a4a7
	inc e			;a4a8
	jp h_anda_pon		;a4a9   ; h_anda_pon: Su sitio nuevo
h_anda_3:		; Derecha
	inc e			;a4ac
	inc e			;a4ad
	jp h_anda_pon		;a4ae   ; h_anda_pon: Su sitio nuevo
h_anda_4:		; Abajo y derecha
	inc e			;a4b1
	inc e			;a4b2
	inc d			;a4b3
	inc d			;a4b4
	jp h_anda_pon		;a4b5   ; h_anda_pon: Su sitio nuevo
h_anda_5:		; Abajo
	inc d			;a4b8
	inc d			;a4b9
	jp h_anda_pon		;a4ba   ; h_anda_pon: Su sitio nuevo
h_anda_6:		; Abajo e izquierda
	inc d			;a4bd
	inc d			;a4be
	dec e			;a4bf
	dec e			;a4c0
	jp h_anda_pon		;a4c1   ; h_anda_pon: Su sitio nuevo
h_anda_7:		; Izquierda
	dec e			;a4c4
	dec e			;a4c5
h_anda_pon:		; Su sitio nuevo
	ld (ix+001h),d		;a4c6   ; +0x01 Y
	ld (ix+002h),e		;a4c9   ; +0x02 X
hechizo_pon:		; A la tabla de sprites, si no se sale
	ld a,d			;a4cc
	cp 0c0h		;a4cd   ; el pie de la pantalla
	jr c,hechizo_pon_a		;a4cf   ; hechizo_pon_a: Y, X y dibujo
	cp 0efh		;a4d1
	jr c,hechizo_fuera		;a4d3   ; hechizo_fuera: Se sale
hechizo_pon_a:		; Y, X y dibujo
	ld (hl),d			;a4d5
	ld a,e			;a4d6
	or a			;a4d7
	jr z,hechizo_fuera		;a4d8   ; hechizo_fuera: Se sale
	inc hl			;a4da
	ld (hl),e			;a4db
	inc hl			;a4dc
	ld a,(ix+003h)		;a4dd   ; +0x03 dibujo
	ld (hl),a			;a4e0
	inc hl			;a4e1
	inc hl			;a4e2
	or a			;a4e3
	ret			;a4e4
hechizo_fuera:		; Se sale: libre
	ld (hl),0c8h		;a4e5
	ld (ix+000h),000h		;a4e7   ; +0x00 en marcha
	inc hl			;a4eb
	inc hl			;a4ec
	inc hl			;a4ed
	inc hl			;a4ee
	scf			;a4ef
	ret			;a4f0

; ----------------------------------------------------------------------
; DATOS MUEVE_HECHIZOS: La rutina que mueve cada hechizo (64)
;   0xa4f1..0xa571  (128 bytes)
DATA_MUEVE_HECHIZOS:
	defw 0a03fh,0a062h,0a068h,0a095h,0a165h,0a068h,0a1f2h,0a42dh	; a4f1
	defw 0a247h,0a302h,0a1e5h,0a062h,0a42dh,0a42dh,0a3f5h,0a42dh	; a501
	defw 0a42dh,0a42dh,0a3f5h,0a42dh,0a42dh,0a42dh,0a3f5h,0a42dh	; a511
	defw 0a42dh,0a42dh,0a42dh,0a1f2h,0a42dh,0a42dh,0a42dh,0a42dh	; a521
	defw 0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh	; a531
	defw 0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh	; a541
	defw 0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh	; a551
	defw 0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh,0a42dh	; a561

; ======================================================================
; CODIGO 0xa571..0xb3c7  (3670 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LANZAR UN HECHIZO =====
; ----------------------------------------------------------------------
lanza:		; A la rutina del hechizo elegido
	ld a,(0eb7fh)		;a571   ; 0xEB7F marcas puestas
	cp 004h		;a574   ; con cuatro marcas en el suelo, no
	jp nc,sin_efecto		;a576   ; sin_efecto: Fin de todos
	ld a,(0e40eh)		;a579   ; 0xE40E hechizo elegido
	add a,a			;a57c   ; x2
	ld l,a			;a57d
	ld h,000h		;a57e
	ld de,0b4c2h		;a580
	add hl,de			;a583
	ld e,(hl)			;a584
	inc hl			;a585
	ld d,(hl)			;a586
	ex de,hl			;a587
	jp (hl)			;a588   ; salen por hecho
h00_fire_ball:		; Una bola que va en linea recta y mata lo que lleve 1 de vida
	ld a,005h		;a589   ; efecto 0x5
	call pide_efecto		;a58b   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call ficha_libre		;a58e   ; ficha_libre: HL = una ficha de sprite libre
	jp c,sin_efecto		;a591   ; sin_efecto: Fin de todos
	ld e,l			;a594
	ld d,h			;a595
	ld (hl),001h		;a596
	inc hl			;a598
	ld (hl),060h		;a599
	inc hl			;a59b
	ld (hl),078h		;a59c
	inc hl			;a59e
	ld (hl),080h		;a59f
	inc hl			;a5a1
	ld a,(0e42bh)		;a5a2   ; 0xE42B Ki: rumbo
	ld (hl),a			;a5a5
	inc hl			;a5a6
	ld (hl),000h		;a5a7
	inc hl			;a5a9
	ld (hl),000h		;a5aa
	inc hl			;a5ac
	ld (hl),000h		;a5ad
	ex de,hl			;a5af
	ld de,0e8d1h		;a5b0   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a5b3
	sbc hl,de		;a5b4   ; su desplazamiento
	ld de,07550h		;a5b6   ; la tabla de colores de los sprites
	add hl,de			;a5b9   ; su color
	ex de,hl			;a5ba
	call pon_vram_b1		;a5bb   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;a5be   ; color 28
	ld b,010h		;a5c0   ; 16 lineas
h00_fire_ball_A5C2:
	out (098h),a		;a5c2
	djnz h00_fire_ball_A5C2		;a5c4   ; h00_fire_ball_A5C2
	jp sin_efecto		;a5c6   ; sin_efecto: Fin de todos
h01_flying_disk:		; Un disco: quita 10
	ld a,005h		;a5c9   ; efecto 0x5
	call pide_efecto		;a5cb   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call ficha_libre		;a5ce   ; ficha_libre: HL = una ficha de sprite libre
	jp c,sin_efecto		;a5d1   ; sin_efecto: Fin de todos
	ld e,l			;a5d4
	ld d,h			;a5d5
	ld (hl),001h		;a5d6
	inc hl			;a5d8
	ld (hl),060h		;a5d9
	inc hl			;a5db
	ld (hl),078h		;a5dc
	inc hl			;a5de
	ld (hl),080h		;a5df
	inc hl			;a5e1
	ld a,(0e42bh)		;a5e2   ; 0xE42B Ki: rumbo
	ld (hl),a			;a5e5
	inc hl			;a5e6
	ld (hl),001h		;a5e7
	inc hl			;a5e9
	ld (hl),000h		;a5ea
	ex de,hl			;a5ec
	ld de,0e8d1h		;a5ed   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a5f0
	sbc hl,de		;a5f1   ; su desplazamiento
	ld de,07550h		;a5f3   ; la tabla de colores de los sprites
	add hl,de			;a5f6
	ex de,hl			;a5f7
	call pon_vram_b1		;a5f8   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld d,02eh		;a5fb
	ld e,021h		;a5fd
	ld b,008h		;a5ff   ; mitad de un color y mitad de otro
h01_flying_disk_A601:
	out (c),d		;a601
	djnz h01_flying_disk_A601		;a603   ; h01_flying_disk_A601
	ld b,008h		;a605
h01_flying_disk_A607:
	out (c),e		;a607
	djnz h01_flying_disk_A607		;a609   ; h01_flying_disk_A607
	jp sin_efecto		;a60b   ; sin_efecto: Fin de todos
h02_lightning_bolt:		; Un rayo: quita 23
	ld a,005h		;a60e   ; efecto 0x5
	call pide_efecto		;a610   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call ficha_libre		;a613   ; ficha_libre: HL = una ficha de sprite libre
	jp c,sin_efecto		;a616   ; sin_efecto: Fin de todos
	ld e,l			;a619
	ld d,h			;a61a
	ld (hl),001h		;a61b
	inc hl			;a61d
	ld (hl),060h		;a61e
	inc hl			;a620
	ld (hl),078h		;a621
	inc hl			;a623
	ld (hl),080h		;a624
	inc hl			;a626
	ld a,(0e42bh)		;a627   ; 0xE42B Ki: rumbo
	ld (hl),a			;a62a
	inc hl			;a62b
	ld (hl),002h		;a62c
	inc hl			;a62e
	ld (hl),000h		;a62f
	inc hl			;a631
	ld (hl),000h		;a632
	ex de,hl			;a634
	ld de,0e8d1h		;a635   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a638
	sbc hl,de		;a639   ; su desplazamiento
	ld de,07550h		;a63b   ; la tabla de colores de los sprites
	add hl,de			;a63e
	ex de,hl			;a63f
	call pon_vram_b1		;a640   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02fh		;a643   ; color 2f
	ld b,010h		;a645   ; 16 lineas
h02_lightning_bolt_A647:
	out (098h),a		;a647
	djnz h02_lightning_bolt_A647		;a649   ; h02_lightning_bolt_A647
	jp sin_efecto		;a64b   ; sin_efecto: Fin de todos
h03_fire_element:		; Dos llamas: quita 50
	ld a,005h		;a64e   ; efecto 0x5
	call pide_efecto		;a650   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_dos		;a653   ; hay_dos: ¿Quedan dos libres?
	jp c,sin_efecto		;a656   ; sin_efecto: Fin de todos
	call ficha_libre		;a659   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;a65c
	ld d,h			;a65d
	ld (hl),001h		;a65e
	inc hl			;a660
	ld (hl),060h		;a661
	inc hl			;a663
	ld (hl),078h		;a664
	inc hl			;a666
	ld (hl),080h		;a667
	inc hl			;a669
	ld a,(0e42bh)		;a66a   ; 0xE42B Ki: rumbo
	ld (hl),a			;a66d
	inc hl			;a66e
	ld (hl),003h		;a66f
	inc hl			;a671
	ld (hl),000h		;a672
	inc hl			;a674
	ld (hl),000h		;a675
	inc hl			;a677
	ld (hl),000h		;a678
	ex de,hl			;a67a
	ld de,0e8d1h		;a67b   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a67e
	sbc hl,de		;a67f   ; su desplazamiento
	ld de,07550h		;a681   ; la tabla de colores de los sprites
	add hl,de			;a684
	ex de,hl			;a685
	call pon_vram_b1		;a686   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;a689   ; color 28
	ld b,010h		;a68b   ; 16 lineas
h03_fire_element_A68D:
	out (098h),a		;a68d
	djnz h03_fire_element_A68D		;a68f   ; h03_fire_element_A68D
	call ficha_libre		;a691   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;a694
	ld d,h			;a695
	ld (hl),001h		;a696
	inc hl			;a698
	ld (hl),060h		;a699
	inc hl			;a69b
	ld (hl),078h		;a69c
	inc hl			;a69e
	ld (hl),080h		;a69f
	inc hl			;a6a1
	ld a,(0e42bh)		;a6a2   ; 0xE42B Ki: rumbo
	ld (hl),a			;a6a5
	inc hl			;a6a6
	ld (hl),003h		;a6a7
	inc hl			;a6a9
	ld (hl),001h		;a6aa
	inc hl			;a6ac
	ld (hl),000h		;a6ad
	inc hl			;a6af
	ld (hl),000h		;a6b0
	ex de,hl			;a6b2
	ld de,0e8d1h		;a6b3   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a6b6
	sbc hl,de		;a6b7   ; su desplazamiento
	ld de,07550h		;a6b9   ; la tabla de colores de los sprites
	add hl,de			;a6bc
	ex de,hl			;a6bd
	call pon_vram_b1		;a6be   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,025h		;a6c1   ; color 25
	ld b,010h		;a6c3   ; 16 lineas
h03_fire_element_A6C5:
	out (098h),a		;a6c5
	djnz h03_fire_element_A6C5		;a6c7   ; h03_fire_element_A6C5
	jp sin_efecto		;a6c9   ; sin_efecto: Fin de todos
h04_press:		; Aplasta todo vampiro, slime, murcielago, serpiente, Mage y Blue Knight a la vista
	xor a			;a6cc
	ld (0e9f7h),a		;a6cd   ; 0xE9F7 rumbo en que se mueve el fondo
	ld ix,0e466h		;a6d0   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;a6d4   ; los 21
press_a:		; Uno, si esta en la ventana
	push bc			;a6d6
	ld a,(ix+000h)		;a6d7   ; +0x00 vive
	or a			;a6da
	jp z,press_sig		;a6db   ; press_sig: El siguiente enemigo
	ld a,(ix+00fh)		;a6de   ; +0x0F fuera de la ventana
	or a			;a6e1
	jp nz,press_sig		;a6e2   ; press_sig: El siguiente enemigo
	ld a,(ix+00bh)		;a6e5   ; +0x0B clase
	cp 00ah		;a6e8   ; el Dark Green Slime y el Dark Yellow, no
	jp z,press_sig		;a6ea   ; press_sig: El siguiente enemigo
	cp 00bh		;a6ed   ; Dark Yellow Slime
	jp z,press_sig		;a6ef   ; press_sig: El siguiente enemigo
	cp 004h		;a6f2
	jp c,press_vampiro		;a6f4   ; press_vampiro: Un vampiro
	cp 00ch		;a6f7
	jp c,press_slime		;a6f9   ; press_slime: Un slime
	cp 010h		;a6fc
	jp c,press_murcielago		;a6fe   ; press_murcielago: Un murcielago
	cp 014h		;a701
	jp c,press_serpiente		;a703   ; press_serpiente: Una serpiente
	cp 01ch		;a706
	jp z,press_mage		;a708   ; press_mage: El Mage, si se ve
	cp 02ch		;a70b
	jp z,press_blue_knight		;a70d   ; press_blue_knight: Un Blue Knight
	jp press_sig		;a710   ; press_sig: El siguiente enemigo
press_vampiro:		; Un vampiro
	ld (ix+000h),000h		;a713   ; +0x00 vive
	ld e,(ix+012h)		;a717   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;a71a   ; +0x13 experiencia, alto
	ld a,00ah		;a71d
	call gana_experiencia		;a71f   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call hay_dos		;a722   ; hay_dos: ¿Quedan dos libres?
	jp c,press_sig		;a725   ; press_sig: El siguiente enemigo
	call huella		;a728   ; huella: La mitad de la huella que deja uno grande
	jp c,press_sig		;a72b   ; press_sig: El siguiente enemigo
	inc hl			;a72e
	ld (hl),090h		;a72f
	call huella		;a731   ; huella: La mitad de la huella que deja uno grande
	ld a,(hl)			;a734
	add a,010h		;a735
	jr c,press_vampiro_a		;a737   ; press_vampiro_a: La segunda mitad no cabe
	ld (hl),a			;a739
	inc hl			;a73a
	ld (hl),094h		;a73b
	jp press_sig		;a73d   ; press_sig: El siguiente enemigo
press_vampiro_a:		; La segunda mitad no cabe
	dec hl			;a740
	ld (hl),0c8h		;a741
	jp press_sig		;a743   ; press_sig: El siguiente enemigo
huella:		; La mitad de la huella que deja uno grande
	call ficha_libre		;a746   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;a749
	ld d,h			;a74a
	ld (hl),001h		;a74b
	ld bc,(0e706h)		;a74d   ; de casillas del piso a la ventana
	ld a,(ix+002h)		;a751   ; +0x02 Y, en casillas (0 a 63)
	sub b			;a754
	jr nc,huella_a		;a755   ; huella_a: Y
	add a,040h		;a757
huella_a:		; Y
	add a,002h		;a759
	add a,a			;a75b   ; x2
	add a,a			;a75c   ; x4
	add a,a			;a75d   ; x8: puntos
	inc hl			;a75e
	ld (hl),a			;a75f
	ld a,(ix+001h)		;a760   ; +0x01 X, en casillas (0 a 127)
	sub c			;a763
	jr nc,huella_c		;a764   ; huella_c: x 8
	cp 0fch		;a766
	jr c,huella_b		;a768   ; huella_b: X
	xor a			;a76a
	jr huella_c		;a76b   ; huella_c: x 8
huella_b:		; X
	add a,080h		;a76d
huella_c:		; x 8
	add a,a			;a76f   ; x2
	add a,a			;a770   ; x4
	add a,a			;a771   ; x8: puntos
	jr nz,huella_d		;a772   ; huella_d: Nunca 0
	inc a			;a774
huella_d:		; Nunca 0
	inc hl			;a775
	ld (hl),a			;a776
	push hl			;a777
	inc hl			;a778
	inc hl			;a779
	ld (hl),000h		;a77a
	inc hl			;a77c
	ld (hl),004h		;a77d
	inc hl			;a77f
	ld (hl),000h		;a780
	inc hl			;a782
	ld (hl),000h		;a783
	inc hl			;a785
	ld (hl),000h		;a786
	ex de,hl			;a788
	ld de,0e8d1h		;a789   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a78c
	sbc hl,de		;a78d   ; su desplazamiento
	ld de,07550h		;a78f   ; la tabla de colores de los sprites
	add hl,de			;a792
	ex de,hl			;a793
	call pon_vram_b1		;a794   ; su color
	ld a,(ix+00bh)		;a797   ; +0x0B clase
	ld b,023h		;a79a
	dec a			;a79c   ; Light Violet Vampire
	jr z,huella_color		;a79d   ; huella_color: De ese color
	ld b,026h		;a79f
	dec a			;a7a1   ; Orange
	jr z,huella_color		;a7a2   ; huella_color: De ese color
	ld b,02bh		;a7a4
	dec a			;a7a6   ; Green
	jr z,huella_color		;a7a7   ; huella_color: De ese color
	ld b,024h		;a7a9
huella_color:		; De ese color
	ld a,b			;a7ab
	ld b,010h		;a7ac
huella_color_a:		; Una linea
	out (098h),a		;a7ae
	djnz huella_color_a		;a7b0   ; huella_color_a: Una linea
	pop hl			;a7b2
	ret			;a7b3
press_slime:		; Un slime
	ld (ix+000h),000h		;a7b4   ; +0x00 vive
	ld a,00ah		;a7b8
	call gana_experiencia		;a7ba   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call hay_dos		;a7bd   ; hay_dos: ¿Quedan dos libres?
	jp c,press_sig		;a7c0   ; press_sig: El siguiente enemigo
	call huella_slime		;a7c3   ; huella_slime: Lo mismo, con sus colores
	jp c,press_sig		;a7c6   ; press_sig: El siguiente enemigo
	inc hl			;a7c9
	ld (hl),080h		;a7ca
	call huella_slime		;a7cc   ; huella_slime: Lo mismo, con sus colores
	ld a,(hl)			;a7cf
	add a,010h		;a7d0
	jr c,press_slime_a		;a7d2   ; press_slime_a: La segunda mitad no cabe
	ld (hl),a			;a7d4
	inc hl			;a7d5
	ld (hl),084h		;a7d6
	jp press_sig		;a7d8   ; press_sig: El siguiente enemigo
press_slime_a:		; La segunda mitad no cabe
	dec hl			;a7db
	ld (hl),0c8h		;a7dc
	jp press_sig		;a7de   ; press_sig: El siguiente enemigo
huella_slime:		; Lo mismo, con sus colores
	call ficha_libre		;a7e1   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;a7e4
	ld d,h			;a7e5
	ld (hl),001h		;a7e6
	ld bc,(0e706h)		;a7e8   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;a7ec   ; +0x02 Y, en casillas (0 a 63)
	sub b			;a7ef
	jr nc,huella_slime_a		;a7f0   ; huella_slime_a: Y
	add a,040h		;a7f2
huella_slime_a:		; Y
	add a,002h		;a7f4
	add a,a			;a7f6   ; x2
	add a,a			;a7f7   ; x4
	add a,a			;a7f8   ; x8: puntos
	inc hl			;a7f9
	ld (hl),a			;a7fa
	ld a,(ix+001h)		;a7fb   ; +0x01 X, en casillas (0 a 127)
	sub c			;a7fe
	jr nc,huella_slime_c		;a7ff   ; huella_slime_c: x 8
	cp 0fch		;a801
	jr c,huella_slime_b		;a803   ; huella_slime_b: X
	xor a			;a805
	jr huella_slime_c		;a806   ; huella_slime_c: x 8
huella_slime_b:		; X
	add a,080h		;a808
huella_slime_c:		; x 8
	add a,a			;a80a   ; x2
	add a,a			;a80b   ; x4
	add a,a			;a80c   ; x8: puntos
	jr nz,huella_slime_d		;a80d   ; huella_slime_d: Nunca 0
	inc a			;a80f
huella_slime_d:		; Nunca 0
	inc hl			;a810
	ld (hl),a			;a811
	push hl			;a812
	inc hl			;a813
	inc hl			;a814
	ld (hl),000h		;a815
	inc hl			;a817
	ld (hl),004h		;a818
	inc hl			;a81a
	ld (hl),000h		;a81b
	inc hl			;a81d
	ld (hl),000h		;a81e
	inc hl			;a820
	ld (hl),000h		;a821
	ex de,hl			;a823
	ld de,0e8d1h		;a824   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a827
	sbc hl,de		;a828   ; su desplazamiento
	ld de,07550h		;a82a   ; la tabla de colores de los sprites
	add hl,de			;a82d
	ex de,hl			;a82e
	call pon_vram_b1		;a82f   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(ix+00bh)		;a832   ; +0x0B clase
	ld b,026h		;a835
	sub 004h		;a837   ; Green Slime
	jr z,huella_slime_e		;a839   ; huella_slime_e: De ese color
	ld b,02bh		;a83b
	dec a			;a83d
	jr z,huella_slime_e		;a83e   ; huella_slime_e: De ese color
	ld b,028h		;a840
	dec a			;a842
	jr z,huella_slime_e		;a843   ; huella_slime_e: De ese color
	ld b,027h		;a845
	dec a			;a847
	jr z,huella_slime_e		;a848   ; huella_slime_e: De ese color
	ld b,025h		;a84a
	dec a			;a84c
	jr z,huella_slime_e		;a84d   ; huella_slime_e: De ese color
	ld b,024h		;a84f
	dec a			;a851
	jr z,huella_slime_e		;a852   ; huella_slime_e: De ese color
	ld b,025h		;a854
	dec a			;a856
	jr z,huella_slime_e		;a857   ; huella_slime_e: De ese color
	ld b,026h		;a859
huella_slime_e:		; De ese color
	ld a,b			;a85b
	ld b,010h		;a85c
huella_slime_f:		; Una linea
	out (098h),a		;a85e
	djnz huella_slime_f		;a860   ; huella_slime_f: Una linea
	pop hl			;a862
	ret			;a863
press_murcielago:		; Un murcielago: un solo sprite
	ld (ix+000h),000h		;a864   ; +0x00 vive
	ld a,00ah		;a868
	call gana_experiencia		;a86a   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call ficha_libre		;a86d   ; ficha_libre: HL = una ficha de sprite libre
	jp c,press_sig		;a870   ; press_sig: El siguiente enemigo
	ld e,l			;a873
	ld d,h			;a874
	ld (hl),001h		;a875
	ld bc,(0e706h)		;a877   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;a87b   ; +0x02 Y, en casillas (0 a 63)
	sub b			;a87e
	jr nc,press_mur_a		;a87f   ; press_mur_a: Y
	add a,040h		;a881
press_mur_a:		; Y
	add a,002h		;a883
	add a,a			;a885   ; x2
	add a,a			;a886   ; x4
	add a,a			;a887   ; x8: puntos
	inc hl			;a888
	ld (hl),a			;a889
	ld a,(ix+001h)		;a88a   ; +0x01 X, en casillas (0 a 127)
	sub c			;a88d
	jr nc,press_mur_c		;a88e   ; press_mur_c: x 8
	cp 0fch		;a890
	jr c,press_mur_b		;a892   ; press_mur_b: X
	xor a			;a894
	jr press_mur_c		;a895   ; press_mur_c: x 8
press_mur_b:		; X
	add a,080h		;a897
press_mur_c:		; x 8
	add a,a			;a899   ; x2
	add a,a			;a89a   ; x4
	add a,a			;a89b   ; x8: puntos
	jr z,press_mur_d		;a89c   ; press_mur_d: Su ficha
	inc a			;a89e
press_mur_d:		; Su ficha
	inc hl			;a89f
	ld (hl),a			;a8a0
	inc hl			;a8a1
	ld (hl),0a4h		;a8a2
	inc hl			;a8a4
	ld (hl),000h		;a8a5
	inc hl			;a8a7
	ld (hl),004h		;a8a8
	inc hl			;a8aa
	ld (hl),000h		;a8ab
	inc hl			;a8ad
	ld (hl),000h		;a8ae
	inc hl			;a8b0
	ld (hl),000h		;a8b1
	ex de,hl			;a8b3
	ld de,0e8d1h		;a8b4   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a8b7
	sbc hl,de		;a8b8   ; su desplazamiento
	ld de,07550h		;a8ba   ; la tabla de colores de los sprites
	add hl,de			;a8bd
	ex de,hl			;a8be
	call pon_vram_b1		;a8bf   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(ix+00bh)		;a8c2   ; +0x0B clase
	ld b,024h		;a8c5
	sub 00ch		;a8c7   ; Light Violet Bat
	jr z,press_mur_e		;a8c9   ; press_mur_e: De ese color
	ld b,023h		;a8cb
	dec a			;a8cd
	jr z,press_mur_e		;a8ce   ; press_mur_e: De ese color
	ld b,027h		;a8d0
	dec a			;a8d2
	jr z,press_mur_e		;a8d3   ; press_mur_e: De ese color
	ld b,02bh		;a8d5
press_mur_e:		; De ese color
	ld a,b			;a8d7
	ld b,010h		;a8d8
press_mur_f:		; Una linea
	out (098h),a		;a8da
	djnz press_mur_f		;a8dc   ; press_mur_f: Una linea
	jp press_sig		;a8de   ; press_sig: El siguiente enemigo
press_serpiente:		; Una serpiente: otro
	ld (ix+000h),000h		;a8e1   ; +0x00 vive
	ld a,00ah		;a8e5
	call gana_experiencia		;a8e7   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call ficha_libre		;a8ea   ; ficha_libre: HL = una ficha de sprite libre
	jp c,press_sig		;a8ed   ; press_sig: El siguiente enemigo
	ld e,l			;a8f0
	ld d,h			;a8f1
	ld (hl),001h		;a8f2
	ld bc,(0e706h)		;a8f4   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;a8f8   ; +0x02 Y, en casillas (0 a 63)
	sub b			;a8fb
	jr nc,press_ser_a		;a8fc   ; press_ser_a: Y
	add a,040h		;a8fe
press_ser_a:		; Y
	add a,002h		;a900
	add a,a			;a902   ; x2
	add a,a			;a903   ; x4
	add a,a			;a904   ; x8: puntos
	inc hl			;a905
	ld (hl),a			;a906
	ld a,(ix+001h)		;a907   ; +0x01 X, en casillas (0 a 127)
	sub c			;a90a
	jr nc,press_ser_c		;a90b   ; press_ser_c: x 8
	cp 0fch		;a90d
	jr c,press_ser_b		;a90f   ; press_ser_b: X
	xor a			;a911
	jr press_ser_c		;a912   ; press_ser_c: x 8
press_ser_b:		; X
	add a,080h		;a914
press_ser_c:		; x 8
	add a,a			;a916   ; x2
	add a,a			;a917   ; x4
	add a,a			;a918   ; x8: puntos
	jr nz,press_ser_d		;a919   ; press_ser_d: Su ficha
	inc a			;a91b
press_ser_d:		; Su ficha
	inc hl			;a91c
	ld (hl),a			;a91d
	inc hl			;a91e
	ld (hl),0a0h		;a91f
	inc hl			;a921
	ld (hl),000h		;a922
	inc hl			;a924
	ld (hl),004h		;a925
	inc hl			;a927
	ld (hl),000h		;a928
	inc hl			;a92a
	ld (hl),000h		;a92b
	inc hl			;a92d
	ld (hl),000h		;a92e
	ex de,hl			;a930
	ld de,0e8d1h		;a931   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a934
	sbc hl,de		;a935   ; su desplazamiento
	ld de,07550h		;a937   ; la tabla de colores de los sprites
	add hl,de			;a93a
	ex de,hl			;a93b
	call pon_vram_b1		;a93c   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(ix+00bh)		;a93f   ; +0x0B clase
	ld b,026h		;a942
	sub 010h		;a944   ; Green Sneak
	jr z,press_ser_e		;a946   ; press_ser_e: De ese color
	ld b,027h		;a948
	dec a			;a94a
	jr z,press_ser_e		;a94b   ; press_ser_e: De ese color
	ld b,023h		;a94d
	dec a			;a94f
	jr z,press_ser_e		;a950   ; press_ser_e: De ese color
	ld b,02bh		;a952
press_ser_e:		; De ese color
	ld a,b			;a954
	ld b,010h		;a955
press_ser_f:		; Una linea
	out (098h),a		;a957
	djnz press_ser_f		;a959   ; press_ser_f: Una linea
	jp press_sig		;a95b   ; press_sig: El siguiente enemigo
press_mage:		; El Mage, si se ve
	ld a,(ix+007h)		;a95e   ; +0x07 estado
	or a			;a961
	jp z,press_sig		;a962   ; press_sig: El siguiente enemigo
	ld (ix+000h),000h		;a965   ; +0x00 vive
	ld a,00ah		;a969
	call gana_experiencia		;a96b   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call hay_dos		;a96e   ; hay_dos: ¿Quedan dos libres?
	jp c,press_sig		;a971   ; press_sig: El siguiente enemigo
	call huella_mage		;a974   ; huella_mage: Como la del vampiro
	jp c,press_sig		;a977   ; press_sig: El siguiente enemigo
	inc hl			;a97a
	ld (hl),088h		;a97b
	call huella_mage		;a97d   ; huella_mage: Como la del vampiro
	ld a,(hl)			;a980
	add a,010h		;a981
	jr c,press_mage_a		;a983   ; press_mage_a: La segunda mitad no cabe
	ld (hl),a			;a985
	inc hl			;a986
	ld (hl),08ch		;a987
	jp press_sig		;a989   ; press_sig: El siguiente enemigo
press_mage_a:		; La segunda mitad no cabe
	dec hl			;a98c
	ld (hl),0c8h		;a98d
	jp press_sig		;a98f   ; press_sig: El siguiente enemigo
huella_mage:		; Como la del vampiro
	call ficha_libre		;a992   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;a995
	ld d,h			;a996
	ld (hl),001h		;a997
	ld bc,(0e706h)		;a999   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;a99d   ; +0x02 Y, en casillas (0 a 63)
	sub b			;a9a0
	jr nc,huella_mage_a		;a9a1   ; huella_mage_a: Y
	add a,040h		;a9a3
huella_mage_a:		; Y
	add a,002h		;a9a5
	add a,a			;a9a7   ; x2
	add a,a			;a9a8   ; x4
	add a,a			;a9a9   ; x8: puntos
	inc hl			;a9aa
	ld (hl),a			;a9ab
	ld a,(ix+001h)		;a9ac   ; +0x01 X, en casillas (0 a 127)
	sub c			;a9af
	jr nc,huella_mage_c		;a9b0   ; huella_mage_c: x 8
	cp 0fch		;a9b2
	jr c,huella_mage_b		;a9b4   ; huella_mage_b: X
	xor a			;a9b6
	jr huella_mage_c		;a9b7   ; huella_mage_c: x 8
huella_mage_b:		; X
	add a,080h		;a9b9
huella_mage_c:		; x 8
	add a,a			;a9bb   ; x2
	add a,a			;a9bc   ; x4
	add a,a			;a9bd   ; x8: puntos
	jr nz,huella_mage_d		;a9be   ; huella_mage_d: Nunca 0
	inc a			;a9c0
huella_mage_d:		; Nunca 0
	inc hl			;a9c1
	ld (hl),a			;a9c2
	push hl			;a9c3
	inc hl			;a9c4
	inc hl			;a9c5
	ld (hl),000h		;a9c6
	inc hl			;a9c8
	ld (hl),004h		;a9c9
	inc hl			;a9cb
	ld (hl),000h		;a9cc
	inc hl			;a9ce
	ld (hl),000h		;a9cf
	inc hl			;a9d1
	ld (hl),000h		;a9d2
	ex de,hl			;a9d4
	ld de,0e8d1h		;a9d5   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;a9d8
	sbc hl,de		;a9d9   ; su desplazamiento
	ld de,07550h		;a9db   ; la tabla de colores de los sprites
	add hl,de			;a9de
	ex de,hl			;a9df
	call pon_vram_b1		;a9e0   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,024h		;a9e3   ; color 24
	ld b,010h		;a9e5   ; 16 lineas
huella_mage_e:		; Una linea
	out (098h),a		;a9e7
	djnz huella_mage_e		;a9e9   ; huella_mage_e: Una linea
	pop hl			;a9eb
	ret			;a9ec
press_blue_knight:		; Un Blue Knight
	ld (ix+000h),000h		;a9ed   ; +0x00 vive
	ld a,00ah		;a9f1
	call gana_experiencia		;a9f3   ; gana_experiencia: Suma DE a la experiencia de Ki y pide el efecto A
	call hay_dos		;a9f6   ; hay_dos: ¿Quedan dos libres?
	jp c,press_sig		;a9f9   ; press_sig: El siguiente enemigo
	xor a			;a9fc
	call huella_bk		;a9fd   ; huella_bk: Como la del vampiro
	jp c,press_sig		;aa00   ; press_sig: El siguiente enemigo
	inc hl			;aa03
	ld (hl),098h		;aa04
	call huella_bk		;aa06   ; huella_bk: Como la del vampiro
	ld a,(hl)			;aa09
	add a,010h		;aa0a
	jr c,press_bk_a		;aa0c   ; press_bk_a: La segunda mitad no cabe
	ld (hl),a			;aa0e
	inc hl			;aa0f
	ld (hl),09ch		;aa10
	jp press_sig		;aa12   ; press_sig: El siguiente enemigo
press_bk_a:		; La segunda mitad no cabe
	dec hl			;aa15
	ld (hl),0c8h		;aa16
	jp press_sig		;aa18   ; press_sig: El siguiente enemigo
huella_bk:		; Como la del vampiro
	call ficha_libre		;aa1b   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;aa1e
	ld d,h			;aa1f
	ld (hl),001h		;aa20
	ld bc,(0e706h)		;aa22   ; 0xE706 ventana: X, en casillas
	ld a,(ix+002h)		;aa26   ; +0x02 Y, en casillas (0 a 63)
	sub b			;aa29
	jr nc,huella_bk_a		;aa2a   ; huella_bk_a: Y
	add a,040h		;aa2c
huella_bk_a:		; Y
	add a,002h		;aa2e
	add a,a			;aa30   ; x2
	add a,a			;aa31   ; x4
	add a,a			;aa32   ; x8: puntos
	inc hl			;aa33
	ld (hl),a			;aa34
	ld a,(ix+001h)		;aa35   ; +0x01 X, en casillas (0 a 127)
	sub c			;aa38
	jr nc,huella_bk_c		;aa39   ; huella_bk_c: x 8
	cp 0fch		;aa3b
	jr c,huella_bk_b		;aa3d   ; huella_bk_b: X
	xor a			;aa3f
	jr huella_bk_c		;aa40   ; huella_bk_c: x 8
huella_bk_b:		; X
	add a,080h		;aa42
huella_bk_c:		; x 8
	add a,a			;aa44   ; x2
	add a,a			;aa45   ; x4
	add a,a			;aa46   ; x8: puntos
	jr nz,huella_bk_d		;aa47   ; huella_bk_d: Nunca 0
	inc a			;aa49
huella_bk_d:		; Nunca 0
	inc hl			;aa4a
	ld (hl),a			;aa4b
	push hl			;aa4c
	inc hl			;aa4d
	inc hl			;aa4e
	ld (hl),000h		;aa4f
	inc hl			;aa51
	ld (hl),004h		;aa52
	inc hl			;aa54
	ld (hl),000h		;aa55
	inc hl			;aa57
	ld (hl),000h		;aa58
	inc hl			;aa5a
	ld (hl),000h		;aa5b
	ex de,hl			;aa5d
	ld de,0e8d1h		;aa5e   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;aa61
	sbc hl,de		;aa62   ; su desplazamiento
	ld de,07550h		;aa64   ; la tabla de colores de los sprites
	add hl,de			;aa67
	ex de,hl			;aa68
	call pon_vram_b1		;aa69   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,027h		;aa6c   ; color 27
	ld b,010h		;aa6e   ; 16 lineas
huella_bk_e:		; Una linea
	out (098h),a		;aa70
	djnz huella_bk_e		;aa72   ; huella_bk_e: Una linea
	pop hl			;aa74
	ret			;aa75
press_sig:		; El siguiente enemigo
	pop bc			;aa76
	ld de,00020h		;aa77
	add ix,de		;aa7a
	dec b			;aa7c
	jp nz,press_a		;aa7d   ; press_a: Uno, si esta en la ventana
	jp sin_efecto		;aa80   ; sin_efecto: Fin de todos
h05_spark:		; Una chispa: quita 150
	ld a,005h		;aa83   ; efecto 0x5
	call pide_efecto		;aa85   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call ficha_libre		;aa88   ; ficha_libre: HL = una ficha de sprite libre
	jp c,sin_efecto		;aa8b   ; sin_efecto: Fin de todos
	ld e,l			;aa8e
	ld d,h			;aa8f
	ld (hl),001h		;aa90
	inc hl			;aa92
	ld (hl),060h		;aa93
	inc hl			;aa95
	ld (hl),078h		;aa96
	inc hl			;aa98
	ld (hl),080h		;aa99
	inc hl			;aa9b
	ld a,(0e42bh)		;aa9c   ; 0xE42B Ki: rumbo
	ld (hl),a			;aa9f
	inc hl			;aaa0
	ld (hl),005h		;aaa1
	inc hl			;aaa3
	ld (hl),000h		;aaa4
	inc hl			;aaa6
	ld (hl),000h		;aaa7
	inc hl			;aaa9
	ld (hl),000h		;aaaa
	ex de,hl			;aaac
	ld de,0e8d1h		;aaad   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;aab0
	sbc hl,de		;aab1   ; su desplazamiento
	ld de,07550h		;aab3   ; la tabla de colores de los sprites
	add hl,de			;aab6
	ex de,hl			;aab7
	call pon_vram_b1		;aab8   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02fh		;aabb   ; color 2f
	ld b,010h		;aabd   ; 16 lineas
h05_spark_AABF:
	out (098h),a		;aabf
	djnz h05_spark_AABF		;aac1   ; h05_spark_AABF
	jp sin_efecto		;aac3   ; sin_efecto: Fin de todos
h06_ice_breath:		; Cuatro trozos delante de Ki; mata de un golpe a los que alcanza
	ld a,005h		;aac6   ; efecto 0x5
	call pide_efecto		;aac8   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_cuatro		;aacb   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;aace   ; sin_efecto: Fin de todos
	call ficha_libre		;aad1   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;aad4
	ld d,h			;aad5
	ld (hl),001h		;aad6
	inc hl			;aad8
	ld (hl),050h		;aad9
	inc hl			;aadb
	ld (hl),070h		;aadc
	inc hl			;aade
	ld (hl),080h		;aadf
	inc hl			;aae1
	ld a,(0e42bh)		;aae2   ; 0xE42B Ki: rumbo
	ld (hl),a			;aae5
	inc hl			;aae6
	ld (hl),006h		;aae7
	inc hl			;aae9
	ld (hl),000h		;aaea
	inc hl			;aaec
	ld (hl),000h		;aaed
	inc hl			;aaef
	ld (hl),000h		;aaf0
	inc hl			;aaf2
	ld (hl),000h		;aaf3
	ex de,hl			;aaf5
	ld de,0e8d1h		;aaf6   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;aaf9
	sbc hl,de		;aafa   ; su desplazamiento
	ld de,07550h		;aafc   ; la tabla de colores de los sprites
	add hl,de			;aaff
	ex de,hl			;ab00
	call pon_vram_b1		;ab01   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,022h		;ab04   ; color 22
	ld b,010h		;ab06   ; 16 lineas
h06_ice_breath_AB08:
	out (098h),a		;ab08
	djnz h06_ice_breath_AB08		;ab0a   ; h06_ice_breath_AB08
	call ficha_libre		;ab0c   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ab0f
	ld d,h			;ab10
	ld (hl),001h		;ab11
	inc hl			;ab13
	ld (hl),050h		;ab14
	inc hl			;ab16
	ld (hl),080h		;ab17
	inc hl			;ab19
	ld (hl),084h		;ab1a
	inc hl			;ab1c
	ld a,(0e42bh)		;ab1d   ; 0xE42B Ki: rumbo
	ld (hl),a			;ab20
	inc hl			;ab21
	ld (hl),006h		;ab22
	inc hl			;ab24
	ld (hl),001h		;ab25
	inc hl			;ab27
	ld (hl),000h		;ab28
	inc hl			;ab2a
	ld (hl),000h		;ab2b
	inc hl			;ab2d
	ld (hl),000h		;ab2e
	ex de,hl			;ab30
	ld de,0e8d1h		;ab31   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ab34
	sbc hl,de		;ab35   ; su desplazamiento
	ld de,07550h		;ab37   ; la tabla de colores de los sprites
	add hl,de			;ab3a
	ex de,hl			;ab3b
	call pon_vram_b1		;ab3c   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,022h		;ab3f   ; color 22
	ld b,010h		;ab41   ; 16 lineas
h06_ice_breath_AB43:
	out (098h),a		;ab43
	djnz h06_ice_breath_AB43		;ab45   ; h06_ice_breath_AB43
	call ficha_libre		;ab47   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ab4a
	ld d,h			;ab4b
	ld (hl),001h		;ab4c
	inc hl			;ab4e
	ld (hl),060h		;ab4f
	inc hl			;ab51
	ld (hl),070h		;ab52
	inc hl			;ab54
	ld (hl),088h		;ab55
	inc hl			;ab57
	ld a,(0e42bh)		;ab58   ; 0xE42B Ki: rumbo
	ld (hl),a			;ab5b
	inc hl			;ab5c
	ld (hl),006h		;ab5d
	inc hl			;ab5f
	ld (hl),002h		;ab60
	inc hl			;ab62
	ld (hl),000h		;ab63
	inc hl			;ab65
	ld (hl),000h		;ab66
	inc hl			;ab68
	ld (hl),000h		;ab69
	ex de,hl			;ab6b
	ld de,0e8d1h		;ab6c   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ab6f
	sbc hl,de		;ab70   ; su desplazamiento
	ld de,07550h		;ab72   ; la tabla de colores de los sprites
	add hl,de			;ab75
	ex de,hl			;ab76
	call pon_vram_b1		;ab77   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,022h		;ab7a   ; color 22
	ld b,010h		;ab7c   ; 16 lineas
h06_ice_breath_AB7E:
	out (098h),a		;ab7e
	djnz h06_ice_breath_AB7E		;ab80   ; h06_ice_breath_AB7E
	call ficha_libre		;ab82   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ab85
	ld d,h			;ab86
	ld (hl),001h		;ab87
	inc hl			;ab89
	ld (hl),060h		;ab8a
	inc hl			;ab8c
	ld (hl),080h		;ab8d
	inc hl			;ab8f
	ld (hl),08ch		;ab90
	inc hl			;ab92
	ld a,(0e42bh)		;ab93   ; 0xE42B Ki: rumbo
	ld (hl),a			;ab96
	inc hl			;ab97
	ld (hl),006h		;ab98
	inc hl			;ab9a
	ld (hl),003h		;ab9b
	inc hl			;ab9d
	ld (hl),000h		;ab9e
	inc hl			;aba0
	ld (hl),000h		;aba1
	inc hl			;aba3
	ld (hl),000h		;aba4
	ex de,hl			;aba6
	ld de,0e8d1h		;aba7   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;abaa
	sbc hl,de		;abab   ; su desplazamiento
	ld de,07550h		;abad   ; la tabla de colores de los sprites
	add hl,de			;abb0
	ex de,hl			;abb1
	call pon_vram_b1		;abb2   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,022h		;abb5   ; color 22
	ld b,010h		;abb7   ; 16 lineas
h06_ice_breath_ABB9:
	out (098h),a		;abb9
	djnz h06_ice_breath_ABB9		;abbb   ; h06_ice_breath_ABB9
	jp sin_efecto		;abbd   ; sin_efecto: Fin de todos
h07_heat_body:		; Cuesta 20 de vida de Gil, de la de ahora y de la maxima; con el, tocar a Gil mata
	ld de,00020h		;abc0
	ld hl,(0e453h)		;abc3   ; 0xE453 vida de Gil (BCD, alto)
	ld a,h			;abc6
	sub e			;abc7
	daa			;abc8   ; en BCD
	ld h,a			;abc9
	ld a,l			;abca
	sbc a,d			;abcb
	daa			;abcc   ; en BCD
	ld l,a			;abcd
	jp c,sin_efecto		;abce   ; sin_efecto: Fin de todos
	ld (0e453h),hl		;abd1   ; 0xE453 vida de Gil (BCD, alto)
	ld hl,(0e44eh)		;abd4   ; 0xE44E vida maxima de Gil (BCD)
	ld a,h			;abd7
	sub e			;abd8
	daa			;abd9   ; en BCD
	ld h,a			;abda
	ld a,l			;abdb
	sbc a,d			;abdc
	daa			;abdd   ; en BCD
	ld l,a			;abde
	jp c,sin_efecto		;abdf   ; sin_efecto: Fin de todos
	ld (0e44eh),hl		;abe2   ; 0xE44E vida maxima de Gil (BCD)
	call escribe_vidas		;abe5   ; escribe_vidas: Las dos vidas, al marcador
	ld a,0ffh		;abe8
	ld (0e9fch),a		;abea   ; 0xE9FC Heat Body: destello
	jp sin_efecto		;abed   ; sin_efecto: Fin de todos
h08_fire_explosion:		; Una explosion de cuatro trozos: mata sin mirar la vida
	ld a,005h		;abf0   ; efecto 0x5
	call pide_efecto		;abf2   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_cuatro		;abf5   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;abf8   ; sin_efecto: Fin de todos
	call ficha_libre		;abfb   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;abfe
	ld d,h			;abff
	ld (hl),001h		;ac00
	inc hl			;ac02
	ld (hl),060h		;ac03
	inc hl			;ac05
	ld (hl),078h		;ac06
	inc hl			;ac08
	ld (hl),080h		;ac09
	inc hl			;ac0b
	ld a,(0e42bh)		;ac0c   ; 0xE42B Ki: rumbo
	ld (hl),a			;ac0f
	inc hl			;ac10
	ld (hl),008h		;ac11
	inc hl			;ac13
	ld (hl),000h		;ac14
	inc hl			;ac16
	ld (hl),000h		;ac17
	inc hl			;ac19
	ld (hl),000h		;ac1a
	ex de,hl			;ac1c
	ld de,0e8d1h		;ac1d   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ac20
	sbc hl,de		;ac21   ; su desplazamiento
	ld de,07550h		;ac23   ; la tabla de colores de los sprites
	add hl,de			;ac26
	ex de,hl			;ac27
	call pon_vram_b1		;ac28   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;ac2b   ; color 28
	ld b,010h		;ac2d   ; 16 lineas
h08_fire_explosion_AC2F:
	out (098h),a		;ac2f
	djnz h08_fire_explosion_AC2F		;ac31   ; h08_fire_explosion_AC2F
	call ficha_libre		;ac33   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ac36
	ld d,h			;ac37
	ld (hl),001h		;ac38
	inc hl			;ac3a
	ld (hl),060h		;ac3b
	inc hl			;ac3d
	ld (hl),078h		;ac3e
	inc hl			;ac40
	ld (hl),084h		;ac41
	inc hl			;ac43
	ld a,(0e42bh)		;ac44   ; 0xE42B Ki: rumbo
	ld (hl),a			;ac47
	inc hl			;ac48
	ld (hl),008h		;ac49
	inc hl			;ac4b
	ld (hl),001h		;ac4c
	inc hl			;ac4e
	ld (hl),000h		;ac4f
	inc hl			;ac51
	ld (hl),000h		;ac52
	ex de,hl			;ac54
	ld de,0e8d1h		;ac55   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ac58
	sbc hl,de		;ac59   ; su desplazamiento
	ld de,07550h		;ac5b   ; la tabla de colores de los sprites
	add hl,de			;ac5e
	ex de,hl			;ac5f
	call pon_vram_b1		;ac60   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;ac63   ; color 28
	ld b,010h		;ac65   ; 16 lineas
h08_fire_explosion_AC67:
	out (098h),a		;ac67
	djnz h08_fire_explosion_AC67		;ac69   ; h08_fire_explosion_AC67
	call ficha_libre		;ac6b   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ac6e
	ld d,h			;ac6f
	ld (hl),001h		;ac70
	inc hl			;ac72
	ld (hl),060h		;ac73
	inc hl			;ac75
	ld (hl),078h		;ac76
	inc hl			;ac78
	ld (hl),088h		;ac79
	inc hl			;ac7b
	ld a,(0e42bh)		;ac7c   ; 0xE42B Ki: rumbo
	ld (hl),a			;ac7f
	inc hl			;ac80
	ld (hl),008h		;ac81
	inc hl			;ac83
	ld (hl),002h		;ac84
	inc hl			;ac86
	ld (hl),000h		;ac87
	inc hl			;ac89
	ld (hl),000h		;ac8a
	ex de,hl			;ac8c
	ld de,0e8d1h		;ac8d   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ac90
	sbc hl,de		;ac91   ; su desplazamiento
	ld de,07550h		;ac93   ; la tabla de colores de los sprites
	add hl,de			;ac96
	ex de,hl			;ac97
	call pon_vram_b1		;ac98   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;ac9b   ; color 28
	ld b,010h		;ac9d   ; 16 lineas
h08_fire_explosion_AC9F:
	out (098h),a		;ac9f
	djnz h08_fire_explosion_AC9F		;aca1   ; h08_fire_explosion_AC9F
	call ficha_libre		;aca3   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;aca6
	ld d,h			;aca7
	ld (hl),001h		;aca8
	inc hl			;acaa
	ld (hl),060h		;acab
	inc hl			;acad
	ld (hl),078h		;acae
	inc hl			;acb0
	ld (hl),08ch		;acb1
	inc hl			;acb3
	ld a,(0e42bh)		;acb4   ; 0xE42B Ki: rumbo
	ld (hl),a			;acb7
	inc hl			;acb8
	ld (hl),008h		;acb9
	inc hl			;acbb
	ld (hl),003h		;acbc
	inc hl			;acbe
	ld (hl),000h		;acbf
	inc hl			;acc1
	ld (hl),000h		;acc2
	ex de,hl			;acc4
	ld de,0e8d1h		;acc5   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;acc8
	sbc hl,de		;acc9   ; su desplazamiento
	ld de,07550h		;accb   ; la tabla de colores de los sprites
	add hl,de			;acce
	ex de,hl			;accf
	call pon_vram_b1		;acd0   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,028h		;acd3   ; color 28
	ld b,010h		;acd5   ; 16 lineas
h08_fire_explosion_ACD7:
	out (098h),a		;acd7
	djnz h08_fire_explosion_ACD7		;acd9   ; h08_fire_explosion_ACD7
	jp sin_efecto		;acdb   ; sin_efecto: Fin de todos
h09_thunder_bolt:		; Mata a todo Green, Red y Blue Roper y a los caballeros 0x2C a 0x32 a la vista
	ld a,(0e9f9h)		;acde   ; 0xE9F9 Thunder Bolt en marcha
	or a			;ace1
	jp nz,sin_efecto		;ace2   ; sin_efecto: Fin de todos
	ld a,001h		;ace5
	ld (0e9f9h),a		;ace7   ; 0xE9F9 Thunder Bolt en marcha
	ld a,004h		;acea   ; efecto 0x4
	call pide_efecto		;acec   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_cuatro		;acef   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;acf2   ; sin_efecto: Fin de todos
	call ficha_libre		;acf5   ; ficha_libre: HL = una ficha de sprite libre
	ld (hl),001h		;acf8
	inc hl			;acfa
	ld (hl),0d8h		;acfb
	inc hl			;acfd
	inc hl			;acfe
	inc hl			;acff
	inc hl			;ad00
	ld (hl),009h		;ad01
	inc hl			;ad03
	ld (hl),000h		;ad04
	inc hl			;ad06
	ld (hl),000h		;ad07
	inc hl			;ad09
	ld (hl),000h		;ad0a
	ld ix,0e466h		;ad0c   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;ad10
thunder_a:		; Uno de los 21
	push bc			;ad12
	ld a,(ix+000h)		;ad13   ; +0x00 vive
	or a			;ad16
	jp z,thunder_sig		;ad17   ; thunder_sig: El siguiente
	ld a,(ix+00fh)		;ad1a   ; +0x0F fuera de la ventana
	or a			;ad1d
	jp nz,thunder_sig		;ad1e   ; thunder_sig: El siguiente
	ld a,(ix+00bh)		;ad21   ; +0x0B clase
	cp 033h		;ad24   ; hasta el Golden Mirror Knight
	jr nc,thunder_sig		;ad26   ; thunder_sig: El siguiente
	cp 02ch		;ad28
	jr nc,thunder_mata		;ad2a   ; thunder_mata: Muerto
	cp 027h		;ad2c
	jr nc,thunder_sig		;ad2e   ; thunder_sig: El siguiente
	cp 024h		;ad30   ; y los ropers 0x24 a 0x26
	jr nc,thunder_mata		;ad32   ; thunder_mata: Muerto
	cp 01ch		;ad34
	jr nc,thunder_sig		;ad36   ; thunder_sig: El siguiente
thunder_mata:		; Muerto; la experiencia, sin mirar si es facil
	ld (ix+000h),000h		;ad38   ; +0x00 vive
	ld e,(ix+012h)		;ad3c   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;ad3f   ; +0x13 experiencia, alto
	ld hl,(0e43bh)		;ad42   ; 0xE43B experiencia ganada en el piso
	add hl,de			;ad45
	jr nc,thunder_exp		;ad46   ; thunder_exp: Como mucho 65.535
	ld hl,0ffffh		;ad48
thunder_exp:		; Como mucho 65.535
	ld (0e43bh),hl		;ad4b   ; 0xE43B experiencia ganada en el piso
thunder_sig:		; El siguiente
	ld bc,00020h		;ad4e
	add ix,bc		;ad51
	pop bc			;ad53
	djnz thunder_a		;ad54   ; thunder_a: Uno de los 21
	jp sin_efecto		;ad56   ; sin_efecto: Fin de todos
h0A_killer_cloud:		; Una nube que se pega al que toca y le va quitando 7
	ld a,005h		;ad59   ; efecto 0x5
	call pide_efecto		;ad5b   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_cuatro		;ad5e   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;ad61   ; sin_efecto: Fin de todos
	call ficha_libre		;ad64   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ad67
	ld d,h			;ad68
	ld (hl),001h		;ad69
	inc hl			;ad6b
	ld (hl),050h		;ad6c
	inc hl			;ad6e
	ld (hl),070h		;ad6f
	inc hl			;ad71
	ld (hl),080h		;ad72
	inc hl			;ad74
	ld a,(0e42bh)		;ad75   ; 0xE42B Ki: rumbo
	ld (hl),a			;ad78
	inc hl			;ad79
	ld (hl),00ah		;ad7a
	inc hl			;ad7c
	ld (hl),000h		;ad7d
	inc hl			;ad7f
	ld (hl),000h		;ad80
	inc hl			;ad82
	ld (hl),000h		;ad83
	inc hl			;ad85
	ld (hl),000h		;ad86
	inc hl			;ad88
	ld (hl),000h		;ad89
	inc hl			;ad8b
	ld (hl),a			;ad8c
	ex de,hl			;ad8d
	ld de,0e8d1h		;ad8e   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ad91
	sbc hl,de		;ad92   ; su desplazamiento
	ld de,07550h		;ad94   ; la tabla de colores de los sprites
	add hl,de			;ad97
	ex de,hl			;ad98
	call pon_vram_b1		;ad99   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,021h		;ad9c   ; color 21
	ld b,010h		;ad9e   ; 16 lineas
h0A_killer_cloud_ADA0:
	out (098h),a		;ada0
	djnz h0A_killer_cloud_ADA0		;ada2   ; h0A_killer_cloud_ADA0
	call ficha_libre		;ada4   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ada7
	ld d,h			;ada8
	ld (hl),001h		;ada9
	inc hl			;adab
	ld (hl),050h		;adac
	inc hl			;adae
	ld (hl),080h		;adaf
	inc hl			;adb1
	ld (hl),084h		;adb2
	inc hl			;adb4
	ld a,(0e42bh)		;adb5   ; 0xE42B Ki: rumbo
	ld (hl),a			;adb8
	inc hl			;adb9
	ld (hl),00ah		;adba
	inc hl			;adbc
	ld (hl),001h		;adbd
	inc hl			;adbf
	ld (hl),000h		;adc0
	inc hl			;adc2
	ld (hl),000h		;adc3
	inc hl			;adc5
	ld (hl),000h		;adc6
	inc hl			;adc8
	ld (hl),000h		;adc9
	inc hl			;adcb
	ld (hl),a			;adcc
	ex de,hl			;adcd
	ld de,0e8d1h		;adce   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;add1
	sbc hl,de		;add2   ; su desplazamiento
	ld de,07550h		;add4   ; la tabla de colores de los sprites
	add hl,de			;add7
	ex de,hl			;add8
	call pon_vram_b1		;add9   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,021h		;addc   ; color 21
	ld b,010h		;adde   ; 16 lineas
h0A_killer_cloud_ADE0:
	out (098h),a		;ade0
	djnz h0A_killer_cloud_ADE0		;ade2   ; h0A_killer_cloud_ADE0
	call ficha_libre		;ade4   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ade7
	ld d,h			;ade8
	ld (hl),001h		;ade9
	inc hl			;adeb
	ld (hl),060h		;adec
	inc hl			;adee
	ld (hl),070h		;adef
	inc hl			;adf1
	ld (hl),088h		;adf2
	inc hl			;adf4
	ld a,(0e42bh)		;adf5   ; 0xE42B Ki: rumbo
	ld (hl),a			;adf8
	inc hl			;adf9
	ld (hl),00ah		;adfa
	inc hl			;adfc
	ld (hl),002h		;adfd
	inc hl			;adff
	ld (hl),000h		;ae00
	inc hl			;ae02
	ld (hl),000h		;ae03
	inc hl			;ae05
	ld (hl),000h		;ae06
	inc hl			;ae08
	ld (hl),000h		;ae09
	inc hl			;ae0b
	ld (hl),a			;ae0c
	ex de,hl			;ae0d
	ld de,0e8d1h		;ae0e   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ae11
	sbc hl,de		;ae12   ; su desplazamiento
	ld de,07550h		;ae14   ; la tabla de colores de los sprites
	add hl,de			;ae17
	ex de,hl			;ae18
	call pon_vram_b1		;ae19   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,021h		;ae1c   ; color 21
	ld b,010h		;ae1e   ; 16 lineas
h0A_killer_cloud_AE20:
	out (098h),a		;ae20
	djnz h0A_killer_cloud_AE20		;ae22   ; h0A_killer_cloud_AE20
	call ficha_libre		;ae24   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;ae27
	ld d,h			;ae28
	ld (hl),001h		;ae29
	inc hl			;ae2b
	ld (hl),060h		;ae2c
	inc hl			;ae2e
	ld (hl),080h		;ae2f
	inc hl			;ae31
	ld (hl),08ch		;ae32
	inc hl			;ae34
	ld a,(0e42bh)		;ae35   ; 0xE42B Ki: rumbo
	ld (hl),a			;ae38
	inc hl			;ae39
	ld (hl),00ah		;ae3a
	inc hl			;ae3c
	ld (hl),003h		;ae3d
	inc hl			;ae3f
	ld (hl),000h		;ae40
	inc hl			;ae42
	ld (hl),000h		;ae43
	inc hl			;ae45
	ld (hl),000h		;ae46
	inc hl			;ae48
	ld (hl),000h		;ae49
	inc hl			;ae4b
	ld (hl),a			;ae4c
	ex de,hl			;ae4d
	ld de,0e8d1h		;ae4e   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ae51
	sbc hl,de		;ae52   ; su desplazamiento
	ld de,07550h		;ae54   ; la tabla de colores de los sprites
	add hl,de			;ae57
	ex de,hl			;ae58
	call pon_vram_b1		;ae59   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,021h		;ae5c   ; color 21
	ld b,010h		;ae5e   ; 16 lineas
h0A_killer_cloud_AE60:
	out (098h),a		;ae60
	djnz h0A_killer_cloud_AE60		;ae62   ; h0A_killer_cloud_AE60
	jp sin_efecto		;ae64   ; sin_efecto: Fin de todos
h0B_death_spell:		; Mata al que toca; a Ki le cuesta 1.000 de su MP
	ld a,005h		;ae67   ; efecto 0x5
	call pide_efecto		;ae69   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld de,003e8h		;ae6c
	call gasta_mp		;ae6f   ; gasta_mp: Le quita DE a la MP de Ki
	call ficha_libre		;ae72   ; ficha_libre: HL = una ficha de sprite libre
	jp c,sin_efecto		;ae75   ; sin_efecto: Fin de todos
	ld e,l			;ae78
	ld d,h			;ae79
	ld (hl),001h		;ae7a
	inc hl			;ae7c
	ld (hl),060h		;ae7d
	inc hl			;ae7f
	ld (hl),078h		;ae80
	inc hl			;ae82
	ld (hl),080h		;ae83
	inc hl			;ae85
	ld a,(0e42bh)		;ae86   ; 0xE42B Ki: rumbo
	ld (hl),a			;ae89
	inc hl			;ae8a
	ld (hl),00bh		;ae8b
	inc hl			;ae8d
	ld (hl),000h		;ae8e
	ex de,hl			;ae90
	ld de,0e8d1h		;ae91   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;ae94
	sbc hl,de		;ae95   ; su desplazamiento
	ld de,07550h		;ae97   ; la tabla de colores de los sprites
	add hl,de			;ae9a
	ex de,hl			;ae9b
	call pon_vram_b1		;ae9c   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02fh		;ae9f   ; color 2f
	ld b,010h		;aea1   ; 16 lineas
h0B_death_spell_AEA3:
	out (098h),a		;aea3
	djnz h0B_death_spell_AEA3		;aea5   ; h0B_death_spell_AEA3
	jp sin_efecto		;aea7   ; sin_efecto: Fin de todos
h0E_protection:		; Un escudo alrededor de Ki que aguanta 3
	ld d,000h		;aeaa
	ld hl,00300h		;aeac
	jp escudo_pon		;aeaf   ; escudo_pon: Suma HL al aguante
h12_protection_large:		; El escudo de Ki aguanta 63 mas
	ld d,000h		;aeb2
	ld hl,06300h		;aeb4
	jp escudo_pon		;aeb7   ; escudo_pon: Suma HL al aguante
h16_sword_barrier:		; El escudo de Ki aguanta 512 mas
	ld d,001h		;aeba
	ld hl,01205h		;aebc
escudo_pon:		; Suma HL al aguante; D = 1 si es el de Sword Barrier
	ld a,(0e436h)		;aebf   ; 0xE436 aguante del escudo (BCD bajo)
	add a,h			;aec2
	daa			;aec3   ; en BCD
	ld h,a			;aec4
	ld a,(0e435h)		;aec5   ; 0xE435 aguante del escudo (BCD alto)
	adc a,l			;aec8
	daa			;aec9   ; en BCD
	ld l,a			;aeca
	ld (0e435h),hl		;aecb   ; 0xE435 aguante del escudo (BCD alto)
	bit 0,d		;aece
	jr nz,escudo_dibujo		;aed0   ; escudo_dibujo: Si no lo tenia ya, sus cuatro sprites
	ld a,l			;aed2
	ld l,h			;aed3
	ld h,a			;aed4
	ld de,00200h		;aed5   ; con 200 o mas, se queda en 500
	or a			;aed8   ; sin acarreo
	sbc hl,de		;aed9
	jr c,escudo_dibujo		;aedb   ; escudo_dibujo: Si no lo tenia ya, sus cuatro sprites
	ld hl,00005h		;aedd
	ld (0e435h),hl		;aee0   ; 0xE435 aguante del escudo (BCD alto)
escudo_dibujo:		; Si no lo tenia ya, sus cuatro sprites
	ld a,(0e9fah)		;aee3   ; 0xE9FA escudo en marcha
	or a			;aee6
	jp nz,sin_efecto		;aee7   ; sin_efecto: Fin de todos
	call hay_cuatro		;aeea   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;aeed   ; sin_efecto: Fin de todos
	ld a,001h		;aef0
	ld (0e9fah),a		;aef2   ; 0xE9FA escudo en marcha
	call ficha_libre		;aef5   ; ficha_libre: HL = una ficha de sprite libre
	ld (0e437h),hl		;aef8   ; 0xE437 ficha del escudo
	ld e,l			;aefb
	ld d,h			;aefc
	ld (hl),001h		;aefd   ; cuatro trozos, encima de Ki
	inc hl			;aeff
	ld (hl),052h		;af00
	inc hl			;af02
	ld (hl),070h		;af03
	inc hl			;af05
	ld (hl),054h		;af06
	inc hl			;af08
	ld a,(0e42bh)		;af09   ; 0xE42B Ki: rumbo
	ld (hl),a			;af0c
	inc hl			;af0d
	ld (hl),00eh		;af0e
	inc hl			;af10
	ld (hl),000h		;af11
	inc hl			;af13
	ld (hl),000h		;af14
	inc hl			;af16
	ld (hl),000h		;af17
	ex de,hl			;af19
	ld de,0e8d1h		;af1a   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;af1d
	sbc hl,de		;af1e   ; su desplazamiento
	ld de,07550h		;af20   ; la tabla de colores de los sprites
	add hl,de			;af23
	ex de,hl			;af24
	call pon_vram_b1		;af25   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(0e435h)		;af28   ; 0xE435 aguante del escudo (BCD alto)
	or a			;af2b
	ld a,027h		;af2c
	jr nz,escudo_color_1		;af2e   ; escudo_color_1: Azul, o rojo si aguanta menos de 100
	ld a,025h		;af30   ; color 25
escudo_color_1:		; Azul, o rojo si aguanta menos de 100
	ld b,010h		;af32   ; 16 lineas
escudo_color_1_AF34:
	out (098h),a		;af34
	djnz escudo_color_1_AF34		;af36   ; escudo_color_1_AF34
	call ficha_libre		;af38   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;af3b
	ld d,h			;af3c
	ld (hl),001h		;af3d
	inc hl			;af3f
	ld (hl),052h		;af40
	inc hl			;af42
	ld (hl),080h		;af43
	inc hl			;af45
	ld (hl),058h		;af46
	inc hl			;af48
	ld a,(0e42bh)		;af49   ; 0xE42B Ki: rumbo
	ld (hl),a			;af4c
	inc hl			;af4d
	ld (hl),00eh		;af4e
	inc hl			;af50
	ld (hl),001h		;af51
	inc hl			;af53
	ld (hl),000h		;af54
	inc hl			;af56
	ld (hl),000h		;af57
	ex de,hl			;af59
	ld de,0e8d1h		;af5a   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;af5d
	sbc hl,de		;af5e   ; su desplazamiento
	ld de,07550h		;af60   ; la tabla de colores de los sprites
	add hl,de			;af63
	ex de,hl			;af64
	call pon_vram_b1		;af65   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(0e435h)		;af68   ; 0xE435 aguante del escudo (BCD alto)
	or a			;af6b
	ld a,027h		;af6c
	jr nz,escudo_color_2		;af6e   ; escudo_color_2: Lo mismo
	ld a,025h		;af70   ; color 25
escudo_color_2:		; Lo mismo
	ld b,010h		;af72   ; 16 lineas
escudo_color_2_AF74:
	out (098h),a		;af74
	djnz escudo_color_2_AF74		;af76   ; escudo_color_2_AF74
	call ficha_libre		;af78   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;af7b
	ld d,h			;af7c
	ld (hl),001h		;af7d
	inc hl			;af7f
	ld (hl),062h		;af80
	inc hl			;af82
	ld (hl),070h		;af83
	inc hl			;af85
	ld (hl),05ch		;af86
	inc hl			;af88
	ld a,(0e42bh)		;af89   ; 0xE42B Ki: rumbo
	ld (hl),a			;af8c
	inc hl			;af8d
	ld (hl),00eh		;af8e
	inc hl			;af90
	ld (hl),002h		;af91
	inc hl			;af93
	ld (hl),000h		;af94
	inc hl			;af96
	ld (hl),000h		;af97
	ex de,hl			;af99
	ld de,0e8d1h		;af9a   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;af9d
	sbc hl,de		;af9e   ; su desplazamiento
	ld de,07550h		;afa0   ; la tabla de colores de los sprites
	add hl,de			;afa3
	ex de,hl			;afa4
	call pon_vram_b1		;afa5   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(0e435h)		;afa8   ; 0xE435 aguante del escudo (BCD alto)
	or a			;afab
	ld a,027h		;afac
	jr nz,escudo_color_3		;afae   ; escudo_color_3: Lo mismo
	ld a,025h		;afb0   ; color 25
escudo_color_3:		; Lo mismo
	ld b,010h		;afb2   ; 16 lineas
escudo_color_3_AFB4:
	out (098h),a		;afb4
	djnz escudo_color_3_AFB4		;afb6   ; escudo_color_3_AFB4
	call ficha_libre		;afb8   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;afbb
	ld d,h			;afbc
	ld (hl),001h		;afbd
	inc hl			;afbf
	ld (hl),062h		;afc0
	inc hl			;afc2
	ld (hl),080h		;afc3
	inc hl			;afc5
	ld (hl),060h		;afc6
	inc hl			;afc8
	ld a,(0e42bh)		;afc9   ; 0xE42B Ki: rumbo
	ld (hl),a			;afcc
	inc hl			;afcd
	ld (hl),00eh		;afce
	inc hl			;afd0
	ld (hl),003h		;afd1
	inc hl			;afd3
	ld (hl),000h		;afd4
	inc hl			;afd6
	ld (hl),000h		;afd7
	ex de,hl			;afd9
	ld de,0e8d1h		;afda   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;afdd
	sbc hl,de		;afde   ; su desplazamiento
	ld de,07550h		;afe0   ; la tabla de colores de los sprites
	add hl,de			;afe3
	ex de,hl			;afe4
	call pon_vram_b1		;afe5   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,(0e435h)		;afe8   ; 0xE435 aguante del escudo (BCD alto)
	or a			;afeb
	ld a,027h		;afec
	jr nz,escudo_color_4		;afee   ; escudo_color_4: Lo mismo
	ld a,025h		;aff0   ; color 25
escudo_color_4:		; Lo mismo
	ld b,010h		;aff2   ; 16 lineas
escudo_color_4_AFF4:
	out (098h),a		;aff4
	djnz escudo_color_4_AFF4		;aff6   ; escudo_color_4_AFF4
	jp sin_efecto		;aff8   ; sin_efecto: Fin de todos
h0C_big_burn:		; Mata a casi todo lo que esta a la vista; a Ki le cuesta 3.000 de su MP
	ld a,004h		;affb   ; efecto 0x4
	call pide_efecto		;affd   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	ld de,00bb8h		;b000   ; 3.000
	call gasta_mp		;b003   ; gasta_mp: Le quita DE a la MP de Ki
	ld ix,0e466h		;b006   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld b,015h		;b00a
big_burn_a:		; Uno de los 21
	push bc			;b00c
	ld a,(ix+000h)		;b00d   ; +0x00 vive
	jp z,big_burn_sig		;b010   ; big_burn_sig: El siguiente
	ld a,(ix+00fh)		;b013   ; +0x0F fuera de la ventana
	or a			;b016
	jp nz,big_burn_sig		;b017   ; big_burn_sig: El siguiente
	ld a,(ix+00bh)		;b01a   ; +0x0B clase
	cp 03dh		;b01d   ; Land Archin
	jr z,big_burn_mata		;b01f   ; big_burn_mata: Muerto
	cp 03bh		;b021   ; Red Will 'O' Wisp
	jr z,big_burn_mata		;b023   ; big_burn_mata: Muerto
	cp 039h		;b025   ; de 0x39 en adelante, no
	jr nc,big_burn_sig		;b027   ; big_burn_sig: El siguiente
	cp 02ch		;b029   ; caballeros
	jr nc,big_burn_mata		;b02b   ; big_burn_mata: Muerto
	cp 027h		;b02d   ; Yellow Roper en adelante, no
	jr nc,big_burn_sig		;b02f   ; big_burn_sig: El siguiente
	cp 024h		;b031   ; ropers
	jr nc,big_burn_mata		;b033   ; big_burn_mata: Muerto
	cp 01ch		;b035   ; magos, no
	jr nc,big_burn_sig		;b037   ; big_burn_sig: El siguiente
big_burn_mata:		; Muerto
	ld (ix+000h),000h		;b039   ; +0x00 vive
	ld e,(ix+012h)		;b03d   ; +0x12 experiencia, bajo
	ld d,(ix+013h)		;b040   ; +0x13 experiencia, alto
	ld hl,(0e43bh)		;b043   ; 0xE43B experiencia ganada en el piso
	add hl,de			;b046
	jr nc,big_burn_exp		;b047   ; big_burn_exp: Como mucho 65.535
	ld hl,0ffffh		;b049
big_burn_exp:		; Como mucho 65.535
	ld (0e43bh),hl		;b04c   ; 0xE43B experiencia ganada en el piso
big_burn_sig:		; El siguiente
	ld bc,00020h		;b04f
	add ix,bc		;b052
	pop bc			;b054
	dec b			;b055
	jp nz,big_burn_a		;b056   ; big_burn_a: Uno de los 21
	ld a,00ah		;b059   ; diez destellos
	ld (0e9fbh),a		;b05b   ; 0xE9FB Big Burn: destello
	jp sin_efecto		;b05e   ; sin_efecto: Fin de todos
h0D_shield:		; Gil pierde 6 por golpe como mucho, y no 12
	ld a,(0ea23h)		;b061   ; con los escudos anulados, no
	or a			;b064
	jp nz,sin_efecto		;b065   ; sin_efecto: Fin de todos
	ld a,001h		;b068
	ld (0ea00h),a		;b06a   ; 0xEA00 Shield
	jp sin_efecto		;b06d   ; sin_efecto: Fin de todos
h10_reflect_spell_i:		; La espada devuelve los disparos si Gil mira hacia ellos
	ld a,001h		;b070
	ld (0ea01h),a		;b072   ; 0xEA01 Reflect Spell I
	jp sin_efecto		;b075   ; sin_efecto: Fin de todos
h11_shield_redline:		; 4 por golpe como mucho
	ld a,(0ea23h)		;b078   ; 0xEA23 escudos anulados
	or a			;b07b
	jp nz,sin_efecto		;b07c   ; sin_efecto: Fin de todos
	ld a,001h		;b07f
	ld (0ea02h),a		;b081   ; 0xEA02 Shield Redline
	jp sin_efecto		;b084   ; sin_efecto: Fin de todos
h14_reflect_spell_ii:		; Los devuelve mirando casi a cualquier lado
	ld a,001h		;b087
	ld (0ea03h),a		;b089   ; 0xEA03 Reflect Spell II
	jp sin_efecto		;b08c   ; sin_efecto: Fin de todos
h15_shield_blueline:		; 3 por golpe, y el Mage ya no puede
	ld a,(0ea23h)		;b08f   ; 0xEA23 escudos anulados
	or a			;b092
	jp nz,sin_efecto		;b093   ; sin_efecto: Fin de todos
	ld a,001h		;b096
	ld (0ea04h),a		;b098   ; 0xEA04 Shield Blueline
	jp sin_efecto		;b09b   ; sin_efecto: Fin de todos
h17_high_speed:		; Solo los disparos del Hyper Druid y del Hyper Wizard alcanzan a Gil
	ld a,001h		;b09e
	ld (0ea05h),a		;b0a0   ; 0xEA05 High Speed
	jp sin_efecto		;b0a3   ; sin_efecto: Fin de todos
h18_sleep:		; Duerme a slimes y oozes; otra vez, los despierta
	ld a,(0ea06h)		;b0a6   ; 0xEA06 Sleep
	inc a			;b0a9
	and 001h		;b0aa
	ld (0ea06h),a		;b0ac   ; 0xEA06 Sleep
	jp sin_efecto		;b0af   ; sin_efecto: Fin de todos
h1A_silence:		; Solo deshace el Wizard Lock: su marca no la lee nadie
	ld a,001h		;b0b2
	ld (0ea07h),a		;b0b4   ; 0xEA07 Silence: nadie la lee
	xor a			;b0b7
	ld (0ea0ah),a		;b0b8   ; 0xEA0A Wizard Lock
	jp sin_efecto		;b0bb   ; sin_efecto: Fin de todos
h1B_smoke_screen:		; Una nube de humo delante de Ki que marca a los caballeros
	ld a,005h		;b0be   ; efecto 0x5
	call pide_efecto		;b0c0   ; pide_efecto: Efecto A, si no es el que ya esta pedido
	call hay_cuatro		;b0c3   ; hay_cuatro: ¿Quedan cuatro?
	jp c,sin_efecto		;b0c6   ; sin_efecto: Fin de todos
	call ficha_libre		;b0c9   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;b0cc
	ld d,h			;b0cd
	ld (hl),001h		;b0ce
	inc hl			;b0d0
	ld (hl),050h		;b0d1
	inc hl			;b0d3
	ld (hl),070h		;b0d4
	inc hl			;b0d6
	ld (hl),080h		;b0d7
	inc hl			;b0d9
	ld a,(0e42bh)		;b0da   ; 0xE42B Ki: rumbo
	ld (hl),a			;b0dd
	inc hl			;b0de
	ld (hl),01bh		;b0df
	inc hl			;b0e1
	ld (hl),000h		;b0e2
	inc hl			;b0e4
	ld (hl),000h		;b0e5
	inc hl			;b0e7
	ld (hl),000h		;b0e8
	inc hl			;b0ea
	ld (hl),000h		;b0eb
	ex de,hl			;b0ed
	ld de,0e8d1h		;b0ee   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;b0f1
	sbc hl,de		;b0f2   ; su desplazamiento
	ld de,07550h		;b0f4   ; la tabla de colores de los sprites
	add hl,de			;b0f7
	ex de,hl			;b0f8
	call pon_vram_b1		;b0f9   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02dh		;b0fc   ; color 2d
	ld b,010h		;b0fe   ; 16 lineas
h1B_smoke_screen_B100:
	out (098h),a		;b100
	djnz h1B_smoke_screen_B100		;b102   ; h1B_smoke_screen_B100
	call ficha_libre		;b104   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;b107
	ld d,h			;b108
	ld (hl),001h		;b109
	inc hl			;b10b
	ld (hl),050h		;b10c
	inc hl			;b10e
	ld (hl),080h		;b10f
	inc hl			;b111
	ld (hl),084h		;b112
	inc hl			;b114
	ld a,(0e42bh)		;b115   ; 0xE42B Ki: rumbo
	ld (hl),a			;b118
	inc hl			;b119
	ld (hl),01bh		;b11a
	inc hl			;b11c
	ld (hl),001h		;b11d
	inc hl			;b11f
	ld (hl),000h		;b120
	inc hl			;b122
	ld (hl),000h		;b123
	inc hl			;b125
	ld (hl),000h		;b126
	ex de,hl			;b128
	ld de,0e8d1h		;b129   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;b12c
	sbc hl,de		;b12d   ; su desplazamiento
	ld de,07550h		;b12f   ; la tabla de colores de los sprites
	add hl,de			;b132
	ex de,hl			;b133
	call pon_vram_b1		;b134   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02dh		;b137   ; color 2d
	ld b,010h		;b139   ; 16 lineas
h1B_smoke_screen_B13B:
	out (098h),a		;b13b
	djnz h1B_smoke_screen_B13B		;b13d   ; h1B_smoke_screen_B13B
	call ficha_libre		;b13f   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;b142
	ld d,h			;b143
	ld (hl),001h		;b144
	inc hl			;b146
	ld (hl),060h		;b147
	inc hl			;b149
	ld (hl),070h		;b14a
	inc hl			;b14c
	ld (hl),088h		;b14d
	inc hl			;b14f
	ld a,(0e42bh)		;b150   ; 0xE42B Ki: rumbo
	ld (hl),a			;b153
	inc hl			;b154
	ld (hl),01bh		;b155
	inc hl			;b157
	ld (hl),002h		;b158
	inc hl			;b15a
	ld (hl),000h		;b15b
	inc hl			;b15d
	ld (hl),000h		;b15e
	inc hl			;b160
	ld (hl),000h		;b161
	ex de,hl			;b163
	ld de,0e8d1h		;b164   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;b167
	sbc hl,de		;b168   ; su desplazamiento
	ld de,07550h		;b16a   ; la tabla de colores de los sprites
	add hl,de			;b16d
	ex de,hl			;b16e
	call pon_vram_b1		;b16f   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02dh		;b172   ; color 2d
	ld b,010h		;b174   ; 16 lineas
h1B_smoke_screen_B176:
	out (098h),a		;b176
	djnz h1B_smoke_screen_B176		;b178   ; h1B_smoke_screen_B176
	call ficha_libre		;b17a   ; ficha_libre: HL = una ficha de sprite libre
	ld e,l			;b17d
	ld d,h			;b17e
	ld (hl),001h		;b17f
	inc hl			;b181
	ld (hl),060h		;b182
	inc hl			;b184
	ld (hl),080h		;b185
	inc hl			;b187
	ld (hl),08ch		;b188
	inc hl			;b18a
	ld a,(0e42bh)		;b18b   ; 0xE42B Ki: rumbo
	ld (hl),a			;b18e
	inc hl			;b18f
	ld (hl),01bh		;b190
	inc hl			;b192
	ld (hl),003h		;b193
	inc hl			;b195
	ld (hl),000h		;b196
	inc hl			;b198
	ld (hl),000h		;b199
	inc hl			;b19b
	ld (hl),000h		;b19c
	ex de,hl			;b19e
	ld de,0e8d1h		;b19f   ; 0xE8D1 los ocho sprites de los hechizos
	or a			;b1a2
	sbc hl,de		;b1a3   ; su desplazamiento
	ld de,07550h		;b1a5   ; la tabla de colores de los sprites
	add hl,de			;b1a8
	ex de,hl			;b1a9
	call pon_vram_b1		;b1aa   ; pon_vram_b1: Prepara la VRAM para escribir en DE
	ld a,02dh		;b1ad   ; color 2d
	ld b,010h		;b1af   ; 16 lineas
h1B_smoke_screen_B1B1:
	out (098h),a		;b1b1
	djnz h1B_smoke_screen_B1B1		;b1b3   ; h1B_smoke_screen_B1B1
	jp sin_efecto		;b1b5   ; sin_efecto: Fin de todos
h1D_panic:		; 32 cuadros con los enemigos torcidos
	ld a,020h		;b1b8
	ld (0ea08h),a		;b1ba   ; 0xEA08 Panic
	jp sin_efecto		;b1bd   ; sin_efecto: Fin de todos
h1E_rock_to_mud:		; Con un Rock Hold en marcha, borra a los clavados
	ld a,001h		;b1c0
	ld (0ea09h),a		;b1c2   ; 0xEA09 Rock to Mud
	jp sin_efecto		;b1c5   ; sin_efecto: Fin de todos
h1F_wizard_lock:		; Ningun mago dispara
	ld a,001h		;b1c8
	ld (0ea0ah),a		;b1ca   ; 0xEA0A Wizard Lock
	jp sin_efecto		;b1cd   ; sin_efecto: Fin de todos
h20_identify_monster_i:		; Al tocar a un enemigo sale su nombre, si no es de los faciles
	ld a,001h		;b1d0
	ld (0ea0bh),a		;b1d2   ; 0xEA0B Identify Monster I
	jp sin_efecto		;b1d5   ; sin_efecto: Fin de todos
h22_detect_monster:		; Los muros dejan de tapar a los enemigos, y salen las llaves escondidas en ellos
	ld a,001h		;b1d8
	ld (0ea0ch),a		;b1da   ; 0xEA0C Detect Monster
	jp sin_efecto		;b1dd   ; sin_efecto: Fin de todos
h24_detect_magic:		; Un letrero dice si Gil esta envenenado o paralizado
	ld a,001h		;b1e0
	ld (0ea0eh),a		;b1e2   ; 0xEA0E Detect Magic
	jp sin_efecto		;b1e5   ; sin_efecto: Fin de todos
h26_identify_monster_ii:		; El nombre de cualquier enemigo
	ld a,001h		;b1e8
	ld (0ea0fh),a		;b1ea   ; 0xEA0F Identify Monster II
	jp sin_efecto		;b1ed   ; sin_efecto: Fin de todos
h29_heal_i:		; 8 de vida para Gil
	ld de,00800h		;b1f0
	call cura		;b1f3   ; cura: Suma DE a la vida de Gil, sin pasar de la maxima
	jp sin_efecto		;b1f6   ; sin_efecto: Fin de todos
h2C_heal_ii:		; 64 de vida
	ld de,06400h		;b1f9
	call cura		;b1fc   ; cura: Suma DE a la vida de Gil, sin pasar de la maxima
	jp sin_efecto		;b1ff   ; sin_efecto: Fin de todos
h2F_heal_iii:		; 480 de vida
	ld de,08004h		;b202
	call cura		;b205   ; cura: Suma DE a la vida de Gil, sin pasar de la maxima
	jp sin_efecto		;b208   ; sin_efecto: Fin de todos
h32_heal_iv:		; Toda la vida
	ld de,(0e44eh)		;b20b   ; 0xE44E vida maxima de Gil (BCD)
	call cura		;b20f   ; cura: Suma DE a la vida de Gil, sin pasar de la maxima
	jp sin_efecto		;b212   ; sin_efecto: Fin de todos
cura:		; Suma DE a la vida de Gil, sin pasar de la maxima
	ld a,(0e454h)		;b215   ; 0xE454 vida de Gil (BCD, bajo)
	add a,d			;b218
	daa			;b219   ; en BCD
	ld d,a			;b21a
	ld a,(0e453h)		;b21b   ; 0xE453 vida de Gil (BCD, alto)
	adc a,e			;b21e
	daa			;b21f   ; en BCD
	ld e,a			;b220
	jr c,cura_maxima		;b221   ; cura_maxima: La maxima
	ld hl,(0e44eh)		;b223   ; 0xE44E vida maxima de Gil (BCD)
	ld a,l			;b226
	ld l,h			;b227
	ld h,a			;b228
	ld c,d			;b229
	ld b,e			;b22a
	or a			;b22b   ; sin acarreo
	sbc hl,bc		;b22c
	jp nc,cura_pon		;b22e   ; cura_pon: Al marcador
cura_maxima:		; La maxima
	ld de,(0e44eh)		;b231   ; 0xE44E vida maxima de Gil (BCD)
cura_pon:		; Al marcador
	ld (0e453h),de		;b235   ; 0xE453 vida de Gil (BCD, alto)
	ld hl,0e7b2h		;b239   ; 0xE7B2 la vida, en letras
	ld a,e			;b23c
	or a			;b23d
	jr nz,cura_a		;b23e   ; cura_a: La primera cifra
	ld (hl),020h		;b240
	inc hl			;b242
	ld a,d			;b243
	rra			;b244   ; la cifra alta
	rra			;b245
	rra			;b246
	rra			;b247
	and 00fh		;b248
	jr nz,cura_b		;b24a   ; cura_b: La segunda
	ld (hl),020h		;b24c
	inc hl			;b24e
	jp cura_c		;b24f   ; cura_c: La tercera
cura_a:		; La primera cifra
	add a,030h		;b252   ; a ASCII
	ld (hl),a			;b254
	inc hl			;b255
	ld a,d			;b256
	rra			;b257   ; la cifra alta
	rra			;b258
	rra			;b259
	rra			;b25a
	and 00fh		;b25b
cura_b:		; La segunda
	add a,030h		;b25d   ; a ASCII
	ld (hl),a			;b25f
	inc hl			;b260
cura_c:		; La tercera
	ld a,d			;b261
	and 00fh		;b262   ; 0 a 15
	add a,030h		;b264   ; a ASCII
	ld (hl),a			;b266
	ret			;b267
h2A_cure_i:		; 2 mas de tiempo
	ld de,00200h		;b268
	call mas_tiempo		;b26b   ; mas_tiempo: Suma DE al tiempo, hasta 120
	jp sin_efecto		;b26e   ; sin_efecto: Fin de todos
h2D_cure_ii:		; 20 mas de tiempo
	ld de,02000h		;b271
	call mas_tiempo		;b274   ; mas_tiempo: Suma DE al tiempo, hasta 120
	jp sin_efecto		;b277   ; sin_efecto: Fin de todos
h30_cure_iii:		; 60 mas de tiempo
	ld de,06000h		;b27a
	call mas_tiempo		;b27d   ; mas_tiempo: Suma DE al tiempo, hasta 120
	jp sin_efecto		;b280   ; sin_efecto: Fin de todos
h33_cure_iv:		; Todo el tiempo
	ld de,02001h		;b283
	call mas_tiempo		;b286   ; mas_tiempo: Suma DE al tiempo, hasta 120
	jp sin_efecto		;b289   ; sin_efecto: Fin de todos
mas_tiempo:		; Suma DE al tiempo, hasta 120; si ya es cero, no
	ld hl,(0e9feh)		;b28c   ; 0xE9FE tiempo que queda (BCD, alto)
	ld a,h			;b28f   ; ¿HL = 0?
	or l			;b290
	ret z			;b291
	ld a,h			;b292
	add a,d			;b293
	daa			;b294   ; en BCD
	ld d,a			;b295
	ld a,l			;b296
	adc a,e			;b297
	daa			;b298   ; en BCD
	ld e,a			;b299
	jr c,tiempo_120		;b29a   ; tiempo_120: 120
	ld hl,00120h		;b29c
	ld c,d			;b29f
	ld b,e			;b2a0
	or a			;b2a1   ; sin acarreo
	sbc hl,bc		;b2a2
	jp nc,tiempo_pon		;b2a4   ; tiempo_pon: Puesto
tiempo_120:		; 120
	ld de,02001h		;b2a7
tiempo_pon:		; Puesto
	ld (0e9feh),de		;b2aa   ; 0xE9FE tiempo que queda (BCD, alto)
	ret			;b2ae
h2B_antidote:		; Quita el veneno, una vez de cada dos
	ld b,002h		;b2af
	call azar_b1		;b2b1   ; cara o cruz
	or a			;b2b4
	jp nz,sin_efecto		;b2b5   ; sin_efecto: Fin de todos
	xor a			;b2b8
	ld (0ea1fh),a		;b2b9   ; 0xEA1F Gil envenenado
	jp sin_efecto		;b2bc   ; sin_efecto: Fin de todos
h31_super_antidote:		; Quita el veneno y la paralisis
	xor a			;b2bf
	ld (0ea1fh),a		;b2c0   ; 0xEA1F Gil envenenado
	ld (0ea20h),a		;b2c3   ; 0xEA20 Gil paralizado
	jp sin_efecto		;b2c6   ; sin_efecto: Fin de todos
h34_recover:		; Vida, tiempo, veneno y paralisis
	ld de,(0e44eh)		;b2c9   ; 0xE44E vida maxima de Gil (BCD)
	call cura		;b2cd   ; cura: Suma DE a la vida de Gil, sin pasar de la maxima
	ld de,02001h		;b2d0
	call mas_tiempo		;b2d3   ; mas_tiempo: Suma DE al tiempo, hasta 120
	xor a			;b2d6
	ld (0ea1fh),a		;b2d7   ; 0xEA1F Gil envenenado
	ld (0ea20h),a		;b2da   ; 0xEA20 Gil paralizado
	jp sin_efecto		;b2dd   ; sin_efecto: Fin de todos
h36_call_gil:		; Trae a Gil al lado de Ki si esta fuera de la ventana
	ld a,(0e455h)		;b2e0   ; 0xE455 Gil esta fuera de la ventana
	or a			;b2e3
	jp z,sin_efecto		;b2e4   ; sin_efecto: Fin de todos
	ld hl,(0e427h)		;b2e7   ; 0xE427 Ki: X, en casillas
	ld a,l			;b2ea
	add a,002h		;b2eb
	cp 080h		;b2ed   ; ¿pasa del borde?
	jr c,trae_gil		;b2ef   ; trae_gil: Dos casillas a la derecha de Ki
	sub 080h		;b2f1   ; da la vuelta: 128 casillas de ancho
trae_gil:		; Dos casillas a la derecha de Ki
	ld l,a			;b2f3
	ld (0e447h),hl		;b2f4   ; 0xE447 Gil: X, en casillas (0 a 127)
	jp sin_efecto		;b2f7   ; sin_efecto: Fin de todos
h3B_duo_dimension:		; Carga otra vez el piso
	ld a,001h		;b2fa
	ld (0e41ch),a		;b2fc   ; 0xE41C Duo Dimension: recargar el piso
	jp sin_efecto		;b2ff   ; sin_efecto: Fin de todos
h3C_unseen_servant:		; Los enemigos huyen 17 cuadros
	ld a,011h		;b302
	ld (0ea10h),a		;b304   ; 0xEA10 Unseen servant
	jp sin_efecto		;b307   ; sin_efecto: Fin de todos
h3E_time_stop:		; 32 cuadros parados
	ld a,(0ea11h)		;b30a   ; 0xEA11 Time Stop
	or a			;b30d
	jr nz,time_stop_c		;b30e   ; time_stop_c: 32 cuadros
	ld ix,0e466h		;b310   ; 0xE466 los 21 enemigos (0x20 bytes cada uno)
	ld de,00020h		;b314
	ld b,015h		;b317
time_stop_a:		; Apunta donde esta cada Land Archin
	ld a,(ix+00bh)		;b319   ; +0x0B clase
	cp 03dh		;b31c
	jr nz,time_stop_b		;b31e   ; time_stop_b: El siguiente
	ld a,(ix+000h)		;b320   ; +0x00 vive
	or a			;b323
	jr z,time_stop_b		;b324   ; time_stop_b: El siguiente
	ld a,(ix+001h)		;b326   ; +0x01 X, en casillas (0 a 127)
	ld (ix+01ch),a		;b329   ; +0x1C X guardada
	ld a,(ix+002h)		;b32c   ; +0x02 Y, en casillas (0 a 63)
	ld (ix+01dh),a		;b32f   ; +0x1D Y guardada
time_stop_b:		; El siguiente
	add ix,de		;b332
	djnz time_stop_a		;b334   ; time_stop_a: Apunta donde esta cada Land Archin
time_stop_c:		; 32 cuadros
	ld a,020h		;b336
	ld (0ea11h),a		;b338   ; 0xEA11 Time Stop
	jp sin_efecto		;b33b   ; sin_efecto: Fin de todos
h21_identify_door:		; Las puertas ensenan de que color es su cerradura
	ld a,001h		;b33e
	ld (0ea19h),a		;b340   ; 0xEA19 Identify Door
	jp sin_efecto		;b343   ; sin_efecto: Fin de todos
h23_detect_key:		; Aparecen los colores de las llaves
	ld a,001h		;b346
	ld (0ea1ah),a		;b348   ; 0xEA1A Detect Key
	jp sin_efecto		;b34b   ; sin_efecto: Fin de todos
h27_find_secret_passage:		; En los pisos 0x50 y 0x7D aparece el pasadizo
	ld a,001h		;b34e
	ld (0ea1ch),a		;b350   ; 0xEA1C Find Secret Passage
	jp sin_efecto		;b353   ; sin_efecto: Fin de todos
h28_detect_magic_ladder:		; En el 0x70 aparece la escalera
	ld a,001h		;b356
	ld (0ea1dh),a		;b358   ; 0xEA1D Detect Magic Ladder
	jp sin_efecto		;b35b   ; sin_efecto: Fin de todos
h25_find_trap_door:		; Las puertas falsas del piso, a la vista
	ld a,003h		;b35e   ; banco 3
	ld (067ffh),a		;b360   ; 0x67FF mapper: ventana 0x4000
	ld hl,(0e300h)		;b363   ; 0xE300 piso
	ld h,000h		;b366   ; los objetos del piso
	add hl,hl			;b368   ; x2
	ld de,040a0h		;b369
	add hl,de			;b36c
	ld e,(hl)			;b36d
	inc hl			;b36e
	ld d,(hl)			;b36f
	push de			;b370
	pop ix		;b371
	ld de,0c000h		;b373
	add ix,de		;b376
trampas_a:		; Los que tienen el bit 7: puertas falsas
	ld a,(ix+000h)		;b378   ; +0x00 X
	cp 080h		;b37b
	jp z,trampas_fin		;b37d   ; trampas_fin: Todo por repintar
	bit 7,(ix+002h)		;b380   ; +0x02 clase
	jp z,trampas_sig		;b384   ; trampas_sig: El siguiente
	ld de,0b3c7h		;b387   ; el dibujo de la puerta falsa
	ld b,(ix+001h)		;b38a   ; +0x01 Y
	ld c,000h		;b38d
	ld l,(ix+000h)		;b38f   ; +0x00 X
	ld h,c			;b392
	add hl,hl			;b393   ; x2
	add hl,bc			;b394
	ld bc,0c000h		;b395
	add hl,bc			;b398
	ld c,004h		;b399
trampas_b:		; Cuatro casillas
	ld b,004h		;b39b
trampas_c:		; Una
	ld a,(de)			;b39d
	ld (hl),a			;b39e
	inc de			;b39f
	inc hl			;b3a0
	djnz trampas_c		;b3a1   ; trampas_c: Una
	push de			;b3a3
	ld de,0007ch		;b3a4
	add hl,de			;b3a7
	pop de			;b3a8
	dec c			;b3a9
	jp nz,trampas_b		;b3aa   ; trampas_b: Cuatro casillas
trampas_sig:		; El siguiente
	ld de,00003h		;b3ad
	add ix,de		;b3b0
	jp trampas_a		;b3b2   ; trampas_a: Los que tienen el bit 7
trampas_fin:		; Todo por repintar
	xor a			;b3b5   ; banco 0
	ld (067ffh),a		;b3b6   ; 0x67FF mapper: ventana 0x4000
	ld hl,0e000h		;b3b9
	ld de,0e001h		;b3bc
	ld bc,002ffh		;b3bf
	ld (hl),001h		;b3c2
	ldir		;b3c4
	ret			;b3c6

; ----------------------------------------------------------------------
; DATOS PUERTA_FALSA: Las 4 x 4 casillas de una puerta falsa descubierta
;   0xb3c7..0xb3d7  (16 bytes)
DATA_PUERTA_FALSA:
	defb 024h,058h,05ah,029h	; b3c7
	defb 026h,059h,05bh,02bh	; b3cb
	defb 05ch,05dh,030h,031h	; b3cf
	defb 02eh,02fh,032h,033h	; b3d3

; ======================================================================
; CODIGO 0xb3d7..0xb4c2  (235 bytes)
; ======================================================================


h19_rock_hold_i:		; Clava a vampiros y slimes 16 cuadros
	ld a,011h		;b3d7
	ld (0ea21h),a		;b3d9   ; 0xEA21 Rock Hold I
	ld a,00ch		;b3dc
	ld b,007h		;b3de
	call wrtvdp_b1		;b3e0   ; wrtvdp_b1: A al registro B
	jp sin_efecto		;b3e3   ; sin_efecto: Fin de todos
h1C_rock_hold_ii:		; Clava tambien a oozes y Blue Knights
	ld a,011h		;b3e6
	ld (0ea22h),a		;b3e8   ; 0xEA22 Rock Hold II
	ld a,00ch		;b3eb
	ld b,007h		;b3ed
	call wrtvdp_b1		;b3ef   ; wrtvdp_b1: A al registro B
	jp sin_efecto		;b3f2   ; sin_efecto: Fin de todos
h38_dispell_magic:		; Los escudos vuelven a valer
	xor a			;b3f5
	ld (0ea23h),a		;b3f6   ; 0xEA23 escudos anulados
	jp sin_efecto		;b3f9   ; sin_efecto: Fin de todos
h3F_reincarnation:		; Todos los pisos vuelven a tener 120 de tiempo
	ld hl,02001h		;b3fc
	ld (0e9feh),hl		;b3ff   ; 0xE9FE tiempo que queda (BCD, alto)
	ld (0e304h),hl		;b402   ; 0xE304 tiempo de cada piso (128 x 2, BCD)
	ld hl,0e304h		;b405   ; 0xE304 tiempo de cada piso (128 x 2, BCD)
	ld de,0e306h		;b408
	ld bc,000feh		;b40b
	ldir		;b40e
	jp sin_efecto		;b410   ; sin_efecto: Fin de todos
h37_see_status:		; Ensena el tiempo que queda
	ld a,001h		;b413
	ld (0e404h),a		;b415   ; 0xE404 See Status: se ve el tiempo
	jp sin_efecto		;b418   ; sin_efecto: Fin de todos
h35_blue_crystal_rod:		; Deshace el Metamorphose. Tenerla elegida abre los cofres y despierta al hombre del piso 0x58
	ld a,001h		;b41b
	ld (0ea25h),a		;b41d   ; 0xEA25 Blue Crystal Rod: nadie la lee
	ld a,(0ea24h)		;b420   ; 0xEA24 Metamorphose
	or a			;b423
	jp z,sin_efecto		;b424   ; sin_efecto: Fin de todos
	xor a			;b427
	ld (0ea24h),a		;b428   ; 0xEA24 Metamorphose
	ld a,(0ea21h)		;b42b   ; 0xEA21 Rock Hold I
	ld hl,0ea22h		;b42e   ; 0xEA22 Rock Hold II
	or (hl)			;b431
	jp nz,sin_efecto		;b432   ; sin_efecto: Fin de todos
	xor a			;b435
	ld b,007h		;b436
	call wrtvdp_b1		;b438   ; wrtvdp_b1: A al registro B
	jp sin_efecto		;b43b   ; sin_efecto: Fin de todos
h3D_metamorphose:		; Ki no anda y casi nadie le hace dano
	ld a,001h		;b43e
	ld (0ea24h),a		;b440   ; 0xEA24 Metamorphose
	ld a,00ch		;b443
	ld b,007h		;b445
	call wrtvdp_b1		;b447   ; wrtvdp_b1: A al registro B
	jp sin_efecto		;b44a   ; sin_efecto: Fin de todos
h39_write_mark:		; Pinta una marca en el suelo; cuatro por piso
	ld hl,(0e427h)		;b44d   ; 0xE427 Ki: X, en casillas
	ld e,l			;b450
	ld d,000h		;b451
	ld l,d			;b453
	srl h		;b454   ; HL un bit a la derecha...
	rr l		;b456
	add hl,de			;b458
	ld de,0c000h		;b459
	add hl,de			;b45c
	ld a,(hl)			;b45d
	cp 00bh		;b45e   ; menos de 0x0B: muro
	jp nz,sin_efecto		;b460   ; sin_efecto: Fin de todos
	ld (hl),09fh		;b463
	ld hl,0eb7fh		;b465   ; 0xEB7F marcas puestas
	inc (hl)			;b468
	jp sin_efecto		;b469   ; sin_efecto: Fin de todos
h3A_extrasensory_hearing:		; Calla la musica
	ld a,001h		;b46c
	ld (0eb6eh),a		;b46e   ; 0xEB6E Extrasensory Hearing
	jp sin_efecto		;b471   ; sin_efecto: Fin de todos
sin_efecto:		; Fin de todos; y todo lo que hacen Neutralize Spell I, Neutralize Spell II y First Aid
	xor a			;b474   ; banco 0
	ld (067ffh),a		;b475   ; 0x67FF mapper: ventana 0x4000
	ret			;b478
gasta_mp:		; Le quita DE a la MP de Ki; si no llega, se queda en 7
	ld hl,(0e42eh)		;b479   ; 0xE42E MP de Ki, la suya
	or a			;b47c   ; sin acarreo
	sbc hl,de		;b47d
	jr nc,gasta_mp_a		;b47f   ; gasta_mp_a: Puesta
	ld hl,00007h		;b481
gasta_mp_a:		; Puesta
	ld (0e42eh),hl		;b484   ; 0xE42E MP de Ki, la suya
	ret			;b487
ficha_libre:		; HL = una ficha de sprite libre; acarreo si no hay
	ld b,008h		;b488
	ld de,00010h		;b48a
	ld hl,0e8d1h		;b48d   ; 0xE8D1 los ocho sprites de los hechizos
ficha_libre_a:		; Una
	ld a,(hl)			;b490   ; una de las ocho
	or a			;b491
	ret z			;b492
	add hl,de			;b493
	djnz ficha_libre_a		;b494   ; ficha_libre_a: Una
	scf			;b496
	ret			;b497
hay_dos:		; ¿Quedan dos libres?
	ld c,002h		;b498
	ld b,008h		;b49a
	ld de,00010h		;b49c
	ld hl,0e8d1h		;b49f   ; 0xE8D1 los ocho sprites de los hechizos
hay_dos_a:		; Una
	ld a,(hl)			;b4a2
	or a			;b4a3
	jr nz,hay_dos_b		;b4a4   ; hay_dos_b: Ocupada
	dec c			;b4a6
	ret z			;b4a7
hay_dos_b:		; Ocupada
	add hl,de			;b4a8
	djnz hay_dos_a		;b4a9   ; hay_dos_a: Una
	scf			;b4ab
	ret			;b4ac
hay_cuatro:		; ¿Quedan cuatro?
	ld c,004h		;b4ad
	ld b,008h		;b4af
	ld de,00010h		;b4b1
	ld hl,0e8d1h		;b4b4   ; 0xE8D1 los ocho sprites de los hechizos
hay_cuatro_a:		; Una
	ld a,(hl)			;b4b7
	or a			;b4b8
	jr nz,hay_cuatro_b		;b4b9   ; hay_cuatro_b: Ocupada
	dec c			;b4bb
	ret z			;b4bc
hay_cuatro_b:		; Ocupada
	add hl,de			;b4bd
	djnz hay_cuatro_a		;b4be   ; hay_cuatro_a: Una
	scf			;b4c0
	ret			;b4c1

; ----------------------------------------------------------------------
; DATOS HECHIZOS: La rutina de cada uno de los 64 hechizos
;   0xb4c2..0xb542  (128 bytes)
DATA_HECHIZOS:
	defw 0a589h,0a5c9h,0a60eh,0a64eh,0a6cch,0aa83h,0aac6h,0abc0h	; b4c2
	defw 0abf0h,0acdeh,0ad59h,0ae67h,0affbh,0b061h,0aeaah,0b474h	; b4d2
	defw 0b070h,0b078h,0aeb2h,0b474h,0b087h,0b08fh,0aebah,0b09eh	; b4e2
	defw 0b0a6h,0b3d7h,0b0b2h,0b0beh,0b3e6h,0b1b8h,0b1c0h,0b1c8h	; b4f2
	defw 0b1d0h,0b33eh,0b1d8h,0b346h,0b1e0h,0b35eh,0b1e8h,0b34eh	; b502
	defw 0b356h,0b1f0h,0b268h,0b2afh,0b1f9h,0b271h,0b474h,0b202h	; b512
	defw 0b27ah,0b2bfh,0b20bh,0b283h,0b2c9h,0b41bh,0b2e0h,0b413h	; b522
	defw 0b3f5h,0b44dh,0b46ch,0b2fah,0b302h,0b43eh,0b30ah,0b3fch	; b532

; ======================================================================
; CODIGO 0xb542..0xb5c0  (126 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL DIBUJO DEL HECHIZO ELEGIDO =====
; ----------------------------------------------------------------------
nombre_hechizo:		; Carga los sprites que usa, desde el dibujo 0x80
	ld hl,(0e40eh)		;b542   ; 0xE40E hechizo elegido
	ld h,000h		;b545
	add hl,hl			;b547   ; x2
	ld de,0b5c0h		;b548   ; una lista por hechizo
	add hl,de			;b54b
	ld e,(hl)			;b54c
	inc hl			;b54d
	ld d,(hl)			;b54e
	push de			;b54f
	pop ix		;b550
	ld de,07c00h		;b552
	ld a,00ah		;b555   ; VRAM 0x7C00
	di			;b557
	ld (067ffh),a		;b558   ; 0x67FF mapper: ventana 0x4000
	ld (0e9f3h),a		;b55b   ; 0xE9F3 banco puesto en 0x4000
	call pon_vram_b1		;b55e   ; pon_vram_b1: Prepara la VRAM para escribir en DE
nombre_hechizo_a:		; Un numero de casilla; 0 acaba
	ld l,(ix+000h)		;b561
	ld h,(ix+001h)		;b564
	ld a,l			;b567   ; ¿HL = 0?
	or h			;b568
	jr z,nombre_hechizo_b		;b569   ; nombre_hechizo_b: Ya
	add hl,hl			;b56b   ; x2
	add hl,hl			;b56c   ; x4
	add hl,hl			;b56d   ; x8
	ld de,05a80h		;b56e
	add hl,de			;b571
	outi		;b572
	outi		;b574
	outi		;b576
	outi		;b578
	outi		;b57a
	outi		;b57c
	outi		;b57e
	outi		;b580
	inc ix		;b582   ; al siguiente
	inc ix		;b584
	jp nombre_hechizo_a		;b586   ; nombre_hechizo_a: Un numero de casilla
nombre_hechizo_b:		; Ya
	xor a			;b589   ; banco 0
	ld (067ffh),a		;b58a   ; 0x67FF mapper: ventana 0x4000
	ld (0e9f3h),a		;b58d   ; 0xE9F3 banco puesto en 0x4000
	ei			;b590
	ret			;b591

; ----------------------------------------------------------------------
; --- copia de b00:778A ---
; ----------------------------------------------------------------------
pon_vram_b1:		; Prepara la VRAM para escribir en DE (+ 0x10000 no: DE son los 16 bits)
	ld c,099h		;b592   ; el puerto de control del VDP
	ld a,d			;b594   ; los dos bits altos de la direccion
	rlca			;b595
	rlca			;b596
	and 003h		;b597
	out (099h),a		;b599
	ld a,08eh		;b59b   ; R#14
	out (099h),a		;b59d
	out (c),e		;b59f   ; la baja
	res 7,d		;b5a1
	set 6,d		;b5a3   ; para escribir
	out (c),d		;b5a5   ; y la alta
	dec c			;b5a7   ; queda el puerto de datos
	ret			;b5a8

; ----------------------------------------------------------------------
; --- copia de b00:7554 ---
; ----------------------------------------------------------------------
azar_b1:		; A = un numero menor que B, con los bytes que van saliendo y el registro R
	ld hl,(0e301h)		;b5a9   ; el azar por tablas
	ld a,r		;b5ac   ; el registro R: azar
azar_a_b1:		; Otro, hasta que valga
	add a,(hl)			;b5ae
	inc hl			;b5af
	cp b			;b5b0
	jp nc,azar_a_b1		;b5b1   ; azar_a_b1: Otro, hasta que valga
	ld (0e301h),hl		;b5b4   ; 0xE301 puntero del azar
	ret			;b5b7
wrtvdp_b1:		; A al registro B
	out (099h),a		;b5b8
	ld a,b			;b5ba
	or 080h		;b5bb
	out (099h),a		;b5bd
	ret			;b5bf

; ----------------------------------------------------------------------
; DATOS LISTAS_SPRITES: La lista de casillas de cada hechizo (64)
;   0xb5c0..0xb640  (128 bytes)
DATA_LISTAS_SPRITES:
	defw 0b640h,0b652h,0b65ch,0b676h,0b6a0h,0b6f2h,0b70ch,0b94eh	; b5c0
	defw 0b80eh,0b8b0h,0b70ch,0b93ah,0b94eh,0b94eh,0b94eh,0b94eh	; b5d0
	defw 0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh	; b5e0
	defw 0b94eh,0b94eh,0b94eh,0b70ch,0b94eh,0b94eh,0b94eh,0b94eh	; b5f0
	defw 0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh	; b600
	defw 0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh	; b610
	defw 0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh	; b620
	defw 0b94eh,0b944h,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh,0b94eh	; b630

; ----------------------------------------------------------------------
; DATOS LISTAS: Las listas: numeros de casilla de b0A, y un 0
;   0xb640..0xb950  (784 bytes)
DATA_LISTAS:
	defw 00070h,00072h,00071h,00073h,00074h,00076h,00075h,00077h	; b640
	defw 00000h,00080h,00082h,00081h,00083h,00000h,00084h,00086h	; b650
	defw 00085h,00087h,00088h,0008ah,00089h,0008bh,0008ch,0008eh	; b660
	defw 0008dh,0008fh,00000h,00070h,00072h,00071h,00073h,00090h	; b670
	defw 00092h,00091h,00093h,00094h,00096h,00095h,00097h,00098h	; b680
	defw 0009ah,00099h,0009bh,0009ch,0009eh,0009dh,0009fh,00000h	; b690
	defw 00170h,00172h,00171h,00173h,00174h,00176h,00175h,00177h	; b6a0
	defw 00178h,0017ah,00179h,0017bh,0017ch,0017eh,0017dh,0017fh	; b6b0
	defw 00180h,00182h,00181h,00183h,00184h,00186h,00185h,00187h	; b6c0
	defw 00188h,0018ah,00189h,0018bh,0018ch,0018eh,0018dh,0018fh	; b6d0
	defw 00190h,00192h,00191h,00193h,00194h,00196h,00195h,00197h	; b6e0
	defw 00000h,000a0h,000a2h,000a1h,000a3h,000a4h,000a6h,000a5h	; b6f0
	defw 000a7h,000a8h,000aah,000a9h,000abh,00000h,000ach,000aeh	; b700
	defw 000adh,000afh,000b0h,000b2h,000b1h,000b3h,000b4h,000b6h	; b710
	defw 000b5h,000b7h,000b8h,000bah,000b9h,000bbh,000bch,000beh	; b720
	defw 000bdh,000bfh,000c0h,000c2h,000c1h,000c3h,000c4h,000c6h	; b730
	defw 000c5h,000c7h,000c8h,000cah,000c9h,000cbh,000cch,000ceh	; b740
	defw 000cdh,000cfh,000d0h,000d2h,000d1h,000d3h,000d4h,000d6h	; b750
	defw 000d5h,000d7h,000d8h,000dah,000d9h,000dbh,000dch,000deh	; b760
	defw 000ddh,000dfh,000e0h,000e2h,000e1h,000e3h,000e4h,000e6h	; b770
	defw 000e5h,000e7h,000e8h,000eah,000e9h,000ebh,000ech,000eeh	; b780
	defw 000edh,000efh,000f0h,000f2h,000f1h,000f3h,000f4h,000f6h	; b790
	defw 000f5h,000f7h,000f8h,000fah,000f9h,000fbh,000fch,000feh	; b7a0
	defw 000fdh,000ffh,00100h,00102h,00101h,00103h,00104h,00106h	; b7b0
	defw 00105h,00107h,00108h,0010ah,00109h,0010bh,0010ch,0010eh	; b7c0
	defw 0010dh,0010fh,00110h,00112h,00111h,00113h,00114h,00116h	; b7d0
	defw 00115h,00117h,00118h,0011ah,00119h,0011bh,0011ch,0011eh	; b7e0
	defw 0011dh,0011fh,00120h,00122h,00121h,00123h,00124h,00126h	; b7f0
	defw 00125h,00127h,00128h,0012ah,00129h,0012bh,00000h,00070h	; b800
	defw 00072h,00071h,00073h,00180h,00180h,00180h,00180h,00180h	; b810
	defw 00180h,00180h,00180h,00180h,00180h,00180h,00180h,00180h	; b820
	defw 00002h,00001h,00003h,00004h,00006h,00005h,00007h,00008h	; b830
	defw 0000ah,00009h,0000bh,0000ch,0000eh,0000dh,0000fh,00010h	; b840
	defw 00012h,00011h,00013h,00014h,00016h,00015h,00017h,00018h	; b850
	defw 0001ah,00019h,0001bh,0001ch,0001eh,0001dh,0001fh,00020h	; b860
	defw 00022h,00021h,00023h,00024h,00026h,00025h,00027h,00028h	; b870
	defw 0002ah,00029h,0002bh,0002ch,0002eh,0002dh,0002fh,00030h	; b880
	defw 00032h,00031h,00033h,00034h,00036h,00035h,00037h,00038h	; b890
	defw 0003ah,00039h,0003bh,0003ch,0003eh,0003dh,0003fh,00000h	; b8a0
	defw 001a0h,001a2h,00180h,001a1h,001a0h,00122h,00180h,001a0h	; b8b0
	defw 001a2h,00180h,001a3h,00180h,00122h,001a2h,00122h,001a3h	; b8c0
	defw 00122h,00122h,00122h,00122h,001a8h,001aah,001abh,00180h	; b8d0
	defw 00122h,001aah,001aah,00180h,00180h,001a8h,00180h,001a9h	; b8e0
	defw 001a8h,00122h,001a9h,00122h,001aeh,00180h,001adh,001afh	; b8f0
	defw 001afh,00180h,00122h,001afh,00180h,001ach,00180h,001adh	; b900
	defw 001ach,00122h,001adh,00122h,00180h,001a4h,001a5h,001a7h	; b910
	defw 00180h,001a5h,001a5h,00122h,001a6h,00180h,001a7h,00180h	; b920
	defw 00122h,001a6h,00122h,001a7h,00000h,0012ch,0012eh,0012dh	; b930
	defw 0012fh,00000h,0019ch,0019eh,0019dh,0019fh,00000h,00000h	; b940

; ----------------------------------------------------------------------
; DATOS RAYO: Los cuatro cuadros del Thunder Bolt: 24 sprites cada uno
;   0xb950..0xbad0  (384 bytes)
DATA_RAYO:
	defb 000h,000h,090h,000h	; b950
	defb 010h,000h,090h,000h	; b954
	defb 020h,000h,090h,000h	; b958
	defb 030h,000h,088h,000h	; b95c
	defb 000h,010h,084h,000h	; b960
	defb 010h,010h,090h,000h	; b964
	defb 020h,010h,090h,000h	; b968
	defb 030h,010h,08ch,000h	; b96c
	defb 010h,020h,084h,000h	; b970
	defb 020h,020h,090h,000h	; b974
	defb 030h,020h,090h,000h	; b978
	defb 040h,020h,088h,000h	; b97c
	defb 020h,030h,084h,000h	; b980
	defb 030h,030h,090h,000h	; b984
	defb 040h,030h,08ch,000h	; b988
	defb 020h,040h,084h,000h	; b98c
	defb 030h,040h,090h,000h	; b990
	defb 040h,040h,088h,000h	; b994
	defb 030h,050h,084h,000h	; b998
	defb 040h,050h,08ch,000h	; b99c
	defb 040h,060h,084h,000h	; b9a0
	defb 050h,060h,088h,000h	; b9a4
	defb 050h,070h,080h,000h	; b9a8
	defb 0d8h,000h,000h,000h	; b9ac
	defb 080h,000h,09ch,000h	; b9b0
	defb 090h,000h,090h,000h	; b9b4
	defb 0a0h,000h,090h,000h	; b9b8
	defb 0b0h,000h,090h,000h	; b9bc
	defb 080h,010h,0a0h,000h	; b9c0
	defb 090h,010h,090h,000h	; b9c4
	defb 0a0h,010h,090h,000h	; b9c8
	defb 0b0h,010h,098h,000h	; b9cc
	defb 070h,020h,09ch,000h	; b9d0
	defb 080h,020h,090h,000h	; b9d4
	defb 090h,020h,090h,000h	; b9d8
	defb 0a0h,020h,098h,000h	; b9dc
	defb 070h,030h,0a0h,000h	; b9e0
	defb 080h,030h,090h,000h	; b9e4
	defb 090h,030h,098h,000h	; b9e8
	defb 070h,040h,09ch,000h	; b9ec
	defb 080h,040h,090h,000h	; b9f0
	defb 090h,040h,098h,000h	; b9f4
	defb 070h,050h,0a0h,000h	; b9f8
	defb 080h,050h,098h,000h	; b9fc
	defb 060h,060h,09ch,000h	; ba00
	defb 070h,060h,098h,000h	; ba04
	defb 060h,070h,094h,000h	; ba08
	defb 0d8h,000h,000h,000h	; ba0c
	defb 060h,080h,0a4h,000h	; ba10
	defb 060h,090h,0ach,000h	; ba14
	defb 070h,090h,0a8h,000h	; ba18
	defb 070h,0a0h,0b0h,000h	; ba1c
	defb 080h,0a0h,0a8h,000h	; ba20
	defb 070h,0b0h,0ach,000h	; ba24
	defb 080h,0b0h,090h,000h	; ba28
	defb 090h,0b0h,0a8h,000h	; ba2c
	defb 070h,0c0h,0b0h,000h	; ba30
	defb 080h,0c0h,090h,000h	; ba34
	defb 090h,0c0h,0a8h,000h	; ba38
	defb 070h,0d0h,0ach,000h	; ba3c
	defb 080h,0d0h,090h,000h	; ba40
	defb 090h,0d0h,090h,000h	; ba44
	defb 0a0h,0d0h,0a8h,000h	; ba48
	defb 080h,0e0h,0b0h,000h	; ba4c
	defb 090h,0e0h,090h,000h	; ba50
	defb 0a0h,0e0h,090h,000h	; ba54
	defb 0b0h,0e0h,0a8h,000h	; ba58
	defb 080h,0f0h,0ach,000h	; ba5c
	defb 090h,0f0h,090h,000h	; ba60
	defb 0a0h,0f0h,090h,000h	; ba64
	defb 0b0h,0f0h,090h,000h	; ba68
	defb 0d8h,000h,000h,000h	; ba6c
	defb 050h,080h,0b4h,000h	; ba70
	defb 040h,090h,0b8h,000h	; ba74
	defb 050h,090h,0bch,000h	; ba78
	defb 030h,0a0h,0b8h,000h	; ba7c
	defb 040h,0a0h,0c0h,000h	; ba80
	defb 020h,0b0h,0b8h,000h	; ba84
	defb 030h,0b0h,090h,000h	; ba88
	defb 040h,0b0h,0bch,000h	; ba8c
	defb 020h,0c0h,0b8h,000h	; ba90
	defb 030h,0c0h,090h,000h	; ba94
	defb 040h,0c0h,0c0h,000h	; ba98
	defb 010h,0d0h,0b8h,000h	; ba9c
	defb 020h,0d0h,090h,000h	; baa0
	defb 030h,0d0h,090h,000h	; baa4
	defb 040h,0d0h,0bch,000h	; baa8
	defb 000h,0e0h,0b8h,000h	; baac
	defb 010h,0e0h,090h,000h	; bab0
	defb 020h,0e0h,090h,000h	; bab4
	defb 030h,0e0h,0c0h,000h	; bab8
	defb 000h,0f0h,090h,000h	; babc
	defb 010h,0f0h,090h,000h	; bac0
	defb 020h,0f0h,090h,000h	; bac4
	defb 030h,0f0h,0bch,000h	; bac8
	defb 0d8h,000h,000h,000h	; bacc

; ----------------------------------------------------------------------
; DATOS DISPARO_SPRITES_B1: Los dibujos del disparo por rumbo (la misma tabla
;   que b00:7570)
;   0xbad0..0xbb10  (64 bytes)
DATA_DISPARO_SPRITES_B1:
	defw 00130h,00132h,00131h,00133h,00134h,00136h,00135h,00137h	; bad0
	defw 00138h,0013ah,00139h,0013bh,0013ch,0013eh,0013dh,0013fh	; bae0
	defw 00140h,00142h,00141h,00143h,00144h,00146h,00145h,00147h	; baf0
	defw 00148h,0014ah,00149h,0014bh,0014ch,0014eh,0014dh,0014fh	; bb00

; ----------------------------------------------------------------------
; DATOS HOMBRE58: Los dibujos de los dos en cada uno de los 23 pasos
;   0xbb10..0xbbc8  (184 bytes)
DATA_HOMBRE58:
	defb 000h,001h,002h,003h,053h,053h,050h,053h	; bb10  ....SSPS
	defb 004h,005h,006h,007h,053h,053h,050h,053h	; bb18  ....SSPS
	defb 008h,009h,00ah,00bh,053h,053h,050h,053h	; bb20  ....SSPS
	defb 00ch,00dh,00eh,00fh,053h,053h,050h,053h	; bb28  ....SSPS
	defb 010h,011h,012h,013h,053h,053h,050h,053h	; bb30  ....SSPS
	defb 014h,015h,016h,017h,053h,053h,050h,053h	; bb38  ....SSPS
	defb 018h,019h,01ah,01bh,053h,053h,050h,053h	; bb40  ....SSPS
	defb 01ch,01dh,01eh,01fh,053h,053h,050h,053h	; bb48  ....SSPS
	defb 020h,021h,022h,023h,053h,053h,050h,053h	; bb50   !"#SSPS
	defb 024h,025h,026h,027h,053h,053h,050h,053h	; bb58  $%&'SSPS
	defb 028h,029h,02ah,02bh,053h,053h,050h,053h	; bb60  ()*+SSPS
	defb 02ch,02dh,02eh,02fh,053h,053h,050h,053h	; bb68  ,-./SSPS
	defb 028h,029h,02ah,02bh,053h,053h,050h,053h	; bb70  ()*+SSPS
	defb 030h,031h,032h,033h,053h,053h,050h,053h	; bb78  0123SSPS
	defb 034h,035h,036h,037h,053h,053h,051h,053h	; bb80  4567SSQS
	defb 038h,039h,03ah,03bh,053h,053h,051h,053h	; bb88  89:.SSQS
	defb 03ch,03dh,03eh,03fh,053h,053h,052h,053h	; bb90  <=>?SSRS
	defb 040h,041h,042h,043h,053h,053h,053h,053h	; bb98  @ABCSSSS
	defb 044h,045h,046h,047h,053h,053h,053h,053h	; bba0  DEFGSSSS
	defb 048h,049h,04ah,04bh,053h,053h,053h,053h	; bba8  HIJKSSSS
	defb 04ch,04dh,04eh,04fh,053h,053h,053h,053h	; bbb0  LMNOSSSS
	defb 048h,049h,04ah,04bh,053h,053h,053h,053h	; bbb8  HIJKSSSS
	defb 04ch,04dh,04eh,04fh,053h,053h,053h,053h	; bbc0  LMNOSSSS

; ----------------------------------------------------------------------
; DATOS PALETAS: Los 16 colores de cada clase de enemigo
;   0xbbc8..0xbfd8  (1040 bytes)
DATA_PALETAS:
	defb 001h,001h,00fh,00fh,00fh,008h,008h,007h,008h,004h,00ch,00bh,00ch,00dh,00fh,000h	; bbc8  ................
	defb 001h,001h,00fh,00fh,00fh,008h,008h,007h,008h,003h,00ch,00bh,00ch,00dh,00fh,000h	; bbd8  ................
	defb 001h,001h,00fh,00fh,00fh,008h,008h,007h,008h,006h,00ch,00bh,00ch,00dh,00fh,000h	; bbe8  ................
	defb 001h,001h,00fh,00fh,00fh,008h,008h,007h,008h,00bh,00ch,00bh,00ch,00dh,00fh,000h	; bbf8  ................
	defb 001h,00fh,00eh,00dh,006h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc08  ................
	defb 001h,00fh,00eh,00dh,00bh,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc18  ................
	defb 001h,00fh,00eh,00dh,008h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc28  ................
	defb 001h,00fh,00eh,00dh,007h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc38  ................
	defb 001h,00fh,00eh,00dh,005h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc48  ................
	defb 001h,00fh,00eh,00dh,004h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc58  ................
	defb 001h,00fh,00eh,00dh,005h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc68  ................
	defb 001h,00fh,00eh,00dh,002h,00ch,00bh,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bc78  ................
	defb 001h,001h,002h,00fh,00fh,00fh,006h,007h,008h,004h,00ch,00fh,00ch,00dh,00eh,000h	; bc88  ................
	defb 001h,001h,002h,00fh,00fh,00fh,006h,007h,008h,003h,00ch,00fh,00ch,00dh,00eh,000h	; bc98  ................
	defb 001h,001h,002h,00fh,00fh,00fh,006h,007h,008h,007h,00ch,00fh,00ch,00dh,00eh,000h	; bca8  ................
	defb 001h,001h,002h,00fh,00fh,00fh,006h,007h,008h,00bh,00ch,00fh,00ch,00dh,00eh,000h	; bcb8  ................
	defb 001h,001h,002h,00fh,008h,005h,006h,006h,006h,009h,00ah,00bh,00ch,00eh,00eh,000h	; bcc8  ................
	defb 001h,001h,002h,00fh,008h,005h,006h,007h,007h,009h,00ah,00bh,00ch,00eh,00eh,000h	; bcd8  ................
	defb 001h,001h,002h,00fh,008h,005h,006h,003h,003h,009h,00ah,00bh,00ch,00eh,00eh,000h	; bce8  ................
	defb 001h,001h,002h,00fh,008h,005h,006h,00bh,00bh,009h,00ah,00bh,00ch,00eh,00eh,000h	; bcf8  ................
	defb 001h,00fh,00eh,00dh,006h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd08  ................
	defb 001h,00fh,00eh,00dh,00bh,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd18  ................
	defb 001h,00fh,00eh,00dh,008h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd28  ................
	defb 001h,00fh,00eh,00dh,007h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd38  ................
	defb 001h,00fh,00eh,00dh,005h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd48  ................
	defb 001h,00fh,00eh,00dh,004h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd58  ................
	defb 001h,00fh,00eh,00dh,005h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd68  ................
	defb 001h,00fh,00eh,00dh,002h,00ch,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,000h	; bd78  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,004h,00bh,00ch,00ch,00dh,00eh,000h	; bd88  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,00eh,00bh,00ch,00ch,00dh,00eh,000h	; bd98  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,006h,00bh,00ch,00ch,00dh,00eh,000h	; bda8  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,003h,00bh,00ch,00ch,00dh,00eh,000h	; bdb8  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,004h,00bh,00ch,00ch,00dh,00eh,000h	; bdc8  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,00eh,00bh,00ch,00ch,00dh,00eh,000h	; bdd8  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,006h,00bh,00ch,00ch,00dh,00eh,000h	; bde8  ................
	defb 001h,009h,009h,00fh,004h,005h,00fh,007h,008h,003h,00bh,00ch,00ch,00dh,00eh,000h	; bdf8  ................
	defb 001h,005h,005h,003h,003h,00dh,006h,007h,008h,006h,006h,006h,00ch,00dh,00eh,000h	; be08  ................
	defb 001h,005h,005h,006h,006h,00dh,006h,007h,008h,008h,008h,008h,00ch,00dh,00eh,000h	; be18  ................
	defb 001h,005h,005h,005h,005h,00dh,006h,007h,008h,007h,007h,007h,00ch,00dh,00eh,000h	; be28  ................
	defb 001h,005h,007h,007h,007h,00dh,006h,007h,008h,005h,005h,005h,00ch,00dh,00eh,000h	; be38  ................
	defb 001h,005h,005h,00fh,00fh,00dh,006h,007h,008h,004h,004h,004h,00ch,00dh,00eh,000h	; be48  ................
	defb 001h,005h,005h,003h,003h,00dh,006h,007h,008h,006h,006h,006h,00ch,00dh,00eh,000h	; be58  ................
	defb 001h,005h,005h,006h,006h,00dh,006h,007h,008h,008h,008h,008h,00ch,00dh,00eh,000h	; be68  ................
	defb 001h,005h,005h,005h,005h,00dh,006h,007h,008h,007h,007h,007h,00ch,00dh,00eh,000h	; be78  ................
	defb 001h,00fh,00eh,00dh,006h,006h,002h,002h,007h,007h,007h,00bh,008h,00dh,00eh,000h	; be88  ................
	defb 001h,00fh,00eh,00dh,006h,006h,002h,002h,007h,007h,007h,00bh,006h,00dh,00eh,000h	; be98  ................
	defb 001h,001h,00fh,00bh,004h,008h,006h,006h,004h,00ch,00dh,00dh,00ch,00dh,00fh,000h	; bea8  ................
	defb 001h,001h,00fh,00bh,004h,007h,006h,006h,006h,00ch,00dh,00dh,00ch,00dh,00fh,000h	; beb8  ................
	defb 001h,001h,00fh,006h,004h,005h,006h,006h,002h,00ch,00dh,00dh,00ch,00dh,00fh,000h	; bec8  ................
	defb 001h,00fh,00fh,00eh,00dh,00ch,00bh,008h,008h,008h,00ah,00bh,00ch,00dh,00eh,000h	; bed8  ................
	defb 001h,00fh,00fh,005h,005h,00ch,00bh,007h,007h,007h,00ah,00bh,00ch,00dh,00eh,000h	; bee8  ................
	defb 001h,00fh,002h,003h,00fh,005h,005h,005h,003h,003h,00ah,006h,006h,002h,002h,000h	; bef8  ................
	defb 001h,00fh,002h,003h,00fh,005h,005h,005h,00ch,00ch,00ah,008h,008h,004h,004h,000h	; bf08  ................
	defb 001h,00fh,002h,003h,00fh,005h,005h,005h,00eh,00eh,00ah,002h,002h,007h,007h,000h	; bf18  ................
	defb 001h,00fh,002h,003h,00fh,005h,005h,005h,005h,005h,00ah,00dh,00dh,00bh,00bh,000h	; bf28  ................
	defb 001h,00fh,00fh,003h,00bh,005h,005h,005h,003h,00ch,00bh,00dh,006h,006h,006h,000h	; bf38  ................
	defb 001h,00fh,00fh,003h,00bh,005h,005h,005h,003h,00ch,00bh,004h,006h,006h,006h,000h	; bf48  ................
	defb 001h,00fh,00fh,003h,00bh,005h,005h,005h,003h,00ch,00bh,002h,00ch,00ch,00ch,000h	; bf58  ................
	defb 001h,00fh,00fh,003h,00bh,005h,005h,005h,00eh,00ch,00bh,005h,003h,003h,003h,000h	; bf68  ................
	defb 001h,001h,002h,003h,004h,005h,006h,007h,00fh,005h,00fh,005h,00fh,005h,008h,000h	; bf78  ................
	defb 001h,001h,002h,003h,004h,005h,006h,007h,00fh,005h,00fh,005h,00fh,005h,007h,000h	; bf88  ................
	defb 001h,006h,005h,006h,006h,005h,006h,00fh,008h,009h,00ah,008h,00ch,00dh,00eh,000h	; bf98  ................
	defb 001h,008h,008h,00ch,005h,005h,005h,00fh,00fh,002h,002h,007h,006h,006h,00fh,000h	; bfa8  ................
	defb 001h,008h,008h,00ch,005h,005h,005h,00fh,00fh,002h,002h,007h,007h,007h,00fh,000h	; bfb8  ................
	defb 001h,007h,007h,00ch,00fh,00fh,00fh,00fh,00fh,002h,008h,008h,008h,008h,00fh,000h	; bfc8  ................

; ----------------------------------------------------------------------
; DATOS LIBRE_01: 0xFF hasta el final del banco
;   0xbfd8..0xc000  (40 bytes)
DATA_LIBRE_01:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff8  ........
