; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 03
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS FORMAS: Diez dibujos de 4 x 4 casillas: la puerta falsa, las ocho con
;   el color de su cerradura y la que no la tiene
;   0x8000..0x80a0  (160 bytes)
DATA_FORMAS:
	defb 024h,025h,028h,029h	; 8000
	defb 026h,027h,02ah,02bh	; 8004
	defb 02ch,02dh,030h,031h	; 8008
	defb 02eh,02fh,032h,033h	; 800c
	defb 024h,025h,028h,029h	; 8010
	defb 026h,027h,034h,02bh	; 8014
	defb 02ch,02dh,030h,031h	; 8018
	defb 02eh,02fh,032h,033h	; 801c
	defb 024h,025h,028h,029h	; 8020
	defb 026h,027h,035h,02bh	; 8024
	defb 02ch,02dh,030h,031h	; 8028
	defb 02eh,02fh,032h,033h	; 802c
	defb 024h,025h,028h,029h	; 8030
	defb 026h,027h,036h,02bh	; 8034
	defb 02ch,02dh,030h,031h	; 8038
	defb 02eh,02fh,032h,033h	; 803c
	defb 024h,025h,028h,029h	; 8040
	defb 026h,027h,037h,02bh	; 8044
	defb 02ch,02dh,030h,031h	; 8048
	defb 02eh,02fh,032h,033h	; 804c
	defb 024h,025h,028h,029h	; 8050
	defb 026h,027h,038h,02bh	; 8054
	defb 02ch,02dh,030h,031h	; 8058
	defb 02eh,02fh,032h,033h	; 805c
	defb 024h,025h,028h,029h	; 8060
	defb 026h,027h,039h,02bh	; 8064
	defb 02ch,02dh,030h,031h	; 8068
	defb 02eh,02fh,032h,033h	; 806c
	defb 024h,025h,028h,029h	; 8070
	defb 026h,027h,03ah,02bh	; 8074
	defb 02ch,02dh,030h,031h	; 8078
	defb 02eh,02fh,032h,033h	; 807c
	defb 024h,025h,028h,029h	; 8080
	defb 026h,027h,03bh,02bh	; 8084
	defb 02ch,02dh,030h,031h	; 8088
	defb 02eh,02fh,032h,033h	; 808c
	defb 03ch,03dh,03fh,040h	; 8090
	defb 03eh,05eh,05eh,041h	; 8094
	defb 042h,043h,046h,047h	; 8098
	defb 044h,045h,048h,049h	; 809c

; ----------------------------------------------------------------------
; DATOS OBJETOS: Donde empiezan los objetos de cada piso (128)
;   0x80a0..0x81a0  (256 bytes)
DATA_OBJETOS:
	defw 081a0h,081b3h,081cfh,081ebh,081f8h,08205h,08218h,0822eh	; 80a0
	defw 08241h,0825dh,08267h,08277h,0828dh,082a0h,082b9h,082deh	; 80b0
	defw 082f1h,082feh,0830bh,08315h,08322h,08335h,08348h,0834fh	; 80c0
	defw 0835ch,08369h,08385h,08395h,083abh,083cdh,083feh,08414h	; 80d0
	defw 08421h,0843ah,0845fh,0846fh,0847ch,084adh,084bah,084d3h	; 80e0
	defw 084e0h,084f0h,08509h,08516h,08523h,0853ch,08564h,0857dh	; 80f0
	defw 08596h,085a9h,085d7h,085e4h,085fdh,0861fh,08635h,08642h	; 8100
	defw 0865eh,0868fh,086a8h,086c1h,086e9h,08708h,08712h,08728h	; 8110
	defw 0875ch,08769h,0879ah,087adh,087bdh,087d9h,087fbh,08829h	; 8120
	defw 0883ch,0885eh,0887dh,0889ch,088afh,088bfh,088cch,088dfh	; 8130
	defw 088efh,088f9h,08909h,0891ch,0893bh,08948h,08961h,0897dh	; 8140
	defw 0898ah,08991h,089c2h,089cfh,089dch,089e9h,089f6h,08a03h	; 8150
	defw 08a0ah,08a35h,08a48h,08a6dh,08a80h,08aa2h,08abbh,08addh	; 8160
	defw 08af3h,08b0fh,08b34h,08b50h,08b63h,08b76h,08b98h,08ba5h	; 8170
	defw 08bb2h,08bc2h,08bcfh,08bdch,08bfbh,08c1ah,08c2dh,08c3dh	; 8180
	defw 08c59h,08c8ah,08c9dh,08caah,08cb7h,08cc4h,08cd4h,08ce1h	; 8190

; ----------------------------------------------------------------------
; DATOS OBJETOS_LISTAS: Los objetos: X, Y y clase; un 0x80 acaba cada piso
;   0x81a0..0x8ce2  (2882 bytes)
DATA_OBJETOS_LISTAS:
	defb 027h,002h,018h	; 81a0
	defb 031h,002h,019h	; 81a3
	defb 03bh,002h,01ah	; 81a6
	defb 028h,01ah,022h	; 81a9
	defb 032h,01ah,023h	; 81ac
	defb 03ch,01ah,024h	; 81af
	defb 080h,030h,00ch	; 81b2
	defb 018h,036h,01ah	; 81b5
	defb 019h,008h,002h	; 81b8
	defb 01ah,032h,002h	; 81bb
	defb 01bh,008h,01eh	; 81be
	defb 022h,01ch,00eh	; 81c1
	defb 023h,01ah,01ch	; 81c4
	defb 024h,03ch,014h	; 81c7
	defb 025h,005h,010h	; 81ca
	defb 02fh,080h,006h	; 81cd
	defb 002h,018h,006h	; 81d0
	defb 012h,019h,03ah	; 81d3
	defb 012h,01ah,03ah	; 81d6
	defb 002h,01bh,028h	; 81d9
	defb 014h,022h,028h	; 81dc
	defb 00ch,023h,018h	; 81df
	defb 00ch,024h,018h	; 81e2
	defb 014h,025h,03dh	; 81e5
	defb 012h,030h,080h	; 81e8
	defb 020h,012h,018h	; 81eb
	defb 03ah,00eh,099h	; 81ee
	defb 012h,01ah,022h	; 81f1
	defb 014h,008h,047h	; 81f4
	defb 080h,00ch,002h	; 81f7
	defb 018h,034h,002h	; 81fa
	defb 019h,01ch,000h	; 81fd
	defb 022h,024h,000h	; 8200
	defb 023h,080h,034h	; 8203
	defb 000h,018h,020h	; 8206
	defb 002h,019h,000h	; 8209
	defb 00ah,01ah,02ch	; 820c
	defb 00ch,022h,010h	; 820f
	defb 008h,023h,018h	; 8212
	defb 018h,024h,080h	; 8215
	defb 024h,00eh,018h	; 8218
	defb 016h,00eh,019h	; 821b
	defb 038h,016h,01ah	; 821e
	defb 006h,008h,022h	; 8221
	defb 006h,018h,023h	; 8224
	defb 006h,010h,024h	; 8227
	defb 038h,006h,047h	; 822a
	defb 080h,004h,016h	; 822d
	defb 018h,038h,01ch	; 8230
	defb 019h,002h,000h	; 8233
	defb 01ah,024h,018h	; 8236
	defb 022h,016h,010h	; 8239
	defb 023h,01ah,010h	; 823c
	defb 024h,080h,026h	; 823f
	defb 00eh,018h,008h	; 8242
	defb 012h,019h,036h	; 8245
	defb 008h,01ah,036h	; 8248
	defb 018h,01bh,032h	; 824b
	defb 016h,022h,00ch	; 824e
	defb 01ah,023h,01ch	; 8251
	defb 014h,024h,010h	; 8254
	defb 01ch,025h,03eh	; 8257
	defb 000h,047h,080h	; 825a
	defb 02ah,010h,097h	; 825d
	defb 01ah,012h,018h	; 8260
	defb 016h,002h,022h	; 8263
	defb 080h,021h,004h	; 8266
	defb 018h,004h,014h	; 8269
	defb 019h,035h,012h	; 826c
	defb 09ah,00ch,006h	; 826f
	defb 022h,004h,00ch	; 8272
	defb 023h,080h,00eh	; 8275
	defb 006h,097h,01eh	; 8278
	defb 006h,018h,03eh	; 827b
	defb 006h,019h,02eh	; 827e
	defb 006h,01ah,02ah	; 8281
	defb 018h,022h,028h	; 8284
	defb 00ch,02dh,00ah	; 8287
	defb 018h,024h,080h	; 828a
	defb 024h,002h,018h	; 828d
	defb 024h,016h,019h	; 8290
	defb 002h,004h,01ah	; 8293
	defb 024h,01ch,022h	; 8296
	defb 038h,018h,023h	; 8299
	defb 018h,018h,024h	; 829c
	defb 080h,01fh,002h	; 829f
	defb 018h,03ch,010h	; 82a2
	defb 019h,024h,000h	; 82a5
	defb 021h,00ch,010h	; 82a8
	defb 021h,03ch,01ah	; 82ab
	defb 021h,038h,006h	; 82ae
	defb 022h,01fh,01ah	; 82b1
	defb 023h,038h,01eh	; 82b4
	defb 047h,080h,022h	; 82b7
	defb 006h,018h,004h	; 82ba
	defb 016h,019h,022h	; 82bd
	defb 010h,01ah,02ah	; 82c0
	defb 016h,021h,02eh	; 82c3
	defb 016h,021h,036h	; 82c6
	defb 016h,021h,03ah	; 82c9
	defb 016h,021h,03eh	; 82cc
	defb 016h,021h,006h	; 82cf
	defb 00eh,022h,032h	; 82d2
	defb 016h,023h,02ch	; 82d5
	defb 008h,024h,022h	; 82d8
	defb 01ah,031h,080h	; 82db
	defb 023h,002h,018h	; 82de
	defb 025h,00ah,019h	; 82e1
	defb 020h,018h,01ah	; 82e4
	defb 030h,000h,022h	; 82e7
	defb 012h,004h,023h	; 82ea
	defb 032h,018h,024h	; 82ed
	defb 080h,023h,002h	; 82f0
	defb 018h,037h,002h	; 82f3
	defb 019h,016h,008h	; 82f6
	defb 022h,02eh,004h	; 82f9
	defb 023h,080h,026h	; 82fc
	defb 004h,018h,038h	; 82ff
	defb 016h,019h,00ah	; 8302
	defb 014h,022h,036h	; 8305
	defb 00ch,023h,080h	; 8308
	defb 023h,004h,018h	; 830b
	defb 02ch,002h,020h	; 830e
	defb 000h,008h,022h	; 8311
	defb 080h,013h,002h	; 8314
	defb 018h,02bh,002h	; 8317
	defb 019h,020h,00ah	; 831a
	defb 022h,020h,018h	; 831d
	defb 023h,080h,039h	; 8320
	defb 004h,018h,02ch	; 8323
	defb 006h,019h,039h	; 8326
	defb 012h,01ah,010h	; 8329
	defb 00ch,022h,010h	; 832c
	defb 014h,023h,010h	; 832f
	defb 010h,024h,080h	; 8332
	defb 016h,002h,018h	; 8335
	defb 012h,00ah,019h	; 8338
	defb 038h,016h,01ah	; 833b
	defb 026h,000h,022h	; 833e
	defb 020h,014h,023h	; 8341
	defb 030h,00eh,024h	; 8344
	defb 080h,022h,002h	; 8347
	defb 018h,00ch,006h	; 834a
	defb 022h,080h,021h	; 834d
	defb 002h,018h,019h	; 8350
	defb 01ah,019h,032h	; 8353
	defb 000h,022h,004h	; 8356
	defb 01ch,023h,080h	; 8359
	defb 020h,00eh,018h	; 835c
	defb 024h,00eh,019h	; 835f
	defb 004h,00ah,022h	; 8362
	defb 036h,00ah,023h	; 8365
	defb 080h,00ah,002h	; 8368
	defb 018h,018h,002h	; 836b
	defb 019h,036h,002h	; 836e
	defb 01ah,028h,002h	; 8371
	defb 01bh,030h,010h	; 8374
	defb 022h,020h,016h	; 8377
	defb 023h,010h,010h	; 837a
	defb 024h,020h,010h	; 837d
	defb 025h,020h,002h	; 8380
	defb 047h,080h,002h	; 8383
	defb 002h,018h,025h	; 8386
	defb 004h,019h,02fh	; 8389
	defb 010h,09ah,01ah	; 838c
	defb 008h,022h,000h	; 838f
	defb 00ah,023h,080h	; 8392
	defb 004h,008h,097h	; 8395
	defb 004h,002h,018h	; 8398
	defb 004h,018h,019h	; 839b
	defb 004h,012h,01ah	; 839e
	defb 020h,004h,022h	; 83a1
	defb 038h,004h,023h	; 83a4
	defb 020h,01ah,024h	; 83a7
	defb 080h,027h,002h	; 83aa
	defb 097h,007h,002h	; 83ad
	defb 018h,019h,002h	; 83b0
	defb 019h,039h,002h	; 83b3
	defb 01ah,010h,002h	; 83b6
	defb 01ch,030h,002h	; 83b9
	defb 01dh,019h,012h	; 83bc
	defb 022h,007h,012h	; 83bf
	defb 023h,027h,012h	; 83c2
	defb 024h,010h,006h	; 83c5
	defb 026h,039h,012h	; 83c8
	defb 027h,080h,004h	; 83cb
	defb 002h,018h,034h	; 83ce
	defb 002h,019h,03ah	; 83d1
	defb 002h,01ah,00ah	; 83d4
	defb 002h,01bh,012h	; 83d7
	defb 002h,01ch,016h	; 83da
	defb 004h,01dh,028h	; 83dd
	defb 004h,01eh,02ch	; 83e0
	defb 002h,01fh,004h	; 83e3
	defb 01ah,022h,036h	; 83e6
	defb 01ah,023h,03ah	; 83e9
	defb 01ah,024h,008h	; 83ec
	defb 01ah,025h,010h	; 83ef
	defb 01ch,026h,01ch	; 83f2
	defb 01ah,027h,022h	; 83f5
	defb 01ah,028h,02eh	; 83f8
	defb 01ch,029h,080h	; 83fb
	defb 007h,002h,018h	; 83fe
	defb 02fh,002h,019h	; 8401
	defb 037h,014h,01ah	; 8404
	defb 02ah,014h,022h	; 8407
	defb 006h,014h,023h	; 840a
	defb 01ch,004h,024h	; 840d
	defb 01eh,00ch,047h	; 8410
	defb 080h,005h,002h	; 8413
	defb 018h,025h,01ah	; 8416
	defb 019h,01ah,004h	; 8419
	defb 022h,034h,000h	; 841c
	defb 023h,080h,039h	; 841f
	defb 004h,097h,005h	; 8422
	defb 004h,018h,039h	; 8425
	defb 014h,019h,005h	; 8428
	defb 014h,01ah,022h	; 842b
	defb 012h,021h,022h	; 842e
	defb 00ah,022h,01ch	; 8431
	defb 012h,023h,01ch	; 8434
	defb 00ah,024h,080h	; 8437
	defb 00ah,00ch,097h	; 843a
	defb 024h,00ch,097h	; 843d
	defb 036h,00ch,097h	; 8440
	defb 01ch,012h,097h	; 8443
	defb 012h,002h,018h	; 8446
	defb 02eh,002h,019h	; 8449
	defb 01ch,004h,021h	; 844c
	defb 012h,014h,021h	; 844f
	defb 024h,01eh,021h	; 8452
	defb 036h,01eh,021h	; 8455
	defb 02eh,014h,022h	; 8458
	defb 00ah,01eh,023h	; 845b
	defb 080h,005h,00eh	; 845e
	defb 018h,031h,012h	; 8461
	defb 019h,025h,004h	; 8464
	defb 022h,017h,01ah	; 8467
	defb 023h,01fh,00ah	; 846a
	defb 032h,080h,006h	; 846d
	defb 002h,018h,009h	; 8470
	defb 014h,019h,012h	; 8473
	defb 01ch,022h,035h	; 8476
	defb 008h,023h,080h	; 8479
	defb 006h,002h,018h	; 847c
	defb 038h,002h,019h	; 847f
	defb 006h,016h,01ah	; 8482
	defb 005h,00ch,01bh	; 8485
	defb 022h,002h,01ch	; 8488
	defb 038h,016h,01dh	; 848b
	defb 039h,00ch,01eh	; 848e
	defb 01ch,016h,01fh	; 8491
	defb 014h,006h,022h	; 8494
	defb 02ah,006h,023h	; 8497
	defb 014h,01ah,024h	; 849a
	defb 010h,010h,025h	; 849d
	defb 01ch,006h,026h	; 84a0
	defb 02ah,01ah,027h	; 84a3
	defb 02eh,010h,028h	; 84a6
	defb 022h,01ah,029h	; 84a9
	defb 080h,038h,002h	; 84ac
	defb 018h,006h,002h	; 84af
	defb 019h,018h,00ch	; 84b2
	defb 022h,026h,00ch	; 84b5
	defb 023h,080h,004h	; 84b8
	defb 002h,018h,03ah	; 84bb
	defb 002h,019h,019h	; 84be
	defb 006h,01ah,025h	; 84c1
	defb 006h,01bh,008h	; 84c4
	defb 016h,022h,036h	; 84c7
	defb 016h,023h,010h	; 84ca
	defb 00ah,024h,02eh	; 84cd
	defb 00ah,025h,080h	; 84d0
	defb 010h,00ah,018h	; 84d3
	defb 02eh,014h,019h	; 84d6
	defb 03eh,010h,022h	; 84d9
	defb 000h,010h,023h	; 84dc
	defb 080h,004h,002h	; 84df
	defb 018h,019h,00ch	; 84e2
	defb 019h,01ah,006h	; 84e5
	defb 022h,026h,01ah	; 84e8
	defb 023h,038h,006h	; 84eb
	defb 033h,080h,02eh	; 84ee
	defb 01eh,097h,014h	; 84f1
	defb 00ah,097h,03bh	; 84f4
	defb 008h,018h,025h	; 84f7
	defb 014h,019h,006h	; 84fa
	defb 018h,021h,01ch	; 84fd
	defb 01eh,021h,000h	; 8500
	defb 01eh,022h,016h	; 8503
	defb 016h,023h,080h	; 8506
	defb 03bh,002h,018h	; 8509
	defb 021h,016h,019h	; 850c
	defb 012h,012h,022h	; 850f
	defb 02eh,016h,023h	; 8512
	defb 080h,002h,002h	; 8515
	defb 018h,03ch,01ah	; 8518
	defb 019h,034h,006h	; 851b
	defb 022h,022h,01eh	; 851e
	defb 023h,080h,006h	; 8521
	defb 002h,018h,00ah	; 8524
	defb 002h,019h,02ch	; 8527
	defb 018h,01ah,03ch	; 852a
	defb 018h,01bh,01ah	; 852d
	defb 010h,022h,03ch	; 8530
	defb 006h,023h,02ch	; 8533
	defb 01ch,024h,03ch	; 8536
	defb 01ch,025h,080h	; 8539
	defb 004h,00ah,018h	; 853c
	defb 032h,00ah,019h	; 853f
	defb 01bh,006h,01ah	; 8542
	defb 03bh,006h,01bh	; 8545
	defb 025h,014h,01ch	; 8548
	defb 011h,014h,01dh	; 854b
	defb 01ah,004h,02eh	; 854e
	defb 01ch,004h,02dh	; 8551
	defb 01bh,01ch,024h	; 8554
	defb 03bh,014h,025h	; 8557
	defb 038h,006h,026h	; 855a
	defb 03eh,006h,027h	; 855d
	defb 00ah,01ah,047h	; 8560
	defb 080h,006h,002h	; 8563
	defb 097h,016h,00ah	; 8566
	defb 097h,022h,00eh	; 8569
	defb 097h,018h,004h	; 856c
	defb 097h,002h,002h	; 856f
	defb 018h,02eh,012h	; 8572
	defb 019h,024h,006h	; 8575
	defb 022h,028h,006h	; 8578
	defb 023h,080h,016h	; 857b
	defb 002h,097h,006h	; 857e
	defb 002h,018h,036h	; 8581
	defb 002h,019h,026h	; 8584
	defb 002h,01ah,00eh	; 8587
	defb 016h,021h,02eh	; 858a
	defb 016h,022h,01eh	; 858d
	defb 016h,023h,03eh	; 8590
	defb 016h,024h,080h	; 8593
	defb 02eh,012h,097h	; 8596
	defb 004h,002h,018h	; 8599
	defb 02ch,01ch,019h	; 859c
	defb 02eh,016h,021h	; 859f
	defb 034h,00ch,022h	; 85a2
	defb 028h,00ch,023h	; 85a5
	defb 080h,03dh,014h	; 85a8
	defb 097h,01bh,018h	; 85ab
	defb 097h,027h,006h	; 85ae
	defb 097h,00bh,00ah	; 85b1
	defb 018h,013h,002h	; 85b4
	defb 019h,03bh,000h	; 85b7
	defb 01ah,024h,018h	; 85ba
	defb 01bh,03dh,00ch	; 85bd
	defb 021h,021h,00ah	; 85c0
	defb 021h,021h,014h	; 85c3
	defb 021h,027h,014h	; 85c6
	defb 021h,01bh,010h	; 85c9
	defb 022h,02bh,01ah	; 85cc
	defb 023h,021h,004h	; 85cf
	defb 024h,003h,00ch	; 85d2
	defb 025h,080h,005h	; 85d5
	defb 002h,018h,039h	; 85d8
	defb 000h,019h,011h	; 85db
	defb 008h,022h,02dh	; 85de
	defb 002h,023h,080h	; 85e1
	defb 013h,012h,018h	; 85e4
	defb 012h,002h,019h	; 85e7
	defb 031h,012h,01ah	; 85ea
	defb 037h,002h,01bh	; 85ed
	defb 025h,01ah,022h	; 85f0
	defb 017h,00eh,023h	; 85f3
	defb 03ch,014h,024h	; 85f6
	defb 025h,006h,025h	; 85f9
	defb 080h,006h,002h	; 85fc
	defb 018h,00eh,010h	; 85ff
	defb 021h,01ch,010h	; 8602
	defb 021h,02ah,010h	; 8605
	defb 021h,038h,010h	; 8608
	defb 021h,006h,01ah	; 860b
	defb 021h,014h,01ah	; 860e
	defb 021h,022h,01ah	; 8611
	defb 021h,030h,01ah	; 8614
	defb 022h,032h,018h	; 8617
	defb 034h,030h,016h	; 861a
	defb 047h,080h,02ch	; 861d
	defb 006h,097h,002h	; 8620
	defb 01ch,097h,00fh	; 8623
	defb 002h,018h,01bh	; 8626
	defb 002h,019h,01bh	; 8629
	defb 00ah,022h,00fh	; 862c
	defb 00ah,023h,006h	; 862f
	defb 00ah,035h,080h	; 8632
	defb 037h,002h,018h	; 8635
	defb 03dh,00ah,019h	; 8638
	defb 00dh,012h,022h	; 863b
	defb 028h,016h,023h	; 863e
	defb 080h,03bh,004h	; 8641
	defb 018h,034h,00ch	; 8644
	defb 019h,018h,004h	; 8647
	defb 01ah,01eh,008h	; 864a
	defb 01bh,02eh,01eh	; 864d
	defb 022h,03eh,00eh	; 8650
	defb 023h,017h,00ch	; 8653
	defb 024h,01eh,012h	; 8656
	defb 025h,003h,004h	; 8659
	defb 036h,080h,010h	; 865c
	defb 002h,098h,014h	; 865f
	defb 002h,099h,018h	; 8662
	defb 002h,09ah,01ch	; 8665
	defb 002h,09bh,020h	; 8668
	defb 002h,01ch,024h	; 866b
	defb 002h,09dh,028h	; 866e
	defb 002h,01eh,02ch	; 8671
	defb 002h,09fh,000h	; 8674
	defb 008h,021h,004h	; 8677
	defb 016h,021h,036h	; 867a
	defb 016h,021h,01ch	; 867d
	defb 01ah,021h,024h	; 8680
	defb 01eh,021h,02ah	; 8683
	defb 01eh,021h,006h	; 8686
	defb 01eh,026h,020h	; 8689
	defb 01eh,028h,080h	; 868c
	defb 03eh,014h,097h	; 868f
	defb 03ah,002h,018h	; 8692
	defb 000h,006h,019h	; 8695
	defb 014h,012h,01ah	; 8698
	defb 039h,010h,022h	; 869b
	defb 007h,016h,023h	; 869e
	defb 01eh,01eh,024h	; 86a1
	defb 02eh,00ch,037h	; 86a4
	defb 080h,021h,002h	; 86a7
	defb 097h,027h,002h	; 86aa
	defb 097h,036h,002h	; 86ad
	defb 018h,036h,012h	; 86b0
	defb 019h,021h,004h	; 86b3
	defb 021h,027h,004h	; 86b6
	defb 021h,002h,016h	; 86b9
	defb 022h,02ah,012h	; 86bc
	defb 023h,080h,007h	; 86bf
	defb 012h,097h,037h	; 86c2
	defb 012h,097h,007h	; 86c5
	defb 002h,097h,037h	; 86c8
	defb 002h,097h,019h	; 86cb
	defb 00ah,018h,025h	; 86ce
	defb 00ah,019h,007h	; 86d1
	defb 01ch,021h,037h	; 86d4
	defb 01ch,021h,007h	; 86d7
	defb 00ch,021h,037h	; 86da
	defb 00ch,021h,019h	; 86dd
	defb 014h,022h,025h	; 86e0
	defb 014h,023h,01fh	; 86e3
	defb 002h,038h,080h	; 86e6
	defb 01fh,002h,097h	; 86e9
	defb 01fh,00ah,097h	; 86ec
	defb 01fh,012h,018h	; 86ef
	defb 01fh,01ah,099h	; 86f2
	defb 005h,006h,021h	; 86f5
	defb 039h,006h,021h	; 86f8
	defb 005h,01eh,021h	; 86fb
	defb 039h,01eh,021h	; 86fe
	defb 020h,00ch,022h	; 8701
	defb 024h,004h,039h	; 8704
	defb 080h,03eh,014h	; 8707
	defb 018h,006h,000h	; 870a
	defb 099h,00ch,000h	; 870d
	defb 022h,080h,005h	; 8710
	defb 002h,018h,022h	; 8713
	defb 014h,019h,001h	; 8716
	defb 018h,01ah,02eh	; 8719
	defb 008h,021h,03ah	; 871c
	defb 006h,022h,013h	; 871f
	defb 01ah,023h,00ah	; 8722
	defb 01ah,024h,080h	; 8725
	defb 02dh,01ch,097h	; 8728
	defb 03eh,012h,097h	; 872b
	defb 033h,018h,018h	; 872e
	defb 003h,002h,019h	; 8731
	defb 03bh,01ch,01ah	; 8734
	defb 00fh,012h,01bh	; 8737
	defb 01bh,01eh,01ch	; 873a
	defb 01bh,00ch,09dh	; 873d
	defb 015h,01ch,021h	; 8740
	defb 031h,012h,021h	; 8743
	defb 00fh,008h,021h	; 8746
	defb 021h,012h,022h	; 8749
	defb 035h,002h,023h	; 874c
	defb 01fh,008h,024h	; 874f
	defb 007h,016h,025h	; 8752
	defb 012h,00eh,026h	; 8755
	defb 004h,01ch,047h	; 8758
	defb 080h,01fh,002h	; 875b
	defb 018h,01fh,016h	; 875e
	defb 019h,039h,010h	; 8761
	defb 022h,005h,010h	; 8764
	defb 023h,080h,006h	; 8767
	defb 016h,018h,038h	; 876a
	defb 016h,019h,01fh	; 876d
	defb 00ch,01ah,01fh	; 8770
	defb 004h,01bh,006h	; 8773
	defb 00ah,01ch,01bh	; 8776
	defb 004h,01dh,023h	; 8779
	defb 004h,01eh,038h	; 877c
	defb 00ah,01fh,006h	; 877f
	defb 01ah,022h,038h	; 8782
	defb 01ah,023h,01fh	; 8785
	defb 01ch,024h,01fh	; 8788
	defb 006h,025h,006h	; 878b
	defb 00eh,026h,01bh	; 878e
	defb 006h,027h,023h	; 8791
	defb 006h,028h,038h	; 8794
	defb 00eh,029h,080h	; 8797
	defb 01ah,002h,097h	; 879a
	defb 020h,002h,097h	; 879d
	defb 00ah,002h,018h	; 87a0
	defb 032h,002h,019h	; 87a3
	defb 032h,00eh,022h	; 87a6
	defb 00ah,00eh,023h	; 87a9
	defb 080h,004h,002h	; 87ac
	defb 018h,038h,016h	; 87af
	defb 019h,004h,006h	; 87b2
	defb 022h,038h,01ah	; 87b5
	defb 023h,015h,01ah	; 87b8
	defb 03ah,080h,031h	; 87bb
	defb 010h,097h,037h	; 87be
	defb 010h,097h,03bh	; 87c1
	defb 014h,097h,027h	; 87c4
	defb 010h,018h,038h	; 87c7
	defb 002h,019h,025h	; 87ca
	defb 002h,01ah,027h	; 87cd
	defb 01ch,022h,033h	; 87d0
	defb 006h,023h,01ch	; 87d3
	defb 01ch,024h,080h	; 87d6
	defb 032h,014h,018h	; 87d9
	defb 036h,014h,019h	; 87dc
	defb 03ah,014h,01ah	; 87df
	defb 024h,01eh,021h	; 87e2
	defb 03eh,00ch,021h	; 87e5
	defb 01eh,00eh,021h	; 87e8
	defb 006h,014h,021h	; 87eb
	defb 01ch,018h,021h	; 87ee
	defb 00eh,01eh,022h	; 87f1
	defb 036h,006h,023h	; 87f4
	defb 026h,008h,024h	; 87f7
	defb 080h,02ch,008h	; 87fa
	defb 097h,03ch,008h	; 87fd
	defb 097h,00ch,008h	; 8800
	defb 097h,004h,008h	; 8803
	defb 018h,014h,008h	; 8806
	defb 019h,034h,008h	; 8809
	defb 01ah,020h,008h	; 880c
	defb 09bh,004h,014h	; 880f
	defb 021h,00ch,014h	; 8812
	defb 021h,024h,014h	; 8815
	defb 021h,034h,014h	; 8818
	defb 021h,014h,014h	; 881b
	defb 021h,02ch,014h	; 881e
	defb 022h,03ch,014h	; 8821
	defb 023h,01ch,014h	; 8824
	defb 024h,080h,003h	; 8827
	defb 002h,018h,00bh	; 882a
	defb 018h,019h,01dh	; 882d
	defb 016h,01ah,025h	; 8830
	defb 008h,022h,039h	; 8833
	defb 018h,023h,038h	; 8836
	defb 008h,024h,080h	; 8839
	defb 029h,016h,097h	; 883c
	defb 034h,018h,097h	; 883f
	defb 00bh,01ch,097h	; 8842
	defb 039h,002h,097h	; 8845
	defb 015h,008h,097h	; 8848
	defb 007h,00ah,097h	; 884b
	defb 017h,016h,018h	; 884e
	defb 01eh,002h,019h	; 8851
	defb 024h,00eh,021h	; 8854
	defb 036h,00eh,022h	; 8857
	defb 006h,016h,023h	; 885a
	defb 080h,02bh,01ah	; 885d
	defb 097h,01ah,01ch	; 8860
	defb 097h,01ah,014h	; 8863
	defb 097h,00ch,018h	; 8866
	defb 018h,038h,012h	; 8869
	defb 019h,003h,00eh	; 886c
	defb 01ah,024h,00ch	; 886f
	defb 021h,03ah,006h	; 8872
	defb 022h,004h,004h	; 8875
	defb 023h,016h,008h	; 8878
	defb 024h,080h,008h	; 887b
	defb 006h,018h,01fh	; 887e
	defb 002h,019h,036h	; 8881
	defb 006h,01ah,00eh	; 8884
	defb 016h,021h,020h	; 8887
	defb 016h,021h,028h	; 888a
	defb 016h,021h,038h	; 888d
	defb 016h,021h,006h	; 8890
	defb 016h,022h,016h	; 8893
	defb 016h,023h,030h	; 8896
	defb 016h,024h,080h	; 8899
	defb 008h,00ah,018h	; 889c
	defb 038h,00ah,019h	; 889f
	defb 020h,002h,01ah	; 88a2
	defb 038h,014h,022h	; 88a5
	defb 008h,014h,023h	; 88a8
	defb 020h,01ch,024h	; 88ab
	defb 080h,004h,004h	; 88ae
	defb 098h,02ch,008h	; 88b1
	defb 019h,02ch,018h	; 88b4
	defb 023h,02bh,018h	; 88b7
	defb 03bh,02dh,018h	; 88ba
	defb 03ch,080h,010h	; 88bd
	defb 01ch,018h,01ch	; 88c0
	defb 010h,019h,010h	; 88c3
	defb 01eh,022h,01ch	; 88c6
	defb 012h,023h,080h	; 88c9
	defb 009h,002h,018h	; 88cc
	defb 007h,010h,019h	; 88cf
	defb 026h,008h,01ah	; 88d2
	defb 01ch,000h,022h	; 88d5
	defb 02eh,01ch,023h	; 88d8
	defb 039h,006h,024h	; 88db
	defb 080h,01ah,00eh	; 88de
	defb 018h,032h,012h	; 88e1
	defb 019h,006h,01ah	; 88e4
	defb 022h,02ch,000h	; 88e7
	defb 02dh,004h,01eh	; 88ea
	defb 047h,080h,002h	; 88ed
	defb 00eh,018h,005h	; 88f0
	defb 010h,022h,02eh	; 88f3
	defb 01eh,03dh,080h	; 88f6
	defb 031h,002h,018h	; 88f9
	defb 039h,002h,019h	; 88fc
	defb 008h,006h,022h	; 88ff
	defb 008h,01ah,023h	; 8902
	defb 026h,003h,03eh	; 8905
	defb 080h,01dh,004h	; 8908
	defb 018h,009h,004h	; 890b
	defb 019h,031h,004h	; 890e
	defb 01ah,01dh,01ah	; 8911
	defb 022h,009h,018h	; 8914
	defb 023h,031h,018h	; 8917
	defb 024h,080h,011h	; 891a
	defb 002h,097h,02fh	; 891d
	defb 002h,097h,020h	; 8920
	defb 002h,018h,03bh	; 8923
	defb 002h,019h,005h	; 8926
	defb 002h,09ah,005h	; 8929
	defb 012h,021h,03bh	; 892c
	defb 012h,021h,005h	; 892f
	defb 01ch,022h,03bh	; 8932
	defb 01ch,023h,020h	; 8935
	defb 00eh,03fh,080h	; 8938
	defb 003h,002h,018h	; 893b
	defb 02dh,010h,099h	; 893e
	defb 01dh,00ah,022h	; 8941
	defb 013h,004h,040h	; 8944
	defb 080h,020h,006h	; 8947
	defb 018h,010h,008h	; 894a
	defb 021h,008h,01ch	; 894d
	defb 021h,028h,01ch	; 8950
	defb 021h,038h,01ch	; 8953
	defb 021h,030h,008h	; 8956
	defb 021h,018h,01ch	; 8959
	defb 022h,004h,018h	; 895c
	defb 041h,080h,01bh	; 895f
	defb 00eh,018h,01eh	; 8962
	defb 002h,019h,021h	; 8965
	defb 00eh,01ah,035h	; 8968
	defb 01ah,021h,007h	; 896b
	defb 01ah,021h,007h	; 896e
	defb 006h,022h,01eh	; 8971
	defb 01ah,023h,035h	; 8974
	defb 006h,024h,00eh	; 8977
	defb 004h,042h,080h	; 897a
	defb 004h,00ah,018h	; 897d
	defb 005h,016h,019h	; 8980
	defb 035h,00ch,022h	; 8983
	defb 00fh,01ah,023h	; 8986
	defb 080h,033h,00ah	; 8989
	defb 098h,009h,00dh	; 898c
	defb 043h,080h,013h	; 898f
	defb 00ch,097h,019h	; 8992
	defb 00ch,097h,02bh	; 8995
	defb 00ch,097h,031h	; 8998
	defb 00ch,097h,037h	; 899b
	defb 00ch,097h,007h	; 899e
	defb 00ch,097h,00dh	; 89a1
	defb 00ch,018h,025h	; 89a4
	defb 00ch,019h,00ah	; 89a7
	defb 006h,021h,010h	; 89aa
	defb 006h,021h,016h	; 89ad
	defb 006h,021h,022h	; 89b0
	defb 006h,021h,028h	; 89b3
	defb 006h,021h,02eh	; 89b6
	defb 006h,021h,034h	; 89b9
	defb 006h,022h,01ch	; 89bc
	defb 006h,023h,080h	; 89bf
	defb 00ah,006h,097h	; 89c2
	defb 034h,006h,018h	; 89c5
	defb 020h,006h,021h	; 89c8
	defb 01eh,01ch,022h	; 89cb
	defb 080h,023h,00ch	; 89ce
	defb 018h,03dh,00eh	; 89d1
	defb 019h,019h,014h	; 89d4
	defb 022h,003h,008h	; 89d7
	defb 023h,080h,011h	; 89da
	defb 00eh,018h,003h	; 89dd
	defb 00eh,019h,029h	; 89e0
	defb 002h,022h,03eh	; 89e3
	defb 016h,023h,080h	; 89e6
	defb 01ah,004h,018h	; 89e9
	defb 03ah,01ch,019h	; 89ec
	defb 018h,00ch,022h	; 89ef
	defb 038h,004h,023h	; 89f2
	defb 080h,035h,016h	; 89f5
	defb 018h,01dh,00ch	; 89f8
	defb 019h,029h,012h	; 89fb
	defb 022h,01ch,01eh	; 89fe
	defb 023h,080h,017h	; 8a01
	defb 004h,018h,036h	; 8a04
	defb 018h,022h,080h	; 8a07
	defb 01ah,004h,097h	; 8a0a
	defb 021h,014h,097h	; 8a0d
	defb 005h,002h,018h	; 8a10
	defb 02ah,004h,019h	; 8a13
	defb 00eh,016h,01ah	; 8a16
	defb 038h,006h,01bh	; 8a19
	defb 03ch,016h,01ch	; 8a1c
	defb 00eh,01eh,021h	; 8a1f
	defb 03ah,01eh,021h	; 8a22
	defb 022h,000h,022h	; 8a25
	defb 008h,00ah,023h	; 8a28
	defb 01ah,00eh,024h	; 8a2b
	defb 02ah,010h,025h	; 8a2e
	defb 038h,00eh,026h	; 8a31
	defb 080h,031h,012h	; 8a34
	defb 018h,010h,00ah	; 8a37
	defb 019h,039h,008h	; 8a3a
	defb 01ah,022h,002h	; 8a3d
	defb 022h,01eh,018h	; 8a40
	defb 023h,036h,004h	; 8a43
	defb 024h,080h,01ah	; 8a46
	defb 002h,097h,024h	; 8a49
	defb 002h,097h,004h	; 8a4c
	defb 002h,018h,03ah	; 8a4f
	defb 002h,019h,010h	; 8a52
	defb 00ch,01ch,030h	; 8a55
	defb 00ch,01dh,004h	; 8a58
	defb 01ch,021h,03ah	; 8a5b
	defb 01ch,021h,01ah	; 8a5e
	defb 01ch,022h,024h	; 8a61
	defb 01ch,023h,010h	; 8a64
	defb 012h,026h,030h	; 8a67
	defb 012h,027h,080h	; 8a6a
	defb 023h,012h,018h	; 8a6d
	defb 016h,014h,019h	; 8a70
	defb 009h,002h,01ah	; 8a73
	defb 036h,008h,022h	; 8a76
	defb 039h,008h,023h	; 8a79
	defb 03ch,008h,024h	; 8a7c
	defb 080h,038h,004h	; 8a7f
	defb 018h,038h,018h	; 8a82
	defb 019h,038h,00eh	; 8a85
	defb 01ah,015h,00ch	; 8a88
	defb 01bh,00bh,018h	; 8a8b
	defb 01ch,022h,018h	; 8a8e
	defb 021h,02ah,018h	; 8a91
	defb 022h,022h,00eh	; 8a94
	defb 023h,022h,004h	; 8a97
	defb 024h,02ah,004h	; 8a9a
	defb 025h,02ah,00eh	; 8a9d
	defb 026h,080h,037h	; 8aa0
	defb 002h,018h,007h	; 8aa3
	defb 002h,019h,012h	; 8aa6
	defb 01ah,01ah,029h	; 8aa9
	defb 002h,01bh,012h	; 8aac
	defb 008h,022h,010h	; 8aaf
	defb 006h,023h,010h	; 8ab2
	defb 008h,024h,012h	; 8ab5
	defb 006h,025h,080h	; 8ab8
	defb 01fh,000h,097h	; 8abb
	defb 00bh,002h,018h	; 8abe
	defb 033h,002h,019h	; 8ac1
	defb 03ah,004h,021h	; 8ac4
	defb 004h,00ch,021h	; 8ac7
	defb 011h,00ch,021h	; 8aca
	defb 018h,014h,021h	; 8acd
	defb 02dh,014h,021h	; 8ad0
	defb 03ah,014h,021h	; 8ad3
	defb 026h,014h,022h	; 8ad6
	defb 004h,01ch,023h	; 8ad9
	defb 080h,003h,01ch	; 8adc
	defb 018h,034h,00eh	; 8adf
	defb 019h,03ch,000h	; 8ae2
	defb 021h,02ah,010h	; 8ae5
	defb 021h,038h,01ah	; 8ae8
	defb 021h,03ch,01ah	; 8aeb
	defb 022h,02eh,010h	; 8aee
	defb 023h,080h,020h	; 8af1
	defb 002h,018h,00ah	; 8af4
	defb 002h,019h,036h	; 8af7
	defb 002h,01ah,00ah	; 8afa
	defb 00eh,021h,036h	; 8afd
	defb 00eh,021h,020h	; 8b00
	defb 01ah,021h,036h	; 8b03
	defb 01ah,022h,00ah	; 8b06
	defb 01ah,023h,020h	; 8b09
	defb 00eh,024h,080h	; 8b0c
	defb 006h,002h,018h	; 8b0f
	defb 030h,01ch,019h	; 8b12
	defb 01ch,00eh,01ah	; 8b15
	defb 00eh,002h,01bh	; 8b18
	defb 024h,00eh,01ch	; 8b1b
	defb 038h,01ch,01dh	; 8b1e
	defb 006h,010h,022h	; 8b21
	defb 030h,00ah,023h	; 8b24
	defb 01ch,01ch,024h	; 8b27
	defb 00eh,010h,025h	; 8b2a
	defb 024h,01ch,026h	; 8b2d
	defb 038h,00ah,027h	; 8b30
	defb 080h,020h,002h	; 8b33
	defb 018h,008h,00ch	; 8b36
	defb 021h,014h,00ch	; 8b39
	defb 021h,02ch,00ch	; 8b3c
	defb 021h,038h,00ch	; 8b3f
	defb 021h,008h,018h	; 8b42
	defb 021h,014h,018h	; 8b45
	defb 021h,038h,018h	; 8b48
	defb 021h,02ch,018h	; 8b4b
	defb 022h,080h,014h	; 8b4e
	defb 002h,018h,02ch	; 8b51
	defb 002h,019h,032h	; 8b54
	defb 012h,021h,00eh	; 8b57
	defb 012h,021h,026h	; 8b5a
	defb 012h,022h,01ah	; 8b5d
	defb 012h,023h,080h	; 8b60
	defb 018h,00ch,018h	; 8b63
	defb 030h,01ah,019h	; 8b66
	defb 036h,004h,021h	; 8b69
	defb 022h,00eh,022h	; 8b6c
	defb 007h,004h,023h	; 8b6f
	defb 024h,01ah,044h	; 8b72
	defb 080h,022h,002h	; 8b75
	defb 097h,01eh,010h	; 8b78
	defb 018h,03ah,018h	; 8b7b
	defb 019h,00ah,016h	; 8b7e
	defb 01ah,03ch,000h	; 8b81
	defb 01bh,008h,00eh	; 8b84
	defb 01ch,020h,01eh	; 8b87
	defb 022h,034h,018h	; 8b8a
	defb 023h,03eh,00ch	; 8b8d
	defb 024h,034h,00ah	; 8b90
	defb 025h,00ah,002h	; 8b93
	defb 026h,080h,004h	; 8b96
	defb 00ch,020h,008h	; 8b99
	defb 00ch,020h,038h	; 8b9c
	defb 00ch,020h,03ch	; 8b9f
	defb 00ch,020h,080h	; 8ba2
	defb 004h,00ch,020h	; 8ba5
	defb 008h,00ch,020h	; 8ba8
	defb 038h,00ch,020h	; 8bab
	defb 03ch,00ch,020h	; 8bae
	defb 080h,004h,00ch	; 8bb1
	defb 020h,008h,00ch	; 8bb4
	defb 020h,038h,00ch	; 8bb7
	defb 020h,03ch,00ch	; 8bba
	defb 020h,020h,002h	; 8bbd
	defb 045h,080h,004h	; 8bc0
	defb 00ch,020h,008h	; 8bc3
	defb 00ch,020h,038h	; 8bc6
	defb 00ch,020h,03ch	; 8bc9
	defb 00ch,020h,080h	; 8bcc
	defb 021h,012h,018h	; 8bcf
	defb 03eh,01ah,019h	; 8bd2
	defb 00ch,018h,022h	; 8bd5
	defb 000h,008h,023h	; 8bd8
	defb 080h,019h,002h	; 8bdb
	defb 018h,00ch,004h	; 8bde
	defb 019h,01dh,002h	; 8be1
	defb 01ah,002h,006h	; 8be4
	defb 021h,028h,006h	; 8be7
	defb 021h,030h,006h	; 8bea
	defb 021h,03eh,006h	; 8bed
	defb 021h,02ch,006h	; 8bf0
	defb 022h,034h,006h	; 8bf3
	defb 023h,03ah,006h	; 8bf6
	defb 024h,080h,010h	; 8bf9
	defb 00ch,097h,038h	; 8bfc
	defb 010h,018h,02fh	; 8bff
	defb 006h,019h,017h	; 8c02
	defb 01ch,01ah,037h	; 8c05
	defb 01ah,01bh,020h	; 8c08
	defb 00eh,021h,029h	; 8c0b
	defb 018h,022h,014h	; 8c0e
	defb 008h,023h,00ah	; 8c11
	defb 008h,024h,02fh	; 8c14
	defb 018h,025h,080h	; 8c17
	defb 01bh,00eh,018h	; 8c1a
	defb 02ch,00eh,019h	; 8c1d
	defb 03dh,012h,01ah	; 8c20
	defb 01fh,000h,022h	; 8c23
	defb 013h,016h,023h	; 8c26
	defb 00fh,01ch,024h	; 8c29
	defb 080h,013h,002h	; 8c2c
	defb 018h,029h,002h	; 8c2f
	defb 019h,014h,01eh	; 8c32
	defb 022h,028h,01eh	; 8c35
	defb 023h,017h,010h	; 8c38
	defb 046h,080h,004h	; 8c3b
	defb 002h,018h,00ch	; 8c3e
	defb 002h,019h,030h	; 8c41
	defb 002h,01ah,016h	; 8c44
	defb 01ch,021h,026h	; 8c47
	defb 01ch,021h,01eh	; 8c4a
	defb 006h,021h,016h	; 8c4d
	defb 006h,022h,01eh	; 8c50
	defb 01ch,023h,026h	; 8c53
	defb 006h,024h,080h	; 8c56
	defb 004h,002h,018h	; 8c59
	defb 00ch,002h,019h	; 8c5c
	defb 014h,002h,09ah	; 8c5f
	defb 01ch,002h,09bh	; 8c62
	defb 024h,002h,09ch	; 8c65
	defb 02ch,002h,09dh	; 8c68
	defb 034h,002h,09eh	; 8c6b
	defb 03ch,002h,01fh	; 8c6e
	defb 014h,01ch,021h	; 8c71
	defb 01ch,01ch,021h	; 8c74
	defb 024h,01ch,021h	; 8c77
	defb 02ch,01ch,021h	; 8c7a
	defb 034h,01ch,021h	; 8c7d
	defb 004h,01ch,022h	; 8c80
	defb 00ch,01ch,023h	; 8c83
	defb 03ch,01ch,029h	; 8c86
	defb 080h,01ch,002h	; 8c89
	defb 018h,022h,002h	; 8c8c
	defb 019h,007h,00ah	; 8c8f
	defb 021h,037h,01ah	; 8c92
	defb 021h,037h,00ah	; 8c95
	defb 022h,007h,01ah	; 8c98
	defb 023h,080h,008h	; 8c9b
	defb 002h,018h,038h	; 8c9e
	defb 012h,019h,010h	; 8ca1
	defb 00eh,022h,030h	; 8ca4
	defb 00eh,023h,080h	; 8ca7
	defb 003h,002h,018h	; 8caa
	defb 037h,006h,019h	; 8cad
	defb 03ah,00eh,02bh	; 8cb0
	defb 03bh,006h,023h	; 8cb3
	defb 080h,005h,004h	; 8cb6
	defb 018h,039h,00eh	; 8cb9
	defb 019h,010h,012h	; 8cbc
	defb 022h,032h,018h	; 8cbf
	defb 023h,080h,00bh	; 8cc2
	defb 006h,018h,039h	; 8cc5
	defb 014h,019h,00bh	; 8cc8
	defb 00ah,022h,031h	; 8ccb
	defb 00eh,023h,035h	; 8cce
	defb 006h,03dh,080h	; 8cd1
	defb 036h,004h,018h	; 8cd4
	defb 01fh,004h,019h	; 8cd7
	defb 01fh,012h,022h	; 8cda
	defb 01fh,006h,034h	; 8cdd
	defb 080h,080h	; 8ce0

; ----------------------------------------------------------------------
; DATOS NOMBRES_PISOS: El nombre de cada piso, 16 letras
;   0x8ce2..0x94e2  (2048 bytes)
DATA_NOMBRES_PISOS:
	defb 054h,04fh,050h,020h,04fh,046h,020h,054h,048h,045h,020h,054h,04fh,057h,045h,052h	; 8ce2  TOP OF THE TOWER
	defb 020h,044h,052h,055h,041h,047h,041h,027h,053h,020h,047h,052h,041h,056h,045h,020h	; 8cf2   DRUAGA'S GRAVE
	defb 020h,020h,04fh,042h,053h,045h,052h,056h,041h,054h,04fh,052h,059h,020h,020h,020h	; 8d02    OBSERVATORY
	defb 054h,052h,045h,041h,053h,055h,052h,045h,020h,053h,054h,04fh,052h,041h,047h,045h	; 8d12  TREASURE STORAGE
	defb 020h,020h,042h,041h,04eh,051h,055h,045h,054h,020h,041h,052h,045h,041h,020h,020h	; 8d22    BANQUET AREA
	defb 020h,04ah,045h,057h,045h,04ch,059h,020h,053h,054h,04fh,052h,041h,047h,045h,020h	; 8d32   JEWELY STORAGE
	defb 020h,045h,04dh,050h,054h,059h,020h,047h,041h,04ch,04ch,045h,052h,059h,020h,020h	; 8d42   EMPTY GALLERY
	defb 020h,020h,046h,04fh,04fh,044h,020h,053h,054h,04fh,052h,041h,047h,045h,020h,020h	; 8d52    FOOD STORAGE
	defb 020h,053h,048h,055h,04eh,04eh,045h,044h,020h,043h,041h,056h,045h,052h,04eh,020h	; 8d62   SHUNNED CAVERN
	defb 020h,020h,04ch,04fh,043h,04bh,045h,044h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 8d72    LOCKED ROOM
	defb 053h,054h,04fh,052h,041h,047h,045h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 8d82  STORAGE CHAMBER
	defb 020h,020h,020h,053h,04ch,041h,056h,045h,020h,050h,045h,04eh,020h,020h,020h,020h	; 8d92     SLAVE PEN
	defb 020h,020h,020h,020h,053h,04fh,04ch,041h,052h,049h,055h,04dh,020h,020h,020h,020h	; 8da2      SOLARIUM
	defb 020h,053h,045h,043h,052h,045h,054h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 8db2   SECRET CHAMBER
	defb 020h,020h,020h,020h,04bh,049h,054h,043h,048h,045h,04eh,020h,020h,020h,020h,020h	; 8dc2      KITCHEN
	defb 043h,048h,049h,045h,046h,054h,041h,049h,04eh,027h,053h,020h,052h,04fh,04fh,04dh	; 8dd2  CHIEFTAIN'S ROOM
	defb 020h,020h,020h,050h,04ch,041h,059h,020h,052h,04fh,04fh,04dh,020h,020h,020h,020h	; 8de2     PLAY ROOM
	defb 020h,020h,053h,050h,04fh,049h,04ch,053h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 8df2    SPOILS ROOM
	defb 020h,045h,04dh,050h,054h,059h,020h,043h,049h,053h,054h,045h,052h,04eh,020h,020h	; 8e02   EMPTY CISTERN
	defb 020h,020h,020h,052h,045h,053h,054h,020h,052h,04fh,04fh,04dh,020h,020h,020h,020h	; 8e12     REST ROOM
	defb 020h,020h,020h,053h,04dh,041h,04ch,04ch,020h,044h,04fh,04dh,045h,020h,020h,020h	; 8e22     SMALL DOME
	defb 020h,054h,048h,045h,020h,053h,054h,041h,049h,052h,043h,041h,053h,045h,020h,020h	; 8e32   THE STAIRCASE
	defb 020h,020h,057h,041h,054h,043h,048h,020h,054h,04fh,057h,045h,052h,020h,020h,020h	; 8e42    WATCH TOWER
	defb 020h,020h,020h,020h,020h,050h,041h,04eh,054h,052h,059h,020h,020h,020h,020h,020h	; 8e52       PANTRY
	defb 020h,020h,041h,044h,045h,050h,054h,027h,053h,020h,052h,04fh,04fh,04dh,020h,020h	; 8e62    ADEPT'S ROOM
	defb 020h,020h,020h,04ch,041h,052h,047h,045h,020h,048h,041h,04ch,04ch,020h,020h,020h	; 8e72     LARGE HALL
	defb 020h,020h,020h,057h,041h,054h,045h,052h,020h,04ch,049h,04eh,045h,020h,020h,020h	; 8e82     WATER LINE
	defb 020h,020h,020h,050h,041h,052h,054h,059h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 8e92     PARTY ROOM
	defb 020h,020h,044h,049h,04eh,049h,04eh,047h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 8ea2    DINING ROOM
	defb 020h,020h,020h,043h,04fh,04ch,04fh,053h,053h,045h,055h,04dh,020h,020h,020h,020h	; 8eb2     COLOSSEUM
	defb 020h,054h,052h,041h,049h,04eh,049h,04eh,047h,020h,059h,041h,052h,044h,020h,020h	; 8ec2   TRAINING YARD
	defb 020h,020h,050h,055h,050h,049h,04ch,053h,027h,020h,052h,04fh,04fh,04dh,020h,020h	; 8ed2    PUPILS' ROOM
	defb 020h,020h,047h,052h,045h,045h,04eh,020h,043h,04fh,055h,052h,054h,020h,020h,020h	; 8ee2    GREEN COURT
	defb 055h,04eh,044h,045h,041h,044h,020h,047h,052h,041h,056h,045h,059h,041h,052h,044h	; 8ef2  UNDEAD GRAVEYARD
	defb 04bh,04eh,049h,047h,048h,054h,053h,027h,020h,043h,048h,041h,04dh,042h,045h,052h	; 8f02  KNIGHTS' CHAMBER
	defb 020h,049h,04eh,056h,049h,04fh,04ch,041h,054h,045h,020h,041h,052h,045h,041h,020h	; 8f12   INVIOLATE AREA
	defb 020h,020h,020h,020h,04ah,055h,04eh,043h,054h,049h,04fh,04eh,020h,020h,020h,020h	; 8f22      JUNCTION
	defb 020h,043h,048h,041h,050h,045h,04ch,020h,04fh,046h,020h,045h,056h,049h,04ch,020h	; 8f32   CHAPEL OF EVIL
	defb 054h,045h,04dh,050h,04ch,045h,020h,04fh,046h,020h,043h,048h,041h,04fh,053h,020h	; 8f42  TEMPLE OF CHAOS
	defb 020h,053h,041h,043h,052h,045h,044h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 8f52   SACRED CHAMBER
	defb 020h,053h,048h,052h,049h,04eh,045h,020h,04fh,046h,020h,045h,056h,049h,04ch,020h	; 8f62   SHRINE OF EVIL
	defb 020h,020h,053h,050h,045h,043h,054h,045h,052h,020h,043h,045h,04ch,04ch,020h,020h	; 8f72    SPECTER CELL
	defb 043h,041h,056h,045h,020h,04fh,046h,020h,047h,052h,041h,04dh,041h,052h,059h,045h	; 8f82  CAVE OF GRAMARYE
	defb 050h,052h,049h,045h,053h,054h,027h,020h,051h,055h,041h,052h,054h,045h,052h,020h	; 8f92  PRIEST' QUARTER
	defb 020h,020h,020h,020h,043h,048h,041h,04eh,054h,052h,059h,020h,020h,020h,020h,020h	; 8fa2      CHANTRY
	defb 020h,048h,04fh,04ch,059h,020h,04fh,046h,020h,048h,04fh,04ch,049h,045h,053h,020h	; 8fb2   HOLY OF HOLIES
	defb 020h,049h,04eh,054h,052h,049h,043h,041h,054h,045h,020h,050h,041h,054h,048h,020h	; 8fc2   INTRICATE PATH
	defb 020h,020h,054h,052h,041h,050h,020h,043h,045h,049h,04ch,049h,04eh,047h,020h,020h	; 8fd2    TRAP CEILING
	defb 020h,050h,052h,049h,056h,041h,054h,045h,020h,041h,04ch,054h,045h,052h,020h,020h	; 8fe2   PRIVATE ALTER
	defb 020h,020h,047h,04fh,042h,04ch,049h,04eh,027h,053h,020h,04ch,041h,049h,052h,020h	; 8ff2    GOBLIN'S LAIR
	defb 020h,020h,020h,020h,050h,041h,053h,053h,057h,041h,059h,020h,020h,020h,020h,020h	; 9002      PASSWAY
	defb 020h,020h,043h,052h,04fh,053h,053h,020h,050h,04fh,049h,04eh,054h,020h,020h,020h	; 9012    CROSS POINT
	defb 020h,046h,04fh,052h,047h,04fh,054h,054h,045h,04eh,020h,052h,04fh,04fh,04dh,020h	; 9022   FORGOTTEN ROOM
	defb 020h,020h,054h,052h,04fh,050h,048h,059h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9032    TROPHY ROOM
	defb 020h,055h,050h,057h,041h,052h,044h,020h,050h,041h,053h,053h,057h,041h,059h,020h	; 9042   UPWARD PASSWAY
	defb 054h,048h,049h,045h,046h,027h,053h,020h,048h,049h,044h,045h,04fh,055h,054h,020h	; 9052  THIEF'S HIDEOUT
	defb 020h,054h,052h,041h,050h,020h,044h,04fh,04fh,052h,020h,052h,04fh,04fh,04dh,020h	; 9062   TRAP DOOR ROOM
	defb 041h,04ch,043h,048h,045h,04dh,049h,053h,054h,027h,053h,020h,052h,04fh,04fh,04dh	; 9072  ALCHEMIST'S ROOM
	defb 020h,020h,020h,020h,042h,04fh,055h,044h,04fh,049h,052h,020h,020h,020h,020h,020h	; 9082      BOUDOIR
	defb 020h,020h,020h,020h,020h,04dh,055h,053h,045h,055h,04dh,020h,020h,020h,020h,020h	; 9092       MUSEUM
	defb 020h,020h,020h,020h,04ch,049h,042h,052h,041h,052h,059h,020h,020h,020h,020h,020h	; 90a2      LIBRARY
	defb 020h,020h,04dh,041h,05ah,059h,020h,051h,055h,041h,052h,054h,045h,052h,020h,020h	; 90b2    MAZY QUARTER
	defb 020h,020h,020h,044h,04fh,052h,04dh,049h,054h,04fh,052h,059h,020h,020h,020h,020h	; 90c2     DORMITORY
	defb 051h,055h,04fh,058h,027h,053h,020h,04ch,041h,042h,059h,052h,049h,04eh,054h,048h	; 90d2  QUOX'S LABYRINTH
	defb 020h,020h,020h,020h,020h,04ch,04fh,055h,04eh,047h,045h,020h,020h,020h,020h,020h	; 90e2       LOUNGE
	defb 020h,041h,055h,044h,049h,045h,04eh,043h,045h,020h,048h,041h,04ch,04ch,020h,020h	; 90f2   AUDIENCE HALL
	defb 020h,020h,043h,04fh,04dh,04dh,04fh,04eh,020h,048h,041h,04ch,04ch,020h,020h,020h	; 9102    COMMON HALL
	defb 020h,020h,046h,049h,052h,045h,020h,045h,053h,043h,041h,050h,045h,020h,020h,020h	; 9112    FIRE ESCAPE
	defb 020h,020h,051h,055h,045h,045h,04eh,027h,053h,020h,052h,04fh,04fh,04dh,020h,020h	; 9122    QUEEN'S ROOM
	defb 041h,054h,054h,045h,04eh,044h,041h,04eh,054h,053h,027h,020h,052h,04fh,04fh,04dh	; 9132  ATTENDANTS' ROOM
	defb 020h,043h,04ch,04fh,053h,045h,054h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 9142   CLOSET CHAMBER
	defb 020h,053h,045h,052h,056h,041h,04eh,054h,053h,027h,020h,048h,041h,04ch,04ch,020h	; 9152   SERVANTS' HALL
	defb 020h,020h,041h,04eh,054h,045h,043h,048h,041h,04dh,042h,045h,052h,020h,020h,020h	; 9162    ANTECHAMBER
	defb 020h,020h,054h,048h,052h,04fh,04eh,045h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9172    THRONE ROOM
	defb 020h,020h,04bh,049h,04eh,047h,027h,053h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9182    KING'S ROOM
	defb 020h,020h,020h,052h,045h,044h,020h,043h,04fh,055h,052h,054h,020h,020h,020h,020h	; 9192     RED COURT
	defb 020h,044h,052h,041h,047h,04fh,04eh,027h,053h,020h,04ch,041h,049h,052h,020h,020h	; 91a2   DRAGON'S LAIR
	defb 042h,04fh,055h,04ch,044h,045h,052h,020h,050h,041h,053h,053h,041h,047h,045h,020h	; 91b2  BOULDER PASSAGE
	defb 020h,041h,044h,04dh,049h,04eh,049h,053h,054h,052h,041h,054h,049h,04fh,04eh,020h	; 91c2   ADMINISTRATION
	defb 053h,045h,043h,052h,045h,054h,020h,043h,04fh,052h,052h,049h,044h,04fh,052h,020h	; 91d2  SECRET CORRIDOR
	defb 020h,046h,04fh,052h,042h,049h,044h,044h,045h,04eh,020h,048h,041h,04ch,04ch,020h	; 91e2   FORBIDDEN HALL
	defb 020h,020h,020h,04ch,041h,042h,04fh,052h,041h,054h,04fh,052h,059h,020h,020h,020h	; 91f2     LABORATORY
	defb 020h,020h,020h,020h,020h,041h,052h,04dh,04fh,052h,059h,020h,020h,020h,020h,020h	; 9202       ARMORY
	defb 020h,057h,045h,041h,050h,04fh,04eh,020h,053h,054h,04fh,052h,041h,047h,045h,020h	; 9212   WEAPON STORAGE
	defb 020h,041h,052h,04dh,04fh,052h,020h,053h,054h,04fh,052h,041h,047h,045h,020h,020h	; 9222   ARMOR STORAGE
	defb 020h,053h,048h,049h,045h,04ch,044h,020h,053h,054h,04fh,052h,041h,047h,045h,020h	; 9232   SHIELD STORAGE
	defb 020h,020h,048h,045h,04ch,04dh,020h,053h,054h,04fh,052h,041h,047h,045h,020h,020h	; 9242    HELM STORAGE
	defb 020h,020h,043h,055h,052h,053h,045h,044h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9252    CURSED ROOM
	defb 020h,020h,020h,020h,044h,045h,041h,044h,020h,045h,04eh,044h,020h,020h,020h,020h	; 9262      DEAD END
	defb 020h,020h,020h,020h,052h,045h,04dh,041h,049h,04eh,053h,020h,020h,020h,020h,020h	; 9272      REMAINS
	defb 020h,043h,041h,04ch,056h,041h,052h,059h,020h,050h,052h,049h,053h,04fh,04eh,020h	; 9282   CALVARY PRISON
	defb 020h,041h,052h,043h,041h,044h,045h,020h,050h,041h,053h,053h,057h,041h,059h,020h	; 9292   ARCADE PASSWAY
	defb 020h,020h,04dh,041h,05ah,045h,020h,050h,041h,053h,053h,041h,047h,045h,020h,020h	; 92a2    MAZE PASSAGE
	defb 020h,043h,04fh,04eh,044h,045h,04dh,04eh,045h,044h,020h,057h,041h,052h,044h,020h	; 92b2   CONDEMNED WARD
	defb 020h,041h,052h,043h,048h,045h,044h,020h,048h,041h,04ch,04ch,057h,041h,059h,020h	; 92c2   ARCHED HALLWAY
	defb 020h,020h,041h,04eh,043h,049h,045h,04eh,054h,020h,052h,055h,049h,04eh,020h,020h	; 92d2    ANCIENT RUIN
	defb 020h,043h,04fh,04dh,04dh,04fh,04eh,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 92e2   COMMON CHAMBER
	defb 020h,056h,041h,04eh,047h,055h,041h,052h,044h,020h,052h,04fh,04fh,04dh,020h,020h	; 92f2   VANGUARD ROOM
	defb 020h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,050h,04fh,053h,054h,020h,020h	; 9302    COMMAND POST
	defb 020h,020h,020h,047h,055h,041h,052h,044h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9312     GUARD ROOM
	defb 048h,041h,052h,04eh,045h,053h,053h,020h,053h,054h,04fh,052h,041h,047h,045h,020h	; 9322  HARNESS STORAGE
	defb 020h,04ah,041h,049h,04ch,045h,052h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 9332   JAILER CHAMBER
	defb 020h,020h,020h,020h,042h,041h,052h,052h,041h,043h,04bh,053h,020h,020h,020h,020h	; 9342      BARRACKS
	defb 043h,048h,049h,045h,046h,027h,053h,020h,051h,055h,041h,052h,054h,045h,052h,020h	; 9352  CHIEF'S QUARTER
	defb 020h,020h,020h,042h,04ch,055h,045h,020h,043h,04fh,055h,052h,054h,020h,020h,020h	; 9362     BLUE COURT
	defb 048h,041h,04ch,04ch,020h,04fh,046h,020h,057h,041h,052h,052h,049h,04fh,052h,053h	; 9372  HALL OF WARRIORS
	defb 020h,020h,020h,020h,020h,043h,052h,059h,050h,054h,020h,020h,020h,020h,020h,020h	; 9382       CRYPT
	defb 020h,020h,042h,041h,052h,052h,045h,04ch,020h,056h,041h,055h,04ch,054h,020h,020h	; 9392    BARREL VAULT
	defb 054h,04fh,052h,054h,055h,052h,045h,020h,043h,048h,041h,04dh,042h,045h,052h,020h	; 93a2  TORTURE CHAMBER
	defb 020h,04dh,041h,05ah,045h,020h,056h,045h,053h,054h,049h,042h,04ch,055h,045h,020h	; 93b2   MAZE VESTIBLUE
	defb 020h,020h,020h,046h,049h,052h,053h,054h,020h,043h,045h,04ch,04ch,020h,020h,020h	; 93c2     FIRST CELL
	defb 020h,020h,053h,045h,043h,04fh,04eh,044h,020h,043h,045h,04ch,04ch,020h,020h,020h	; 93d2    SECOND CELL
	defb 020h,020h,020h,054h,048h,049h,052h,044h,020h,043h,045h,04ch,04ch,020h,020h,020h	; 93e2     THIRD CELL
	defb 020h,020h,046h,04fh,055h,052h,054h,048h,020h,043h,045h,04ch,04ch,020h,020h,020h	; 93f2    FOURTH CELL
	defb 020h,020h,020h,053h,054h,04fh,052h,045h,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9402     STORE ROOM
	defb 020h,045h,058h,045h,052h,043h,049h,053h,045h,020h,046h,049h,045h,04ch,044h,020h	; 9412   EXERCISE FIELD
	defb 020h,047h,055h,045h,053h,054h,020h,043h,048h,041h,04dh,042h,045h,052h,020h,020h	; 9422   GUEST CHAMBER
	defb 020h,04ch,045h,041h,044h,045h,052h,027h,053h,020h,052h,04fh,04fh,04dh,020h,020h	; 9432   LEADER'S ROOM
	defb 020h,020h,020h,020h,020h,053h,054h,041h,042h,04ch,045h,020h,020h,020h,020h,020h	; 9442       STABLE
	defb 020h,043h,048h,041h,052h,049h,04fh,054h,020h,048h,041h,04eh,047h,045h,052h,020h	; 9452   CHARIOT HANGER
	defb 020h,020h,043h,04fh,04dh,04dh,04fh,04eh,020h,052h,04fh,04fh,04dh,020h,020h,020h	; 9462    COMMON ROOM
	defb 020h,020h,057h,041h,049h,054h,049h,04eh,047h,020h,052h,04fh,04fh,04dh,020h,020h	; 9472    WAITING ROOM
	defb 020h,020h,020h,050h,04fh,052h,054h,043h,055h,04ch,04ch,049h,053h,020h,020h,020h	; 9482     PORTCULLIS
	defb 020h,055h,04eh,044h,045h,052h,020h,054h,048h,045h,020h,04dh,04fh,041h,054h,020h	; 9492   UNDER THE MOAT
	defb 053h,045h,043h,052h,045h,054h,020h,053h,054h,041h,049h,052h,043h,041h,053h,045h	; 94a2  SECRET STAIRCASE
	defb 020h,020h,020h,057h,041h,054h,045h,052h,020h,044h,055h,043h,054h,020h,020h,020h	; 94b2     WATER DUCT
	defb 020h,020h,045h,04eh,054h,052h,041h,04eh,054h,020h,048h,041h,04ch,04ch,020h,020h	; 94c2    ENTRANT HALL
	defb 020h,020h,020h,04dh,041h,049h,04eh,020h,047h,041h,054h,045h,020h,020h,020h,020h	; 94d2     MAIN GATE

; ----------------------------------------------------------------------
; DATOS NOMBRES_HECHIZOS: El de cada hechizo, dos lineas de 16 letras
;   0x94e2..0x9ce2  (2048 bytes)
DATA_NOMBRES_HECHIZOS:
	defb 020h,020h,020h,046h,069h,072h,065h,020h,042h,061h,06ch,06ch,020h,020h,020h,020h	; 94e2     Fire Ball
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 94f2
	defb 020h,020h,046h,06ch,079h,069h,06eh,067h,020h,044h,069h,073h,06bh,020h,020h,020h	; 9502    Flying Disk
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9512
	defb 020h,04ch,069h,067h,068h,074h,06eh,069h,06eh,067h,020h,042h,06fh,06ch,074h,020h	; 9522   Lightning Bolt
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9532
	defb 020h,020h,046h,069h,072h,065h,020h,045h,06ch,065h,06dh,065h,06eh,074h,020h,020h	; 9542    Fire Element
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9552
	defb 020h,020h,020h,020h,020h,050h,072h,065h,073h,073h,020h,020h,020h,020h,020h,020h	; 9562       Press
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9572
	defb 020h,020h,020h,020h,020h,053h,070h,061h,072h,06bh,020h,020h,020h,020h,020h,020h	; 9582       Spark
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9592
	defb 020h,020h,020h,049h,063h,065h,020h,042h,072h,065h,061h,074h,068h,020h,020h,020h	; 95a2     Ice Breath
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 95b2
	defb 020h,020h,020h,048h,065h,061h,074h,020h,042h,06fh,064h,079h,020h,020h,020h,020h	; 95c2     Heat Body
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 95d2
	defb 020h,046h,069h,072h,065h,020h,045h,078h,070h,06ch,06fh,073h,069h,06fh,06eh,020h	; 95e2   Fire Explosion
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 95f2
	defb 020h,020h,054h,068h,075h,06eh,064h,065h,072h,020h,042h,06fh,06ch,074h,020h,020h	; 9602    Thunder Bolt
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9612
	defb 020h,020h,04bh,069h,06ch,06ch,065h,072h,020h,043h,06ch,06fh,075h,064h,020h,020h	; 9622    Killer Cloud
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9632
	defb 020h,020h,044h,065h,061h,074h,068h,020h,053h,070h,065h,06ch,06ch,020h,020h,020h	; 9642    Death Spell
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9652
	defb 020h,020h,020h,020h,042h,069h,067h,020h,042h,075h,072h,06eh,020h,020h,020h,020h	; 9662      Big Burn
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9672
	defb 020h,020h,020h,020h,020h,053h,068h,069h,065h,06ch,064h,020h,020h,020h,020h,020h	; 9682       Shield
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9692
	defb 020h,020h,020h,050h,072h,06fh,074h,065h,063h,074h,069h,06fh,06eh,020h,020h,020h	; 96a2     Protection
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 96b2
	defb 04eh,065h,075h,074h,072h,061h,06ch,069h,07ah,065h,020h,053h,070h,065h,06ch,06ch	; 96c2  Neutralize Spell
	defb 020h,020h,020h,020h,020h,020h,020h,049h,020h,020h,020h,020h,020h,020h,020h,020h	; 96d2         I
	defb 052h,065h,066h,06ch,065h,063h,074h,020h,053h,070h,065h,06ch,06ch,020h,049h,020h	; 96e2  Reflect Spell I
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 96f2
	defb 020h,053h,068h,069h,065h,06ch,064h,020h,052h,065h,064h,06ch,069h,06eh,065h,020h	; 9702   Shield Redline
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9712
	defb 050h,072h,06fh,074h,065h,063h,074h,069h,06fh,06eh,020h,04ch,061h,072h,067h,065h	; 9722  Protection Large
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9732
	defb 04eh,065h,075h,074h,072h,061h,06ch,069h,07ah,065h,020h,053h,070h,065h,06ch,06ch	; 9742  Neutralize Spell
	defb 020h,020h,020h,020h,020h,020h,020h,049h,049h,020h,020h,020h,020h,020h,020h,020h	; 9752         II
	defb 052h,065h,066h,06ch,065h,063h,074h,020h,053h,070h,065h,06ch,06ch,020h,049h,049h	; 9762  Reflect Spell II
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9772
	defb 053h,068h,069h,065h,06ch,064h,020h,042h,06ch,075h,065h,06ch,069h,06eh,065h,020h	; 9782  Shield Blueline
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9792
	defb 020h,053h,077h,06fh,072h,064h,020h,042h,061h,072h,072h,069h,065h,072h,020h,020h	; 97a2   Sword Barrier
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 97b2
	defb 020h,020h,020h,048h,069h,067h,068h,020h,053h,070h,065h,065h,064h,020h,020h,020h	; 97c2     High Speed
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 97d2
	defb 020h,020h,020h,020h,020h,053h,06ch,065h,065h,070h,020h,020h,020h,020h,020h,020h	; 97e2       Sleep
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 97f2
	defb 020h,020h,052h,06fh,063h,06bh,020h,048h,06fh,06ch,064h,020h,049h,020h,020h,020h	; 9802    Rock Hold I
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9812
	defb 020h,020h,020h,020h,053h,069h,06ch,065h,06eh,063h,065h,020h,020h,020h,020h,020h	; 9822      Silence
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9832
	defb 020h,020h,053h,06dh,06fh,06bh,065h,020h,053h,063h,072h,065h,065h,06eh,020h,020h	; 9842    Smoke Screen
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9852
	defb 020h,020h,052h,06fh,063h,06bh,020h,048h,06fh,06ch,064h,020h,049h,049h,020h,020h	; 9862    Rock Hold II
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9872
	defb 020h,020h,020h,020h,020h,050h,061h,06eh,069h,063h,020h,020h,020h,020h,020h,020h	; 9882       Panic
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9892
	defb 020h,020h,052h,06fh,063h,06bh,020h,074h,06fh,020h,04dh,075h,064h,020h,020h,020h	; 98a2    Rock to Mud
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 98b2
	defb 020h,020h,057h,069h,07ah,061h,072h,064h,020h,04ch,06fh,063h,06bh,020h,020h,020h	; 98c2    Wizard Lock
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 98d2
	defb 049h,064h,065h,06eh,074h,069h,066h,079h,020h,04dh,06fh,06eh,073h,074h,065h,072h	; 98e2  Identify Monster
	defb 020h,020h,020h,020h,020h,020h,020h,049h,020h,020h,020h,020h,020h,020h,020h,020h	; 98f2         I
	defb 020h,049h,064h,065h,06eh,074h,069h,066h,079h,020h,044h,06fh,06fh,072h,020h,020h	; 9902   Identify Door
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9912
	defb 020h,044h,065h,074h,065h,063h,074h,020h,04dh,06fh,06eh,073h,074h,065h,072h,020h	; 9922   Detect Monster
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9932
	defb 020h,020h,020h,044h,065h,074h,065h,063h,074h,020h,04bh,065h,079h,020h,020h,020h	; 9942     Detect Key
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9952
	defb 020h,020h,044h,065h,074h,065h,063h,074h,020h,04dh,061h,067h,069h,063h,020h,020h	; 9962    Detect Magic
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9972
	defb 020h,046h,069h,06eh,064h,020h,054h,072h,061h,070h,020h,044h,06fh,06fh,072h,020h	; 9982   Find Trap Door
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9992
	defb 049h,064h,065h,06eh,074h,069h,066h,079h,020h,04dh,06fh,06eh,073h,074h,065h,072h	; 99a2  Identify Monster
	defb 020h,020h,020h,020h,020h,020h,020h,049h,049h,020h,020h,020h,020h,020h,020h,020h	; 99b2         II
	defb 020h,020h,046h,069h,06eh,064h,020h,053h,065h,063h,072h,065h,074h,020h,020h,020h	; 99c2    Find Secret
	defb 020h,020h,020h,020h,050h,061h,073h,073h,061h,067h,065h,020h,020h,020h,020h,020h	; 99d2      Passage
	defb 020h,020h,044h,065h,074h,065h,063h,074h,020h,04dh,061h,067h,069h,063h,020h,020h	; 99e2    Detect Magic
	defb 020h,020h,020h,020h,020h,04ch,061h,064h,064h,065h,072h,020h,020h,020h,020h,020h	; 99f2       Ladder
	defb 020h,020h,020h,020h,020h,048h,065h,061h,06ch,020h,049h,020h,020h,020h,020h,020h	; 9a02       Heal I
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9a12
	defb 020h,020h,020h,020h,020h,043h,075h,072h,065h,020h,049h,020h,020h,020h,020h,020h	; 9a22       Cure I
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9a32
	defb 020h,020h,020h,020h,041h,06eh,074h,069h,064h,06fh,074h,065h,020h,020h,020h,020h	; 9a42      Antidote
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9a52
	defb 020h,020h,020h,020h,048h,065h,061h,06ch,020h,049h,049h,020h,020h,020h,020h,020h	; 9a62      Heal II
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9a72
	defb 020h,020h,020h,020h,043h,075h,072h,065h,020h,049h,049h,020h,020h,020h,020h,020h	; 9a82      Cure II
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9a92
	defb 020h,020h,020h,046h,069h,072h,073h,074h,020h,041h,069h,064h,020h,020h,020h,020h	; 9aa2     First Aid
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9ab2
	defb 020h,020h,020h,020h,048h,065h,061h,06ch,020h,049h,049h,049h,020h,020h,020h,020h	; 9ac2      Heal III
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9ad2
	defb 020h,020h,020h,020h,043h,075h,072h,065h,020h,049h,049h,049h,020h,020h,020h,020h	; 9ae2      Cure III
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9af2
	defb 020h,053h,075h,070h,065h,072h,020h,041h,06eh,074h,069h,064h,06fh,074h,065h,020h	; 9b02   Super Antidote
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9b12
	defb 020h,020h,020h,020h,048h,065h,061h,06ch,020h,049h,056h,020h,020h,020h,020h,020h	; 9b22      Heal IV
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9b32
	defb 020h,020h,020h,020h,043h,075h,072h,065h,020h,049h,056h,020h,020h,020h,020h,020h	; 9b42      Cure IV
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9b52
	defb 020h,020h,020h,020h,052h,065h,063h,06fh,076h,065h,072h,020h,020h,020h,020h,020h	; 9b62      Recover
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9b72
	defb 042h,06ch,075h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,020h,052h,06fh,064h	; 9b82  Blue Crystal Rod
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9b92
	defb 020h,020h,020h,020h,043h,061h,06ch,06ch,020h,047h,049h,04ch,020h,020h,020h,020h	; 9ba2      Call GIL
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9bb2
	defb 020h,020h,020h,053h,065h,065h,020h,053h,074h,061h,074h,075h,073h,020h,020h,020h	; 9bc2     See Status
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9bd2
	defb 020h,044h,069h,073h,070h,065h,06ch,06ch,020h,04dh,061h,067h,069h,063h,020h,020h	; 9be2   Dispell Magic
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9bf2
	defb 020h,020h,020h,057h,072h,069h,074h,065h,020h,04dh,061h,072h,06bh,020h,020h,020h	; 9c02     Write Mark
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9c12
	defb 020h,020h,045h,078h,074h,072h,061h,073h,065h,06eh,073h,06fh,072h,079h,020h,020h	; 9c22    Extrasensory
	defb 020h,020h,020h,020h,020h,048h,065h,061h,072h,069h,06eh,067h,020h,020h,020h,020h	; 9c32       Hearing
	defb 020h,044h,075h,06fh,020h,044h,069h,06dh,065h,06eh,073h,069h,06fh,06eh,020h,020h	; 9c42   Duo Dimension
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9c52
	defb 020h,055h,06eh,073h,065h,065h,06eh,020h,073h,065h,072h,076h,061h,06eh,074h,020h	; 9c62   Unseen servant
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9c72
	defb 020h,020h,04dh,065h,074h,061h,06dh,06fh,072h,070h,068h,06fh,073h,065h,020h,020h	; 9c82    Metamorphose
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9c92
	defb 020h,020h,020h,054h,069h,06dh,065h,020h,053h,074h,06fh,070h,020h,020h,020h,020h	; 9ca2     Time Stop
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9cb2
	defb 020h,052h,065h,069h,06eh,063h,061h,072h,06eh,061h,074h,069h,06fh,06eh,020h,020h	; 9cc2   Reincarnation
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9cd2

; ======================================================================
; CODIGO 0x9ce2..0x9d01  (31 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PRESENTACION =====
; ----------------------------------------------------------------------
presenta:		; namco PRESENTS, y a dar vueltas a las pantallas hasta que se pulse algo
	xor a			;9ce2   ; toda la paleta, a negro
	ld b,010h		;9ce3   ; desde el color 0
	call wrtvdp_bios_b3		;9ce5   ; wrtvdp_bios_b3: A al registro B
	inc c			;9ce8
	ld b,010h		;9ce9
presenta_a:		; Un color
	out (c),a		;9ceb
	out (c),a		;9ced
	djnz presenta_a		;9cef   ; presenta_a: Un color
	call borra_colores		;9cf1   ; borra_colores: La tabla de colores de los sprites y todo lo de detras, a cero
	di			;9cf4   ; sin desplazamiento
	xor a			;9cf5
	ld (0fff6h),a		;9cf6   ; 0xFFF6 copia de R#23
	ld b,017h		;9cf9
	call wrtvdp_bios_b3		;9cfb   ; wrtvdp_bios_b3: A al registro B
	call escribe_b3		;9cfe   ; el logotipo, dos filas de letras con dibujo

; ----------------------------------------------------------------------
; DATOS T_LOGO1: La mitad de arriba del logotipo de Namco
;   0x9d01..0x9d14  (19 bytes)
DATA_T_LOGO1:
	defb 009h,06ah,00eh,000h,0c0h,0c1h,0c4h,0c5h,0c8h,0c9h,0cch,0cdh,0d0h,0d1h,0d4h,0d5h	; 9d01  .j..............
	defb 0d8h,0d9h,0ffh	; 9d11

; ======================================================================
; CODIGO 0x9d14..0x9d17  (3 bytes)
; ======================================================================


presenta_b:		; Su segunda fila
	call escribe_b3		;9d14   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_LOGO2: La de abajo
;   0x9d17..0x9d2a  (19 bytes)
DATA_T_LOGO2:
	defb 009h,06bh,00eh,000h,0c2h,0c3h,0c6h,0c7h,0cah,0cbh,0ceh,0cfh,0d2h,0d3h,0d6h,0d7h	; 9d17  .k..............
	defb 0dah,0dbh,0ffh	; 9d27

; ======================================================================
; CODIGO 0x9d2a..0x9d2d  (3 bytes)
; ======================================================================


presenta_c:		; Y debajo
	call escribe_b3		;9d2a   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_PRESENTS: "PRESENTS"
;   0x9d2d..0x9d3a  (13 bytes)
DATA_T_PRESENTS:
	defb 00ch,06eh,00fh,000h,050h,052h,045h,053h,045h,04eh,054h,053h,0ffh	; 9d2d  .n..PRESENTS.

; ======================================================================
; CODIGO 0x9d3a..0x9f02  (456 bytes)
; ======================================================================


presenta_d:		; Los colores de verdad, y a verlo
	call paleta_titulo		;9d3a   ; paleta_titulo: Los 16 colores de la presentacion
	di			;9d3d
	ld a,07fh		;9d3e   ; la pagina 3
	ld b,002h		;9d40
	call wrtvdp_bios_b3		;9d42   ; wrtvdp_bios_b3: A al registro B
	call espera_o_pulsa		;9d45   ; un rato
	ld hl,0b08ah		;9d48   ; siete pasos de color
	ld d,007h		;9d4b
presenta_e:		; Los colores 14 y 15 se van apagando
	push de			;9d4d
	ld a,00eh		;9d4e   ; color 0e
	ld b,010h		;9d50   ; 16 lineas
	call wrtvdp_bios_b3		;9d52   ; wrtvdp_bios_b3: A al registro B
	inc c			;9d55
	outi		;9d56
	outi		;9d58
	outi		;9d5a
	outi		;9d5c
	ld de,03000h		;9d5e   ; y un rato entre paso y paso
presenta_f:		; La espera
	dec de			;9d61
	ld a,d			;9d62   ; ¿DE = 0?
	or e			;9d63
	jr nz,presenta_f		;9d64   ; presenta_f: La espera
	pop de			;9d66
	dec d			;9d67
	jr nz,presenta_e		;9d68   ; presenta_e: Los colores 14 y 15 se van apagando
	call borra_colores		;9d6a   ; borra_colores: La tabla de colores de los sprites y todo lo de detras, a cero
	call paleta_titulo		;9d6d   ; paleta_titulo: Los 16 colores de la presentacion
	ld hl,003c0h		;9d70   ; la linea en que empieza a subir
	ld (0e70fh),hl		;9d73   ; 0xE70F Y de destino
pantalla_siguiente:		; Titulo, historia, titulo, reparto, titulo y equipo
	ld a,(0f013h)		;9d76   ; 0xF013 pantalla de la presentacion
	inc a			;9d79
	cp 006h		;9d7a   ; seis
	jr c,pantalla_sig_a		;9d7c   ; pantalla_sig_a: Cual toca
	xor a			;9d7e
pantalla_sig_a:		; Cual toca
	ld (0f013h),a		;9d7f   ; 0xF013 pantalla de la presentacion
	dec a			;9d82
	jr z,pantalla_titulo		;9d83   ; pantalla_titulo: El titulo
	dec a			;9d85
	jr z,pantalla_historia		;9d86   ; pantalla_historia: La historia, y la demostracion del piso en que se quedo
	dec a			;9d88
	jr z,pantalla_titulo		;9d89   ; pantalla_titulo: El titulo
	dec a			;9d8b
	jr z,pantalla_reparto		;9d8c   ; pantalla_reparto: Los enemigos, y la demostracion del piso 0x34
	dec a			;9d8e
	jr z,pantalla_titulo		;9d8f   ; pantalla_titulo: El titulo
	jr pantalla_equipo		;9d91   ; pantalla_equipo: El equipo, y la demostracion del piso 0x4C
pantalla_titulo:		; El titulo
	ld hl,(0e70fh)		;9d93   ; 0xE70F Y de destino
	push hl			;9d96
	call titulo		;9d97   ; titulo: Dibujo del titulo, el logotipo y las dos lineas de derechos
	pop hl			;9d9a
	ld (0e70fh),hl		;9d9b   ; 0xE70F Y de destino
	ld hl,000c0h		;9d9e   ; hasta que sube 24 filas
	ld (0e842h),hl		;9da1   ; 0xE842 donde acaba el texto
	call sube_texto		;9da4   ; sube_texto: El texto sube punto a punto con R#23, borrando la linea que entra
	jr pantalla_siguiente		;9da7   ; pantalla_siguiente: Titulo, historia, titulo, reparto, titulo y equipo
pantalla_historia:		; La historia, y la demostracion del piso en que se quedo
	ld hl,(0e70fh)		;9da9   ; 0xE70F Y de destino
	push hl			;9dac
	call historia		;9dad   ; historia: 43 lineas
	pop hl			;9db0
	ld (0e70fh),hl		;9db1   ; 0xE70F Y de destino
	ld hl,002a8h		;9db4   ; 85 filas
	ld (0e842h),hl		;9db7   ; 0xE842 donde acaba el texto
	call sube_texto		;9dba   ; sube_texto: El texto sube punto a punto con R#23, borrando la linea que entra
	call late		;9dbd   ; late: El corazon de la historia
	xor a			;9dc0
	ld (0e41eh),a		;9dc1   ; la partida, guardada
	call guarda_partida		;9dc4   ; con 7 de MP
	ld hl,00007h		;9dc7
	ld (0e42eh),hl		;9dca   ; 0xE42E MP de Ki, la suya
	ld hl,01500h		;9dcd   ; y 15 de vida
	ld (0e44eh),hl		;9dd0   ; 0xE44E vida maxima de Gil (BCD)
	jr va_demo		;9dd3   ; va_demo: A la demostracion
pantalla_reparto:		; Los enemigos, y la demostracion del piso 0x34
	ld hl,(0e70fh)		;9dd5   ; 0xE70F Y de destino
	push hl			;9dd8
	call reparto		;9dd9   ; reparto: Los enemigos, por familias
	pop hl			;9ddc
	ld (0e70fh),hl		;9ddd   ; 0xE70F Y de destino
	ld hl,00268h		;9de0   ; 77 filas
	ld (0e842h),hl		;9de3   ; 0xE842 donde acaba el texto
	call sube_texto		;9de6   ; sube_texto: El texto sube punto a punto con R#23, borrando la linea que entra
	call espera_o_pulsa		;9de9   ; espera_o_pulsa: Un rato, si no pulsan
	ld a,034h		;9dec   ; piso 0x34
	ld (0e41eh),a		;9dee   ; 0xE41E piso de la demostracion
	call guarda_partida		;9df1   ; guarda_partida: Lo que tenia el jugador
	ld hl,01388h		;9df4   ; con 5.000 de MP
	ld (0e42eh),hl		;9df7   ; 0xE42E MP de Ki, la suya
	ld hl,07305h		;9dfa   ; y 573 de vida
	ld (0e44eh),hl		;9dfd   ; 0xE44E vida maxima de Gil (BCD)
	jr va_demo		;9e00   ; va_demo: A la demostracion
pantalla_equipo:		; El equipo, y la demostracion del piso 0x4C
	ld hl,(0e70fh)		;9e02   ; 0xE70F Y de destino
	push hl			;9e05
	call equipo		;9e06   ; equipo: El equipo del recreativo y el del MSX
	pop hl			;9e09
	ld (0e70fh),hl		;9e0a   ; 0xE70F Y de destino
	ld hl,002a8h		;9e0d
	ld (0e842h),hl		;9e10   ; 0xE842 donde acaba el texto
	call sube_texto		;9e13   ; sube_texto: El texto sube punto a punto con R#23, borrando la linea que entra
	call espera_o_pulsa		;9e16   ; espera_o_pulsa: Un rato, si no pulsan
	ld a,04ch		;9e19   ; piso 0x4C
	ld (0e41eh),a		;9e1b   ; 0xE41E piso de la demostracion
	call guarda_partida		;9e1e   ; guarda_partida: Lo que tenia el jugador
	ld hl,02710h		;9e21   ; con 10.000 de MP
	ld (0e42eh),hl		;9e24   ; 0xE42E MP de Ki, la suya
	ld hl,06507h		;9e27   ; y 765 de vida
	ld (0e44eh),hl		;9e2a   ; 0xE44E vida maxima de Gil (BCD)
va_demo:		; A la demostracion: 0x80 pasos
	ld a,080h		;9e2d
	ld (0f014h),a		;9e2f   ; 0xF014 pasos que quedan de la demostracion
	ld a,0c9h		;9e32   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;9e34   ; 0xFD9F H.TIMI
	xor a			;9e37   ; banco 0
	ld (067ffh),a		;9e38   ; 0x67FF mapper: ventana 0x4000
	ret			;9e3b
guarda_partida:		; Lo que tenia el jugador
	ld hl,(0e42eh)		;9e3c   ; 0xE42E MP de Ki, la suya
	ld (0e41fh),hl		;9e3f   ; 0xE41F copia de la MP para la demostracion
	ld hl,(0e43bh)		;9e42   ; 0xE43B experiencia ganada en el piso
	ld (0e421h),hl		;9e45   ; 0xE421 copia de la experiencia
	ld hl,(0e44eh)		;9e48   ; 0xE44E vida maxima de Gil (BCD)
	ld (0e423h),hl		;9e4b   ; 0xE423 copia de la vida maxima
	ld a,(0e300h)		;9e4e   ; 0xE300 piso
	ld (0e425h),a		;9e51   ; 0xE425 copia del piso
	ret			;9e54
sube_texto:		; El texto sube punto a punto con R#23, borrando la linea que entra
	ld hl,00000h		;9e55
	ld (0e709h),hl		;9e58   ; 0xE709 orden del VDP: X de origen
	ld (0e70bh),hl		;9e5b   ; 0xE70B Y de origen
	ld (0e70dh),hl		;9e5e   ; 0xE70D X de destino
	ld hl,00100h		;9e61   ; una fila de 256 x 8
	ld (0e711h),hl		;9e64   ; 0xE711 ancho
	ld hl,00008h		;9e67
	ld (0e713h),hl		;9e6a   ; 0xE713 alto
	di			;9e6d
	ld a,0c3h		;9e6e   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;9e70   ; 0xFD9F H.TIMI
	ld hl,0adc0h		;9e73   ; su interrupcion
	ld (0fda0h),hl		;9e76   ; 0xFDA0 a donde salta H.TIMI
sube_texto_a:		; Ocho puntos por fila
	di			;9e79
	ld a,001h		;9e7a
	ld (0e841h),a		;9e7c   ; 0xE841 la linea ya ha subido
	ld hl,0e709h		;9e7f   ; 0xE709 orden del VDP: X de origen
	call copia_bloque		;9e82   ; borra copiando una fila vacia
	ld hl,(0e70fh)		;9e85   ; 0xE70F Y de destino
	ld de,00008h		;9e88   ; la fila siguiente
	add hl,de			;9e8b
	push hl			;9e8c
	ld de,00400h		;9e8d   ; 1.024 lineas de VRAM
	or a			;9e90   ; sin acarreo
	sbc hl,de		;9e91
	pop hl			;9e93
	jr nz,sube_texto_b		;9e94   ; sube_texto_b: ¿Se ha llegado?
	ld hl,00300h		;9e96   ; da la vuelta en la 768
sube_texto_b:		; ¿Se ha llegado?
	ld (0e70fh),hl		;9e99   ; 0xE70F Y de destino
	ld hl,(0e70bh)		;9e9c   ; 0xE70B Y de origen
	ld de,00008h		;9e9f
	add hl,de			;9ea2
	push hl			;9ea3
	ld de,(0e842h)		;9ea4   ; la ultima
	or a			;9ea8   ; sin acarreo
	sbc hl,de		;9ea9
	pop hl			;9eab
	jr z,sube_texto_d		;9eac   ; sube_texto_d: La ultima fila
	ld (0e70bh),hl		;9eae   ; 0xE70B Y de origen
	ei			;9eb1
sube_texto_c:		; Hasta que suba ocho
	ld a,(0e841h)		;9eb2   ; 0xE841 la linea ya ha subido
	or a			;9eb5
	jr nz,sube_texto_c		;9eb6   ; sube_texto_c: Hasta que suba ocho
	push hl			;9eb8
	call si_pulsa_sale		;9eb9   ; ¿han pulsado?
	pop hl			;9ebc
	jr sube_texto_a		;9ebd   ; sube_texto_a: Ocho puntos por fila
sube_texto_d:		; La ultima fila
	ld a,(0e841h)		;9ebf   ; 0xE841 la linea ya ha subido
	or a			;9ec2
	jr nz,sube_texto_d		;9ec3   ; sube_texto_d: La ultima fila
	ld a,0c9h		;9ec5   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;9ec7   ; 0xFD9F H.TIMI
	ret			;9eca
late:		; El corazon de la historia: 128 cambios del color 11
	ld b,080h		;9ecb
late_9ECD:
	push bc			;9ecd
	call si_pulsa_sale		;9ece   ; si_pulsa_sale: Si alguien pulsa, al menu
	ld a,00bh		;9ed1   ; el color 11
	ld b,010h		;9ed3   ; 16 lineas
	call wrtvdp_bios_b3		;9ed5   ; wrtvdp_bios_b3: A al registro B
	inc c			;9ed8
	ld a,(0e841h)		;9ed9   ; 0xE841 la linea ya ha subido
	inc a			;9edc
	and 001h		;9edd
	ld (0e841h),a		;9edf   ; 0xE841 la linea ya ha subido
	ld a,010h		;9ee2
	jr z,late_a		;9ee4   ; late_a: Fuerte o flojo
	ld a,035h		;9ee6
late_a:		; Fuerte o flojo
	out (c),a		;9ee8
	xor a			;9eea
	out (c),a		;9eeb
	ld bc,00900h		;9eed
late_b:		; La espera
	dec bc			;9ef0
	ld a,b			;9ef1   ; ¿BC = 0?
	or c			;9ef2
	jr nz,late_b		;9ef3   ; late_b: La espera
	pop bc			;9ef5
	djnz late_9ECD		;9ef6   ; late_9ECD
	ret			;9ef8

; ----------------------------------------------------------------------
; ===== LOS TEXTOS DE LA PRESENTACION =====
; ----------------------------------------------------------------------
historia:		; 43 lineas
	call fondo_seis		;9ef9   ; fondo_seis: La VRAM entera, del color 6
	call si_pulsa_sale		;9efc   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9eff   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9F02: Columna 1, fila 2: "(letra grande)IL the Golden Knight went
;   to"
;   0x9f02..0x9f26  (36 bytes)
DATA_T_9F02:
	defb 001h,002h,00ah,006h,09ch,09dh,0a0h,049h,04ch,020h,074h,068h,065h,020h,047h,06fh	; 9f02  .......IL the Go
	defb 06ch,064h,065h,06eh,020h,04bh,06eh,069h,067h,068h,074h,020h,077h,065h,06eh,074h	; 9f12  lden Knight went
	defb 020h,074h,06fh,0ffh	; 9f22

; ======================================================================
; CODIGO 0x9f26..0x9f2c  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9f26   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9f29   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9F2C: Columna 1, fila 3: "(letra grande)"
;   0x9f2c..0x9f34  (8 bytes)
DATA_T_9F2C:
	defb 001h,003h,00ah,006h,09eh,09fh,0a2h,0ffh	; 9f2c  ........

; ======================================================================
; CODIGO 0x9f34..0x9f3a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9f34   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9f37   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9F3A: Columna 1, fila 4: "(letra grande) the tower to defeat
;   DRUAGA."
;   0x9f3a..0x9f5e  (36 bytes)
DATA_T_9F3A:
	defb 001h,004h,00ah,006h,0b0h,0b1h,0b4h,020h,074h,068h,065h,020h,074h,06fh,077h,065h	; 9f3a  ....... the towe
	defb 072h,020h,074h,06fh,020h,064h,065h,066h,065h,061h,074h,020h,044h,052h,055h,041h	; 9f4a  r to defeat DRUA
	defb 047h,041h,02eh,0ffh	; 9f5a

; ======================================================================
; CODIGO 0x9f5e..0x9f64  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9f5e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9f61   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9F64: Columna 1, fila 6: "There are many monsters waiting"
;   0x9f64..0x9f88  (36 bytes)
DATA_T_9F64:
	defb 001h,006h,00ah,006h,054h,068h,065h,072h,065h,020h,061h,072h,065h,020h,06dh,061h	; 9f64  ....There are ma
	defb 06eh,079h,020h,06dh,06fh,06eh,073h,074h,065h,072h,073h,020h,077h,061h,069h,074h	; 9f74  ny monsters wait
	defb 069h,06eh,067h,0ffh	; 9f84

; ======================================================================
; CODIGO 0x9f88..0x9f8e  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9f88   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9f8b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9F8E: Columna 1, fila 8: "there, as well as traps."
;   0x9f8e..0x9fab  (29 bytes)
DATA_T_9F8E:
	defb 001h,008h,00ah,006h,074h,068h,065h,072h,065h,02ch,020h,061h,073h,020h,077h,065h	; 9f8e  ....there, as we
	defb 06ch,06ch,020h,061h,073h,020h,074h,072h,061h,070h,073h,02eh,0ffh	; 9f9e  ll as traps..

; ======================================================================
; CODIGO 0x9fab..0x9fb1  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9fab   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9fae   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9FB1: Columna 1, fila 10: "But GIL overcoees the obstacles"
;   0x9fb1..0x9fd5  (36 bytes)
DATA_T_9FB1:
	defb 001h,00ah,00ah,006h,042h,075h,074h,020h,047h,049h,04ch,020h,06fh,076h,065h,072h	; 9fb1  ....But GIL over
	defb 063h,06fh,065h,065h,073h,020h,074h,068h,065h,020h,06fh,062h,073h,074h,061h,063h	; 9fc1  coees the obstac
	defb 06ch,065h,073h,0ffh	; 9fd1

; ======================================================================
; CODIGO 0x9fd5..0x9fdb  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9fd5   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9fd8   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9FDB: Columna 1, fila 12: "courageously. The Goddess"
;   0x9fdb..0x9ff9  (30 bytes)
DATA_T_9FDB:
	defb 001h,00ch,00ah,006h,063h,06fh,075h,072h,061h,067h,065h,06fh,075h,073h,06ch,079h	; 9fdb  ....courageously
	defb 02eh,020h,054h,068h,065h,020h,047h,06fh,064h,064h,065h,073h,073h,0ffh	; 9feb  . The Goddess.

; ======================================================================
; CODIGO 0x9ff9..0x9fff  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;9ff9   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;9ffc   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_9FFF: Columna 1, fila 14: "ISHTAR saw GIL fighting and"
;   0x9fff..0xa01f  (32 bytes)
DATA_T_9FFF:
	defb 001h,00eh,00ah,006h,049h,053h,048h,054h,041h,052h,020h,073h,061h,077h,020h,047h	; 9fff  ....ISHTAR saw G
	defb 049h,04ch,020h,066h,069h,067h,068h,074h,069h,06eh,067h,020h,061h,06eh,064h,0ffh	; a00f  IL fighting and.

; ======================================================================
; CODIGO 0xa01f..0xa025  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a01f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a022   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A025: Columna 1, fila 16: "compassionately provides GIL"
;   0xa025..0xa046  (33 bytes)
DATA_T_A025:
	defb 001h,010h,00ah,006h,063h,06fh,06dh,070h,061h,073h,073h,069h,06fh,06eh,061h,074h	; a025  ....compassionat
	defb 065h,06ch,079h,020h,070h,072h,06fh,076h,069h,064h,065h,073h,020h,047h,049h,04ch	; a035  ely provides GIL
	defb 0ffh	; a045

; ======================================================================
; CODIGO 0xa046..0xa04c  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a046   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a049   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A04C: Columna 1, fila 18: "with powers to defeat DRUAGA."
;   0xa04c..0xa06e  (34 bytes)
DATA_T_A04C:
	defb 001h,012h,00ah,006h,077h,069h,074h,068h,020h,070h,06fh,077h,065h,072h,073h,020h	; a04c  ....with powers
	defb 074h,06fh,020h,064h,065h,066h,065h,061h,074h,020h,044h,052h,055h,041h,047h,041h	; a05c  to defeat DRUAGA
	defb 02eh,0ffh	; a06c

; ======================================================================
; CODIGO 0xa06e..0xa074  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a06e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a071   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A074: Columna 1, fila 20: "And GIL fights on with the help"
;   0xa074..0xa098  (36 bytes)
DATA_T_A074:
	defb 001h,014h,00ah,006h,041h,06eh,064h,020h,047h,049h,04ch,020h,066h,069h,067h,068h	; a074  ....And GIL figh
	defb 074h,073h,020h,06fh,06eh,020h,077h,069h,074h,068h,020h,074h,068h,065h,020h,068h	; a084  ts on with the h
	defb 065h,06ch,070h,0ffh	; a094

; ======================================================================
; CODIGO 0xa098..0xa09e  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a098   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a09b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A09E: Columna 1, fila 22: "of the shinning Blue Crystal"
;   0xa09e..0xa0bf  (33 bytes)
DATA_T_A09E:
	defb 001h,016h,00ah,006h,06fh,066h,020h,074h,068h,065h,020h,073h,068h,069h,06eh,06eh	; a09e  ....of the shinn
	defb 069h,06eh,067h,020h,042h,06ch,075h,065h,020h,043h,072h,079h,073h,074h,061h,06ch	; a0ae  ing Blue Crystal
	defb 0ffh	; a0be

; ======================================================================
; CODIGO 0xa0bf..0xa0c5  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a0bf   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a0c2   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A0C5: Columna 1, fila 24: "Rod to defeat DRUAGA and to"
;   0xa0c5..0xa0e5  (32 bytes)
DATA_T_A0C5:
	defb 001h,018h,00ah,006h,052h,06fh,064h,020h,074h,06fh,020h,064h,065h,066h,065h,061h	; a0c5  ....Rod to defea
	defb 074h,020h,044h,052h,055h,041h,047h,041h,020h,061h,06eh,064h,020h,074h,06fh,0ffh	; a0d5  t DRUAGA and to.

; ======================================================================
; CODIGO 0xa0e5..0xa0eb  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a0e5   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a0e8   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A0EB: Columna 1, fila 26: "seal DRUAGA's magic power with"
;   0xa0eb..0xa10e  (35 bytes)
DATA_T_A0EB:
	defb 001h,01ah,00ah,006h,073h,065h,061h,06ch,020h,044h,052h,055h,041h,047h,041h,027h	; a0eb  ....seal DRUAGA'
	defb 073h,020h,06dh,061h,067h,069h,063h,020h,070h,06fh,077h,065h,072h,020h,077h,069h	; a0fb  s magic power wi
	defb 074h,068h,0ffh	; a10b

; ======================================================================
; CODIGO 0xa10e..0xa114  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a10e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a111   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A114: Columna 1, fila 28: "The Ruby Mace."
;   0xa114..0xa127  (19 bytes)
DATA_T_A114:
	defb 001h,01ch,00ah,006h,054h,068h,065h,020h,052h,075h,062h,079h,020h,04dh,061h,063h	; a114  ....The Ruby Mac
	defb 065h,02eh,0ffh	; a124

; ======================================================================
; CODIGO 0xa127..0xa12d  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a127   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a12a   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A12D: Columna 1, fila 31: "(letra grande)ecause DRUAGA's magic was"
;   0xa12d..0xa14e  (33 bytes)
DATA_T_A12D:
	defb 001h,01fh,00ah,006h,095h,098h,099h,065h,063h,061h,075h,073h,065h,020h,044h,052h	; a12d  .......ecause DR
	defb 055h,041h,047h,041h,027h,073h,020h,06dh,061h,067h,069h,063h,020h,077h,061h,073h	; a13d  UAGA's magic was
	defb 0ffh	; a14d

; ======================================================================
; CODIGO 0xa14e..0xa154  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a14e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a151   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A154: Columna 1, fila 32: "(letra grande)"
;   0xa154..0xa15c  (8 bytes)
DATA_T_A154:
	defb 001h,020h,00ah,006h,097h,09ah,09bh,0ffh	; a154  . ......

; ======================================================================
; CODIGO 0xa15c..0xa162  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a15c   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a15f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A162: Columna 1, fila 33: "(letra grande) dispelled, GIL's lover KI"
;   0xa162..0xa184  (34 bytes)
DATA_T_A162:
	defb 001h,021h,00ah,006h,0a9h,0ach,0adh,020h,064h,069h,073h,070h,065h,06ch,06ch,065h	; a162  .!..... dispelle
	defb 064h,02ch,020h,047h,049h,04ch,027h,073h,020h,06ch,06fh,076h,065h,072h,020h,04bh	; a172  d, GIL's lover K
	defb 049h,0ffh	; a182

; ======================================================================
; CODIGO 0xa184..0xa18a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a184   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a187   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A18A: Columna 1, fila 35: "could return to human form. And"
;   0xa18a..0xa1ae  (36 bytes)
DATA_T_A18A:
	defb 001h,023h,00ah,006h,063h,06fh,075h,06ch,064h,020h,072h,065h,074h,075h,072h,06eh	; a18a  .#..could return
	defb 020h,074h,06fh,020h,068h,075h,06dh,061h,06eh,020h,066h,06fh,072h,06dh,02eh,020h	; a19a   to human form.
	defb 041h,06eh,064h,0ffh	; a1aa

; ======================================================================
; CODIGO 0xa1ae..0xa1b4  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a1ae   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a1b1   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A1B4: Columna 1, fila 37: "the tower which was restored by"
;   0xa1b4..0xa1d8  (36 bytes)
DATA_T_A1B4:
	defb 001h,025h,00ah,006h,074h,068h,065h,020h,074h,06fh,077h,065h,072h,020h,077h,068h	; a1b4  .%..the tower wh
	defb 069h,063h,068h,020h,077h,061h,073h,020h,072h,065h,073h,074h,06fh,072h,065h,064h	; a1c4  ich was restored
	defb 020h,062h,079h,0ffh	; a1d4

; ======================================================================
; CODIGO 0xa1d8..0xa1de  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a1d8   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a1db   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A1DE: Columna 1, fila 39: "DRUAGA's magic power, returned"
;   0xa1de..0xa201  (35 bytes)
DATA_T_A1DE:
	defb 001h,027h,00ah,006h,044h,052h,055h,041h,047h,041h,027h,073h,020h,06dh,061h,067h	; a1de  .'..DRUAGA's mag
	defb 069h,063h,020h,070h,06fh,077h,065h,072h,02ch,020h,072h,065h,074h,075h,072h,06eh	; a1ee  ic power, return
	defb 065h,064h,0ffh	; a1fe

; ======================================================================
; CODIGO 0xa201..0xa207  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a201   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a204   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A207: Columna 1, fila 41: "ruins again, so the exit could"
;   0xa207..0xa22a  (35 bytes)
DATA_T_A207:
	defb 001h,029h,00ah,006h,072h,075h,069h,06eh,073h,020h,061h,067h,061h,069h,06eh,02ch	; a207  .)..ruins again,
	defb 020h,073h,06fh,020h,074h,068h,065h,020h,065h,078h,069h,074h,020h,063h,06fh,075h	; a217   so the exit cou
	defb 06ch,064h,0ffh	; a227

; ======================================================================
; CODIGO 0xa22a..0xa230  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a22a   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a22d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A230: Columna 1, fila 43: "not be found. The original"
;   0xa230..0xa24f  (31 bytes)
DATA_T_A230:
	defb 001h,02bh,00ah,006h,06eh,06fh,074h,020h,062h,065h,020h,066h,06fh,075h,06eh,064h	; a230  .+..not be found
	defb 02eh,020h,054h,068h,065h,020h,06fh,072h,069h,067h,069h,06eh,061h,06ch,0ffh	; a240  . The original.

; ======================================================================
; CODIGO 0xa24f..0xa255  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a24f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a252   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A255: Columna 1, fila 45: "resident of the tower, QUOX"
;   0xa255..0xa275  (32 bytes)
DATA_T_A255:
	defb 001h,02dh,00ah,006h,072h,065h,073h,069h,064h,065h,06eh,074h,020h,06fh,066h,020h	; a255  .-..resident of
	defb 074h,068h,065h,020h,074h,06fh,077h,065h,072h,02ch,020h,051h,055h,04fh,058h,0ffh	; a265  the tower, QUOX.

; ======================================================================
; CODIGO 0xa275..0xa27b  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a275   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a278   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A27B: Columna 1, fila 47: "Dragon, went back to his"
;   0xa27b..0xa298  (29 bytes)
DATA_T_A27B:
	defb 001h,02fh,00ah,006h,044h,072h,061h,067h,06fh,06eh,02ch,020h,077h,065h,06eh,074h	; a27b  ./..Dragon, went
	defb 020h,062h,061h,063h,06bh,020h,074h,06fh,020h,068h,069h,073h,0ffh	; a28b   back to his.

; ======================================================================
; CODIGO 0xa298..0xa29e  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a298   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a29b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A29E: Columna 1, fila 49: "dwelling because DRUAGA's magic"
;   0xa29e..0xa2c2  (36 bytes)
DATA_T_A29E:
	defb 001h,031h,00ah,006h,064h,077h,065h,06ch,06ch,069h,06eh,067h,020h,062h,065h,063h	; a29e  .1..dwelling bec
	defb 061h,075h,073h,065h,020h,044h,052h,055h,041h,047h,041h,027h,073h,020h,06dh,061h	; a2ae  ause DRUAGA's ma
	defb 067h,069h,063h,0ffh	; a2be

; ======================================================================
; CODIGO 0xa2c2..0xa2c8  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a2c2   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a2c5   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A2C8: Columna 1, fila 51: "was dispelled. But other"
;   0xa2c8..0xa2e5  (29 bytes)
DATA_T_A2C8:
	defb 001h,033h,00ah,006h,077h,061h,073h,020h,064h,069h,073h,070h,065h,06ch,06ch,065h	; a2c8  .3..was dispelle
	defb 064h,02eh,020h,042h,075h,074h,020h,06fh,074h,068h,065h,072h,0ffh	; a2d8  d. But other.

; ======================================================================
; CODIGO 0xa2e5..0xa2eb  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a2e5   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a2e8   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A2EB: Columna 1, fila 53: "monsters lost the power that"
;   0xa2eb..0xa30c  (33 bytes)
DATA_T_A2EB:
	defb 001h,035h,00ah,006h,06dh,06fh,06eh,073h,074h,065h,072h,073h,020h,06ch,06fh,073h	; a2eb  .5..monsters los
	defb 074h,020h,074h,068h,065h,020h,070h,06fh,077h,065h,072h,020h,074h,068h,061h,074h	; a2fb  t the power that
	defb 0ffh	; a30b

; ======================================================================
; CODIGO 0xa30c..0xa312  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a30c   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a30f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A312: Columna 1, fila 55: "controlled them and became more"
;   0xa312..0xa336  (36 bytes)
DATA_T_A312:
	defb 001h,037h,00ah,006h,063h,06fh,06eh,074h,072h,06fh,06ch,06ch,065h,064h,020h,074h	; a312  .7..controlled t
	defb 068h,065h,06dh,020h,061h,06eh,064h,020h,062h,065h,063h,061h,06dh,065h,020h,06dh	; a322  hem and became m
	defb 06fh,072h,065h,0ffh	; a332

; ======================================================================
; CODIGO 0xa336..0xa33c  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a336   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a339   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A33C: Columna 1, fila 57: "fierce, and kept on wanderring"
;   0xa33c..0xa35f  (35 bytes)
DATA_T_A33C:
	defb 001h,039h,00ah,006h,066h,069h,065h,072h,063h,065h,02ch,020h,061h,06eh,064h,020h	; a33c  .9..fierce, and
	defb 06bh,065h,070h,074h,020h,06fh,06eh,020h,077h,061h,06eh,064h,065h,072h,072h,069h	; a34c  kept on wanderri
	defb 06eh,067h,0ffh	; a35c

; ======================================================================
; CODIGO 0xa35f..0xa365  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a35f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a362   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A365: Columna 1, fila 59: "inside the tower."
;   0xa365..0xa37b  (22 bytes)
DATA_T_A365:
	defb 001h,03bh,00ah,006h,069h,06eh,073h,069h,064h,065h,020h,074h,068h,065h,020h,074h	; a365  ....inside the t
	defb 06fh,077h,065h,072h,02eh,0ffh	; a375

; ======================================================================
; CODIGO 0xa37b..0xa381  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a37b   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a37e   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A381: Columna 1, fila 62: "(letra grande)lthough they had defeated"
;   0xa381..0xa3a2  (33 bytes)
DATA_T_A381:
	defb 001h,03eh,00ah,006h,090h,091h,094h,06ch,074h,068h,06fh,075h,067h,068h,020h,074h	; a381  .>.....lthough t
	defb 068h,065h,079h,020h,068h,061h,064h,020h,064h,065h,066h,065h,061h,074h,065h,064h	; a391  hey had defeated
	defb 0ffh	; a3a1

; ======================================================================
; CODIGO 0xa3a2..0xa3a8  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a3a2   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a3a5   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A3A8: Columna 1, fila 63: "(letra grande)"
;   0xa3a8..0xa3b0  (8 bytes)
DATA_T_A3A8:
	defb 001h,03fh,00ah,006h,092h,093h,096h,0ffh	; a3a8  .?......

; ======================================================================
; CODIGO 0xa3b0..0xa3b6  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a3b0   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a3b3   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A3B6: Columna 1, fila 64: "(letra grande) DRUAGA, the world was
;   still"
;   0xa3b6..0xa3da  (36 bytes)
DATA_T_A3B6:
	defb 001h,040h,00ah,006h,0a4h,0a5h,0a8h,020h,044h,052h,055h,041h,047h,041h,02ch,020h	; a3b6  .@..... DRUAGA,
	defb 074h,068h,065h,020h,077h,06fh,072h,06ch,064h,020h,077h,061h,073h,020h,073h,074h	; a3c6  the world was st
	defb 069h,06ch,06ch,0ffh	; a3d6

; ======================================================================
; CODIGO 0xa3da..0xa3e0  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a3da   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a3dd   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A3E0: Columna 1, fila 66: "sealed in darkness. To save the"
;   0xa3e0..0xa404  (36 bytes)
DATA_T_A3E0:
	defb 001h,042h,00ah,006h,073h,065h,061h,06ch,065h,064h,020h,069h,06eh,020h,064h,061h	; a3e0  .B..sealed in da
	defb 072h,06bh,06eh,065h,073h,073h,02eh,020h,054h,06fh,020h,073h,061h,076h,065h,020h	; a3f0  rkness. To save
	defb 074h,068h,065h,0ffh	; a400

; ======================================================================
; CODIGO 0xa404..0xa40a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a404   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a407   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A40A: Columna 1, fila 68: "world, GIL and KI must take out"
;   0xa40a..0xa42e  (36 bytes)
DATA_T_A40A:
	defb 001h,044h,00ah,006h,077h,06fh,072h,06ch,064h,02ch,020h,047h,049h,04ch,020h,061h	; a40a  .D..world, GIL a
	defb 06eh,064h,020h,04bh,049h,020h,06dh,075h,073h,074h,020h,074h,061h,06bh,065h,020h	; a41a  nd KI must take
	defb 06fh,075h,074h,0ffh	; a42a

; ======================================================================
; CODIGO 0xa42e..0xa434  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a42e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a431   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A434: Columna 1, fila 70: "the Blue Crystal Rod, which is"
;   0xa434..0xa457  (35 bytes)
DATA_T_A434:
	defb 001h,046h,00ah,006h,074h,068h,065h,020h,042h,06ch,075h,065h,020h,043h,072h,079h	; a434  .F..the Blue Cry
	defb 073h,074h,061h,06ch,020h,052h,06fh,064h,02ch,020h,077h,068h,069h,063h,068h,020h	; a444  stal Rod, which
	defb 069h,073h,0ffh	; a454

; ======================================================================
; CODIGO 0xa457..0xa45d  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a457   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a45a   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A45D: Columna 1, fila 72: "the center of the power of"
;   0xa45d..0xa47c  (31 bytes)
DATA_T_A45D:
	defb 001h,048h,00ah,006h,074h,068h,065h,020h,063h,065h,06eh,074h,065h,072h,020h,06fh	; a45d  .H..the center o
	defb 066h,020h,074h,068h,065h,020h,070h,06fh,077h,065h,072h,020h,06fh,066h,0ffh	; a46d  f the power of.

; ======================================================================
; CODIGO 0xa47c..0xa482  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a47c   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a47f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A482: Columna 1, fila 74: "Goddess ISHTAR safely out of"
;   0xa482..0xa4a3  (33 bytes)
DATA_T_A482:
	defb 001h,04ah,00ah,006h,047h,06fh,064h,064h,065h,073h,073h,020h,049h,053h,048h,054h	; a482  .J..Goddess ISHT
	defb 041h,052h,020h,073h,061h,066h,065h,06ch,079h,020h,06fh,075h,074h,020h,06fh,066h	; a492  AR safely out of
	defb 0ffh	; a4a2

; ======================================================================
; CODIGO 0xa4a3..0xa4a9  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a4a3   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a4a6   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A4A9: Columna 1, fila 76: "the tower."
;   0xa4a9..0xa4b8  (15 bytes)
DATA_T_A4A9:
	defb 001h,04ch,00ah,006h,074h,068h,065h,020h,074h,06fh,077h,065h,072h,02eh,0ffh	; a4a9  .L..the tower..

; ======================================================================
; CODIGO 0xa4b8..0xa4be  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a4b8   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a4bb   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A4BE: Columna 4, fila 80: "The world is waiting for"
;   0xa4be..0xa4db  (29 bytes)
DATA_T_A4BE:
	defb 004h,050h,00ah,006h,054h,068h,065h,020h,077h,06fh,072h,06ch,064h,020h,069h,073h	; a4be  .P..The world is
	defb 020h,077h,061h,069h,074h,069h,06eh,067h,020h,066h,06fh,072h,0ffh	; a4ce   waiting for.

; ======================================================================
; CODIGO 0xa4db..0xa4e1  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a4db   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a4de   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A4E1: Columna 4, fila 82: "" The Return of ISHTAR ""
;   0xa4e1..0xa4fe  (29 bytes)
DATA_T_A4E1:
	defb 004h,052h,00bh,006h,022h,020h,054h,068h,065h,020h,052h,065h,074h,075h,072h,06eh	; a4e1  .R.." The Return
	defb 020h,06fh,066h,020h,049h,053h,048h,054h,041h,052h,020h,022h,0ffh	; a4f1   of ISHTAR ".

; ======================================================================
; CODIGO 0xa4fe..0xa508  (10 bytes)
; ======================================================================


	ret			;a4fe
reparto:		; Los enemigos, por familias
	call fondo_seis		;a4ff   ; fondo_seis: La VRAM entera, del color 6
	call si_pulsa_sale		;a502   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a505   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A508: Columna 14, fila 2: "CAST"
;   0xa508..0xa511  (9 bytes)
DATA_T_A508:
	defb 00eh,002h,00fh,006h,043h,041h,053h,054h,0ffh	; a508  ....CAST.

; ======================================================================
; CODIGO 0xa511..0xa517  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a511   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a514   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A517: Columna 12, fila 5: "VAMPIRE"
;   0xa517..0xa523  (12 bytes)
DATA_T_A517:
	defb 00ch,005h,004h,006h,056h,041h,04dh,050h,049h,052h,045h,0ffh	; a517  ....VAMPIRE.

; ======================================================================
; CODIGO 0xa523..0xa529  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a523   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a526   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A529: Columna 2, fila 7: "Light Violet    Orange"
;   0xa529..0xa544  (27 bytes)
DATA_T_A529:
	defb 002h,007h,005h,006h,04ch,069h,067h,068h,074h,020h,056h,069h,06fh,06ch,065h,074h	; a529  ....Light Violet
	defb 020h,020h,020h,020h,04fh,072h,061h,06eh,067h,065h,0ffh	; a539      Orange.

; ======================================================================
; CODIGO 0xa544..0xa54a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a544   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a547   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A54A: Columna 9, fila 8: "Green    Black"
;   0xa54a..0xa55d  (19 bytes)
DATA_T_A54A:
	defb 009h,008h,005h,006h,047h,072h,065h,065h,06eh,020h,020h,020h,020h,042h,06ch,061h	; a54a  ....Green    Bla
	defb 063h,06bh,0ffh	; a55a

; ======================================================================
; CODIGO 0xa55d..0xa563  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a55d   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a560   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A563: Columna 13, fila 11: "SLIME"
;   0xa563..0xa56d  (10 bytes)
DATA_T_A563:
	defb 00dh,00bh,004h,006h,053h,04ch,049h,04dh,045h,0ffh	; a563  ....SLIME.

; ======================================================================
; CODIGO 0xa56d..0xa573  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a56d   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a570   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A573: Columna 3, fila 13: "Green Slime    Black Slime"
;   0xa573..0xa592  (31 bytes)
DATA_T_A573:
	defb 003h,00dh,005h,006h,047h,072h,065h,065h,06eh,020h,053h,06ch,069h,06dh,065h,020h	; a573  ....Green Slime
	defb 020h,020h,020h,042h,06ch,061h,063h,06bh,020h,053h,06ch,069h,06dh,065h,0ffh	; a583     Black Slime.

; ======================================================================
; CODIGO 0xa592..0xa598  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a592   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a595   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A598: Columna 5, fila 14: "Red Slime    Blue Slime"
;   0xa598..0xa5b4  (28 bytes)
DATA_T_A598:
	defb 005h,00eh,005h,006h,052h,065h,064h,020h,053h,06ch,069h,06dh,065h,020h,020h,020h	; a598  ....Red Slime
	defb 020h,042h,06ch,075h,065h,020h,053h,06ch,069h,06dh,065h,0ffh	; a5a8   Blue Slime.

; ======================================================================
; CODIGO 0xa5b4..0xa5ba  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a5b4   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a5b7   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A5BA: Columna 2, fila 15: "Yellow Slime    Pink Slime"
;   0xa5ba..0xa5d9  (31 bytes)
DATA_T_A5BA:
	defb 002h,00fh,005h,006h,059h,065h,06ch,06ch,06fh,077h,020h,053h,06ch,069h,06dh,065h	; a5ba  ....Yellow Slime
	defb 020h,020h,020h,020h,050h,069h,06eh,06bh,020h,053h,06ch,069h,06dh,065h,0ffh	; a5ca      Pink Slime.

; ======================================================================
; CODIGO 0xa5d9..0xa5df  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a5d9   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a5dc   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A5DF: Columna 1, fila 16: "D.Green Slime    D.Yellow Slime"
;   0xa5df..0xa603  (36 bytes)
DATA_T_A5DF:
	defb 001h,010h,005h,006h,044h,02eh,047h,072h,065h,065h,06eh,020h,053h,06ch,069h,06dh	; a5df  ....D.Green Slim
	defb 065h,020h,020h,020h,020h,044h,02eh,059h,065h,06ch,06ch,06fh,077h,020h,053h,06ch	; a5ef  e    D.Yellow Sl
	defb 069h,06dh,065h,0ffh	; a5ff

; ======================================================================
; CODIGO 0xa603..0xa609  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a603   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a606   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A609: Columna 14, fila 19: "BAT"
;   0xa609..0xa611  (8 bytes)
DATA_T_A609:
	defb 00eh,013h,004h,006h,042h,041h,054h,0ffh	; a609  ....BAT.

; ======================================================================
; CODIGO 0xa611..0xa617  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a611   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a614   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A617: Columna 2, fila 21: "Light Violet    Orange"
;   0xa617..0xa632  (27 bytes)
DATA_T_A617:
	defb 002h,015h,005h,006h,04ch,069h,067h,068h,074h,020h,056h,069h,06fh,06ch,065h,074h	; a617  ....Light Violet
	defb 020h,020h,020h,020h,04fh,072h,061h,06eh,067h,065h,0ffh	; a627      Orange.

; ======================================================================
; CODIGO 0xa632..0xa638  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a632   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a635   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A638: Columna 1, fila 22: "Blue(HAMBRABI)   Black"
;   0xa638..0xa653  (27 bytes)
DATA_T_A638:
	defb 001h,016h,005h,006h,042h,06ch,075h,065h,028h,048h,041h,04dh,042h,052h,041h,042h	; a638  ....Blue(HAMBRAB
	defb 049h,029h,020h,020h,020h,042h,06ch,061h,063h,06bh,0ffh	; a648  I)   Black.

; ======================================================================
; CODIGO 0xa653..0xa659  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a653   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a656   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A659: Columna 13, fila 25: "SNAKE"
;   0xa659..0xa663  (10 bytes)
DATA_T_A659:
	defb 00dh,019h,004h,006h,053h,04eh,041h,04bh,045h,0ffh	; a659  ....SNAKE.

; ======================================================================
; CODIGO 0xa663..0xa669  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a663   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a666   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A669: Columna 9, fila 27: "Green    Blie"
;   0xa669..0xa67b  (18 bytes)
DATA_T_A669:
	defb 009h,01bh,005h,006h,047h,072h,065h,065h,06eh,020h,020h,020h,020h,042h,06ch,069h	; a669  ....Green    Bli
	defb 065h,0ffh	; a679

; ======================================================================
; CODIGO 0xa67b..0xa681  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a67b   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a67e   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A681: Columna 8, fila 28: "Orange    Black"
;   0xa681..0xa695  (20 bytes)
DATA_T_A681:
	defb 008h,01ch,005h,006h,04fh,072h,061h,06eh,067h,065h,020h,020h,020h,020h,042h,06ch	; a681  ....Orange    Bl
	defb 061h,063h,06bh,0ffh	; a691

; ======================================================================
; CODIGO 0xa695..0xa69b  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a695   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a698   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A69B: Columna 14, fila 31: "OOZE"
;   0xa69b..0xa6a4  (9 bytes)
DATA_T_A69B:
	defb 00eh,01fh,004h,006h,04fh,04fh,05ah,045h,0ffh	; a69b  ....OOZE.

; ======================================================================
; CODIGO 0xa6a4..0xa6aa  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a6a4   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a6a7   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A6AA: Columna 4, fila 33: "Green Ooze    Black Ooze"
;   0xa6aa..0xa6c7  (29 bytes)
DATA_T_A6AA:
	defb 004h,021h,005h,006h,047h,072h,065h,065h,06eh,020h,04fh,06fh,07ah,065h,020h,020h	; a6aa  .!..Green Ooze
	defb 020h,020h,042h,06ch,061h,063h,06bh,020h,04fh,06fh,07ah,065h,0ffh	; a6ba    Black Ooze.

; ======================================================================
; CODIGO 0xa6c7..0xa6cd  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a6c7   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a6ca   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A6CD: Columna 6, fila 34: "Red Ooze    Blue Ooze"
;   0xa6cd..0xa6e7  (26 bytes)
DATA_T_A6CD:
	defb 006h,022h,005h,006h,052h,065h,064h,020h,04fh,06fh,07ah,065h,020h,020h,020h,020h	; a6cd  ."..Red Ooze
	defb 042h,06ch,075h,065h,020h,04fh,06fh,07ah,065h,0ffh	; a6dd  Blue Ooze.

; ======================================================================
; CODIGO 0xa6e7..0xa6ed  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a6e7   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a6ea   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A6ED: Columna 3, fila 35: "Yellow Ooze    Pink Ooze"
;   0xa6ed..0xa70a  (29 bytes)
DATA_T_A6ED:
	defb 003h,023h,005h,006h,059h,065h,06ch,06ch,06fh,077h,020h,04fh,06fh,07ah,065h,020h	; a6ed  .#..Yellow Ooze
	defb 020h,020h,020h,050h,069h,06eh,06bh,020h,04fh,06fh,07ah,065h,0ffh	; a6fd     Pink Ooze.

; ======================================================================
; CODIGO 0xa70a..0xa710  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a70a   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a70d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A710: Columna 2, fila 36: "D.Green Ooze    D.Yellow Ooze"
;   0xa710..0xa732  (34 bytes)
DATA_T_A710:
	defb 002h,024h,005h,006h,044h,02eh,047h,072h,065h,065h,06eh,020h,04fh,06fh,07ah,065h	; a710  .$..D.Green Ooze
	defb 020h,020h,020h,020h,044h,02eh,059h,065h,06ch,06ch,06fh,077h,020h,04fh,06fh,07ah	; a720      D.Yellow Ooz
	defb 065h,0ffh	; a730

; ======================================================================
; CODIGO 0xa732..0xa738  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a732   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a735   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A738: Columna 12, fila 39: "MAGICIAN"
;   0xa738..0xa745  (13 bytes)
DATA_T_A738:
	defb 00ch,027h,004h,006h,04dh,041h,047h,049h,043h,049h,041h,04eh,0ffh	; a738  .'..MAGICIAN.

; ======================================================================
; CODIGO 0xa745..0xa74b  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a745   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a748   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A74B: Columna 10, fila 41: "Mage    Sorcerer"
;   0xa74b..0xa760  (21 bytes)
DATA_T_A74B:
	defb 00ah,029h,005h,006h,04dh,061h,067h,065h,020h,020h,020h,020h,053h,06fh,072h,063h	; a74b  .)..Mage    Sorc
	defb 065h,072h,065h,072h,0ffh	; a75b

; ======================================================================
; CODIGO 0xa760..0xa766  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a760   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a763   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A766: Columna 9, fila 42: "Druid    Wizard"
;   0xa766..0xa77a  (20 bytes)
DATA_T_A766:
	defb 009h,02ah,005h,006h,044h,072h,075h,069h,064h,020h,020h,020h,020h,057h,069h,07ah	; a766  .*..Druid    Wiz
	defb 061h,072h,064h,0ffh	; a776

; ======================================================================
; CODIGO 0xa77a..0xa780  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a77a   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a77d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A780: Columna 4, fila 43: "Hyper Mage    Hyper Sorcerer"
;   0xa780..0xa7a1  (33 bytes)
DATA_T_A780:
	defb 004h,02bh,005h,006h,048h,079h,070h,065h,072h,020h,04dh,061h,067h,065h,020h,020h	; a780  .+..Hyper Mage
	defb 020h,020h,048h,079h,070h,065h,072h,020h,053h,06fh,072h,063h,065h,072h,065h,072h	; a790    Hyper Sorcerer
	defb 0ffh	; a7a0

; ======================================================================
; CODIGO 0xa7a1..0xa7a7  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a7a1   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a7a4   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A7A7: Columna 3, fila 44: "Hyper Druid    Hyper Wizard"
;   0xa7a7..0xa7c7  (32 bytes)
DATA_T_A7A7:
	defb 003h,02ch,005h,006h,048h,079h,070h,065h,072h,020h,044h,072h,075h,069h,064h,020h	; a7a7  .,..Hyper Druid
	defb 020h,020h,020h,048h,079h,070h,065h,072h,020h,057h,069h,07ah,061h,072h,064h,0ffh	; a7b7     Hyper Wizard.

; ======================================================================
; CODIGO 0xa7c7..0xa7cd  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a7c7   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a7ca   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A7CD: Columna 13, fila 47: "ROPER"
;   0xa7cd..0xa7d7  (10 bytes)
DATA_T_A7CD:
	defb 00dh,02fh,004h,006h,052h,04fh,050h,045h,052h,0ffh	; a7cd  ./..ROPER.

; ======================================================================
; CODIGO 0xa7d7..0xa7dd  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a7d7   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a7da   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A7DD: Columna 3, fila 49: "Green Roper    Red Roper"
;   0xa7dd..0xa7fa  (29 bytes)
DATA_T_A7DD:
	defb 003h,031h,005h,006h,047h,072h,065h,065h,06eh,020h,052h,06fh,070h,065h,072h,020h	; a7dd  .1..Green Roper
	defb 020h,020h,020h,052h,065h,064h,020h,052h,06fh,070h,065h,072h,0ffh	; a7ed     Red Roper.

; ======================================================================
; CODIGO 0xa7fa..0xa800  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a7fa   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a7fd   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A800: Columna 4, fila 50: "Blue Roper    Yellow Roper"
;   0xa800..0xa81f  (31 bytes)
DATA_T_A800:
	defb 004h,032h,005h,006h,042h,06ch,075h,065h,020h,052h,06fh,070h,065h,072h,020h,020h	; a800  .2..Blue Roper
	defb 020h,020h,059h,065h,06ch,06ch,06fh,077h,020h,052h,06fh,070h,065h,072h,0ffh	; a810    Yellow Roper.

; ======================================================================
; CODIGO 0xa81f..0xa825  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a81f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a822   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A825: Columna 6, fila 51: "AC Roper    Green Roper"
;   0xa825..0xa841  (28 bytes)
DATA_T_A825:
	defb 006h,033h,005h,006h,041h,043h,020h,052h,06fh,070h,065h,072h,020h,020h,020h,020h	; a825  .3..AC Roper
	defb 047h,072h,065h,065h,06eh,020h,052h,06fh,070h,065h,072h,0ffh	; a835  Green Roper.

; ======================================================================
; CODIGO 0xa841..0xa847  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a841   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a844   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A847: Columna 5, fila 52: "Red Roper    Blue Roper"
;   0xa847..0xa863  (28 bytes)
DATA_T_A847:
	defb 005h,034h,005h,006h,052h,065h,064h,020h,052h,06fh,070h,065h,072h,020h,020h,020h	; a847  .4..Red Roper
	defb 020h,042h,06ch,075h,065h,020h,052h,06fh,070h,065h,072h,0ffh	; a857   Blue Roper.

; ======================================================================
; CODIGO 0xa863..0xa869  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a863   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a866   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A869: Columna 13, fila 55: "KNIGHT"
;   0xa869..0xa874  (11 bytes)
DATA_T_A869:
	defb 00dh,037h,004h,006h,04bh,04eh,049h,047h,048h,054h,0ffh	; a869  .7..KNIGHT.

; ======================================================================
; CODIGO 0xa874..0xa87a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a874   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a877   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A87A: Columna 3, fila 57: "Blue Knight    Blue Captain"
;   0xa87a..0xa89a  (32 bytes)
DATA_T_A87A:
	defb 003h,039h,005h,006h,042h,06ch,075h,065h,020h,04bh,06eh,069h,067h,068h,074h,020h	; a87a  .9..Blue Knight
	defb 020h,020h,020h,042h,06ch,075h,065h,020h,043h,061h,070h,074h,061h,069h,06eh,0ffh	; a88a     Blue Captain.

; ======================================================================
; CODIGO 0xa89a..0xa8a0  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a89a   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a89d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A8A0: Columna 2, fila 58: "Black Knight    Blue Eye"
;   0xa8a0..0xa8bd  (29 bytes)
DATA_T_A8A0:
	defb 002h,03ah,005h,006h,042h,06ch,061h,063h,06bh,020h,04bh,06eh,069h,067h,068h,074h	; a8a0  .:..Black Knight
	defb 020h,020h,020h,020h,042h,06ch,075h,065h,020h,045h,079h,065h,0ffh	; a8b0      Blue Eye.

; ======================================================================
; CODIGO 0xa8bd..0xa8c3  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a8bd   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a8c0   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A8C3: Columna 1, fila 59: "Black Captain    Mirror Knight"
;   0xa8c3..0xa8e6  (35 bytes)
DATA_T_A8C3:
	defb 001h,03bh,005h,006h,042h,06ch,061h,063h,06bh,020h,043h,061h,070h,074h,061h,069h	; a8c3  ....Black Captai
	defb 06eh,020h,020h,020h,020h,04dh,069h,072h,072h,06fh,072h,020h,04bh,06eh,069h,067h	; a8d3  n    Mirror Knig
	defb 068h,074h,0ffh	; a8e3

; ======================================================================
; CODIGO 0xa8e6..0xa8ec  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a8e6   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a8e9   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A8EC: Columna 1, fila 60: "Golden Mirror    Hyper Knight"
;   0xa8ec..0xa90e  (34 bytes)
DATA_T_A8EC:
	defb 001h,03ch,005h,006h,047h,06fh,06ch,064h,065h,06eh,020h,04dh,069h,072h,072h,06fh	; a8ec  .<..Golden Mirro
	defb 072h,020h,020h,020h,020h,048h,079h,070h,065h,072h,020h,04bh,06eh,069h,067h,068h	; a8fc  r    Hyper Knigh
	defb 074h,0ffh	; a90c

; ======================================================================
; CODIGO 0xa90e..0xa914  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a90e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a911   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A914: Columna 3, fila 61: "Steel Hyper    Silver Hyper"
;   0xa914..0xa934  (32 bytes)
DATA_T_A914:
	defb 003h,03dh,005h,006h,053h,074h,065h,065h,06ch,020h,048h,079h,070h,065h,072h,020h	; a914  .=..Steel Hyper
	defb 020h,020h,020h,053h,069h,06ch,076h,065h,072h,020h,048h,079h,070h,065h,072h,0ffh	; a924     Silver Hyper.

; ======================================================================
; CODIGO 0xa934..0xa93a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a934   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a937   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A93A: Columna 2, fila 62: "Golden Hyper    Lizard Man"
;   0xa93a..0xa959  (31 bytes)
DATA_T_A93A:
	defb 002h,03eh,005h,006h,047h,06fh,06ch,064h,065h,06eh,020h,048h,079h,070h,065h,072h	; a93a  .>..Golden Hyper
	defb 020h,020h,020h,020h,04ch,069h,07ah,061h,072h,064h,020h,04dh,061h,06eh,0ffh	; a94a      Lizard Man.

; ======================================================================
; CODIGO 0xa959..0xa95f  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a959   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a95c   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A95F: Columna 4, fila 63: "Pink Sword    Black Lizard"
;   0xa95f..0xa97e  (31 bytes)
DATA_T_A95F:
	defb 004h,03fh,005h,006h,050h,069h,06eh,06bh,020h,053h,077h,06fh,072h,064h,020h,020h	; a95f  .?..Pink Sword
	defb 020h,020h,042h,06ch,061h,063h,06bh,020h,04ch,069h,07ah,061h,072h,064h,0ffh	; a96f    Black Lizard.

; ======================================================================
; CODIGO 0xa97e..0xa984  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a97e   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a981   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A984: Columna 2, fila 64: "Brown Lizard    Red Knight"
;   0xa984..0xa9a3  (31 bytes)
DATA_T_A984:
	defb 002h,040h,005h,006h,042h,072h,06fh,077h,06eh,020h,04ch,069h,07ah,061h,072h,064h	; a984  .@..Brown Lizard
	defb 020h,020h,020h,020h,052h,065h,064h,020h,04bh,06eh,069h,067h,068h,074h,0ffh	; a994      Red Knight.

; ======================================================================
; CODIGO 0xa9a3..0xa9a9  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a9a3   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a9a6   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A9A9: Columna 3, fila 65: "Blue Shield    Akynd Knight"
;   0xa9a9..0xa9c9  (32 bytes)
DATA_T_A9A9:
	defb 003h,041h,005h,006h,042h,06ch,075h,065h,020h,053h,068h,069h,065h,06ch,064h,020h	; a9a9  .A..Blue Shield
	defb 020h,020h,020h,041h,06bh,079h,06eh,064h,020h,04bh,06eh,069h,067h,068h,074h,0ffh	; a9b9     Akynd Knight.

; ======================================================================
; CODIGO 0xa9c9..0xa9cf  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a9c9   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a9cc   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A9CF: Columna 9, fila 68: "WILL 'O' WISP"
;   0xa9cf..0xa9e1  (18 bytes)
DATA_T_A9CF:
	defb 009h,044h,004h,006h,057h,049h,04ch,04ch,020h,027h,04fh,027h,020h,057h,049h,053h	; a9cf  .D..WILL 'O' WIS
	defb 050h,0ffh	; a9df

; ======================================================================
; CODIGO 0xa9e1..0xa9e7  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;a9e1   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;a9e4   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_A9E7: Columna 5, fila 70: "Blue Wisp    Red Wisp"
;   0xa9e7..0xaa01  (26 bytes)
DATA_T_A9E7:
	defb 005h,046h,005h,006h,042h,06ch,075h,065h,020h,057h,069h,073h,070h,020h,020h,020h	; a9e7  .F..Blue Wisp
	defb 020h,052h,065h,064h,020h,057h,069h,073h,070h,0ffh	; a9f7   Red Wisp.

; ======================================================================
; CODIGO 0xaa01..0xaa07  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa01   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa04   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA07: Columna 13, fila 73: "ARCHIN"
;   0xaa07..0xaa12  (11 bytes)
DATA_T_AA07:
	defb 00dh,049h,004h,006h,041h,052h,043h,048h,049h,04eh,0ffh	; aa07  .I..ARCHIN.

; ======================================================================
; CODIGO 0xaa12..0xaa18  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa12   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa15   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA18: Columna 10, fila 75: "Land Archin"
;   0xaa18..0xaa28  (16 bytes)
DATA_T_AA18:
	defb 00ah,04bh,005h,006h,04ch,061h,06eh,064h,020h,041h,072h,063h,068h,069h,06eh,0ffh	; aa18  .K..Land Archin.

; ======================================================================
; CODIGO 0xaa28..0xaa32  (10 bytes)
; ======================================================================


	ret			;aa28
equipo:		; El equipo del recreativo y el del MSX
	call fondo_seis		;aa29   ; fondo_seis: La VRAM entera, del color 6
	call si_pulsa_sale		;aa2c   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa2f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA32: Columna 13, fila 2: "STAFF"
;   0xaa32..0xaa3c  (10 bytes)
DATA_T_AA32:
	defb 00dh,002h,00fh,006h,053h,054h,041h,046h,046h,0ffh	; aa32  ....STAFF.

; ======================================================================
; CODIGO 0xaa3c..0xaa42  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa3c   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa3f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA42: Columna 6, fila 5: "ORIGINAL GAME STAFF"
;   0xaa42..0xaa5a  (24 bytes)
DATA_T_AA42:
	defb 006h,005h,00fh,006h,04fh,052h,049h,047h,049h,04eh,041h,04ch,020h,047h,041h,04dh	; aa42  ....ORIGINAL GAM
	defb 045h,020h,053h,054h,041h,046h,046h,0ffh	; aa52  E STAFF.

; ======================================================================
; CODIGO 0xaa5a..0xaa60  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa5a   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa5d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA60: Columna 2, fila 8: "GAME DESIGN"
;   0xaa60..0xaa70  (16 bytes)
DATA_T_AA60:
	defb 002h,008h,004h,006h,047h,041h,04dh,045h,020h,044h,045h,053h,049h,047h,04eh,0ffh	; aa60  ....GAME DESIGN.

; ======================================================================
; CODIGO 0xaa70..0xaa76  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa70   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa73   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA76: Columna 9, fila 10: "MASANOBU "EVEZOO" END"
;   0xaa76..0xaa90  (26 bytes)
DATA_T_AA76:
	defb 009h,00ah,005h,006h,04dh,041h,053h,041h,04eh,04fh,042h,055h,020h,022h,045h,056h	; aa76  ....MASANOBU "EV
	defb 045h,05ah,04fh,04fh,022h,020h,045h,04eh,044h,0ffh	; aa86  EZOO" END.

; ======================================================================
; CODIGO 0xaa90..0xaa96  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aa90   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aa93   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AA96: Columna 2, fila 13: "GAME PROGRAM"
;   0xaa96..0xaaa7  (17 bytes)
DATA_T_AA96:
	defb 002h,00dh,004h,006h,047h,041h,04dh,045h,020h,050h,052h,04fh,047h,052h,041h,04dh	; aa96  ....GAME PROGRAM
	defb 0ffh	; aaa6

; ======================================================================
; CODIGO 0xaaa7..0xaaad  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aaa7   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aaaa   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AAAD: Columna 11, fila 15: "THOMAS AKYND KNIGHT"
;   0xaaad..0xaac5  (24 bytes)
DATA_T_AAAD:
	defb 00bh,00fh,005h,006h,054h,048h,04fh,04dh,041h,053h,020h,041h,04bh,059h,04eh,044h	; aaad  ....THOMAS AKYND
	defb 020h,04bh,04eh,049h,047h,048h,054h,0ffh	; aabd   KNIGHT.

; ======================================================================
; CODIGO 0xaac5..0xaacb  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aac5   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aac8   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AACB: Columna 2, fila 18: "MUSIC COMPOSER"
;   0xaacb..0xaade  (19 bytes)
DATA_T_AACB:
	defb 002h,012h,004h,006h,04dh,055h,053h,049h,043h,020h,043h,04fh,04dh,050h,04fh,053h	; aacb  ....MUSIC COMPOS
	defb 045h,052h,0ffh	; aadb

; ======================================================================
; CODIGO 0xaade..0xaae4  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aade   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aae1   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AAE4: Columna 19, fila 20: "ZUNKO ODAWA"
;   0xaae4..0xaaf4  (16 bytes)
DATA_T_AAE4:
	defb 013h,014h,005h,006h,05ah,055h,04eh,04bh,04fh,020h,04fh,044h,041h,057h,041h,0ffh	; aae4  ....ZUNKO ODAWA.

; ======================================================================
; CODIGO 0xaaf4..0xaafa  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aaf4   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aaf7   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AAFA: Columna 2, fila 23: "CHARACTER DESIGN"
;   0xaafa..0xab0f  (21 bytes)
DATA_T_AAFA:
	defb 002h,017h,004h,006h,043h,048h,041h,052h,041h,043h,054h,045h,052h,020h,044h,045h	; aafa  ....CHARACTER DE
	defb 053h,049h,047h,04eh,0ffh	; ab0a

; ======================================================================
; CODIGO 0xab0f..0xab15  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ab0f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ab12   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AB15: Columna 9, fila 25: "YOU-ICHIROH SHINOZAKI"
;   0xab15..0xab2f  (26 bytes)
DATA_T_AB15:
	defb 009h,019h,005h,006h,059h,04fh,055h,02dh,049h,043h,048h,049h,052h,04fh,048h,020h	; ab15  ....YOU-ICHIROH
	defb 053h,048h,049h,04eh,04fh,05ah,041h,04bh,049h,0ffh	; ab25  SHINOZAKI.

; ======================================================================
; CODIGO 0xab2f..0xab35  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ab2f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ab32   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AB35: Columna 3, fila 27: "& THE RETURN OF ISHTAR TEAM"
;   0xab35..0xab55  (32 bytes)
DATA_T_AB35:
	defb 003h,01bh,00fh,006h,026h,020h,054h,048h,045h,020h,052h,045h,054h,055h,052h,04eh	; ab35  ....& THE RETURN
	defb 020h,04fh,046h,020h,049h,053h,048h,054h,041h,052h,020h,054h,045h,041h,04dh,0ffh	; ab45   OF ISHTAR TEAM.

; ======================================================================
; CODIGO 0xab55..0xab5b  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ab55   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ab58   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AB5B: Columna 7, fila 32: "MSX VERSION STAFF"
;   0xab5b..0xab71  (22 bytes)
DATA_T_AB5B:
	defb 007h,020h,00fh,006h,04dh,053h,058h,020h,056h,045h,052h,053h,049h,04fh,04eh,020h	; ab5b  . ..MSX VERSION
	defb 053h,054h,041h,046h,046h,0ffh	; ab6b

; ======================================================================
; CODIGO 0xab71..0xab77  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ab71   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ab74   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AB77: Columna 2, fila 35: "GAME PROGRAM"
;   0xab77..0xab88  (17 bytes)
DATA_T_AB77:
	defb 002h,023h,004h,006h,047h,041h,04dh,045h,020h,050h,052h,04fh,047h,052h,041h,04dh	; ab77  .#..GAME PROGRAM
	defb 0ffh	; ab87

; ======================================================================
; CODIGO 0xab88..0xab8e  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ab88   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ab8b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AB8E: Columna 15, fila 37: "TIPPER HIRAKAWA"
;   0xab8e..0xaba2  (20 bytes)
DATA_T_AB8E:
	defb 00fh,025h,003h,006h,054h,049h,050h,050h,045h,052h,020h,048h,049h,052h,041h,04bh	; ab8e  .%..TIPPER HIRAK
	defb 041h,057h,041h,0ffh	; ab9e

; ======================================================================
; CODIGO 0xaba2..0xaba8  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;aba2   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;aba5   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ABA8: Columna 2, fila 40: "MUSIC PROGRAM"
;   0xaba8..0xabba  (18 bytes)
DATA_T_ABA8:
	defb 002h,028h,004h,006h,04dh,055h,053h,049h,043h,020h,050h,052h,04fh,047h,052h,041h	; aba8  .(..MUSIC PROGRA
	defb 04dh,0ffh	; abb8

; ======================================================================
; CODIGO 0xabba..0xabc0  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;abba   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;abbd   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ABC0: Columna 26, fila 42: "YK-2"
;   0xabc0..0xabc9  (9 bytes)
DATA_T_ABC0:
	defb 01ah,02ah,003h,006h,059h,04bh,02dh,032h,0ffh	; abc0  .*..YK-2.

; ======================================================================
; CODIGO 0xabc9..0xabcf  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;abc9   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;abcc   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ABCF: Columna 2, fila 45: "COOPERATION"
;   0xabcf..0xabdf  (16 bytes)
DATA_T_ABCF:
	defb 002h,02dh,004h,006h,043h,04fh,04fh,050h,045h,052h,041h,054h,049h,04fh,04eh,0ffh	; abcf  .-..COOPERATION.

; ======================================================================
; CODIGO 0xabdf..0xabe5  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;abdf   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;abe2   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ABE5: Columna 6, fila 47: "TADASHI "NANIWA" FUJIOKA"
;   0xabe5..0xac02  (29 bytes)
DATA_T_ABE5:
	defb 006h,02fh,003h,006h,054h,041h,044h,041h,053h,048h,049h,020h,022h,04eh,041h,04eh	; abe5  ./..TADASHI "NAN
	defb 049h,057h,041h,022h,020h,046h,055h,04ah,049h,04fh,04bh,041h,0ffh	; abf5  IWA" FUJIOKA.

; ======================================================================
; CODIGO 0xac02..0xac08  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac02   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac05   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC08: Columna 16, fila 49: "PRITTY OHTSUKA"
;   0xac08..0xac1b  (19 bytes)
DATA_T_AC08:
	defb 010h,031h,008h,006h,050h,052h,049h,054h,054h,059h,020h,04fh,048h,054h,053h,055h	; ac08  .1..PRITTY OHTSU
	defb 04bh,041h,0ffh	; ac18

; ======================================================================
; CODIGO 0xac1b..0xac21  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac1b   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac1e   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC21: Columna 18, fila 51: "AKIRA HIBIKI"
;   0xac21..0xac32  (17 bytes)
DATA_T_AC21:
	defb 012h,033h,003h,006h,041h,04bh,049h,052h,041h,020h,048h,049h,042h,049h,04bh,049h	; ac21  .3..AKIRA HIBIKI
	defb 0ffh	; ac31

; ======================================================================
; CODIGO 0xac32..0xac38  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac32   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac35   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC38: Columna 2, fila 54: "GAME TESTING"
;   0xac38..0xac49  (17 bytes)
DATA_T_AC38:
	defb 002h,036h,004h,006h,047h,041h,04dh,045h,020h,054h,045h,053h,054h,049h,04eh,047h	; ac38  .6..GAME TESTING
	defb 0ffh	; ac48

; ======================================================================
; CODIGO 0xac49..0xac4f  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac49   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac4c   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC4F: Columna 12, fila 56: "YOSHINARI KARAKAMA"
;   0xac4f..0xac66  (23 bytes)
DATA_T_AC4F:
	defb 00ch,038h,003h,006h,059h,04fh,053h,048h,049h,04eh,041h,052h,049h,020h,04bh,041h	; ac4f  .8..YOSHINARI KA
	defb 052h,041h,04bh,041h,04dh,041h,0ffh	; ac5f

; ======================================================================
; CODIGO 0xac66..0xac6c  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac66   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac69   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC6C: Columna 15, fila 58: "PUHTAROH KOYAJI"
;   0xac6c..0xac80  (20 bytes)
DATA_T_AC6C:
	defb 00fh,03ah,003h,006h,050h,055h,048h,054h,041h,052h,04fh,048h,020h,04bh,04fh,059h	; ac6c  .:..PUHTAROH KOY
	defb 041h,04ah,049h,0ffh	; ac7c

; ======================================================================
; CODIGO 0xac80..0xac86  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac80   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac83   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC86: Columna 16, fila 60: "ICHIROH TEZUKA"
;   0xac86..0xac99  (19 bytes)
DATA_T_AC86:
	defb 010h,03ch,003h,006h,049h,043h,048h,049h,052h,04fh,048h,020h,054h,045h,05ah,055h	; ac86  .<..ICHIROH TEZU
	defb 04bh,041h,0ffh	; ac96

; ======================================================================
; CODIGO 0xac99..0xac9f  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ac99   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ac9c   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AC9F: Columna 2, fila 63: "MUSIC & SOUND EFFECT"
;   0xac9f..0xacb8  (25 bytes)
DATA_T_AC9F:
	defb 002h,03fh,004h,006h,04dh,055h,053h,049h,043h,020h,026h,020h,053h,04fh,055h,04eh	; ac9f  .?..MUSIC & SOUN
	defb 044h,020h,045h,046h,046h,045h,043h,054h,0ffh	; acaf  D EFFECT.

; ======================================================================
; CODIGO 0xacb8..0xacbe  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;acb8   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;acbb   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ACBE: Columna 17, fila 65: "HIDEYA NAGATA"
;   0xacbe..0xacd0  (18 bytes)
DATA_T_ACBE:
	defb 011h,041h,003h,006h,048h,049h,044h,045h,059h,041h,020h,04eh,041h,047h,041h,054h	; acbe  .A..HIDEYA NAGAT
	defb 041h,0ffh	; acce

; ======================================================================
; CODIGO 0xacd0..0xacd6  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;acd0   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;acd3   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ACD6: Columna 19, fila 67: "NAOKI HORII"
;   0xacd6..0xace6  (16 bytes)
DATA_T_ACD6:
	defb 013h,043h,003h,006h,04eh,041h,04fh,04bh,049h,020h,048h,04fh,052h,049h,049h,0ffh	; acd6  .C..NAOKI HORII.

; ======================================================================
; CODIGO 0xace6..0xacec  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ace6   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ace9   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_ACEC: Columna 15, fila 69: "& DP-B-MAG TEAM"
;   0xacec..0xad00  (20 bytes)
DATA_T_ACEC:
	defb 00fh,045h,00fh,006h,026h,020h,044h,050h,02dh,042h,02dh,04dh,041h,047h,020h,054h	; acec  .E..& DP-B-MAG T
	defb 045h,041h,04dh,0ffh	; acfc

; ======================================================================
; CODIGO 0xad00..0xad06  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ad00   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ad03   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AD06: Columna 2, fila 72: "EDITORIAL SUPERVISION"
;   0xad06..0xad20  (26 bytes)
DATA_T_AD06:
	defb 002h,048h,004h,006h,045h,044h,049h,054h,04fh,052h,049h,041h,04ch,020h,053h,055h	; ad06  .H..EDITORIAL SU
	defb 050h,045h,052h,056h,049h,053h,049h,04fh,04eh,0ffh	; ad16  PERVISION.

; ======================================================================
; CODIGO 0xad20..0xad26  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ad20   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ad23   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AD26: Columna 10, fila 74: "TAROH "MOMO" OHHASHI"
;   0xad26..0xad3f  (25 bytes)
DATA_T_AD26:
	defb 00ah,04ah,003h,006h,054h,041h,052h,04fh,048h,020h,022h,04dh,04fh,04dh,04fh,022h	; ad26  .J..TAROH "MOMO"
	defb 020h,04fh,048h,048h,041h,053h,048h,049h,0ffh	; ad36   OHHASHI.

; ======================================================================
; CODIGO 0xad3f..0xad45  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ad3f   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ad42   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AD45: Columna 2, fila 77: "MANAGEMENT"
;   0xad45..0xad54  (15 bytes)
DATA_T_AD45:
	defb 002h,04dh,004h,006h,04dh,041h,04eh,041h,047h,045h,04dh,045h,04eh,054h,0ffh	; ad45  .M..MANAGEMENT.

; ======================================================================
; CODIGO 0xad54..0xad5a  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ad54   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ad57   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AD5A: Columna 2, fila 79: "PRODUCE"
;   0xad5a..0xad66  (12 bytes)
DATA_T_AD5A:
	defb 002h,04fh,004h,006h,050h,052h,04fh,044h,055h,043h,045h,0ffh	; ad5a  .O..PRODUCE.

; ======================================================================
; CODIGO 0xad66..0xad6c  (6 bytes)
; ======================================================================


	call si_pulsa_sale		;ad66   ; si_pulsa_sale: Si alguien pulsa, al menu
	call escribe_b3		;ad69   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_AD6C: Columna 16, fila 81: "NAMCOT (KOHNO)"
;   0xad6c..0xad7f  (19 bytes)
DATA_T_AD6C:
	defb 010h,051h,008h,006h,04eh,041h,04dh,043h,04fh,054h,020h,028h,04bh,04fh,048h,04eh	; ad6c  .Q..NAMCOT (KOHN
	defb 04fh,029h,0ffh	; ad7c

; ======================================================================
; CODIGO 0xad7f..0xae09  (138 bytes)
; ======================================================================


	ret			;ad7f

; ----------------------------------------------------------------------
; ===== EL TITULO =====
; ----------------------------------------------------------------------
si_pulsa_sale:		; Si alguien pulsa, al menu
	call pulsa		;ad80   ; pulsa: Acarreo si hay un boton o el espacio, M o N
	ret nc			;ad83
a_elegir:		; Sin interrupcion, y a elegir partida
	ld a,0c9h		;ad84   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;ad86   ; 0xFD9F H.TIMI
	ld sp,0f010h		;ad89
	xor a			;ad8c   ; banco 0
	ld (067ffh),a		;ad8d   ; 0x67FF mapper: ventana 0x4000
	jp 04016h		;ad90   ; v_menu: La pantalla de elegir partida
pulsa:		; Acarreo si hay un boton o el espacio, M o N
	di			;ad93
	ld a,00fh		;ad94   ; R15 del PSG
	out (0a0h),a		;ad96
	ld a,08fh		;ad98   ; mando 1
	out (0a1h),a		;ad9a
	ld a,00eh		;ad9c   ; R14
	out (0a0h),a		;ad9e
	in a,(0a2h)		;ada0   ; el mando
	bit 4,a		;ada2   ; boton A
	scf			;ada4
	ret z			;ada5
	bit 5,a		;ada6   ; boton B
	ret z			;ada8
	ld a,008h		;ada9   ; fila 8: el espacio
	call 00141h		;adab   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 0,a		;adae
	scf			;adb0
	ret z			;adb1
	ld a,004h		;adb2   ; fila 4: M y N
	call 00141h		;adb4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	bit 2,a		;adb7
	scf			;adb9
	ret z			;adba
	bit 3,a		;adbb
	ret z			;adbd
	or a			;adbe
	ret			;adbf
int_sube:		; Una linea mas: R#23
	ld a,(0fff6h)		;adc0   ; 0xFFF6 copia de R#23
	inc a			;adc3
	ld (0fff6h),a		;adc4   ; 0xFFF6 copia de R#23
	ld b,017h		;adc7
	call wrtvdp_bios_b3		;adc9   ; wrtvdp_bios_b3: A al registro B
	and 007h		;adcc
	ret nz			;adce
	ld (0e841h),a		;adcf   ; 0xE841 la linea ya ha subido
	ret			;add2
titulo:		; Dibujo del titulo, el logotipo y las dos lineas de derechos
	di			;add3
	ld hl,00000h		;add4   ; la VRAM entera, del color 6
	ld bc,00000h		;add7
	ld a,066h		;adda
	call 0016bh		;addc   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld a,00bh		;addf   ; los dibujos, en b0B:8000
	ld (067ffh),a		;ade1   ; 0x67FF mapper: ventana 0x4000
	ld ix,0b051h		;ade4
	ld de,04000h		;ade8
	ld hl,00020h		;adeb   ; en la columna 4
	ld (0e709h),hl		;adee   ; 0xE709 orden del VDP: X de origen
	ld hl,00008h		;adf1
	ld (0e70bh),hl		;adf4   ; 0xE70B Y de origen
	ld (0e70dh),hl		;adf7   ; 0xE70D X de destino
	ld (0e70fh),hl		;adfa   ; 0xE70F Y de destino
	ld b,013h		;adfd   ; 19 filas
titulo_a:		; Una
	push bc			;adff
	call titulo_fila		;ae00   ; titulo_fila: Tres bytes
	pop bc			;ae03
	djnz titulo_a		;ae04   ; titulo_a: Una
	call escribe_b3		;ae06   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_NAMCO2: El logotipo de Namco
;   0xae09..0xae17  (14 bytes)
DATA_T_NAMCO2:
	defb 00bh,013h,008h,006h,010h,011h,012h,013h,014h,015h,016h,017h,018h,0ffh	; ae09  ..............

; ======================================================================
; CODIGO 0xae17..0xae1a  (3 bytes)
; ======================================================================


titulo_b:		; Los derechos
	call escribe_b3		;ae17   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_DERECHOS: "@ 1984 1986 1988 NAMCO"
;   0xae1a..0xae35  (27 bytes)
DATA_T_DERECHOS:
	defb 005h,015h,00fh,006h,040h,020h,031h,039h,038h,034h,020h,031h,039h,038h,036h,020h	; ae1a  ....@ 1984 1986
	defb 031h,039h,038h,038h,020h,04eh,041h,04dh,043h,04fh,0ffh	; ae2a  1988 NAMCO.

; ======================================================================
; CODIGO 0xae35..0xae38  (3 bytes)
; ======================================================================


titulo_c:		; Y la segunda linea
	call escribe_b3		;ae35   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_RESERVED: "ALL RIGHT RESERVED"
;   0xae38..0xae4f  (23 bytes)
DATA_T_RESERVED:
	defb 007h,016h,00fh,006h,041h,04ch,04ch,020h,052h,049h,047h,048h,054h,020h,052h,045h	; ae38  ....ALL RIGHT RE
	defb 053h,045h,052h,056h,045h,044h,0ffh	; ae48

; ======================================================================
; CODIGO 0xae4f..0xb051  (514 bytes)
; ======================================================================


titulo_d:		; Vuelve
	ret			;ae4f
titulo_fila:		; Tres bytes: un bit por casilla; solo se guardan las que no estan vacias
	ld c,003h		;ae50
titulo_fila_a:		; Ocho casillas
	ld a,(ix+000h)		;ae52
	ld b,008h		;ae55
titulo_fila_b:		; Una
	rla			;ae57
	push af			;ae58
	push bc			;ae59
	jr nc,titulo_fila_c		;ae5a   ; titulo_fila_c: La siguiente
	di			;ae5c
	call dibuja_b3		;ae5d   ; 8 x 8 puntos
	ei			;ae60
titulo_fila_c:		; La siguiente
	ld hl,(0e709h)		;ae61   ; 0xE709 orden del VDP: X de origen
	ld bc,00008h		;ae64
	add hl,bc			;ae67
	ld (0e709h),hl		;ae68   ; 0xE709 orden del VDP: X de origen
	pop bc			;ae6b
	pop af			;ae6c
	djnz titulo_fila_b		;ae6d   ; titulo_fila_b: Una
	inc ix		;ae6f
	dec c			;ae71
	jr nz,titulo_fila_a		;ae72   ; titulo_fila_a: Ocho casillas
	ld hl,00020h		;ae74   ; otra vez a la columna 4
	ld (0e709h),hl		;ae77   ; 0xE709 orden del VDP: X de origen
	ld hl,(0e70bh)		;ae7a   ; 0xE70B Y de origen
	ld bc,00008h		;ae7d
	add hl,bc			;ae80
	ld (0e70bh),hl		;ae81   ; 0xE70B Y de origen
	ret			;ae84

; ----------------------------------------------------------------------
; --- copia de b02:B84F ---
; ----------------------------------------------------------------------
escribe_b3:		; Detras del call: columna, fila, color de la letra, color del fondo, letras y 0xFF
	ld a,00bh		;ae85   ; el banco de las letras
	ld (067ffh),a		;ae87   ; 0x67FF mapper: ventana 0x4000
	pop ix		;ae8a   ; su sitio: no vuelve ahi
	ld iy,0e7bfh		;ae8c   ; 0xE7BF color del fondo
	ld a,(ix+000h)		;ae90
	inc ix		;ae93
	add a,a			;ae95   ; 8 puntos por letra
	add a,a			;ae96   ; x4
	add a,a			;ae97   ; x8: puntos
	ld l,a			;ae98
	ld h,000h		;ae99
	ld (0e709h),hl		;ae9b   ; 0xE709 orden del VDP: X de origen
	ld l,(ix+000h)		;ae9e
	inc ix		;aea1
	add hl,hl			;aea3   ; 8 lineas
	add hl,hl			;aea4   ; x4
	add hl,hl			;aea5   ; x8
	ld (0e70bh),hl		;aea6   ; 0xE70B Y de origen
	ld l,008h		;aea9
	ld h,000h		;aeab
	ld (0e70dh),hl		;aead   ; 0xE70D X de destino
	ld (0e70fh),hl		;aeb0   ; 8 x 8
	ld a,(ix+000h)		;aeb3
	ld l,a			;aeb6
	inc ix		;aeb7
	rla			;aeb9   ; el color, en las dos mitades del byte
	rla			;aeba
	rla			;aebb
	rla			;aebc
	and 0f0h		;aebd
	or l			;aebf
	ld (0e7beh),a		;aec0   ; 0xE7BE color de la letra
	ld a,(ix+000h)		;aec3
	inc ix		;aec6
	ld (0e7c0h),a		;aec8   ; 0xE7C0 color del fondo, a la derecha
	rla			;aecb   ; el del fondo igual
	rla			;aecc
	rla			;aecd
	rla			;aece
	and 0f0h		;aecf
	ld (0e7bfh),a		;aed1   ; 0xE7BF color del fondo
escribe_a_b3:		; Una letra
	ld a,(ix+000h)		;aed4
	inc ix		;aed7
	ld l,a			;aed9
	inc a			;aeda
	jr nz,escribe_b_b3		;aedb   ; escribe_b_b3: Ocho bytes por letra, en b0B
	xor a			;aedd   ; banco 0
	ld (067ffh),a		;aede   ; 0x67FF mapper: ventana 0x4000
	jp (ix)		;aee1   ; 0xFF: sigue detras
escribe_b_b3:		; Ocho bytes por letra, en b0B:B280
	ld h,000h		;aee3
	add hl,hl			;aee5   ; x2
	add hl,hl			;aee6   ; x4
	add hl,hl			;aee7   ; x8
	ld de,07280h		;aee8
	add hl,de			;aeeb
	ld de,0e7c1h		;aeec   ; 0xE7C1 un dibujo de 16 x 16 ya pasado a color
	ld b,008h		;aeef   ; ocho lineas
escribe_c_b3:		; Una
	push bc			;aef1
	ld c,(hl)			;aef2
	ld b,004h		;aef3   ; cuatro parejas de puntos
escribe_d_b3:		; Dos puntos
	ld a,(0e7beh)		;aef5   ; 0xE7BE color de la letra
	rl c		;aef8
	jr c,escribe_d_b3_AF03		;aefa   ; escribe_d_b3_AF03
	and 00fh		;aefc   ; 0 a 15
	or (iy+000h)		;aefe
	jr escribe_e_b3		;af01   ; escribe_e_b3: El de la derecha
escribe_d_b3_AF03:
	bit 0,(ix+000h)		;af03
	bit 0,a		;af07
escribe_e_b3:		; El de la derecha
	rl c		;af09
	jr c,escribe_e_b3_AF14		;af0b   ; escribe_e_b3_AF14
	and 0f0h		;af0d
	or (iy+001h)		;af0f
	jr escribe_f_b3		;af12   ; escribe_f_b3: Los dos
escribe_e_b3_AF14:
	bit 0,(ix+000h)		;af14
	bit 0,a		;af18
escribe_f_b3:		; Los dos
	ld (de),a			;af1a
	inc de			;af1b
	djnz escribe_d_b3		;af1c   ; escribe_d_b3: Dos puntos
	pop bc			;af1e
	inc hl			;af1f
	djnz escribe_c_b3		;af20   ; escribe_c_b3: Una
	ld de,0e7c1h		;af22   ; 0xE7C1 un dibujo de 16 x 16 ya pasado a color
	di			;af25   ; a la VRAM
	call dibuja_b3		;af26   ; dibuja_b3: DE a la VRAM con una HMMC
	ei			;af29
	ld hl,(0e709h)		;af2a   ; 0xE709 orden del VDP: X de origen
	ld de,00008h		;af2d
	add hl,de			;af30
	ld (0e709h),hl		;af31   ; 0xE709 orden del VDP: X de origen
	jr escribe_a_b3		;af34   ; escribe_a_b3: Una letra
borra_colores:		; La tabla de colores de los sprites y todo lo de detras, a cero
	ld de,08000h		;af36
	call pon_vram_bios		;af39   ; 32.768 bytes
	ld de,08000h		;af3c
	ld b,e			;af3f
borra_colores_a:		; Uno
	out (c),b		;af40
	dec de			;af42
	ld a,d			;af43   ; ¿DE = 0?
	or e			;af44
	jp nz,borra_colores_a		;af45   ; borra_colores_a: Uno
	ret			;af48
fondo_seis:		; La VRAM entera, del color 6
	di			;af49
	ld hl,00000h		;af4a
	ld bc,00000h		;af4d
	ld a,066h		;af50
	call 0016bh		;af52   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	di			;af55
	ld hl,0ffffh		;af56
	ld bc,08001h		;af59
	ld a,066h		;af5c   ; los 65.536 que faltan
	jp 0016bh		;af5e   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
espera_o_pulsa:		; Un rato, si no pulsan
	ld hl,06000h		;af61
espera_o_a:		; Mira
	push hl			;af64
	call pulsa		;af65   ; pulsa: Acarreo si hay un boton o el espacio, M o N
	pop hl			;af68
	jp c,a_elegir		;af69   ; a_elegir: Sin interrupcion, y a elegir partida
	dec hl			;af6c
	ld a,h			;af6d   ; ¿HL = 0?
	or l			;af6e
	jr nz,espera_o_a		;af6f   ; espera_o_a: Mira
	ret			;af71
pon_vram_bios:		; Prepara la VRAM para escribir en DE, con el puerto de la BIOS
	ld a,(00007h)		;af72
	ld c,a			;af75
	inc c			;af76
	ld a,d			;af77
	rlca			;af78
	rlca			;af79
	and 003h		;af7a
	or 004h		;af7c   ; la VRAM alta: 0x10000 mas
	out (c),a		;af7e
	ld a,08eh		;af80   ; R#14
	out (c),a		;af82
	out (c),e		;af84
	res 7,d		;af86
	set 6,d		;af88
	out (c),d		;af8a
	dec c			;af8c
	ret			;af8d

; ----------------------------------------------------------------------
; --- copia de b02:B94E ---
; ----------------------------------------------------------------------
wrtvdp_bios_b3:		; A al registro B
	push af			;af8e
	ld a,(00007h)		;af8f   ; el puerto, de la BIOS
	ld c,a			;af92
	inc c			;af93   ; el de control
	pop af			;af94
	out (c),a		;af95
	set 7,b		;af97   ; bit 7: es un registro
	out (c),b		;af99
	ret			;af9b
paleta_titulo:		; Los 16 colores de la presentacion
	ld hl,0b0a6h		;af9c
	ld b,010h		;af9f
	xor a			;afa1
	push bc			;afa2
	ld b,010h		;afa3
	call wrtvdp_bios_b3		;afa5   ; wrtvdp_bios_b3: A al registro B
	ld a,c			;afa8
	pop bc			;afa9
	ld c,a			;afaa
	inc c			;afab
paleta_titulo_a:		; Tres bytes: azul, rojo y verde
	ld d,(hl)			;afac
	inc hl			;afad
	ld a,(hl)			;afae
	inc hl			;afaf
	ld e,(hl)			;afb0
	inc hl			;afb1
	rla			;afb2   ; el rojo a la mitad alta
	rla			;afb3
	rla			;afb4
	rla			;afb5
	or d			;afb6   ; con el azul
	and 077h		;afb7
	out (c),a		;afb9   ; rojo y azul
	out (c),e		;afbb   ; verde
	djnz paleta_titulo_a		;afbd   ; paleta_titulo_a: Tres bytes
	ret			;afbf

; ----------------------------------------------------------------------
; --- copia de b02:B8EC ---
; ----------------------------------------------------------------------
dibuja_b3:		; DE a la VRAM con una HMMC; los puertos, de la BIOS
	call espera_vdp_bios_b3		;afc0   ; espera_vdp_bios_b3: Hasta que acabe la orden anterior
	ld a,024h		;afc3   ; R#36, el destino
	ld b,011h		;afc5
	call wrtvdp_bios_b3		;afc7   ; wrtvdp_bios_b3: A al registro B
	inc c			;afca
	inc c			;afcb
	ld hl,0e709h		;afcc   ; 0xE709 orden del VDP: X de origen
	outi		;afcf
	outi		;afd1
	outi		;afd3
	outi		;afd5
	outi		;afd7
	outi		;afd9
	outi		;afdb
	outi		;afdd
	ex de,hl			;afdf
	outi		;afe0   ; el primer byte va en R#44
	xor a			;afe2
	out (c),a		;afe3
	ld a,0f0h		;afe5
	out (c),a		;afe7
	ld a,0ach		;afe9
	ld b,011h		;afeb
	call wrtvdp_bios_b3		;afed   ; wrtvdp_bios_b3: A al registro B
	inc c			;aff0
	inc c			;aff1
dibuja_a_b3:		; Mientras la orden siga
	push bc			;aff2
	ld a,002h		;aff3
	call lee_estado_b3		;aff5   ; lee_estado_b3: A = el registro de estado A
	pop bc			;aff8
	bit 0,a		;aff9   ; CE: ¿sigue?
	jr z,dibuja_b_b3		;affb   ; dibuja_b_b3: Ya
	and 080h		;affd   ; TR: ¿pide byte?
	jr z,dibuja_a_b3		;afff   ; dibuja_a_b3: Mientras la orden siga
	outi		;b001
	jp dibuja_a_b3		;b003   ; dibuja_a_b3: Mientras la orden siga
dibuja_b_b3:		; Ya
	ex de,hl			;b006
	xor a			;b007
	jr lee_estado_b3		;b008   ; lee_estado_b3: A = el registro de estado A
espera_vdp_bios_b3:		; Hasta que acabe la orden anterior
	ld a,002h		;b00a
	call lee_estado_b3		;b00c   ; lee_estado_b3: A = el registro de estado A
	and 001h		;b00f
	ret z			;b011
	jr espera_vdp_bios_b3		;b012   ; espera_vdp_bios_b3: Hasta que acabe la orden anterior
lee_estado_b3:		; A = el registro de estado A
	ld bc,(00006h)		;b014   ; el puerto, de la BIOS
	inc c			;b018
	out (c),a		;b019
	ld a,08fh		;b01b   ; R#15
	out (c),a		;b01d
	in a,(c)		;b01f
	ret			;b021
copia_bloque:		; HL apunta a 12 registros: copia rapida
	call espera_vdp_bios_b3		;b022   ; espera_vdp_bios_b3: Hasta que acabe la orden anterior
	ld a,020h		;b025   ; R#32
	ld b,011h		;b027
	call wrtvdp_bios_b3		;b029   ; wrtvdp_bios_b3: A al registro B
	inc c			;b02c
	inc c			;b02d
	outi		;b02e   ; doce
	outi		;b030
	outi		;b032
	outi		;b034
	outi		;b036
	outi		;b038
	outi		;b03a
	outi		;b03c
	outi		;b03e
	outi		;b040
	outi		;b042
	outi		;b044
	xor a			;b046
	out (c),a		;b047
	out (c),a		;b049
	ld a,0d0h		;b04b
	out (c),a		;b04d
	ei			;b04f
	ret			;b050

; ----------------------------------------------------------------------
; DATOS TITULO_MASCARA: 19 filas de 24 casillas: un bit por cada una que lleva
;   dibujo
;   0xb051..0xb08a  (57 bytes)
DATA_TITULO_MASCARA:
	defb 000h,000h,040h	; b051
	defb 000h,0ffh,0f0h	; b054
	defb 00fh,0ffh,0f8h	; b057
	defb 01fh,0ffh,0fch	; b05a
	defb 01fh,0ffh,0fch	; b05d
	defb 03fh,0ffh,0ffh	; b060
	defb 0ffh,0ffh,0ffh	; b063
	defb 0ffh,0ffh,0ffh	; b066
	defb 0ffh,0ffh,0ffh	; b069
	defb 0ffh,0ffh,0feh	; b06c
	defb 01fh,0ffh,0feh	; b06f
	defb 03fh,0ffh,0feh	; b072
	defb 03fh,0ffh,0fch	; b075
	defb 03fh,0ffh,0feh	; b078
	defb 03fh,0ffh,0feh	; b07b
	defb 07fh,0feh,000h	; b07e
	defb 0ffh,080h,000h	; b081
	defb 0f0h,000h,000h	; b084
	defb 010h,000h,000h	; b087

; ----------------------------------------------------------------------
; DATOS COLORES_SE_VAN: Los colores 14 y 15 en siete pasos
;   0xb08a..0xb0a6  (28 bytes)
DATA_COLORES_SE_VAN:
	defb 060h,000h,066h,006h	; b08a
	defb 050h,000h,055h,005h	; b08e
	defb 040h,000h,044h,004h	; b092
	defb 030h,000h,033h,003h	; b096
	defb 020h,000h,022h,002h	; b09a
	defb 010h,000h,011h,001h	; b09e
	defb 000h,000h,000h,000h	; b0a2

; ----------------------------------------------------------------------
; DATOS PALETA_TITULO: Los 16 colores: azul, rojo y verde
;   0xb0a6..0xb0d6  (48 bytes)
DATA_PALETA_TITULO:
	defb 000h,000h,000h	; b0a6
	defb 000h,000h,007h	; b0a9
	defb 005h,000h,002h	; b0ac
	defb 001h,005h,002h	; b0af
	defb 005h,004h,000h	; b0b2
	defb 000h,005h,004h	; b0b5
	defb 000h,000h,002h	; b0b8
	defb 000h,001h,001h	; b0bb
	defb 000h,006h,000h	; b0be
	defb 004h,005h,003h	; b0c1
	defb 000h,001h,000h	; b0c4
	defb 000h,001h,000h	; b0c7
	defb 003h,002h,002h	; b0ca
	defb 004h,003h,003h	; b0cd
	defb 000h,007h,000h	; b0d0
	defb 007h,007h,007h	; b0d3

; ======================================================================
; CODIGO 0xb0d6..0xb124  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
v_menu_juego:		; Elegir partida
	jp menu_juego		;b0d6   ; menu_juego: Please Select Game Type
int_menu_juego:		; La interrupcion: cuenta y manda los dos sprites
	ld hl,0e7bch		;b0d9   ; 0xE7BC cuenta de cuadros
	inc (hl)			;b0dc
	ld de,07600h		;b0dd
	call pon_vram_b3		;b0e0   ; pon_vram_b3: Prepara la VRAM para escribir en DE
	ld hl,0c000h		;b0e3   ; siete bytes
	ld b,007h		;b0e6
	otir		;b0e8
	ret			;b0ea
menu_juego:		; Please Select Game Type
	call sprites_menu_b3		;b0eb   ; sprites_menu_b3: Los dos del menu, fuera
	di			;b0ee
	ld de,07400h		;b0ef
	call pon_vram_b3		;b0f2   ; pon_vram_b3: Prepara la VRAM para escribir en DE
	ld b,020h		;b0f5   ; 32 lineas de color 3
	ld a,003h		;b0f7
menu_juego_a:		; Una
	out (c),a		;b0f9
	djnz menu_juego_a		;b0fb   ; menu_juego_a: Una
	ld a,0c3h		;b0fd   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;b0ff   ; 0xFD9F H.TIMI
	ld hl,int_menu_juego		;b102
	ld (0fda0h),hl		;b105   ; 0xFDA0 a donde salta H.TIMI
	call borra_pantalla_b3		;b108   ; borra_pantalla_b3: 192 lineas de la pagina 0, sin interrupcion
	di			;b10b
	ld a,01fh		;b10c
	ld b,002h		;b10e
	call wrtvdp_bios_b3		;b110   ; wrtvdp_bios_b3: A al registro B
	ld de,07800h		;b113
	call pon_vram_b3		;b116   ; pon_vram_b3: Prepara la VRAM para escribir en DE
	ld hl,0b846h		;b119   ; los dos cursores
	ld b,040h		;b11c
	otir		;b11e
	ei			;b120
	call escribe_b3		;b121   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_TYPE: "Please Select Game Type"
;   0xb124..0xb140  (28 bytes)
DATA_T_TYPE:
	defb 005h,004h,005h,000h,050h,06ch,065h,061h,073h,065h,020h,053h,065h,06ch,065h,063h	; b124  ....Please Selec
	defb 074h,020h,047h,061h,06dh,065h,020h,054h,079h,070h,065h,0ffh	; b134  t Game Type.

; ======================================================================
; CODIGO 0xb140..0xb143  (3 bytes)
; ======================================================================


menu_juego_b:		; La primera opcion
	call escribe_b3		;b140   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_NEW: "NEW GAME"
;   0xb143..0xb150  (13 bytes)
DATA_T_NEW:
	defb 006h,00ah,002h,000h,04eh,045h,057h,020h,047h,041h,04dh,045h,0ffh	; b143  ....NEW GAME.

; ======================================================================
; CODIGO 0xb150..0xb153  (3 bytes)
; ======================================================================


menu_juego_c:		; La segunda
	call escribe_b3		;b150   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_LAST_GAME: "LAST GAME CONTINUE"
;   0xb153..0xb16a  (23 bytes)
DATA_T_LAST_GAME:
	defb 006h,00ch,002h,000h,04ch,041h,053h,054h,020h,047h,041h,04dh,045h,020h,043h,04fh	; b153  ....LAST GAME CO
	defb 04eh,054h,049h,04eh,055h,045h,0ffh	; b163

; ======================================================================
; CODIGO 0xb16a..0xb16d  (3 bytes)
; ======================================================================


menu_juego_d:		; La tercera
	call escribe_b3		;b16a   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_PASSWORD: "PASSWORD GAME CONTINUE"
;   0xb16d..0xb188  (27 bytes)
DATA_T_PASSWORD:
	defb 006h,00eh,002h,000h,050h,041h,053h,053h,057h,04fh,052h,044h,020h,047h,041h,04dh	; b16d  ....PASSWORD GAM
	defb 045h,020h,043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh	; b17d  E CONTINUE.

; ======================================================================
; CODIGO 0xb188..0xb18e  (6 bytes)
; ======================================================================


menu_juego_e:		; Y al pie
	call dice_boton_b3		;b188   ; dice_boton_b3: Select and Push Button
	call escribe_b3		;b18b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_CREDIT: "CREDIT 00": un adorno, no hay monedas
;   0xb18e..0xb19c  (14 bytes)
DATA_T_CREDIT:
	defb 016h,017h,00fh,000h,043h,052h,045h,044h,049h,054h,020h,030h,030h,0ffh	; b18e  ....CREDIT 00.

; ======================================================================
; CODIGO 0xb19c..0xb1b1  (21 bytes)
; ======================================================================


	ld hl,00203h		;b19c
	ld (0eb82h),hl		;b19f   ; 0xEB82 ultima opcion
	ld a,(0f015h)		;b1a2   ; 0xF015 ranura del PAC (0xFF: no hay)
	inc a			;b1a5
	jr z,$+25		;b1a6
	ld hl,00304h		;b1a8
	ld (0eb82h),hl		;b1ab   ; 0xEB82 ultima opcion
	call escribe_b3		;b1ae   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_SRAM: "SRAM INIT"
;   0xb1b1..0xb1bf  (14 bytes)
DATA_T_SRAM:
	defb 006h,010h,002h,000h,053h,052h,041h,04dh,020h,049h,04eh,049h,054h,0ffh	; b1b1  ....SRAM INIT.

; ======================================================================
; CODIGO 0xb1bf..0xb234  (117 bytes)
; ======================================================================


menu_juego_f:		; Empieza en la segunda opcion
	ld a,001h		;b1bf
	ld (0eb61h),a		;b1c1   ; 0xEB61 opcion del menu
	xor a			;b1c4
	ld (0eb84h),a		;b1c5   ; 0xEB84 borrar la SRAM
menu_mueve:		; Cada 16 cuadros
	call mando_menu_b3		;b1c8   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b1cb   ; 0xE7BC cuenta de cuadros
	cp 010h		;b1ce
	jr c,menu_mueve_e		;b1d0   ; menu_mueve_e: ¿Boton?
	xor a			;b1d2
	ld (0e7bch),a		;b1d3   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b1d6   ; 0xE718 rumbo del mando de Ki
	cp 005h		;b1d9   ; abajo
	jr nz,menu_mueve_b		;b1db   ; menu_mueve_b: Arriba
	ld a,(0eb61h)		;b1dd   ; 0xEB61 opcion del menu
	inc a			;b1e0
	ld hl,0eb82h		;b1e1   ; 0xEB82 ultima opcion
	cp (hl)			;b1e4   ; tres opciones, o cuatro si hay PAC
	jr c,menu_mueve_a		;b1e5   ; menu_mueve_a: Esa
	xor a			;b1e7
menu_mueve_a:		; Esa
	ld (0eb61h),a		;b1e8   ; 0xEB61 opcion del menu
	jr menu_mueve_d		;b1eb   ; menu_mueve_d: El cursor
menu_mueve_b:		; Arriba
	cp 001h		;b1ed
	jr nz,menu_mueve_d		;b1ef   ; menu_mueve_d: El cursor
	ld a,(0eb61h)		;b1f1   ; 0xEB61 opcion del menu
	dec a			;b1f4
	jp p,menu_mueve_c		;b1f5   ; menu_mueve_c: Esa
	ld a,(0eb83h)		;b1f8   ; 0xEB83 ultima opcion
menu_mueve_c:		; Esa
	ld (0eb61h),a		;b1fb   ; 0xEB61 opcion del menu
menu_mueve_d:		; El cursor
	ld a,(0eb61h)		;b1fe   ; 0xEB61 opcion del menu
	add a,a			;b201   ; x2
	add a,00ah		;b202   ; dos filas por opcion
	add a,a			;b204   ; x2
	add a,a			;b205   ; x4
	add a,a			;b206   ; x8: puntos
	ld (0c000h),a		;b207
	ld a,028h		;b20a
	ld (0c001h),a		;b20c
menu_mueve_e:		; ¿Boton?
	ld a,(0e717h)		;b20f   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;b212
	inc a			;b214
	jr z,menu_mueve		;b215   ; menu_mueve: Cada 16 cuadros
	ld a,(0eb61h)		;b217   ; 0xEB61 opcion del menu
	dec a			;b21a
	jp z,menu_ultima_p		;b21b   ; la ultima partida
	dec a			;b21e
	jp z,menu_palabra_p		;b21f   ; palabra de paso
	dec a			;b222
	jp z,menu_sram		;b223   ; borrar la SRAM
	jp menu_nueva_p		;b226   ; menu_nueva_p: Partida nueva
menu_sram:		; SRAM INIT OK ?
	ld a,0d8h		;b229   ; Y = 0xD8: fuera de la vista
	ld (0c000h),a		;b22b
	call borra_pantalla_b3		;b22e   ; borra_pantalla_b3: 192 lineas de la pagina 0, sin interrupcion
	call escribe_b3		;b231   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_SRAM_OK: "SRAM INIT OK ?"
;   0xb234..0xb247  (19 bytes)
DATA_T_SRAM_OK:
	defb 009h,004h,005h,000h,053h,052h,041h,04dh,020h,049h,04eh,049h,054h,020h,04fh,04bh	; b234  ....SRAM INIT OK
	defb 020h,03fh,0ffh	; b244

; ======================================================================
; CODIGO 0xb247..0xb24a  (3 bytes)
; ======================================================================


menu_sram_a:		; NO
	call escribe_b3		;b247   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_NO: "NO"
;   0xb24a..0xb251  (7 bytes)
DATA_T_NO:
	defb 00eh,00ah,002h,000h,04eh,04fh,0ffh	; b24a

; ======================================================================
; CODIGO 0xb251..0xb254  (3 bytes)
; ======================================================================


menu_sram_b:		; YES
	call escribe_b3		;b251   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_YES: "YES"
;   0xb254..0xb25c  (8 bytes)
DATA_T_YES:
	defb 00eh,00ch,002h,000h,059h,045h,053h,0ffh	; b254  ....YES.

; ======================================================================
; CODIGO 0xb25c..0xb304  (168 bytes)
; ======================================================================


menu_sram_c:		; Cada 16 cuadros
	call mando_menu_b3		;b25c   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b25f   ; 0xE7BC cuenta de cuadros
	cp 010h		;b262
	jr c,menu_sram_h		;b264   ; menu_sram_h: ¿Boton?
	xor a			;b266
	ld (0e7bch),a		;b267   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b26a   ; 0xE718 rumbo del mando de Ki
	cp 005h		;b26d
	jr nz,menu_sram_e		;b26f   ; menu_sram_e: Arriba
	ld a,(0eb84h)		;b271   ; 0xEB84 borrar la SRAM
	inc a			;b274
	cp 002h		;b275
	jr c,menu_sram_d		;b277   ; menu_sram_d: Esa
	xor a			;b279
menu_sram_d:		; Esa
	ld (0eb84h),a		;b27a   ; 0xEB84 borrar la SRAM
	jr menu_sram_g		;b27d   ; menu_sram_g: El cursor
menu_sram_e:		; Arriba
	cp 001h		;b27f
	jr nz,menu_sram_g		;b281   ; menu_sram_g: El cursor
	ld a,(0eb84h)		;b283   ; 0xEB84 borrar la SRAM
	dec a			;b286
	jp p,menu_sram_f		;b287   ; menu_sram_f: Esa
	ld a,001h		;b28a
menu_sram_f:		; Esa
	ld (0eb84h),a		;b28c   ; 0xEB84 borrar la SRAM
menu_sram_g:		; El cursor
	ld a,(0eb84h)		;b28f   ; 0xEB84 borrar la SRAM
	add a,a			;b292   ; x2
	add a,00ah		;b293
	add a,a			;b295   ; x2
	add a,a			;b296   ; x4
	add a,a			;b297   ; x8: puntos
	ld (0c000h),a		;b298
	ld a,068h		;b29b
	ld (0c001h),a		;b29d
menu_sram_h:		; ¿Boton?
	ld a,(0e717h)		;b2a0   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;b2a3
	inc a			;b2a5
	jr z,menu_sram_c		;b2a6   ; menu_sram_c: Cada 16 cuadros
	ld a,(0eb84h)		;b2a8   ; 0xEB84 borrar la SRAM
	or a			;b2ab
	jp z,menu_juego		;b2ac   ; NO: al menu
	jr menu_sale		;b2af   ; menu_sale: Sin interrupcion y con los sprites fuera
menu_nueva_p:		; Partida nueva: nombre y sexo
	call pide_nombre		;b2b1   ; pide_nombre: Tres letras para cada jugador
	call pide_sexo		;b2b4   ; pide_sexo: El de cada jugador
	jr menu_sale		;b2b7   ; menu_sale: Sin interrupcion y con los sprites fuera
menu_ultima_p:		; La ultima
	ld a,(0f015h)		;b2b9   ; 0xF015 ranura del PAC (0xFF: no hay)
	inc a			;b2bc
	jr z,menu_sale		;b2bd   ; menu_sale: Sin interrupcion y con los sprites fuera
	ld a,(0f012h)		;b2bf   ; 0xF012 ya se ha jugado
	or a			;b2c2
	jr nz,menu_sale		;b2c3   ; menu_sale: Sin interrupcion y con los sprites fuera
	call menu_sale		;b2c5   ; si no hay ni PAC ni partida de antes, acarreo
	scf			;b2c8
	ret			;b2c9
menu_palabra_p:		; La palabra de paso
	ld a,(0eb85h)		;b2ca   ; 0xEB85 no hay PAC
	inc a			;b2cd
	jr z,menu_palabra_q		;b2ce   ; menu_palabra_q: Nombre, sexo y palabra
	ld a,(0f015h)		;b2d0   ; 0xF015 ranura del PAC (0xFF: no hay)
	inc a			;b2d3
	jr z,menu_palabra_q		;b2d4   ; menu_palabra_q: Nombre, sexo y palabra
	call menu_sale		;b2d6   ; menu_sale: Sin interrupcion y con los sprites fuera
	scf			;b2d9
	ret			;b2da
menu_palabra_q:		; Nombre, sexo y palabra
	call pide_nombre		;b2db   ; pide_nombre: Tres letras para cada jugador
	call pide_sexo		;b2de   ; pide_sexo: El de cada jugador
	call pide_palabra		;b2e1   ; pide_palabra: Diez letras, con un teclado en la pantalla
menu_sale:		; Sin interrupcion y con los sprites fuera
	di			;b2e4
	ld a,0c9h		;b2e5   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;b2e7   ; 0xFD9F H.TIMI
	xor a			;b2ea   ; banco 0
	ld (067ffh),a		;b2eb   ; 0x67FF mapper: ventana 0x4000
	ld de,07600h		;b2ee
	call pon_vram_b3		;b2f1   ; pon_vram_b3: Prepara la VRAM para escribir en DE
	ld a,0d8h		;b2f4   ; Y = 0xD8: fuera de la vista
	out (c),a		;b2f6
	or a			;b2f8
	ei			;b2f9
	ret			;b2fa

; ----------------------------------------------------------------------
; ===== ESCRIBIR LA PALABRA DE PASO =====
; ----------------------------------------------------------------------
pide_palabra:		; Diez letras, con un teclado en la pantalla
	call sprites_menu_b3		;b2fb   ; sprites_menu_b3: Los dos del menu, fuera
	call borra_pantalla_b3		;b2fe   ; borra_pantalla_b3: 192 lineas de la pagina 0, sin interrupcion
	call escribe_b3		;b301   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_INPUT_PASS: "Please Input Password"
;   0xb304..0xb31e  (26 bytes)
DATA_T_INPUT_PASS:
	defb 005h,004h,005h,000h,050h,06ch,065h,061h,073h,065h,020h,049h,06eh,070h,075h,074h	; b304  ....Please Input
	defb 020h,050h,061h,073h,073h,077h,06fh,072h,064h,0ffh	; b314   Password.

; ======================================================================
; CODIGO 0xb31e..0xb321  (3 bytes)
; ======================================================================


pide_pal_1:		; Las letras
	call escribe_b3		;b31e   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P1: "A B C D E F G"
;   0xb321..0xb333  (18 bytes)
DATA_T_P1:
	defb 009h,007h,002h,000h,041h,020h,042h,020h,043h,020h,044h,020h,045h,020h,046h,020h	; b321  ....A B C D E F
	defb 047h,0ffh	; b331

; ======================================================================
; CODIGO 0xb333..0xb336  (3 bytes)
; ======================================================================


pide_pal_2:		; Fila a fila
	call escribe_b3		;b333   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P2: "H I J K L M N"
;   0xb336..0xb348  (18 bytes)
DATA_T_P2:
	defb 009h,009h,002h,000h,048h,020h,049h,020h,04ah,020h,04bh,020h,04ch,020h,04dh,020h	; b336  ....H I J K L M
	defb 04eh,0ffh	; b346

; ======================================================================
; CODIGO 0xb348..0xb34b  (3 bytes)
; ======================================================================


pide_pal_3:		; La tercera
	call escribe_b3		;b348   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P3: "O P Q R S T U"
;   0xb34b..0xb35d  (18 bytes)
DATA_T_P3:
	defb 009h,00bh,002h,000h,04fh,020h,050h,020h,051h,020h,052h,020h,053h,020h,054h,020h	; b34b  ....O P Q R S T
	defb 055h,0ffh	; b35b

; ======================================================================
; CODIGO 0xb35d..0xb360  (3 bytes)
; ======================================================================


pide_pal_4:		; La cuarta
	call escribe_b3		;b35d   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P4: "V W X Y Z 2 3"
;   0xb360..0xb372  (18 bytes)
DATA_T_P4:
	defb 009h,00dh,002h,000h,056h,020h,057h,020h,058h,020h,059h,020h,05ah,020h,032h,020h	; b360  ....V W X Y Z 2
	defb 033h,0ffh	; b370

; ======================================================================
; CODIGO 0xb372..0xb375  (3 bytes)
; ======================================================================


pide_pal_5:		; La quinta
	call escribe_b3		;b372   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P5: "4 5 6 7 8 9 <"
;   0xb375..0xb387  (18 bytes)
DATA_T_P5:
	defb 009h,00fh,002h,000h,034h,020h,035h,020h,036h,020h,037h,020h,038h,020h,039h,020h	; b375  ....4 5 6 7 8 9
	defb 03ch,0ffh	; b385

; ======================================================================
; CODIGO 0xb387..0xb38a  (3 bytes)
; ======================================================================


pide_pal_6:		; Los huecos
	call escribe_b3		;b387   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_P6: "----------"
;   0xb38a..0xb399  (15 bytes)
DATA_T_P6:
	defb 00bh,013h,002h,000h,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,0ffh	; b38a  ....----------.

; ======================================================================
; CODIGO 0xb399..0xb499  (256 bytes)
; ======================================================================


pide_pal_7:		; La rutina de texto, a la RAM
	call dice_boton_b3		;b399   ; dice_boton_b3: Select and Push Button
	ld hl,0b827h		;b39c
	ld de,0eae9h		;b39f   ; 0xEAE9 rutina de texto en RAM, 2
	ld bc,0001fh		;b3a2
	ldir		;b3a5
pide_pal_a:		; Cada ocho cuadros
	call mando_menu_b3		;b3a7   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b3aa   ; 0xE7BC cuenta de cuadros
	cp 008h		;b3ad
	jr c,pide_pal_i		;b3af   ; pide_pal_i: El cursor, y la letra que senala
	xor a			;b3b1
	ld (0e7bch),a		;b3b2   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b3b5   ; 0xE718 rumbo del mando de Ki
	cp 001h		;b3b8   ; arriba
	jr nz,pide_pal_c		;b3ba   ; pide_pal_c: A la derecha
	ld a,(0eb68h)		;b3bc   ; 0xEB68 teclado: fila
	dec a			;b3bf
	jp p,pide_pal_b		;b3c0   ; pide_pal_b: Fila
	ld a,004h		;b3c3
pide_pal_b:		; Fila
	ld (0eb68h),a		;b3c5   ; 0xEB68 teclado: fila
	jr pide_pal_i		;b3c8   ; pide_pal_i: El cursor, y la letra que senala
pide_pal_c:		; A la derecha
	cp 003h		;b3ca
	jr nz,pide_pal_e		;b3cc   ; pide_pal_e: Abajo
	ld a,(0eb69h)		;b3ce   ; 0xEB69 teclado: columna
	inc a			;b3d1
	cp 007h		;b3d2   ; siete columnas
	jr c,pide_pal_d		;b3d4   ; pide_pal_d: Columna
	xor a			;b3d6
pide_pal_d:		; Columna
	ld (0eb69h),a		;b3d7   ; 0xEB69 teclado: columna
	jr pide_pal_i		;b3da   ; pide_pal_i: El cursor, y la letra que senala
pide_pal_e:		; Abajo
	cp 005h		;b3dc
	jr nz,pide_pal_g		;b3de   ; pide_pal_g: A la izquierda
	ld a,(0eb68h)		;b3e0   ; 0xEB68 teclado: fila
	inc a			;b3e3
	cp 005h		;b3e4   ; cinco filas
	jr c,pide_pal_f		;b3e6   ; pide_pal_f: Fila
	xor a			;b3e8
pide_pal_f:		; Fila
	ld (0eb68h),a		;b3e9   ; 0xEB68 teclado: fila
	jr pide_pal_i		;b3ec   ; pide_pal_i: El cursor, y la letra que senala
pide_pal_g:		; A la izquierda
	cp 007h		;b3ee
	jr nz,pide_pal_i		;b3f0   ; pide_pal_i: El cursor, y la letra que senala
	ld a,(0eb69h)		;b3f2   ; 0xEB69 teclado: columna
	dec a			;b3f5
	jp p,pide_pal_h		;b3f6   ; pide_pal_h: Columna
	ld a,006h		;b3f9
pide_pal_h:		; Columna
	ld (0eb69h),a		;b3fb   ; 0xEB69 teclado: columna
pide_pal_i:		; El cursor, y la letra que senala
	ld a,(0eb68h)		;b3fe   ; 0xEB68 teclado: fila
	ld d,a			;b401
	add a,a			;b402   ; x2
	add a,007h		;b403   ; 16 lineas por fila
	add a,a			;b405   ; x2
	add a,a			;b406   ; x4
	add a,a			;b407   ; x8: puntos
	dec a			;b408
	ld (0c000h),a		;b409
	ld a,(0eb69h)		;b40c   ; 0xEB69 teclado: columna
	ld e,a			;b40f
	add a,a			;b410   ; 16 puntos por columna
	add a,009h		;b411
	dec a			;b413
	add a,a			;b414   ; x2
	add a,a			;b415   ; x4
	add a,a			;b416   ; x8: puntos
	ld (0c001h),a		;b417
	ld a,d			;b41a
	add a,a			;b41b   ; x2
	add a,a			;b41c   ; 21 bytes entre las filas del teclado
	ld c,a			;b41d
	add a,a			;b41e   ; x2
	add a,a			;b41f   ; x4
	add a,c			;b420
	add a,d			;b421
	ld l,a			;b422
	ld a,e			;b423
	add a,a			;b424   ; x2
	add a,007h		;b425
	ld e,a			;b427
	ld d,000h		;b428
	ld h,d			;b42a
	add hl,de			;b42b
	ld de,0b31eh		;b42c   ; las letras se leen del texto de la pantalla
	add hl,de			;b42f
	ld c,(hl)			;b430
	ld hl,(0eb67h)		;b431   ; 0xEB67 letra de la palabra
	ld h,000h		;b434
	ld de,0eaf6h		;b436   ; 0xEAF6 la palabra que se escribe
	add hl,de			;b439
	ld (hl),c			;b43a   ; la letra que toca
	ld a,(0e717h)		;b43b   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 4,a		;b43e   ; boton A
	jr nz,pide_pal_j		;b440   ; pide_pal_j: Boton B
	xor a			;b442
	ld (0e7bch),a		;b443   ; 0xE7BC cuenta de cuadros
	ld a,c			;b446
	cp 03ch		;b447   ; "<": borra
	jr z,pide_pal_k		;b449   ; pide_pal_k: Una menos
	ld a,(0eb67h)		;b44b   ; 0xEB67 letra de la palabra
	inc a			;b44e
	cp 00ah		;b44f   ; diez letras
	jr nc,pide_pal_fin		;b451   ; pide_pal_fin: Las diez
	ld (0eb67h),a		;b453   ; 0xEB67 letra de la palabra
	jr pide_pal_l		;b456   ; pide_pal_l: El segundo sprite, debajo de la letra
pide_pal_j:		; Boton B: borra
	bit 5,a		;b458
	jr nz,pide_pal_l		;b45a   ; pide_pal_l: El segundo sprite, debajo de la letra
	xor a			;b45c
	ld (0e7bch),a		;b45d   ; 0xE7BC cuenta de cuadros
pide_pal_k:		; Una menos
	ld a,(0eb67h)		;b460   ; 0xEB67 letra de la palabra
	dec a			;b463
	jp m,pide_pal_l		;b464   ; pide_pal_l: El segundo sprite, debajo de la letra
	ld (0eb67h),a		;b467   ; 0xEB67 letra de la palabra
	ld (hl),020h		;b46a
pide_pal_l:		; El segundo sprite, debajo de la letra
	ld a,088h		;b46c
	ld (0c004h),a		;b46e
	ld a,(0eb67h)		;b471   ; 0xEB67 letra de la palabra
	add a,00bh		;b474
	add a,a			;b476   ; x2
	add a,a			;b477   ; x4
	add a,a			;b478   ; x8: puntos
	ld (0c005h),a		;b479
	call 0eae9h		;b47c
	jp pide_pal_a		;b47f   ; pide_pal_a: Cada ocho cuadros
pide_pal_fin:		; Las diez
	ld hl,0eaf6h		;b482   ; 0xEAF6 la palabra que se escribe
	ld de,0eb54h		;b485   ; 0xEB54 palabra de paso escrita
	ld bc,0000ah		;b488
	ldir		;b48b
	jp 0eae9h		;b48d

; ----------------------------------------------------------------------
; ===== ESCRIBIR LOS NOMBRES =====
; ----------------------------------------------------------------------
pide_nombre:		; Tres letras para cada jugador
	call sprites_menu_b3		;b490   ; sprites_menu_b3: Los dos del menu, fuera
	call borra_pantalla_b3		;b493   ; borra_pantalla_b3: 192 lineas de la pagina 0, sin interrupcion
	call escribe_b3		;b496   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_NAME: "Please Input Your Name"
;   0xb499..0xb4b4  (27 bytes)
DATA_T_NAME:
	defb 005h,004h,005h,000h,050h,06ch,065h,061h,073h,065h,020h,049h,06eh,070h,075h,074h	; b499  ....Please Input
	defb 020h,059h,06fh,075h,072h,020h,04eh,061h,06dh,065h,0ffh	; b4a9   Your Name.

; ======================================================================
; CODIGO 0xb4b4..0xb4b7  (3 bytes)
; ======================================================================


pide_nom_1:		; Las letras
	call escribe_b3		;b4b4   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_N1: "A B C D E F G"
;   0xb4b7..0xb4c9  (18 bytes)
DATA_T_N1:
	defb 009h,009h,002h,000h,041h,020h,042h,020h,043h,020h,044h,020h,045h,020h,046h,020h	; b4b7  ....A B C D E F
	defb 047h,0ffh	; b4c7

; ======================================================================
; CODIGO 0xb4c9..0xb4cc  (3 bytes)
; ======================================================================


pide_nom_2:		; Fila a fila
	call escribe_b3		;b4c9   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_N2: "H I J K L M N"
;   0xb4cc..0xb4de  (18 bytes)
DATA_T_N2:
	defb 009h,00bh,002h,000h,048h,020h,049h,020h,04ah,020h,04bh,020h,04ch,020h,04dh,020h	; b4cc  ....H I J K L M
	defb 04eh,0ffh	; b4dc

; ======================================================================
; CODIGO 0xb4de..0xb4e1  (3 bytes)
; ======================================================================


pide_nom_3:		; La tercera
	call escribe_b3		;b4de   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_N3: "O P Q R S T U"
;   0xb4e1..0xb4f3  (18 bytes)
DATA_T_N3:
	defb 009h,00dh,002h,000h,04fh,020h,050h,020h,051h,020h,052h,020h,053h,020h,054h,020h	; b4e1  ....O P Q R S T
	defb 055h,0ffh	; b4f1

; ======================================================================
; CODIGO 0xb4f3..0xb4f6  (3 bytes)
; ======================================================================


pide_nom_4:		; La cuarta
	call escribe_b3		;b4f3   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_N4: "V W X Y Z . <"
;   0xb4f6..0xb508  (18 bytes)
DATA_T_N4:
	defb 009h,00fh,002h,000h,056h,020h,057h,020h,058h,020h,059h,020h,05ah,020h,02eh,020h	; b4f6  ....V W X Y Z .
	defb 03ch,0ffh	; b506

; ======================================================================
; CODIGO 0xb508..0xb50b  (3 bytes)
; ======================================================================


pide_nom_5:		; Los huecos, uno a cada lado
	call escribe_b3		;b508   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_N5: "---                ---"
;   0xb50b..0xb526  (27 bytes)
DATA_T_N5:
	defb 005h,013h,002h,000h,02dh,02dh,02dh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; b50b  ....---
	defb 020h,020h,020h,020h,020h,020h,020h,02dh,02dh,02dh,0ffh	; b51b         ---.

; ======================================================================
; CODIGO 0xb526..0xb64a  (292 bytes)
; ======================================================================


pide_nom_6:		; La rutina de texto, a la RAM
	call dice_boton_b3		;b526   ; dice_boton_b3: Select and Push Button
	ld hl,0b827h		;b529
	ld de,0eacah		;b52c   ; 0xEACA rutina de texto en RAM, 1
	ld bc,0001fh		;b52f
	ldir		;b532
pide_nom_a:		; Cada ocho cuadros
	call mando_menu_b3		;b534   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b537   ; 0xE7BC cuenta de cuadros
	cp 008h		;b53a
	jr c,pide_nom_i		;b53c   ; pide_nom_i: El cursor, y la letra que senala
	xor a			;b53e
	ld (0e7bch),a		;b53f   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b542   ; 0xE718 rumbo del mando de Ki
	cp 001h		;b545   ; arriba
	jr nz,pide_nom_c		;b547   ; pide_nom_c: A la derecha
	ld a,(0eb62h)		;b549   ; 0xEB62 teclado: fila
	dec a			;b54c
	jp p,pide_nom_b		;b54d   ; pide_nom_b: Fila
	ld a,003h		;b550
pide_nom_b:		; Fila
	ld (0eb62h),a		;b552   ; 0xEB62 teclado: fila
	jr pide_nom_i		;b555   ; pide_nom_i: El cursor, y la letra que senala
pide_nom_c:		; A la derecha
	cp 003h		;b557
	jr nz,pide_nom_e		;b559   ; pide_nom_e: Abajo
	ld a,(0eb63h)		;b55b   ; 0xEB63 teclado: columna
	inc a			;b55e
	cp 007h		;b55f   ; siete columnas
	jr c,pide_nom_d		;b561   ; pide_nom_d: Columna
	xor a			;b563
pide_nom_d:		; Columna
	ld (0eb63h),a		;b564   ; 0xEB63 teclado: columna
	jr pide_nom_i		;b567   ; pide_nom_i: El cursor, y la letra que senala
pide_nom_e:		; Abajo
	cp 005h		;b569
	jr nz,pide_nom_g		;b56b   ; pide_nom_g: A la izquierda
	ld a,(0eb62h)		;b56d   ; 0xEB62 teclado: fila
	inc a			;b570
	cp 004h		;b571   ; cuatro filas
	jr c,pide_nom_f		;b573   ; pide_nom_f: Fila
	xor a			;b575
pide_nom_f:		; Fila
	ld (0eb62h),a		;b576   ; 0xEB62 teclado: fila
	jr pide_nom_i		;b579   ; pide_nom_i: El cursor, y la letra que senala
pide_nom_g:		; A la izquierda
	cp 007h		;b57b
	jr nz,pide_nom_i		;b57d   ; pide_nom_i: El cursor, y la letra que senala
	ld a,(0eb63h)		;b57f   ; 0xEB63 teclado: columna
	dec a			;b582
	jp p,pide_nom_h		;b583   ; pide_nom_h: Columna
	ld a,006h		;b586
pide_nom_h:		; Columna
	ld (0eb63h),a		;b588   ; 0xEB63 teclado: columna
pide_nom_i:		; El cursor, y la letra que senala
	ld a,(0eb62h)		;b58b   ; 0xEB62 teclado: fila
	ld d,a			;b58e
	add a,a			;b58f   ; x2
	add a,009h		;b590
	add a,a			;b592   ; x2
	add a,a			;b593   ; x4
	add a,a			;b594   ; x8: puntos
	dec a			;b595
	ld (0c000h),a		;b596
	ld a,(0eb63h)		;b599   ; 0xEB63 teclado: columna
	ld e,a			;b59c
	add a,a			;b59d   ; x2
	add a,009h		;b59e
	dec a			;b5a0
	add a,a			;b5a1   ; x2
	add a,a			;b5a2   ; x4
	add a,a			;b5a3   ; x8: puntos
	ld (0c001h),a		;b5a4
	ld a,d			;b5a7
	add a,a			;b5a8   ; x2
	add a,a			;b5a9   ; 21 bytes entre las filas del teclado
	ld c,a			;b5aa
	add a,a			;b5ab   ; x2
	add a,a			;b5ac   ; x4
	add a,c			;b5ad
	add a,d			;b5ae
	ld l,a			;b5af
	ld a,e			;b5b0
	add a,a			;b5b1   ; x2
	add a,007h		;b5b2
	ld e,a			;b5b4
	ld d,000h		;b5b5
	ld h,d			;b5b7
	add hl,de			;b5b8
	ld de,0b4b4h		;b5b9   ; las letras se leen del texto de la pantalla
	add hl,de			;b5bc
	ld c,(hl)			;b5bd
	ld a,(0eb64h)		;b5be   ; 0xEB64 letra del nombre
	cp 003h		;b5c1   ; las tres primeras, a la izquierda
	ld de,0ead1h		;b5c3   ; 0xEAD1 sus letras
	jr c,pide_nom_j		;b5c6   ; pide_nom_j: La letra que toca
	ld de,0eae1h		;b5c8   ; las otras, a la derecha
pide_nom_j:		; La letra que toca
	ld l,a			;b5cb
	ld h,000h		;b5cc
	add hl,de			;b5ce
	ld (hl),c			;b5cf
	ld a,(0eb64h)		;b5d0   ; 0xEB64 letra del nombre
	cp 003h		;b5d3
	ld de,0ead1h		;b5d5   ; 0xEAD1 sus letras
	jr c,pide_nom_k		;b5d8   ; pide_nom_k: A o B
	ld de,0eae1h		;b5da   ; y la que habia
pide_nom_k:		; A o B
	ld l,a			;b5dd
	ld h,000h		;b5de
	add hl,de			;b5e0
	ld c,(hl)			;b5e1
	ld a,(0e717h)		;b5e2   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	bit 4,a		;b5e5   ; el boton A
	jr nz,pide_nom_l		;b5e7   ; pide_nom_l: Boton B
	ld a,c			;b5e9
	cp 03ch		;b5ea   ; "<": borra
	jr z,pide_nom_m		;b5ec   ; pide_nom_m: Una menos
	ld a,(0eb64h)		;b5ee   ; 0xEB64 letra del nombre
	inc a			;b5f1
	cp 006h		;b5f2   ; seis letras
	jr nc,pide_nom_fin		;b5f4   ; pide_nom_fin: Los dos nombres, a 0xE405
	ld (0eb64h),a		;b5f6   ; 0xEB64 letra del nombre
	jr pide_nom_n		;b5f9   ; pide_nom_n: El segundo sprite, debajo de la letra
pide_nom_l:		; Boton B: borra
	bit 5,a		;b5fb
	jr nz,pide_nom_n		;b5fd   ; pide_nom_n: El segundo sprite, debajo de la letra
pide_nom_m:		; Una menos
	ld a,(0eb64h)		;b5ff   ; 0xEB64 letra del nombre
	dec a			;b602
	jp m,pide_nom_n		;b603   ; pide_nom_n: El segundo sprite, debajo de la letra
	ld (0eb64h),a		;b606   ; 0xEB64 letra del nombre
	ld (hl),020h		;b609
pide_nom_n:		; El segundo sprite, debajo de la letra
	ld a,088h		;b60b
	ld (0c004h),a		;b60d
	ld a,(0eb64h)		;b610   ; 0xEB64 letra del nombre
	cp 003h		;b613   ; columna 5 o 21
	ld e,005h		;b615
	jr c,pide_nom_o		;b617   ; pide_nom_o: Su X
	ld e,015h		;b619
pide_nom_o:		; Su X
	add a,e			;b61b
	add a,a			;b61c   ; x2
	add a,a			;b61d   ; x4
	add a,a			;b61e   ; x8: puntos
	ld (0c005h),a		;b61f
	call 0eacah		;b622
	jp pide_nom_a		;b625   ; pide_nom_a: Cada ocho cuadros
pide_nom_fin:		; Los dos nombres, a 0xE405
	ld hl,0ead1h		;b628   ; 0xEAD1 sus letras
	ld de,0e405h		;b62b   ; 0xE405 nombre del jugador y sus dos marcas
	ld bc,00003h		;b62e
	push bc			;b631
	ldir		;b632
	ld hl,0eae4h		;b634   ; el segundo
	pop bc			;b637
	ldir		;b638
	jp 0eacah		;b63a

; ----------------------------------------------------------------------
; ===== EL SEXO =====
; ----------------------------------------------------------------------
pide_sexo:		; El de cada jugador: solo cambia las claves
	call sprites_menu_b3		;b63d   ; sprites_menu_b3: Los dos del menu, fuera
	xor a			;b640
	ld (0c006h),a		;b641
	call borra_pantalla_b3		;b644   ; borra_pantalla_b3: 192 lineas de la pagina 0, sin interrupcion
	call escribe_b3		;b647   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_SEX: "Please Select Your Sex"
;   0xb64a..0xb665  (27 bytes)
DATA_T_SEX:
	defb 005h,004h,005h,000h,050h,06ch,065h,061h,073h,065h,020h,053h,065h,06ch,065h,063h	; b64a  ....Please Selec
	defb 074h,020h,059h,06fh,075h,072h,020h,053h,065h,078h,0ffh	; b65a  t Your Sex.

; ======================================================================
; CODIGO 0xb665..0xb668  (3 bytes)
; ======================================================================


pide_sexo_1:		; Los dos a la vez
	call escribe_b3		;b665   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_MALE: "MALE          MALE"
;   0xb668..0xb67f  (23 bytes)
DATA_T_MALE:
	defb 006h,00ah,002h,000h,04dh,041h,04ch,045h,020h,020h,020h,020h,020h,020h,020h,020h	; b668  ....MALE
	defb 020h,020h,04dh,041h,04ch,045h,0ffh	; b678

; ======================================================================
; CODIGO 0xb67f..0xb682  (3 bytes)
; ======================================================================


pide_sexo_2:		; Y debajo
	call escribe_b3		;b67f   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_FEMALE: "FEMALE        FEMALE"
;   0xb682..0xb69b  (25 bytes)
DATA_T_FEMALE:
	defb 006h,00ch,002h,000h,046h,045h,04dh,041h,04ch,045h,020h,020h,020h,020h,020h,020h	; b682  ....FEMALE
	defb 020h,020h,046h,045h,04dh,041h,04ch,045h,0ffh	; b692    FEMALE.

; ======================================================================
; CODIGO 0xb69b..0xb72e  (147 bytes)
; ======================================================================


pide_sexo_3:		; Select and Push Button
	call dice_boton_b3		;b69b   ; dice_boton_b3: Select and Push Button
pide_sexo_a:		; El primero, cada 20 cuadros
	call mando_menu_b3		;b69e   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b6a1   ; 0xE7BC cuenta de cuadros
	cp 014h		;b6a4
	jr c,pide_sexo_c		;b6a6   ; pide_sexo_c: El cursor
	xor a			;b6a8
	ld (0e7bch),a		;b6a9   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b6ac   ; 0xE718 rumbo del mando de Ki
	cp 001h		;b6af
	jr z,pide_sexo_b		;b6b1   ; pide_sexo_b: Cambia
	cp 005h		;b6b3
	jr nz,pide_sexo_c		;b6b5   ; pide_sexo_c: El cursor
pide_sexo_b:		; Cambia
	ld a,(0eb65h)		;b6b7   ; 0xEB65 sexo elegido, izquierda
	inc a			;b6ba
	and 001h		;b6bb
	ld (0eb65h),a		;b6bd   ; 0xEB65 sexo elegido, izquierda
pide_sexo_c:		; El cursor
	ld a,(0eb65h)		;b6c0   ; 0xEB65 sexo elegido, izquierda
	add a,a			;b6c3   ; x2
	add a,00ah		;b6c4
	add a,a			;b6c6   ; x2
	add a,a			;b6c7   ; x4
	add a,a			;b6c8   ; x8: puntos
	ld (0c000h),a		;b6c9
	ld a,028h		;b6cc
	ld (0c001h),a		;b6ce
	ld a,(0e717h)		;b6d1   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;b6d4
	inc a			;b6d6
	jr z,pide_sexo_a		;b6d7   ; pide_sexo_a: El primero, cada 20 cuadros
	ld a,(0eb65h)		;b6d9   ; 0xEB65 sexo elegido, izquierda
	ld (0e40bh),a		;b6dc   ; su marca
	ld hl,00000h		;b6df
	call espera_hl		;b6e2   ; espera_hl: HL vueltas
	xor a			;b6e5
	ld (0e9f1h),a		;b6e6   ; 0xE9F1 el boton, antes
pide_sexo_d:		; El segundo
	call mando_menu_b3		;b6e9   ; mando_menu_b3: El mando 1 o el teclado, con el boton de uno en uno
	ld a,(0e7bch)		;b6ec   ; 0xE7BC cuenta de cuadros
	cp 014h		;b6ef
	jr c,pide_sexo_f		;b6f1   ; pide_sexo_f: El otro cursor
	xor a			;b6f3
	ld (0e7bch),a		;b6f4   ; 0xE7BC cuenta de cuadros
	ld a,(0e718h)		;b6f7   ; 0xE718 rumbo del mando de Ki
	cp 001h		;b6fa
	jr z,pide_sexo_e		;b6fc   ; pide_sexo_e: Cambia
	cp 005h		;b6fe
	jr nz,pide_sexo_f		;b700   ; pide_sexo_f: El otro cursor
pide_sexo_e:		; Cambia
	ld a,(0eb66h)		;b702   ; 0xEB66 sexo elegido, derecha
	inc a			;b705
	and 001h		;b706
	ld (0eb66h),a		;b708   ; 0xEB66 sexo elegido, derecha
pide_sexo_f:		; El otro cursor
	ld a,(0eb66h)		;b70b   ; 0xEB66 sexo elegido, derecha
	add a,a			;b70e   ; x2
	add a,00ah		;b70f
	add a,a			;b711   ; x2
	add a,a			;b712   ; x4
	add a,a			;b713   ; x8: puntos
	ld (0c004h),a		;b714
	ld a,098h		;b717
	ld (0c005h),a		;b719
	ld a,(0e717h)		;b71c   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	or 0cfh		;b71f
	inc a			;b721
	jr z,pide_sexo_d		;b722   ; pide_sexo_d: El segundo
	ld a,(0eb66h)		;b724   ; 0xEB66 sexo elegido, derecha
	ld (0e40ch),a		;b727   ; su marca
	ret			;b72a
dice_boton_b3:		; Select and Push Button
	call escribe_b3		;b72b   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_PUSH3: "Select and Push Button"
;   0xb72e..0xb749  (27 bytes)
DATA_T_PUSH3:
	defb 005h,015h,004h,000h,053h,065h,06ch,065h,063h,074h,020h,061h,06eh,064h,020h,050h	; b72e  ....Select and P
	defb 075h,073h,068h,020h,042h,075h,074h,074h,06fh,06eh,0ffh	; b73e  ush Button.

; ======================================================================
; CODIGO 0xb749..0xb82a  (225 bytes)
; ======================================================================


dice_boton_b3_fin:		; Vuelve
	ret			;b749

; ----------------------------------------------------------------------
; --- copia de b02:B95C ---
; ----------------------------------------------------------------------
mando_menu_b3:		; El mando 1 o el teclado, con el boton de uno en uno
	di			;b74a   ; en la del mando 1
	ld a,00fh		;b74b   ; R15 del PSG
	out (0a0h),a		;b74d
	ld a,08fh		;b74f   ; mando 1
	out (0a1h),a		;b751
	ld a,00eh		;b753   ; R14
	out (0a0h),a		;b755
	in a,(0a2h)		;b757   ; el mando
	ld (0e717h),a		;b759   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ei			;b75c
	call rumbo_b3		;b75d   ; rumbo_b3: De los cuatro bits del mando a 0
	ld (0e718h),a		;b760   ; 0xE718 rumbo del mando de Ki
	or a			;b763
	ld a,(0e717h)		;b764   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	jr nz,mando_menu_b_b3		;b767   ; mando_menu_b_b3: El boton solo cuenta al soltarlo
	or 0cfh		;b769   ; ¿ha tocado algo del mando?
	inc a			;b76b
	ld a,(0e717h)		;b76c   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	jr nz,mando_menu_b_b3		;b76f   ; mando_menu_b_b3: El boton solo cuenta al soltarlo
	xor a			;b771
	call 000d5h		;b772   ; BIOS GTSTCK - Returns the joystick status | GTSTCK 0: los cursores
	ld (0e718h),a		;b775   ; 0xE718 rumbo del mando de Ki
	ld a,008h		;b778   ; fila 8: el espacio
	call 00141h		;b77a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	rra			;b77d
	rr d		;b77e
	push de			;b780
	ld a,004h		;b781   ; fila 4: M y N
	call 00141h		;b783   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	pop de			;b786
	or a			;b787
	bit 2,a		;b788
	jr z,mando_menu_a_b3		;b78a   ; mando_menu_a_b3: El boton B
	bit 3,a		;b78c
	jr z,mando_menu_a_b3		;b78e   ; mando_menu_a_b3: El boton B
	scf			;b790
mando_menu_a_b3:		; El boton B
	rr d		;b791
	ld a,d			;b793
	rra			;b794
	rra			;b795
mando_menu_b_b3:		; El boton solo cuenta al soltarlo
	ld hl,0e9f1h		;b796   ; 0xE9F1 el boton, antes
	bit 4,a		;b799
	jr z,mando_menu_c_b3		;b79b   ; mando_menu_c_b3: ¿Estaba pulsado?
	ld (hl),a			;b79d
	jp mando_menu_d_b3		;b79e   ; mando_menu_d_b3: Nada
mando_menu_c_b3:		; ¿Estaba pulsado?
	bit 4,(hl)		;b7a1   ; el boton, antes
	jr z,mando_menu_d_b3		;b7a3   ; mando_menu_d_b3: Nada
	ld (hl),a			;b7a5
	ld (0e717h),a		;b7a6   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ret			;b7a9
mando_menu_d_b3:		; Nada
	or 010h		;b7aa
	ld (0e717h),a		;b7ac   ; 0xE717 lo que da el mando: bit 4 A, bit 5 B
	ret			;b7af

; ----------------------------------------------------------------------
; --- copia de b02:B062 ---
; ----------------------------------------------------------------------
rumbo_b3:		; De los cuatro bits del mando a 0 (nada) o 1 a 8 desde arriba, hacia la derecha
	ld e,a			;b7b0
	or 0f0h		;b7b1
	inc a			;b7b3
	ret z			;b7b4
	ld a,e			;b7b5
	and 009h		;b7b6   ; arriba y derecha
	ld a,002h		;b7b8
	ret z			;b7ba
	ld a,e			;b7bb
	and 00ah		;b7bc   ; abajo y derecha
	ld a,004h		;b7be
	ret z			;b7c0
	ld a,e			;b7c1
	and 006h		;b7c2   ; abajo e izquierda
	ld a,006h		;b7c4
	ret z			;b7c6
	ld a,e			;b7c7
	and 005h		;b7c8   ; arriba e izquierda
	ld a,008h		;b7ca
	ret z			;b7cc
	srl e		;b7cd   ; arriba
	ld a,001h		;b7cf
	ret nc			;b7d1
	srl e		;b7d2   ; abajo
	ld a,005h		;b7d4
	ret nc			;b7d6
	srl e		;b7d7   ; izquierda
	ld a,007h		;b7d9
	ret nc			;b7db
	ld a,003h		;b7dc   ; derecha
	ret			;b7de

; ----------------------------------------------------------------------
; --- copia de b02:B9C2 ---
; ----------------------------------------------------------------------
sprites_menu_b3:		; Los dos del menu, fuera
	ld hl,0c000h		;b7df
	xor a			;b7e2
	ld b,002h		;b7e3
sprites_menu_a_b3:		; Uno
	ld (hl),0d8h		;b7e5   ; Y = 0xD8
	inc hl			;b7e7
	ld (hl),000h		;b7e8   ; X
	inc hl			;b7ea
	ld (hl),a			;b7eb   ; dibujo 0 y 4
	inc hl			;b7ec
	ld (hl),000h		;b7ed
	inc hl			;b7ef
	add a,004h		;b7f0   ; cuatro patrones por sprite
	djnz sprites_menu_a_b3		;b7f2   ; sprites_menu_a_b3: Uno
	ret			;b7f4

; ----------------------------------------------------------------------
; --- copia de b00:778A ---
; ----------------------------------------------------------------------
pon_vram_b3:		; Prepara la VRAM para escribir en DE (+ 0x10000 no: DE son los 16 bits)
	ld c,099h		;b7f5   ; el puerto de control del VDP
	ld a,d			;b7f7   ; los dos bits altos de la direccion
	rlca			;b7f8
	rlca			;b7f9
	and 003h		;b7fa
	out (099h),a		;b7fc
	ld a,08eh		;b7fe   ; R#14
	out (099h),a		;b800
	out (c),e		;b802   ; la baja
	res 7,d		;b804
	set 6,d		;b806   ; para escribir
	out (c),d		;b808   ; y la alta
	dec c			;b80a   ; queda el puerto de datos
	ret			;b80b
borra_pantalla_b3:		; 192 lineas de la pagina 0, sin interrupcion
	ld a,0c9h		;b80c   ; un `ret`: sin interrupcion
	ld (0fd9fh),a		;b80e   ; 0xFD9F H.TIMI
	ld hl,00000h		;b811
	ld bc,06000h		;b814
	xor a			;b817
	call 0016bh		;b818   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld a,0c3h		;b81b   ; un `jp`: vuelve la interrupcion
	ld (0fd9fh),a		;b81d   ; 0xFD9F H.TIMI
	ret			;b820
espera_hl:		; HL vueltas
	dec hl			;b821
	ld a,h			;b822   ; ¿HL = 0?
	or l			;b823
	jr nz,espera_hl		;b824   ; espera_hl: HL vueltas
	ret			;b826
r_palabra:		; Se copia a 0xEAE9: 23 espacios
	call escribe_b3		;b827   ; escribe_b3: Detras del call

; ----------------------------------------------------------------------
; DATOS T_HUECO_23: 23 espacios
;   0xb82a..0xb845  (27 bytes)
DATA_T_HUECO_23:
	defb 005h,012h,002h,000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; b82a  ....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh	; b83a            .

; ======================================================================
; CODIGO 0xb845..0xb846  (1 bytes)
; ======================================================================


r_palabra_fin:		; Vuelve
	ret			;b845

; ----------------------------------------------------------------------
; DATOS CURSORES: Los dos sprites de los menus, de 16 x 16
;   0xb846..0xb886  (64 bytes)
DATA_CURSORES:
	defb 0c0h,0f0h,0fch,0ffh,0fch,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b846  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b856  ................
	defb 0feh,0feh,07ch,07ch,038h,038h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; b866  ..||88..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b876  ................

; ----------------------------------------------------------------------
; DATOS DEMO_1: La demostracion del piso donde se quedo la partida: rumbo de
;   Ki, de Gil, botones y boton de antes
;   0xb886..0xb9c6  (320 bytes)
DATA_DEMO_1:
	defb 000h,000h,010h,010h	; b886
	defb 005h,000h,010h,010h	; b88a
	defb 003h,000h,010h,010h	; b88e
	defb 000h,000h,000h,000h	; b892
	defb 000h,000h,000h,000h	; b896
	defb 000h,000h,000h,000h	; b89a
	defb 000h,000h,000h,000h	; b89e
	defb 000h,000h,000h,000h	; b8a2
	defb 000h,000h,000h,000h	; b8a6
	defb 000h,000h,000h,000h	; b8aa
	defb 001h,000h,010h,010h	; b8ae
	defb 000h,005h,030h,010h	; b8b2
	defb 000h,005h,030h,010h	; b8b6
	defb 003h,003h,030h,010h	; b8ba
	defb 003h,003h,030h,010h	; b8be
	defb 003h,003h,030h,010h	; b8c2
	defb 003h,003h,020h,000h	; b8c6
	defb 003h,003h,030h,010h	; b8ca
	defb 003h,003h,030h,010h	; b8ce
	defb 003h,003h,030h,010h	; b8d2
	defb 003h,003h,030h,010h	; b8d6
	defb 003h,003h,030h,010h	; b8da
	defb 003h,003h,030h,010h	; b8de
	defb 003h,003h,030h,010h	; b8e2
	defb 003h,003h,030h,010h	; b8e6
	defb 003h,003h,030h,010h	; b8ea
	defb 003h,003h,020h,000h	; b8ee
	defb 003h,003h,030h,010h	; b8f2
	defb 003h,003h,030h,000h	; b8f6
	defb 003h,003h,030h,010h	; b8fa
	defb 003h,003h,030h,010h	; b8fe
	defb 003h,003h,020h,000h	; b902
	defb 003h,003h,030h,010h	; b906
	defb 003h,003h,030h,010h	; b90a
	defb 003h,003h,030h,010h	; b90e
	defb 003h,003h,030h,010h	; b912
	defb 003h,003h,030h,010h	; b916
	defb 003h,003h,030h,010h	; b91a
	defb 003h,003h,020h,000h	; b91e
	defb 003h,003h,030h,010h	; b922
	defb 003h,003h,030h,010h	; b926
	defb 003h,003h,030h,010h	; b92a
	defb 000h,001h,030h,010h	; b92e
	defb 000h,001h,030h,010h	; b932
	defb 005h,000h,030h,010h	; b936
	defb 005h,000h,030h,010h	; b93a
	defb 000h,000h,030h,000h	; b93e
	defb 000h,000h,030h,010h	; b942
	defb 000h,000h,030h,010h	; b946
	defb 000h,000h,020h,000h	; b94a
	defb 000h,000h,030h,010h	; b94e
	defb 000h,005h,030h,010h	; b952
	defb 000h,005h,030h,010h	; b956
	defb 000h,005h,020h,000h	; b95a
	defb 000h,005h,030h,010h	; b95e
	defb 005h,005h,030h,010h	; b962
	defb 005h,005h,030h,010h	; b966
	defb 005h,005h,020h,000h	; b96a
	defb 005h,005h,030h,010h	; b96e
	defb 005h,005h,030h,010h	; b972
	defb 005h,005h,030h,010h	; b976
	defb 005h,005h,030h,010h	; b97a
	defb 001h,005h,020h,000h	; b97e
	defb 001h,001h,030h,010h	; b982
	defb 001h,001h,030h,010h	; b986
	defb 001h,001h,030h,010h	; b98a
	defb 001h,001h,030h,010h	; b98e
	defb 001h,001h,030h,010h	; b992
	defb 001h,001h,030h,010h	; b996
	defb 001h,001h,030h,010h	; b99a
	defb 001h,001h,020h,000h	; b99e
	defb 003h,001h,030h,010h	; b9a2
	defb 003h,003h,030h,010h	; b9a6
	defb 003h,003h,030h,010h	; b9aa
	defb 003h,003h,030h,010h	; b9ae
	defb 003h,003h,030h,010h	; b9b2
	defb 003h,003h,030h,010h	; b9b6
	defb 003h,003h,030h,010h	; b9ba
	defb 003h,003h,030h,010h	; b9be
	defb 003h,003h,030h,010h	; b9c2

; ----------------------------------------------------------------------
; DATOS DEMO_2: La del piso 0x34
;   0xb9c6..0xbb06  (320 bytes)
DATA_DEMO_2:
	defb 000h,000h,010h,010h	; b9c6
	defb 005h,000h,010h,010h	; b9ca
	defb 003h,000h,010h,010h	; b9ce
	defb 003h,000h,010h,010h	; b9d2
	defb 003h,000h,010h,010h	; b9d6
	defb 003h,000h,010h,010h	; b9da
	defb 003h,000h,010h,010h	; b9de
	defb 000h,000h,000h,000h	; b9e2
	defb 000h,000h,000h,000h	; b9e6
	defb 005h,005h,030h,010h	; b9ea
	defb 005h,005h,030h,010h	; b9ee
	defb 005h,005h,030h,010h	; b9f2
	defb 000h,005h,030h,010h	; b9f6
	defb 000h,005h,030h,010h	; b9fa
	defb 003h,003h,030h,010h	; b9fe
	defb 003h,003h,030h,010h	; ba02
	defb 003h,003h,030h,010h	; ba06
	defb 003h,003h,030h,010h	; ba0a
	defb 003h,003h,030h,010h	; ba0e
	defb 003h,003h,030h,010h	; ba12
	defb 003h,003h,030h,010h	; ba16
	defb 003h,003h,030h,010h	; ba1a
	defb 003h,003h,030h,010h	; ba1e
	defb 003h,003h,030h,010h	; ba22
	defb 003h,003h,030h,010h	; ba26
	defb 003h,003h,030h,010h	; ba2a
	defb 003h,003h,030h,010h	; ba2e
	defb 003h,003h,030h,010h	; ba32
	defb 003h,003h,030h,010h	; ba36
	defb 003h,003h,030h,010h	; ba3a
	defb 003h,003h,030h,010h	; ba3e
	defb 003h,003h,030h,010h	; ba42
	defb 003h,003h,030h,010h	; ba46
	defb 003h,003h,030h,010h	; ba4a
	defb 003h,003h,030h,010h	; ba4e
	defb 003h,003h,030h,010h	; ba52
	defb 003h,003h,030h,010h	; ba56
	defb 000h,000h,010h,010h	; ba5a
	defb 003h,000h,010h,010h	; ba5e
	defb 003h,000h,010h,010h	; ba62
	defb 000h,000h,000h,000h	; ba66
	defb 001h,000h,030h,010h	; ba6a
	defb 005h,000h,030h,010h	; ba6e
	defb 000h,003h,030h,010h	; ba72
	defb 000h,003h,030h,010h	; ba76
	defb 000h,003h,030h,010h	; ba7a
	defb 000h,003h,030h,010h	; ba7e
	defb 000h,005h,030h,010h	; ba82
	defb 000h,005h,030h,010h	; ba86
	defb 000h,005h,030h,010h	; ba8a
	defb 000h,005h,030h,010h	; ba8e
	defb 000h,005h,030h,010h	; ba92
	defb 000h,005h,030h,010h	; ba96
	defb 000h,005h,030h,010h	; ba9a
	defb 000h,005h,030h,010h	; ba9e
	defb 000h,007h,030h,010h	; baa2
	defb 000h,007h,030h,010h	; baa6
	defb 000h,007h,030h,010h	; baaa
	defb 000h,007h,030h,010h	; baae
	defb 000h,007h,030h,010h	; bab2
	defb 000h,007h,030h,010h	; bab6
	defb 000h,007h,030h,010h	; baba
	defb 000h,007h,030h,010h	; babe
	defb 000h,001h,030h,010h	; bac2
	defb 000h,001h,030h,010h	; bac6
	defb 000h,001h,030h,010h	; baca
	defb 000h,001h,030h,010h	; bace
	defb 000h,001h,030h,010h	; bad2
	defb 000h,001h,030h,010h	; bad6
	defb 000h,001h,030h,010h	; bada
	defb 000h,001h,030h,010h	; bade
	defb 000h,003h,030h,010h	; bae2
	defb 000h,003h,030h,010h	; bae6
	defb 000h,003h,030h,010h	; baea
	defb 000h,003h,030h,010h	; baee
	defb 000h,003h,030h,010h	; baf2
	defb 000h,003h,030h,010h	; baf6
	defb 000h,003h,030h,010h	; bafa
	defb 000h,003h,030h,010h	; bafe
	defb 000h,003h,030h,010h	; bb02

; ----------------------------------------------------------------------
; DATOS DEMO_3: La del piso 0x4C
;   0xbb06..0xbc46  (320 bytes)
DATA_DEMO_3:
	defb 005h,005h,030h,010h	; bb06
	defb 005h,005h,030h,010h	; bb0a
	defb 005h,005h,030h,010h	; bb0e
	defb 005h,005h,030h,010h	; bb12
	defb 000h,000h,030h,010h	; bb16
	defb 000h,000h,010h,010h	; bb1a
	defb 003h,000h,010h,010h	; bb1e
	defb 003h,000h,010h,010h	; bb22
	defb 003h,000h,010h,010h	; bb26
	defb 003h,000h,010h,010h	; bb2a
	defb 003h,000h,010h,010h	; bb2e
	defb 003h,000h,010h,010h	; bb32
	defb 003h,000h,010h,010h	; bb36
	defb 003h,000h,010h,010h	; bb3a
	defb 000h,000h,000h,000h	; bb3e
	defb 003h,000h,010h,010h	; bb42
	defb 000h,000h,000h,000h	; bb46
	defb 000h,000h,030h,010h	; bb4a
	defb 000h,000h,030h,010h	; bb4e
	defb 001h,000h,010h,010h	; bb52
	defb 003h,000h,010h,010h	; bb56
	defb 003h,000h,000h,000h	; bb5a
	defb 003h,003h,030h,010h	; bb5e
	defb 003h,003h,030h,010h	; bb62
	defb 003h,003h,030h,010h	; bb66
	defb 003h,003h,030h,010h	; bb6a
	defb 005h,005h,030h,010h	; bb6e
	defb 005h,005h,030h,010h	; bb72
	defb 005h,005h,030h,010h	; bb76
	defb 005h,005h,030h,010h	; bb7a
	defb 005h,005h,030h,010h	; bb7e
	defb 005h,005h,030h,010h	; bb82
	defb 005h,005h,030h,010h	; bb86
	defb 000h,000h,030h,010h	; bb8a
	defb 000h,003h,030h,010h	; bb8e
	defb 000h,003h,030h,010h	; bb92
	defb 000h,003h,030h,010h	; bb96
	defb 000h,003h,030h,010h	; bb9a
	defb 000h,003h,010h,010h	; bb9e
	defb 001h,003h,010h,010h	; bba2
	defb 003h,003h,010h,010h	; bba6
	defb 003h,003h,010h,010h	; bbaa
	defb 003h,003h,010h,010h	; bbae
	defb 000h,000h,030h,010h	; bbb2
	defb 000h,000h,030h,010h	; bbb6
	defb 000h,000h,030h,010h	; bbba
	defb 000h,000h,020h,000h	; bbbe
	defb 000h,000h,030h,010h	; bbc2
	defb 000h,000h,030h,010h	; bbc6
	defb 000h,000h,030h,010h	; bbca
	defb 001h,000h,020h,000h	; bbce
	defb 003h,000h,030h,010h	; bbd2
	defb 003h,000h,030h,010h	; bbd6
	defb 003h,000h,030h,010h	; bbda
	defb 001h,000h,030h,010h	; bbde
	defb 005h,000h,030h,010h	; bbe2
	defb 000h,000h,030h,010h	; bbe6
	defb 000h,000h,030h,010h	; bbea
	defb 000h,000h,030h,010h	; bbee
	defb 000h,000h,020h,000h	; bbf2
	defb 000h,000h,030h,010h	; bbf6
	defb 000h,000h,030h,010h	; bbfa
	defb 000h,000h,030h,010h	; bbfe
	defb 007h,000h,030h,010h	; bc02
	defb 007h,000h,030h,010h	; bc06
	defb 007h,000h,030h,010h	; bc0a
	defb 001h,000h,030h,010h	; bc0e
	defb 001h,000h,030h,010h	; bc12
	defb 005h,000h,030h,010h	; bc16
	defb 000h,000h,030h,010h	; bc1a
	defb 000h,000h,030h,010h	; bc1e
	defb 000h,000h,030h,010h	; bc22
	defb 000h,000h,030h,010h	; bc26
	defb 000h,000h,030h,010h	; bc2a
	defb 000h,000h,020h,000h	; bc2e
	defb 000h,000h,010h,010h	; bc32
	defb 003h,000h,010h,010h	; bc36
	defb 003h,000h,010h,010h	; bc3a
	defb 003h,000h,010h,010h	; bc3e
	defb 003h,000h,010h,010h	; bc42

; ----------------------------------------------------------------------
; DATOS LIBRE_03: 0xFF hasta el final del banco
;   0xbc46..0xc000  (954 bytes)
DATA_LIBRE_03:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff6  ..........
