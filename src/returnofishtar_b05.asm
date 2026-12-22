; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 05
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS ADORNOS_2: Los adornos: las casillas de las clases 0x39 a 0x46, 16 por
;   clase
;   0x8000..0x9c00  (7168 bytes)
DATA_ADORNOS_2:
	defb 0cch,0cbh,0dch,0cch	; 8000
	defb 0ddh,0dch,0edh,0ddh	; 8004
	defb 0dch,0cch,0cch,0cbh	; 8008
	defb 0edh,0ddh,0ddh,0dch	; 800c
	defb 0cch,0cbh,0dch,0cch	; 8010
	defb 0ddh,0dch,0edh,0ddh	; 8014
	defb 0dch,0cch,0cch,0cbh	; 8018
	defb 0edh,0ddh,0ddh,0dch	; 801c
	defb 0cch,0cbh,0dch,0cch	; 8020
	defb 0ddh,0dch,0edh,0ddh	; 8024
	defb 0dch,0cch,0cch,0cbh	; 8028
	defb 0edh,0ddh,0ddh,0dch	; 802c
	defb 0cch,0cbh,0dch,0cch	; 8030
	defb 0ddh,0dch,0edh,0ddh	; 8034
	defb 0dch,0cch,0cch,0cbh	; 8038
	defb 0edh,0ddh,0ddh,0dch	; 803c
	defb 0cch,0cbh,0dch,0cch	; 8040
	defb 0ddh,0dch,0edh,0ddh	; 8044
	defb 0dch,0cch,0cch,0cbh	; 8048
	defb 0edh,0ddh,0ddh,0dch	; 804c
	defb 0cch,0cbh,0dch,0cch	; 8050
	defb 0ddh,0dch,0edh,0ddh	; 8054
	defb 0dch,0cch,0cch,0cbh	; 8058
	defb 0edh,0ddh,0ddh,0dch	; 805c
	defb 0cch,0cbh,0dch,0cch	; 8060
	defb 0ddh,0dch,0edh,0ddh	; 8064
	defb 0dch,0cch,0cch,0cbh	; 8068
	defb 0edh,0ddh,0ddh,0dch	; 806c
	defb 0cch,0cbh,0dch,0cch	; 8070
	defb 0ddh,0dch,0edh,0ddh	; 8074
	defb 0dch,0cch,0cch,0cbh	; 8078
	defb 0edh,0ddh,0ddh,0dch	; 807c
	defb 0cch,0cbh,0dch,0cch	; 8080
	defb 0ddh,0dch,0edh,0ddh	; 8084
	defb 0dch,0cch,0cch,0cbh	; 8088
	defb 0edh,0ddh,0ddh,0dch	; 808c
	defb 0cch,0cbh,0dch,0cch	; 8090
	defb 0ddh,0dch,0edh,0ddh	; 8094
	defb 0dch,0cch,0cch,0cbh	; 8098
	defb 0edh,0ddh,0ddh,0dch	; 809c
	defb 0cch,0cbh,0dch,0cch	; 80a0
	defb 0ddh,0dch,0edh,0ddh	; 80a4
	defb 0dch,0cch,0cch,0cbh	; 80a8
	defb 0edh,0ddh,0ddh,0dch	; 80ac
	defb 0cch,0cbh,0dch,0cch	; 80b0
	defb 0ddh,0dch,0edh,0ddh	; 80b4
	defb 0dch,0cch,0cch,0cbh	; 80b8
	defb 0edh,0ddh,0ddh,0dch	; 80bc
	defb 0cch,0cbh,0dch,0cch	; 80c0
	defb 0ddh,0dch,0edh,0ddh	; 80c4
	defb 0dch,0cch,0cch,0cbh	; 80c8
	defb 0edh,0ddh,0ddh,0dch	; 80cc
	defb 0cch,0cbh,0dch,0cch	; 80d0
	defb 0ddh,0dch,0edh,0ddh	; 80d4
	defb 0dch,0cch,0cch,0cbh	; 80d8
	defb 0edh,0ddh,0ddh,0dch	; 80dc
	defb 0cch,0cbh,0dch,0cch	; 80e0
	defb 0ddh,0dch,0edh,0ddh	; 80e4
	defb 0dch,0cch,0cch,0cbh	; 80e8
	defb 0edh,0ddh,0ddh,0dch	; 80ec
	defb 0cch,0cbh,0dch,0cch	; 80f0
	defb 0ddh,0dch,0edh,0ddh	; 80f4
	defb 0dch,0cch,0cch,0cbh	; 80f8
	defb 0edh,0ddh,0ddh,0dch	; 80fc
	defb 0cch,0cbh,0dch,0cch	; 8100
	defb 0ddh,0dch,0edh,0ddh	; 8104
	defb 0dch,0cch,0cch,0cbh	; 8108
	defb 0edh,0ddh,0ddh,0dch	; 810c
	defb 0cch,0cbh,0dch,0cch	; 8110
	defb 0ddh,0dch,0edh,0ddh	; 8114
	defb 0dch,0cch,0cch,0cbh	; 8118
	defb 0edh,0ddh,0ddh,0dch	; 811c
	defb 0cch,0cbh,0dch,0cch	; 8120
	defb 0ddh,0dch,0edh,0ddh	; 8124
	defb 0dch,0cch,0cch,0cbh	; 8128
	defb 0edh,0ddh,0ddh,0dch	; 812c
	defb 0cch,0cbh,0dch,0cch	; 8130
	defb 0ddh,0dch,0edh,088h	; 8134
	defb 0dch,0cch,088h,088h	; 8138
	defb 0edh,088h,088h,033h	; 813c
	defb 0cch,0cbh,0dch,0cch	; 8140
	defb 0ddh,0dch,0edh,088h	; 8144
	defb 0dch,0cch,0cch,0cfh	; 8148
	defb 0edh,0ddh,0ddh,0dfh	; 814c
	defb 0cch,0cbh,0dch,088h	; 8150
	defb 0ddh,0dch,0edh,0ddh	; 8154
	defb 0dch,0cch,0cch,0cbh	; 8158
	defb 0edh,0ddh,0ddh,0dch	; 815c
	defb 088h,088h,033h,053h	; 8160
	defb 088h,035h,033h,033h	; 8164
	defb 0ffh,088h,088h,033h	; 8168
	defb 0ffh,0ffh,0ffh,088h	; 816c
	defb 088h,0ffh,0ffh,0ffh	; 8170
	defb 0ddh,088h,088h,0ffh	; 8174
	defb 0dch,0cch,0cch,088h	; 8178
	defb 0edh,0ddh,0ddh,0dch	; 817c
	defb 0cch,0cbh,0dch,0cch	; 8180
	defb 0ddh,0dch,0edh,0ddh	; 8184
	defb 0dch,0cch,0cch,0cbh	; 8188
	defb 0edh,0ddh,0ddh,0dch	; 818c
	defb 0cch,0cbh,0dch,0cch	; 8190
	defb 0ddh,0dch,0edh,0ddh	; 8194
	defb 088h,088h,0cch,0cbh	; 8198
	defb 088h,088h,088h,088h	; 819c
	defb 0cch,0cbh,0dch,0cch	; 81a0
	defb 0ddh,0dch,0edh,0ddh	; 81a4
	defb 0dch,0cch,0cch,0cbh	; 81a8
	defb 0edh,0ddh,0ddh,0dch	; 81ac
	defb 0cch,0cbh,0dch,0cch	; 81b0
	defb 0ddh,0dch,0edh,0ddh	; 81b4
	defb 0dch,0cch,0cch,0cbh	; 81b8
	defb 0edh,0ddh,0ddh,0dch	; 81bc
	defb 053h,033h,088h,088h	; 81c0
	defb 033h,088h,088h,088h	; 81c4
	defb 088h,088h,088h,088h	; 81c8
	defb 088h,088h,088h,0ffh	; 81cc
	defb 0ffh,088h,0ffh,0ffh	; 81d0
	defb 0ffh,0ffh,0ffh,088h	; 81d4
	defb 088h,0ffh,088h,011h	; 81d8
	defb 0edh,088h,011h,0dch	; 81dc
	defb 088h,088h,0dch,0cch	; 81e0
	defb 088h,0f8h,0edh,0ddh	; 81e4
	defb 0ffh,0f8h,011h,0cbh	; 81e8
	defb 0ffh,088h,011h,0dch	; 81ec
	defb 088h,011h,0dch,0cch	; 81f0
	defb 011h,0dch,0edh,0ddh	; 81f4
	defb 0dch,0cch,0cch,0cbh	; 81f8
	defb 0edh,0ddh,0ddh,0dch	; 81fc
	defb 0ffh,0edh,0ffh,0ffh	; 8200
	defb 0ffh,0edh,0ffh,0ffh	; 8204
	defb 011h,011h,011h,011h	; 8208
	defb 01dh,0ddh,0ddh,0ddh	; 820c
	defb 01dh,0cch,0cch,0cch	; 8210
	defb 01dh,0cch,0cch,0cch	; 8214
	defb 0ebh,0cch,0cch,0cch	; 8218
	defb 0ebh,0cch,0cch,0cch	; 821c
	defb 066h,066h,066h,066h	; 8220
	defb 06eh,0eeh,06eh,06eh	; 8224
	defb 06eh,066h,06eh,06eh	; 8228
	defb 06eh,0eeh,066h,0e6h	; 822c
	defb 06eh,066h,06eh,06eh	; 8230
	defb 06eh,0eeh,06eh,06eh	; 8234
	defb 066h,066h,066h,066h	; 8238
	defb 0c1h,011h,011h,011h	; 823c
	defb 0ebh,0cch,0cch,0cch	; 8240
	defb 0ebh,0cch,0cch,0cch	; 8244
	defb 01dh,0cch,0cch,0cch	; 8248
	defb 01dh,0cch,0cch,0cch	; 824c
	defb 01dh,0cch,0cch,0cch	; 8250
	defb 01dh,0cch,0cch,0cch	; 8254
	defb 01dh,0cch,0cch,0cch	; 8258
	defb 01dh,0cch,0cch,0cch	; 825c
	defb 0cch,0cch,0cch,01dh	; 8260
	defb 0cch,0cch,0cch,01dh	; 8264
	defb 0cch,0cch,0cch,01dh	; 8268
	defb 0cch,0cch,0cch,01dh	; 826c
	defb 0cch,0cch,0cch,01dh	; 8270
	defb 0cch,0cch,0cch,01dh	; 8274
	defb 0cch,0cch,0cch,01dh	; 8278
	defb 0cch,0cch,0cch,01dh	; 827c
	defb 066h,066h,066h,06fh	; 8280
	defb 06eh,06eh,0eeh,061h	; 8284
	defb 06eh,066h,0e6h,061h	; 8288
	defb 06eh,066h,0e6h,061h	; 828c
	defb 06eh,066h,0e6h,061h	; 8290
	defb 06eh,066h,0e6h,061h	; 8294
	defb 066h,066h,066h,061h	; 8298
	defb 011h,011h,011h,011h	; 829c
	defb 0ffh,0ffh,0ffh,0ffh	; 82a0
	defb 0ffh,0ffh,0ffh,0ffh	; 82a4
	defb 011h,011h,011h,011h	; 82a8
	defb 0ddh,0ddh,0ddh,0d1h	; 82ac
	defb 0cch,0cch,0cch,0c1h	; 82b0
	defb 0cch,0cch,0cch,0c1h	; 82b4
	defb 0cch,0cch,0cch,0ceh	; 82b8
	defb 0cch,0cch,0cch,0ceh	; 82bc
	defb 0c1h,0cch,0cch,0cch	; 82c0
	defb 0c1h,0cch,0cch,0cch	; 82c4
	defb 0c1h,0cch,0cch,0cch	; 82c8
	defb 0c1h,0cch,0cch,0cch	; 82cc
	defb 0c1h,0cch,0cch,0cch	; 82d0
	defb 0c1h,0cch,0cch,0cch	; 82d4
	defb 0c1h,0cch,0cch,0cch	; 82d8
	defb 0c1h,0cch,0cch,0cch	; 82dc
	defb 0cch,0cch,0cch,0ceh	; 82e0
	defb 0cch,0cch,0cch,0ceh	; 82e4
	defb 0cch,0cch,0cch,0c1h	; 82e8
	defb 0cch,0cch,0cch,0c1h	; 82ec
	defb 0cch,0cch,0cch,0c1h	; 82f0
	defb 0cch,0cch,0cch,0c1h	; 82f4
	defb 0cch,0cch,0cch,0c1h	; 82f8
	defb 0cch,0cch,0cch,0c1h	; 82fc
	defb 01dh,0cch,0cch,0cch	; 8300
	defb 01dh,0cch,0cch,0cch	; 8304
	defb 01dh,0cch,0cch,0cch	; 8308
	defb 01dh,0cch,0cch,0cch	; 830c
	defb 01dh,0cch,0cch,0cch	; 8310
	defb 01dh,0cch,0cch,0cch	; 8314
	defb 01dh,0cch,0cch,0cch	; 8318
	defb 01dh,0cch,0cch,0cch	; 831c
	defb 0cch,0cch,0cch,01dh	; 8320
	defb 0cch,01bh,0cch,01dh	; 8324
	defb 0cch,01bh,0cch,01dh	; 8328
	defb 0cch,01bh,0cch,01dh	; 832c
	defb 0cch,0bbh,0cch,01dh	; 8330
	defb 0cch,0cch,0cch,01dh	; 8334
	defb 0cch,0cch,0cch,01dh	; 8338
	defb 0cch,0cch,0cch,01dh	; 833c
	defb 0ebh,0cch,0cch,0cch	; 8340
	defb 0ebh,0cch,0cch,0cch	; 8344
	defb 0ebh,0cch,0cch,0cch	; 8348
	defb 0ebh,0cch,0cch,0cch	; 834c
	defb 01dh,0cch,0cch,0cch	; 8350
	defb 01dh,0cch,0cch,0cch	; 8354
	defb 01dh,0cch,0cch,0cch	; 8358
	defb 011h,011h,011h,011h	; 835c
	defb 0cch,0cch,0cch,01dh	; 8360
	defb 0cch,0cch,0cch,01dh	; 8364
	defb 0cch,0cch,0cch,01dh	; 8368
	defb 0cch,0cch,0cch,01dh	; 836c
	defb 0cch,0cch,0cch,01dh	; 8370
	defb 0cch,0cch,0cch,01dh	; 8374
	defb 0cch,0cch,0cch,01dh	; 8378
	defb 011h,011h,011h,011h	; 837c
	defb 0c1h,0cch,0cch,0cch	; 8380
	defb 0c1h,0cch,01bh,0cch	; 8384
	defb 0c1h,0cch,01bh,0cch	; 8388
	defb 0c1h,0cch,01bh,0cch	; 838c
	defb 0c1h,0cch,0bbh,0cch	; 8390
	defb 0c1h,0cch,0cch,0cch	; 8394
	defb 0c1h,0cch,0ddh,0dch	; 8398
	defb 0c1h,0cch,0d1h,0dch	; 839c
	defb 0cch,0cch,0cch,0c1h	; 83a0
	defb 0cch,0cch,0cch,0c1h	; 83a4
	defb 0cch,0cch,0cch,0c1h	; 83a8
	defb 0cch,0cch,0cch,0c1h	; 83ac
	defb 0cch,0cch,0cch,0c1h	; 83b0
	defb 0cch,0cch,0cch,0c1h	; 83b4
	defb 0cch,0cch,0cch,0c1h	; 83b8
	defb 0cch,0cch,0cch,0c1h	; 83bc
	defb 0c1h,0cch,0ddh,0dch	; 83c0
	defb 0c1h,0cch,0ddh,0dch	; 83c4
	defb 0c1h,0cch,0cch,0cch	; 83c8
	defb 0c1h,0cch,0cch,0cch	; 83cc
	defb 0c1h,0cch,0cch,0cch	; 83d0
	defb 0c1h,0cch,0cch,0cch	; 83d4
	defb 0c1h,0cch,0cch,0cch	; 83d8
	defb 011h,011h,011h,011h	; 83dc
	defb 0cch,0cch,0cch,0ceh	; 83e0
	defb 0cch,0cch,0cch,0ceh	; 83e4
	defb 0cch,0cch,0cch,0ceh	; 83e8
	defb 0cch,0cch,0cch,0ceh	; 83ec
	defb 0cch,0cch,0cch,0c1h	; 83f0
	defb 0cch,0cch,0cch,0c1h	; 83f4
	defb 0cch,0cch,0cch,0c1h	; 83f8
	defb 011h,011h,011h,011h	; 83fc
	defb 0cch,0cbh,0dch,0cch	; 8400
	defb 0ddh,0dch,0edh,0ddh	; 8404
	defb 0dch,0cch,0cch,0cbh	; 8408
	defb 0edh,0ddh,0ddh,0dch	; 840c
	defb 0cch,0cbh,0dch,0cch	; 8410
	defb 0ddh,0dch,0edh,0ddh	; 8414
	defb 0dch,0cch,0cch,0cbh	; 8418
	defb 0edh,0ddh,0ddh,0dch	; 841c
	defb 0cch,0cbh,0dch,0cch	; 8420
	defb 0ddh,0dch,0edh,0ddh	; 8424
	defb 0dch,0cch,0cch,0cbh	; 8428
	defb 0edh,0ddh,0ddh,0dch	; 842c
	defb 0cch,0cbh,0dch,0cch	; 8430
	defb 0ddh,0dch,0edh,0ddh	; 8434
	defb 0dch,0cch,0cch,0cbh	; 8438
	defb 0edh,0ddh,0ddh,0dch	; 843c
	defb 0cch,0cbh,0dch,0cch	; 8440
	defb 0ddh,0dch,0edh,0ddh	; 8444
	defb 0dch,0cch,0cch,0cbh	; 8448
	defb 0edh,0ddh,0ddh,066h	; 844c
	defb 0cch,0cbh,066h,066h	; 8450
	defb 0ddh,0d6h,066h,066h	; 8454
	defb 0dch,066h,066h,066h	; 8458
	defb 0e6h,066h,066h,066h	; 845c
	defb 0cch,0cbh,0dch,0cch	; 8460
	defb 0ddh,0dch,0edh,066h	; 8464
	defb 0d6h,066h,066h,066h	; 8468
	defb 066h,066h,066h,066h	; 846c
	defb 066h,066h,066h,066h	; 8470
	defb 066h,066h,066h,066h	; 8474
	defb 066h,066h,066h,066h	; 8478
	defb 066h,066h,066h,0ech	; 847c
	defb 0cch,0cbh,0dch,0cch	; 8480
	defb 0ddh,0dch,0edh,0ddh	; 8484
	defb 0dch,0cch,0cch,0cbh	; 8488
	defb 0edh,0ddh,0ddh,0dch	; 848c
	defb 0cch,0cbh,0dch,0cch	; 8490
	defb 0ddh,0dch,0edh,0ddh	; 8494
	defb 0dch,0cch,0cch,0cbh	; 8498
	defb 0edh,0ddh,0dbh,0bbh	; 849c
	defb 0cch,0cbh,0dch,0cch	; 84a0
	defb 0ddh,0dch,0edh,0ddh	; 84a4
	defb 0dch,0cch,0cch,0cch	; 84a8
	defb 0edh,0ddh,0dch,0ceh	; 84ac
	defb 0cch,0cch,0ceh,0deh	; 84b0
	defb 0dbh,0beh,0bbh,0beh	; 84b4
	defb 0bbh,0bbh,0cch,0bch	; 84b8
	defb 0bch,0cch,0bch,066h	; 84bc
	defb 0cch,0cbh,0bbh,066h	; 84c0
	defb 066h,066h,066h,066h	; 84c4
	defb 066h,066h,066h,066h	; 84c8
	defb 066h,066h,066h,066h	; 84cc
	defb 066h,066h,066h,066h	; 84d0
	defb 066h,066h,066h,066h	; 84d4
	defb 066h,066h,066h,066h	; 84d8
	defb 066h,066h,066h,066h	; 84dc
	defb 066h,066h,066h,066h	; 84e0
	defb 066h,066h,066h,066h	; 84e4
	defb 066h,066h,066h,066h	; 84e8
	defb 066h,066h,066h,066h	; 84ec
	defb 066h,066h,066h,066h	; 84f0
	defb 066h,066h,066h,066h	; 84f4
	defb 066h,066h,066h,066h	; 84f8
	defb 066h,066h,066h,066h	; 84fc
	defb 0c6h,066h,066h,066h	; 8500
	defb 066h,066h,066h,066h	; 8504
	defb 066h,066h,066h,06ch	; 8508
	defb 066h,066h,066h,066h	; 850c
	defb 066h,066h,066h,0e6h	; 8510
	defb 0d6h,066h,066h,0eeh	; 8514
	defb 0d6h,0c6h,0eeh,0ceh	; 8518
	defb 0edh,06ch,0edh,0ech	; 851c
	defb 066h,0bch,0ebh,0cbh	; 8520
	defb 0cbh,0cbh,0cbh,0b1h	; 8524
	defb 06bh,0b1h,011h,011h	; 8528
	defb 06eh,01eh,011h,011h	; 852c
	defb 0ech,0ceh,0e1h,011h	; 8530
	defb 0edh,0cdh,011h,011h	; 8534
	defb 0deh,0deh,0e1h,011h	; 8538
	defb 0cdh,0ech,0deh,011h	; 853c
	defb 0cch,0c6h,0cch,0deh	; 8540
	defb 0ddh,0deh,0edh,0edh	; 8544
	defb 0dch,011h,0cch,01eh	; 8548
	defb 0edh,0deh,0ech,0ceh	; 854c
	defb 0cch,0c1h,011h,01ch	; 8550
	defb 0ddh,0dch,0edh,011h	; 8554
	defb 0dch,0cch,0cch,0cbh	; 8558
	defb 0edh,0ddh,0ddh,0dch	; 855c
	defb 0deh,0eeh,0ceh,071h	; 8560
	defb 0edh,08dh,0edh,0ebh	; 8564
	defb 0e8h,018h,0deh,0deh	; 8568
	defb 0e8h,0b1h,0edh,0edh	; 856c
	defb 0cch,088h,0ceh,0deh	; 8570
	defb 011h,0cch,0cch,0ceh	; 8574
	defb 0d1h,011h,011h,0cch	; 8578
	defb 0edh,0ddh,0ddh,0dch	; 857c
	defb 0ech,066h,066h,066h	; 8580
	defb 0cbh,0c6h,066h,066h	; 8584
	defb 0bbh,06bh,066h,066h	; 8588
	defb 01eh,0bbh,0b6h,066h	; 858c
	defb 066h,088h,0b6h,066h	; 8590
	defb 066h,087h,0b6h,066h	; 8594
	defb 06eh,087h,0bbh,066h	; 8598
	defb 066h,087h,0b1h,016h	; 859c
	defb 066h,06ch,0c6h,0cch	; 85a0
	defb 066h,066h,0bch,0bch	; 85a4
	defb 066h,06ch,0bbh,0bbh	; 85a8
	defb 066h,0e6h,061h,011h	; 85ac
	defb 066h,088h,061h,011h	; 85b0
	defb 066h,087h,0b1h,01dh	; 85b4
	defb 0e8h,077h,0b1h,0cbh	; 85b8
	defb 066h,07bh,0b1h,0dch	; 85bc
	defb 016h,06bh,01ch,0cch	; 85c0
	defb 011h,0deh,0edh,0ddh	; 85c4
	defb 011h,01ch,0cch,0cbh	; 85c8
	defb 0c1h,01dh,0ddh,0dch	; 85cc
	defb 0e1h,011h,0dch,0cch	; 85d0
	defb 01eh,0c1h,0edh,0ddh	; 85d4
	defb 0cch,011h,0cch,0cbh	; 85d8
	defb 0d1h,01dh,0ddh,0dch	; 85dc
	defb 0c6h,0bbh,01ch,0cch	; 85e0
	defb 0deh,01ch,0edh,0ddh	; 85e4
	defb 0dch,0cch,0cch,0cbh	; 85e8
	defb 0edh,0ddh,0ddh,0dch	; 85ec
	defb 0cch,0cbh,0dch,0cch	; 85f0
	defb 0ddh,0dch,0edh,0ddh	; 85f4
	defb 0dch,0cch,0cch,0cbh	; 85f8
	defb 0edh,0ddh,0ddh,0dch	; 85fc
	defb 0cch,0cch,0cch,0cch	; 8600
	defb 0dch,0ceh,0edh,0ddh	; 8604
	defb 0ceh,0deh,0dch,0cch	; 8608
	defb 0deh,0cch,0ceh,0deh	; 860c
	defb 0cch,0edh,0edh,0eeh	; 8610
	defb 0edh,0ebh,0cch,0cch	; 8614
	defb 0cbh,0cbh,0cbh,0cch	; 8618
	defb 066h,066h,066h,06bh	; 861c
	defb 0cch,0cbh,0dch,0cch	; 8620
	defb 0cch,0cch,0edh,0ddh	; 8624
	defb 0eeh,0eeh,0cch,0cbh	; 8628
	defb 0deh,0deh,0ech,0cch	; 862c
	defb 0cch,0cch,0ceh,0ddh	; 8630
	defb 0edh,0edh,0edh,0eeh	; 8634
	defb 0bch,0bch,0cch,0cch	; 8638
	defb 0cch,0cbh,0ceh,0deh	; 863c
	defb 066h,066h,066h,066h	; 8640
	defb 066h,066h,066h,066h	; 8644
	defb 066h,066h,066h,066h	; 8648
	defb 066h,066h,066h,066h	; 864c
	defb 066h,066h,066h,066h	; 8650
	defb 066h,066h,066h,066h	; 8654
	defb 066h,066h,066h,066h	; 8658
	defb 0ech,0ech,066h,066h	; 865c
	defb 066h,066h,06bh,0cch	; 8660
	defb 066h,066h,066h,066h	; 8664
	defb 066h,066h,066h,066h	; 8668
	defb 066h,066h,066h,066h	; 866c
	defb 066h,066h,066h,066h	; 8670
	defb 066h,066h,066h,066h	; 8674
	defb 066h,066h,066h,066h	; 8678
	defb 066h,066h,066h,066h	; 867c
	defb 0cch,0cbh,0dch,0cch	; 8680
	defb 0ddh,0dch,0edh,0ddh	; 8684
	defb 0dch,0cch,0cch,0cbh	; 8688
	defb 0edh,0ddh,0ddh,0dch	; 868c
	defb 0eeh,01bh,0dch,0cch	; 8690
	defb 0eeh,0eeh,0eeh,0ddh	; 8694
	defb 0cch,0cch,0cch,0cch	; 8698
	defb 0edh,0edh,0eeh,0e1h	; 869c
	defb 0cch,0cbh,0dch,0cch	; 86a0
	defb 0ddh,0dch,0edh,0ddh	; 86a4
	defb 0dch,0cch,0cch,0cbh	; 86a8
	defb 0edh,0ddh,0ddh,0dch	; 86ac
	defb 0cch,0cbh,0dch,0cch	; 86b0
	defb 0ddh,0dch,0edh,0ddh	; 86b4
	defb 0dch,0cch,0cch,0cbh	; 86b8
	defb 0edh,0ddh,0ddh,0dch	; 86bc
	defb 0bch,0cch,0ceh,0deh	; 86c0
	defb 06ch,0beh,0ech,0cch	; 86c4
	defb 066h,066h,0bbh,0cdh	; 86c8
	defb 066h,066h,066h,0ech	; 86cc
	defb 066h,066h,066h,06eh	; 86d0
	defb 066h,066h,066h,066h	; 86d4
	defb 066h,066h,066h,066h	; 86d8
	defb 066h,066h,066h,066h	; 86dc
	defb 0eeh,01bh,0dch,0cch	; 86e0
	defb 0cch,0cch,0cdh,0ddh	; 86e4
	defb 0edh,0eeh,0cch,0cbh	; 86e8
	defb 0cch,0ceh,0e1h,0dch	; 86ec
	defb 0deh,0ech,0cch,0cch	; 86f0
	defb 011h,011h,011h,011h	; 86f4
	defb 061h,011h,011h,0cbh	; 86f8
	defb 066h,011h,01dh,0dch	; 86fc
	defb 0ech,0ech,0ech,0ech	; 8700
	defb 0bch,0bch,0ech,0ech	; 8704
	defb 0bbh,0cch,0bch,0c6h	; 8708
	defb 011h,01bh,0cch,066h	; 870c
	defb 0cch,0c1h,011h,0e8h	; 8710
	defb 0ddh,0dch,0edh,087h	; 8714
	defb 0dch,0cch,0cch,087h	; 8718
	defb 0edh,0ddh,0deh,0d7h	; 871c
	defb 066h,0cch,066h,066h	; 8720
	defb 0e6h,0c6h,066h,066h	; 8724
	defb 06bh,066h,066h,066h	; 8728
	defb 06bh,0b6h,066h,0e6h	; 872c
	defb 0bbh,0b6h,066h,088h	; 8730
	defb 077h,0b6h,068h,087h	; 8734
	defb 077h,0bbh,0e8h,077h	; 8738
	defb 077h,0bbh,068h,087h	; 873c
	defb 0cch,0cbh,0dch,068h	; 8740
	defb 0ddh,0dch,0edh,0d7h	; 8744
	defb 0dch,0cch,0cch,0ceh	; 8748
	defb 0edh,0ddh,0ddh,0dch	; 874c
	defb 0cch,0cbh,0dch,0cch	; 8750
	defb 0ddh,0dch,0edh,0ddh	; 8754
	defb 0dch,0cch,0cch,0cbh	; 8758
	defb 0edh,0ddh,0ddh,0dch	; 875c
	defb 07bh,0bbh,01bh,07bh	; 8760
	defb 0bbh,011h,0eeh,0b1h	; 8764
	defb 0d6h,06ch,0cch,0cbh	; 8768
	defb 0e6h,061h,0ddh,0dch	; 876c
	defb 0cch,066h,01ch,0cch	; 8770
	defb 0ddh,066h,066h,066h	; 8774
	defb 0dch,0ceh,0c6h,066h	; 8778
	defb 0edh,0ddh,0deh,0ceh	; 877c
	defb 06ch,066h,066h,066h	; 8780
	defb 0c6h,06ch,066h,066h	; 8784
	defb 06ch,0c6h,0c6h,066h	; 8788
	defb 06ch,0c6h,066h,066h	; 878c
	defb 076h,0bch,0c6h,066h	; 8790
	defb 07bh,0bbh,0e6h,066h	; 8794
	defb 077h,0bbh,0cch,066h	; 8798
	defb 07bh,0b1h,0beh,066h	; 879c
	defb 066h,061h,01ch,0cch	; 87a0
	defb 066h,061h,011h,0ddh	; 87a4
	defb 066h,06dh,011h,0cbh	; 87a8
	defb 066h,066h,011h,0dch	; 87ac
	defb 066h,066h,011h,01ch	; 87b0
	defb 066h,066h,0d1h,01dh	; 87b4
	defb 066h,066h,061h,01bh	; 87b8
	defb 066h,066h,061h,01ch	; 87bc
	defb 0b1h,011h,0c6h,066h	; 87c0
	defb 01dh,0dch,0d6h,066h	; 87c4
	defb 0dch,0cch,066h,066h	; 87c8
	defb 0edh,0d6h,066h,066h	; 87cc
	defb 0c6h,066h,066h,066h	; 87d0
	defb 066h,066h,066h,06ch	; 87d4
	defb 066h,066h,0cch,0b1h	; 87d8
	defb 0ceh,0cch,0ddh,0dch	; 87dc
	defb 066h,066h,061h,0cch	; 87e0
	defb 066h,066h,011h,0ddh	; 87e4
	defb 066h,06dh,01ch,0cbh	; 87e8
	defb 066h,061h,0ddh,0dch	; 87ec
	defb 066h,01bh,0dch,0cch	; 87f0
	defb 0b1h,0dch,0edh,0ddh	; 87f4
	defb 0dch,0cch,0cch,0cbh	; 87f8
	defb 0edh,0ddh,0ddh,0dch	; 87fc
	defb 0cfh,0ffh,0ffh,0ffh	; 8800
	defb 0cch,0ffh,0ffh,0ffh	; 8804
	defb 0cbh,0ceh,0eeh,0eeh	; 8808
	defb 00bh,0ceh,0eeh,0eeh	; 880c
	defb 0c0h,0cch,0eeh,0eeh	; 8810
	defb 0cbh,0cch,0eeh,0eeh	; 8814
	defb 0cbh,0bbh,0bch,0cch	; 8818
	defb 00bh,0cch,0ceh,0dch	; 881c
	defb 0ffh,0ffh,0ffh,0feh	; 8820
	defb 0ffh,0ffh,0ffh,0edh	; 8824
	defb 0eeh,0eeh,0eeh,0dch	; 8828
	defb 0eeh,0eeh,0eeh,0ech	; 882c
	defb 0eeh,0eeh,0eeh,0ech	; 8830
	defb 0eeh,0eeh,0eeh,0cch	; 8834
	defb 0cch,0cch,0cch,0cbh	; 8838
	defb 0feh,0eeh,0eeh,0eeh	; 883c
	defb 0c0h,0bbh,0bbh,0cbh	; 8840
	defb 0cbh,0bbh,0bbh,0dbh	; 8844
	defb 0cbh,0bbh,0bbh,0bbh	; 8848
	defb 00bh,000h,000h,00bh	; 884c
	defb 0c0h,0bbh,0bbh,0bbh	; 8850
	defb 0cbh,0bbh,0bbh,0bbh	; 8854
	defb 0cbh,0bbh,0bbh,0bbh	; 8858
	defb 000h,000h,000h,000h	; 885c
	defb 0eeh,0ddh,0ddh,0ddh	; 8860
	defb 0edh,0ddh,0ddh,0ddh	; 8864
	defb 0ech,0ddh,0ddh,0ddh	; 8868
	defb 0dbh,0bbh,0bbh,0bbh	; 886c
	defb 0ddh,0ddh,0ddh,0dbh	; 8870
	defb 0cch,0cch,0cch,0bbh	; 8874
	defb 0bch,0cch,0cch,0cbh	; 8878
	defb 000h,000h,000h,000h	; 887c
	defb 0ffh,0ffh,0ffh,0ffh	; 8880
	defb 0ffh,0ffh,0ffh,0ffh	; 8884
	defb 0feh,0eeh,0eeh,0eeh	; 8888
	defb 0feh,0eeh,0eeh,0eeh	; 888c
	defb 0feh,0eeh,0eeh,0eeh	; 8890
	defb 0fdh,0eeh,0eeh,0eeh	; 8894
	defb 0dch,0cch,0cch,0cch	; 8898
	defb 0eeh,0eeh,0eeh,0dch	; 889c
	defb 0ffh,0ffh,0ffh,0edh	; 88a0
	defb 0ffh,0ffh,0ffh,0deh	; 88a4
	defb 0eeh,0eeh,0eeh,0deh	; 88a8
	defb 0eeh,0eeh,0eeh,0dch	; 88ac
	defb 0eeh,0eeh,0eeh,0beh	; 88b0
	defb 0eeh,0eeh,0eeh,0deh	; 88b4
	defb 0cch,0cch,0cch,0deh	; 88b8
	defb 0feh,0eeh,0eeh,0dch	; 88bc
	defb 0ddh,0ddh,0ddh,0cbh	; 88c0
	defb 0ddh,0ddh,0ddh,0dbh	; 88c4
	defb 0ddh,0ddh,0ddh,0dbh	; 88c8
	defb 0bbh,0bbh,0bbh,0bbh	; 88cc
	defb 0ddh,0ddh,0ddh,0ddh	; 88d0
	defb 0ddh,0cch,0cch,0cch	; 88d4
	defb 0dbh,0cch,0cch,0cch	; 88d8
	defb 000h,000h,000h,000h	; 88dc
	defb 0eeh,0ddh,0ddh,0beh	; 88e0
	defb 0edh,0ddh,0ddh,0deh	; 88e4
	defb 0ech,0ddh,0ddh,0deh	; 88e8
	defb 0dbh,0bbh,0bbh,0dch	; 88ec
	defb 0ddh,0ddh,0ddh,0beh	; 88f0
	defb 0cch,0cch,0cch,0deh	; 88f4
	defb 0cch,0cch,0cch,0deh	; 88f8
	defb 000h,000h,000h,00bh	; 88fc
	defb 0cch,0cbh,0dch,0cch	; 8900
	defb 0ddh,0dch,0edh,0ddh	; 8904
	defb 0dch,0cch,0cch,0cbh	; 8908
	defb 0edh,0ddh,0ddh,0dch	; 890c
	defb 0cch,0cbh,0dch,0cch	; 8910
	defb 0ddh,0dch,0edh,0ddh	; 8914
	defb 0dch,0cch,0cch,0cbh	; 8918
	defb 0edh,0ddh,0ddh,0dch	; 891c
	defb 0cch,0cbh,0dch,0cch	; 8920
	defb 0ddh,0dch,0edh,0ddh	; 8924
	defb 0dch,0cch,0cch,0cbh	; 8928
	defb 0edh,0ddh,0ddh,0dch	; 892c
	defb 0cch,0cbh,0dch,0cch	; 8930
	defb 0ddh,0dch,0edh,0ddh	; 8934
	defb 0dch,0cch,0cch,0cbh	; 8938
	defb 0edh,0ddh,0ddh,0dch	; 893c
	defb 0cch,0cbh,0dch,0cch	; 8940
	defb 0ddh,0dch,0edh,0ddh	; 8944
	defb 0dch,0cch,0cch,0cbh	; 8948
	defb 0edh,0ddh,0ddh,0dch	; 894c
	defb 0cch,0cbh,0dch,0cch	; 8950
	defb 0ddh,0dch,0edh,0ddh	; 8954
	defb 0dch,0cch,0cch,0cbh	; 8958
	defb 0edh,0ddh,0ddh,0dch	; 895c
	defb 0cch,0cbh,0dch,0cch	; 8960
	defb 0ddh,0dch,0edh,0ddh	; 8964
	defb 0dch,0cch,0cch,0cbh	; 8968
	defb 0edh,0ddh,0ddh,0dch	; 896c
	defb 0cch,0cbh,0dch,0cch	; 8970
	defb 0ddh,0dch,0edh,0ddh	; 8974
	defb 0dch,0cch,0cch,0cbh	; 8978
	defb 0edh,0ddh,0ddh,0dch	; 897c
	defb 0cch,0cbh,0dch,0cch	; 8980
	defb 0ddh,0dch,0edh,0ddh	; 8984
	defb 0dch,0cch,0cch,0cbh	; 8988
	defb 0edh,0ddh,0ddh,0dch	; 898c
	defb 0cch,0cbh,0dch,0cch	; 8990
	defb 0ddh,0dch,0edh,0ddh	; 8994
	defb 0dch,0cch,0cch,0cbh	; 8998
	defb 0edh,0ddh,0ddh,0dch	; 899c
	defb 0cch,0cbh,0dch,0cch	; 89a0
	defb 0ddh,0dch,0edh,0ddh	; 89a4
	defb 0dch,0cch,0cch,0cbh	; 89a8
	defb 0edh,0ddh,0ddh,0dch	; 89ac
	defb 0cch,0cbh,0dch,0cch	; 89b0
	defb 0ddh,0dch,0edh,0ddh	; 89b4
	defb 0dch,0cch,0cch,0cbh	; 89b8
	defb 0edh,0ddh,0ddh,0dch	; 89bc
	defb 0cch,0cbh,0dch,0cch	; 89c0
	defb 0ddh,0dch,0edh,0ddh	; 89c4
	defb 0dch,0cch,0cch,0cbh	; 89c8
	defb 0edh,0ddh,0ddh,0dch	; 89cc
	defb 0cch,0cbh,0dch,0cch	; 89d0
	defb 0ddh,0dch,0edh,0ddh	; 89d4
	defb 0dch,0cch,0cch,0cbh	; 89d8
	defb 0edh,0ddh,0ddh,0dch	; 89dc
	defb 0cch,0cbh,0dch,0cch	; 89e0
	defb 0ddh,0dch,0edh,0ddh	; 89e4
	defb 0dch,0cch,0cch,0cbh	; 89e8
	defb 0edh,0ddh,0ddh,0dch	; 89ec
	defb 0cch,0cbh,0dch,0cch	; 89f0
	defb 0ddh,0dch,0edh,0ddh	; 89f4
	defb 0dch,0cch,0cch,0cbh	; 89f8
	defb 0edh,0ddh,0ddh,0dch	; 89fc
	defb 0ddh,0ddh,0ddh,0ddh	; 8a00
	defb 0ddh,0ddh,0ddh,0ddh	; 8a04
	defb 0ddh,055h,05dh,0d5h	; 8a08
	defb 0bbh,05bh,0b5h,0b5h	; 8a0c
	defb 0ddh,05bh,0d5h,0d5h	; 8a10
	defb 0cch,050h,0d5h,0c5h	; 8a14
	defb 0cch,055h,05ch,0c5h	; 8a18
	defb 0cch,0b0h,0dch,0cch	; 8a1c
	defb 0ddh,0cbh,0edh,0ddh	; 8a20
	defb 0ddh,0cbh,0edh,0ddh	; 8a24
	defb 055h,0cbh,05dh,05dh	; 8a28
	defb 0bbh,05bh,05bh,055h	; 8a2c
	defb 055h,0ddh,05dh,05dh	; 8a30
	defb 0cch,05ch,05ch,05ch	; 8a34
	defb 0cch,05ch,05ch,05ch	; 8a38
	defb 0cch,0cch,0cch,0cch	; 8a3c
	defb 0cch,0b0h,0dch,0c5h	; 8a40
	defb 0cbh,0b0h,0cch,0c5h	; 8a44
	defb 000h,000h,000h,005h	; 8a48
	defb 0cch,0cch,0cch,0c5h	; 8a4c
	defb 0bbh,0bbh,0bbh,0b5h	; 8a50
	defb 0bbh,0bbh,0bbh,0bbh	; 8a54
	defb 0bbh,0bbh,0bbh,0bbh	; 8a58
	defb 000h,000h,000h,000h	; 8a5c
	defb 0cch,0c5h,0c5h,055h	; 8a60
	defb 05ch,055h,0c5h,0cch	; 8a64
	defb 005h,005h,005h,055h	; 8a68
	defb 0cch,0b5h,0c5h,0cch	; 8a6c
	defb 0bbh,0b5h,0c5h,055h	; 8a70
	defb 0bbh,000h,0cbh,0bbh	; 8a74
	defb 0b0h,000h,0bbh,0bbh	; 8a78
	defb 000h,000h,000h,000h	; 8a7c
	defb 0ddh,0ddh,0ddh,0ddh	; 8a80
	defb 0ddh,0ddh,0ddh,0ddh	; 8a84
	defb 0d5h,0d5h,0ddh,05dh	; 8a88
	defb 0b5h,0b5h,0b5h,0bbh	; 8a8c
	defb 055h,0c5h,05dh,0ddh	; 8a90
	defb 0c5h,0c5h,0d5h,0cch	; 8a94
	defb 0c5h,0b5h,0dch,05ch	; 8a98
	defb 0cch,0b0h,0dch,0cch	; 8a9c
	defb 0ddh,0cbh,0edh,0ddh	; 8aa0
	defb 0ddh,0cbh,0edh,0ddh	; 8aa4
	defb 0dch,0cbh,0ddh,0ddh	; 8aa8
	defb 0bbh,0bbh,0bbh,0bbh	; 8aac
	defb 0ddh,0ddh,0ddh,0ddh	; 8ab0
	defb 0cch,0cch,0cch,0cch	; 8ab4
	defb 0cch,0cch,0cch,0cch	; 8ab8
	defb 0cch,0cch,0cch,0cch	; 8abc
	defb 05ch,055h,0dch,0cch	; 8ac0
	defb 0cbh,055h,0cch,0cch	; 8ac4
	defb 000h,050h,000h,000h	; 8ac8
	defb 0cch,0cch,0cch,0cch	; 8acc
	defb 05bh,05bh,0bbh,0bbh	; 8ad0
	defb 0bbh,0bbh,0bbh,0bbh	; 8ad4
	defb 0bbh,0bbh,0bbh,0bbh	; 8ad8
	defb 000h,000h,000h,000h	; 8adc
	defb 0cch,0cch,0cch,0cch	; 8ae0
	defb 0cch,0cch,0cch,0cch	; 8ae4
	defb 000h,000h,000h,000h	; 8ae8
	defb 0cch,0b0h,0cch,0cch	; 8aec
	defb 0bbh,0b0h,0cch,0bbh	; 8af0
	defb 0bbh,000h,0cbh,0bbh	; 8af4
	defb 0b0h,000h,0bbh,0bbh	; 8af8
	defb 000h,000h,000h,000h	; 8afc
	defb 0cch,0cbh,0dch,0cch	; 8b00
	defb 0ddh,0dch,0edh,0ddh	; 8b04
	defb 0dch,0cch,0cch,0cbh	; 8b08
	defb 0edh,0ddh,0ddh,0dch	; 8b0c
	defb 0cch,0cbh,0dch,0cch	; 8b10
	defb 0ddh,0dch,0edh,0d3h	; 8b14
	defb 0dch,0cch,0cch,0c3h	; 8b18
	defb 0edh,0ddh,0ddh,0d3h	; 8b1c
	defb 0cch,0cbh,0dch,0c7h	; 8b20
	defb 0ddh,0dch,0edh,0f8h	; 8b24
	defb 0dch,0cch,0cch,0efh	; 8b28
	defb 0edh,0ddh,0ddh,0e8h	; 8b2c
	defb 0cch,0cbh,0dch,0ech	; 8b30
	defb 033h,033h,033h,0e3h	; 8b34
	defb 03ch,0cch,0c3h,0ebh	; 8b38
	defb 033h,033h,033h,033h	; 8b3c
	defb 0cch,0cbh,0dch,0c3h	; 8b40
	defb 0ddh,0dch,0edh,0d3h	; 8b44
	defb 0dch,0cch,0cch,0c3h	; 8b48
	defb 0edh,0ddh,0ddh,0d3h	; 8b4c
	defb 0cch,0cbh,0dch,0c3h	; 8b50
	defb 0ddh,0dch,0edh,0d3h	; 8b54
	defb 0dch,0cch,0cch,0c3h	; 8b58
	defb 0edh,0ddh,0ddh,0d3h	; 8b5c
	defb 0cch,0cbh,0dch,0e8h	; 8b60
	defb 0ddh,0dch,0edh,0e8h	; 8b64
	defb 0dch,0c1h,011h,0e8h	; 8b68
	defb 0edh,011h,011h,0e8h	; 8b6c
	defb 0c1h,01bh,0dch,0e8h	; 8b70
	defb 033h,033h,033h,0d8h	; 8b74
	defb 033h,033h,033h,03dh	; 8b78
	defb 033h,033h,033h,033h	; 8b7c
	defb 07ch,0cbh,0dch,0cch	; 8b80
	defb 08dh,0dch,0edh,0ddh	; 8b84
	defb 0ech,0cch,0cch,0cbh	; 8b88
	defb 08ch,0ddh,0ddh,0dch	; 8b8c
	defb 0cch,0cbh,0dch,0cch	; 8b90
	defb 03ch,033h,033h,033h	; 8b94
	defb 0dch,03ch,0cch,0c3h	; 8b98
	defb 033h,033h,033h,033h	; 8b9c
	defb 0cch,0cbh,0dch,0cch	; 8ba0
	defb 0ddh,0dch,0edh,0ddh	; 8ba4
	defb 0dch,0cch,0cch,0cbh	; 8ba8
	defb 0edh,0ddh,0ddh,0dch	; 8bac
	defb 0cch,0cbh,0dch,0cch	; 8bb0
	defb 03dh,0dch,0edh,0ddh	; 8bb4
	defb 03ch,0cch,0cch,0cbh	; 8bb8
	defb 03dh,0ddh,0ddh,0dch	; 8bbc
	defb 08ch,0cbh,0dch,0cch	; 8bc0
	defb 08ch,0dch,0edh,011h	; 8bc4
	defb 08ch,011h,011h,011h	; 8bc8
	defb 08ch,011h,011h,011h	; 8bcc
	defb 08ch,0c1h,01ch,0cch	; 8bd0
	defb 08ch,033h,033h,033h	; 8bd4
	defb 0c3h,033h,033h,033h	; 8bd8
	defb 033h,033h,033h,033h	; 8bdc
	defb 03ch,0cbh,0dch,0cch	; 8be0
	defb 03dh,0dch,0edh,0ddh	; 8be4
	defb 031h,011h,01ch,0cbh	; 8be8
	defb 031h,011h,01dh,0dch	; 8bec
	defb 03ch,011h,0dch,0cch	; 8bf0
	defb 031h,01ch,0edh,0ddh	; 8bf4
	defb 031h,0cch,0cch,0cbh	; 8bf8
	defb 03dh,0ddh,0ddh,0dch	; 8bfc
	defb 0cch,0cbh,0dch,0cch	; 8c00
	defb 0ddh,0dch,0edh,0ddh	; 8c04
	defb 0dch,0cch,0cch,0cbh	; 8c08
	defb 0edh,0ddh,0ddh,0dch	; 8c0c
	defb 0cch,0cbh,0dch,0cch	; 8c10
	defb 0ddh,0dch,0edh,0ddh	; 8c14
	defb 0dch,0cch,0cch,0cbh	; 8c18
	defb 0edh,0ddh,0ddh,0dch	; 8c1c
	defb 0cch,0cbh,0dch,0cch	; 8c20
	defb 0ddh,0dch,0edh,0ddh	; 8c24
	defb 0dch,0cch,0cch,0cbh	; 8c28
	defb 0edh,0ddh,0ddh,0dch	; 8c2c
	defb 0cch,0cbh,0dch,0cch	; 8c30
	defb 0ddh,0dch,0edh,0ddh	; 8c34
	defb 0dch,0cch,0cch,0cbh	; 8c38
	defb 0edh,0ddh,0ddh,0dch	; 8c3c
	defb 0cch,0cbh,0dch,0cch	; 8c40
	defb 0ddh,0dch,0edh,0ddh	; 8c44
	defb 0dch,0cch,0cch,0cbh	; 8c48
	defb 0edh,0ddh,0ddh,0dch	; 8c4c
	defb 0cch,0cbh,0dch,0cch	; 8c50
	defb 0ddh,0dch,0edh,0ddh	; 8c54
	defb 0dch,0cch,0cch,0cbh	; 8c58
	defb 0edh,0ddh,0ddh,0dch	; 8c5c
	defb 0cch,0cbh,0dch,0cch	; 8c60
	defb 0ddh,0dch,0edh,0ddh	; 8c64
	defb 0dch,0cch,0cch,0cbh	; 8c68
	defb 0edh,0ddh,0ddh,0dch	; 8c6c
	defb 0cch,0cbh,0dch,0cch	; 8c70
	defb 0ddh,0dch,0edh,0ddh	; 8c74
	defb 0dch,0cch,0cch,0cbh	; 8c78
	defb 0edh,0ddh,0ddh,0dch	; 8c7c
	defb 0cch,0cbh,0dch,0cch	; 8c80
	defb 0ddh,0dch,0edh,0ddh	; 8c84
	defb 0dch,0cch,0cch,0cbh	; 8c88
	defb 0edh,0ddh,0ddh,0dch	; 8c8c
	defb 0cch,0cbh,0dch,0cch	; 8c90
	defb 0ddh,0dch,0edh,0ddh	; 8c94
	defb 0dch,0cch,0cch,0cbh	; 8c98
	defb 0edh,0ddh,0ddh,0dch	; 8c9c
	defb 0cch,0cbh,0dch,0cch	; 8ca0
	defb 0ddh,0dch,0edh,0ddh	; 8ca4
	defb 0dch,0cch,0cch,0cbh	; 8ca8
	defb 0edh,0ddh,0ddh,0dch	; 8cac
	defb 0cch,0cbh,0dch,0cch	; 8cb0
	defb 0ddh,0dch,0edh,0ddh	; 8cb4
	defb 0dch,0cch,0cch,0cbh	; 8cb8
	defb 0edh,0ddh,0ddh,0dch	; 8cbc
	defb 0cch,0cbh,0dch,0cch	; 8cc0
	defb 0ddh,0dch,0edh,0ddh	; 8cc4
	defb 0dch,0cch,0cch,0cbh	; 8cc8
	defb 0edh,0ddh,0ddh,0dch	; 8ccc
	defb 0cch,0cbh,0dch,0cch	; 8cd0
	defb 0ddh,0dch,0edh,0ddh	; 8cd4
	defb 0dch,0cch,0cch,0cbh	; 8cd8
	defb 0edh,0ddh,0ddh,0dch	; 8cdc
	defb 0cch,0cbh,0dch,0cch	; 8ce0
	defb 0ddh,0dch,0edh,0ddh	; 8ce4
	defb 0dch,0cch,0cch,0cbh	; 8ce8
	defb 0edh,0ddh,0ddh,0dch	; 8cec
	defb 0cch,0cbh,0dch,0cch	; 8cf0
	defb 0ddh,0dch,0edh,0ddh	; 8cf4
	defb 0dch,0cch,0cch,0cbh	; 8cf8
	defb 0edh,0ddh,0ddh,0dch	; 8cfc
	defb 0cch,0cbh,0dch,0cch	; 8d00
	defb 0ddh,0dch,0edh,0ddh	; 8d04
	defb 0dch,0cch,0cch,0cbh	; 8d08
	defb 0edh,0ddh,0ddh,0dch	; 8d0c
	defb 0cch,0cbh,0dch,0cch	; 8d10
	defb 0ddh,0dch,0edh,0ddh	; 8d14
	defb 0dch,0cch,0cch,0cbh	; 8d18
	defb 0edh,0ddh,0ddh,0dch	; 8d1c
	defb 0cch,0cbh,0dch,0cch	; 8d20
	defb 0ddh,0dch,0edh,0ddh	; 8d24
	defb 0dch,0cch,0cch,0cbh	; 8d28
	defb 0edh,0ddh,0ddh,0dch	; 8d2c
	defb 0cch,0cbh,0dch,0cch	; 8d30
	defb 0ddh,0dch,0edh,0ddh	; 8d34
	defb 0dch,0cch,0cch,0cbh	; 8d38
	defb 0edh,0ddh,0ddh,0dch	; 8d3c
	defb 0cch,0cbh,0dch,0cch	; 8d40
	defb 0ddh,0dch,0edh,0ddh	; 8d44
	defb 0dch,0cch,0cch,0cbh	; 8d48
	defb 0edh,0ddh,0ddh,0dch	; 8d4c
	defb 0cch,0cbh,0dch,0cch	; 8d50
	defb 0ddh,0dch,0edh,0ddh	; 8d54
	defb 0dch,0cch,0cch,0cbh	; 8d58
	defb 0edh,0ddh,0ddh,0dch	; 8d5c
	defb 0cch,0cbh,0dch,0cch	; 8d60
	defb 0ddh,0dch,0edh,0ddh	; 8d64
	defb 0ffh,0eeh,0eeh,0cbh	; 8d68
	defb 0efh,0ffh,0ffh,0eeh	; 8d6c
	defb 0cch,0cbh,0ffh,0ffh	; 8d70
	defb 0ddh,0dch,0edh,0ddh	; 8d74
	defb 0dch,0cch,0cch,0cbh	; 8d78
	defb 0edh,0ddh,0ddh,0dch	; 8d7c
	defb 0cch,0cbh,0dch,0cch	; 8d80
	defb 0ddh,0dch,0edh,0ddh	; 8d84
	defb 0dch,0cch,0cch,0cbh	; 8d88
	defb 0edh,0ddh,0ddh,0dch	; 8d8c
	defb 0cch,0cbh,0dch,0cch	; 8d90
	defb 0ddh,0dch,0edh,0ddh	; 8d94
	defb 0dch,0cch,0cch,0cbh	; 8d98
	defb 0edh,0ddh,0ddh,0dch	; 8d9c
	defb 0cch,0cbh,0dch,0cch	; 8da0
	defb 0ddh,0dch,0edh,0ddh	; 8da4
	defb 0dch,0cch,0cch,0cbh	; 8da8
	defb 0edh,0ddh,0ddh,0dch	; 8dac
	defb 0cch,0cbh,0dch,0cch	; 8db0
	defb 0ddh,0dch,0edh,0ddh	; 8db4
	defb 0dch,0cch,0cch,0cbh	; 8db8
	defb 0edh,0ddh,0ddh,0dch	; 8dbc
	defb 0cch,0cbh,0dch,0cch	; 8dc0
	defb 0ddh,0dch,0edh,0ddh	; 8dc4
	defb 0dch,0cch,0cch,0cbh	; 8dc8
	defb 0edh,0ddh,0ddh,0dch	; 8dcc
	defb 0eeh,0cbh,0d5h,0cch	; 8dd0
	defb 0ffh,0eeh,05dh,0ddh	; 8dd4
	defb 0dch,055h,077h,075h	; 8dd8
	defb 0e5h,05dh,0ddh,055h	; 8ddc
	defb 0cch,0cbh,0dch,0cch	; 8de0
	defb 0ddh,0dch,0edh,0ddh	; 8de4
	defb 0dch,0cch,0cch,0cbh	; 8de8
	defb 0edh,0ddh,0ddh,0dch	; 8dec
	defb 0cch,0cbh,0dch,0cch	; 8df0
	defb 0ddh,0dch,0edh,0ddh	; 8df4
	defb 0dch,0cch,0cch,0cbh	; 8df8
	defb 0edh,0ddh,0ddh,0dch	; 8dfc
	defb 0cch,0cbh,0dch,0cch	; 8e00
	defb 0ddh,0dch,0edh,0ddh	; 8e04
	defb 0dch,0cch,0cch,0cbh	; 8e08
	defb 0edh,0ddh,0ddh,0dch	; 8e0c
	defb 0cch,0cbh,0dch,0cch	; 8e10
	defb 0ddh,0dch,0edh,0ddh	; 8e14
	defb 0dch,0cch,0cch,0cbh	; 8e18
	defb 0edh,0ddh,0ddh,0dch	; 8e1c
	defb 0cch,0cbh,0dch,0cch	; 8e20
	defb 0ddh,0dch,0edh,0ddh	; 8e24
	defb 0dch,0cch,0cch,0cbh	; 8e28
	defb 0edh,0ddh,0ddh,0dch	; 8e2c
	defb 0cch,0cbh,0dch,0cch	; 8e30
	defb 0ddh,0dch,0edh,0ddh	; 8e34
	defb 0dch,0cch,0cch,0cbh	; 8e38
	defb 0edh,0ddh,0ddh,0dch	; 8e3c
	defb 0cch,0cbh,0dch,0cch	; 8e40
	defb 0ddh,0dch,0edh,0ddh	; 8e44
	defb 0dch,0cch,0cch,0cbh	; 8e48
	defb 0edh,0ddh,0ddh,0dch	; 8e4c
	defb 0cch,0cbh,0dch,0cch	; 8e50
	defb 0ddh,0dch,0edh,0ddh	; 8e54
	defb 0dch,0cch,0cch,0cbh	; 8e58
	defb 0edh,0ddh,0ddh,0dch	; 8e5c
	defb 0cch,0cbh,0dch,0cch	; 8e60
	defb 0ddh,0dch,0edh,0ddh	; 8e64
	defb 0dch,0cch,0cch,0cbh	; 8e68
	defb 0edh,0ddh,0ddh,0dch	; 8e6c
	defb 0cch,0cbh,0dch,0cch	; 8e70
	defb 0ddh,0dch,0edh,0ddh	; 8e74
	defb 0dch,0cch,0cch,0cbh	; 8e78
	defb 0edh,0ddh,0ddh,0dch	; 8e7c
	defb 0cch,0cbh,0dch,0cch	; 8e80
	defb 0ddh,0dch,0edh,0ddh	; 8e84
	defb 0dch,0cch,0cch,0cbh	; 8e88
	defb 0edh,0ddh,0ddh,0dch	; 8e8c
	defb 0cch,0cbh,0dch,0cch	; 8e90
	defb 0ddh,0dch,0edh,0ddh	; 8e94
	defb 0dch,0cch,0cch,0cbh	; 8e98
	defb 0edh,0ddh,0ddh,0dch	; 8e9c
	defb 0cch,0cbh,0dch,0cch	; 8ea0
	defb 0ddh,0dch,0edh,0ddh	; 8ea4
	defb 0dch,0cch,0cch,0cbh	; 8ea8
	defb 0edh,0ddh,0ddh,0dch	; 8eac
	defb 0cch,0cbh,0dch,0cch	; 8eb0
	defb 0ddh,0dch,0edh,0ddh	; 8eb4
	defb 0dch,0cch,0cch,0cbh	; 8eb8
	defb 0edh,0ddh,0ddh,0dch	; 8ebc
	defb 0cch,0cbh,0dch,0cch	; 8ec0
	defb 0ddh,0dch,0edh,0ddh	; 8ec4
	defb 0dch,0cch,0cch,0cbh	; 8ec8
	defb 0edh,0ddh,0ddh,0dch	; 8ecc
	defb 0cch,0cbh,0dch,0cch	; 8ed0
	defb 0ddh,0dch,0edh,0ddh	; 8ed4
	defb 0dch,0cch,0cch,0cbh	; 8ed8
	defb 0edh,0ddh,0ddh,0dch	; 8edc
	defb 0cch,0cbh,0dch,0cch	; 8ee0
	defb 0ddh,0dch,0edh,0ddh	; 8ee4
	defb 0dch,0cch,0cch,0cbh	; 8ee8
	defb 0edh,0ddh,0ddh,0dch	; 8eec
	defb 0cch,0cbh,0dch,0cch	; 8ef0
	defb 0ddh,0dch,0edh,0ddh	; 8ef4
	defb 0dch,0cch,0cch,0cbh	; 8ef8
	defb 0edh,0ddh,0ddh,0dch	; 8efc
	defb 0cch,0cbh,0dch,0cch	; 8f00
	defb 0ddh,0dch,0edh,0ddh	; 8f04
	defb 0dch,0cch,0cch,0cbh	; 8f08
	defb 0edh,0ddh,0ddh,0dch	; 8f0c
	defb 0cch,0cbh,0dch,0cch	; 8f10
	defb 0ddh,0dch,0edh,0ddh	; 8f14
	defb 0dch,0cch,0cch,0cbh	; 8f18
	defb 0edh,0ddh,0ddh,0dch	; 8f1c
	defb 0cch,0cbh,0dch,0cch	; 8f20
	defb 0ddh,0dch,0edh,0ddh	; 8f24
	defb 0dch,0cch,0cch,0cbh	; 8f28
	defb 0edh,0ddh,0ddh,0dch	; 8f2c
	defb 0cch,0cbh,0dch,0cch	; 8f30
	defb 0ddh,055h,05dh,0ddh	; 8f34
	defb 0d5h,0feh,055h,0cbh	; 8f38
	defb 0edh,0e5h,055h,0e5h	; 8f3c
	defb 0cch,0cbh,0dch,0cch	; 8f40
	defb 0ddh,0dch,0edh,0ddh	; 8f44
	defb 0dch,0cch,0cch,0cbh	; 8f48
	defb 0edh,0ddh,0ddh,0dch	; 8f4c
	defb 0cch,0cbh,0dch,0cch	; 8f50
	defb 0ddh,0dch,0edh,0ddh	; 8f54
	defb 0dch,0cch,0cch,0cbh	; 8f58
	defb 0edh,0ddh,0ddh,0dch	; 8f5c
	defb 0cch,0cbh,0deh,058h	; 8f60
	defb 0ddh,0dch,0e8h,085h	; 8f64
	defb 0dch,0cch,077h,055h	; 8f68
	defb 0edh,0ddh,057h,077h	; 8f6c
	defb 0cch,0c5h,0efh,0e5h	; 8f70
	defb 0ddh,05eh,0feh,0e5h	; 8f74
	defb 0dch,0cfh,0e1h,055h	; 8f78
	defb 0edh,0ddh,0ddh,055h	; 8f7c
	defb 0cch,0cbh,0dch,0cch	; 8f80
	defb 0ddh,0dch,0edh,0ddh	; 8f84
	defb 0dch,0cch,0cch,0cbh	; 8f88
	defb 0edh,0ddh,0ddh,0dch	; 8f8c
	defb 0cch,0cbh,0dch,0cch	; 8f90
	defb 0ddh,0e5h,05dh,0ddh	; 8f94
	defb 0d8h,055h,05ch,0cbh	; 8f98
	defb 058h,0dch,0cdh,0dch	; 8f9c
	defb 0cch,0cbh,0dch,0cch	; 8fa0
	defb 0ddh,0dch,0edh,0ddh	; 8fa4
	defb 0dch,0cch,0cch,0cbh	; 8fa8
	defb 0edh,0ddh,0ddh,0dch	; 8fac
	defb 0cch,0cbh,0dch,0cch	; 8fb0
	defb 0ddh,0dch,0edh,0ddh	; 8fb4
	defb 0dch,0cch,0cch,0cbh	; 8fb8
	defb 0edh,0ddh,0ddh,0dch	; 8fbc
	defb 08dh,0dbh,0dch,0cch	; 8fc0
	defb 0bdh,0dch,0edh,0ddh	; 8fc4
	defb 0b7h,07ch,0c1h,011h	; 8fc8
	defb 077h,0d1h,011h,011h	; 8fcc
	defb 05ch,0ddh,011h,01ch	; 8fd0
	defb 05ch,0cdh,0d1h,0ddh	; 8fd4
	defb 051h,0cch,01ch,0cbh	; 8fd8
	defb 05dh,0ddh,0ddh,0dch	; 8fdc
	defb 0cch,0cbh,0dch,0cch	; 8fe0
	defb 0ddh,0dch,0edh,0ddh	; 8fe4
	defb 0dch,0cch,0cch,0cbh	; 8fe8
	defb 01dh,0ddh,0ddh,0dch	; 8fec
	defb 0cch,0cbh,0dch,0cch	; 8ff0
	defb 0ddh,0dch,0edh,0ddh	; 8ff4
	defb 0dch,0cch,0cch,0cbh	; 8ff8
	defb 0edh,0ddh,0ddh,0dch	; 8ffc
	defb 0cch,0cbh,0dch,0cch	; 9000
	defb 0ddh,0dch,0edh,0ddh	; 9004
	defb 0dch,0cch,0cch,0cbh	; 9008
	defb 0edh,0ddh,0ddh,0dch	; 900c
	defb 0cch,0cbh,0dch,0cch	; 9010
	defb 0ddh,0dch,0edh,0ddh	; 9014
	defb 0dch,0cch,0cch,0cbh	; 9018
	defb 0edh,0ddh,0ddh,0dch	; 901c
	defb 0cch,0cbh,0dch,0cch	; 9020
	defb 0ddh,0dch,0edh,0ddh	; 9024
	defb 0dch,0cch,0cch,0cbh	; 9028
	defb 0edh,0ddh,0ddh,0dch	; 902c
	defb 0cch,0cbh,0dch,0cch	; 9030
	defb 0ddh,0dch,0edh,0ddh	; 9034
	defb 0dch,0cch,0cch,0cbh	; 9038
	defb 0edh,0ddh,0ddh,0dch	; 903c
	defb 0cch,0cbh,0dch,0cch	; 9040
	defb 0ddh,0dch,0edh,0ddh	; 9044
	defb 0dch,0cch,0cch,0cbh	; 9048
	defb 0edh,0ddh,0ddh,0dch	; 904c
	defb 0cch,0cbh,0dch,0cch	; 9050
	defb 0ddh,0dch,0edh,0ddh	; 9054
	defb 0dch,0cch,0cch,0cbh	; 9058
	defb 0edh,0ddh,0ddh,0dch	; 905c
	defb 0cch,0cbh,0dch,0cch	; 9060
	defb 0ddh,0dch,0edh,0ddh	; 9064
	defb 0dch,0cch,0cch,0cbh	; 9068
	defb 0edh,0ddh,0ddh,0dch	; 906c
	defb 0cch,0cbh,0dch,0cch	; 9070
	defb 0ddh,0dch,0edh,0ddh	; 9074
	defb 0dch,0cch,0cch,0cbh	; 9078
	defb 0edh,0ddh,0ddh,0dch	; 907c
	defb 0cch,0cbh,0dch,0cch	; 9080
	defb 0ddh,0dch,0edh,0ddh	; 9084
	defb 0dch,0cch,0cch,0cbh	; 9088
	defb 0edh,0ddh,0ddh,0dch	; 908c
	defb 0cch,0cbh,0dch,0cch	; 9090
	defb 0ddh,0dch,0edh,0ddh	; 9094
	defb 0dch,0cch,0cch,0cbh	; 9098
	defb 0edh,0ddh,0ddh,0dch	; 909c
	defb 0cch,0cbh,0dch,0cch	; 90a0
	defb 0ddh,0dch,0edh,0ddh	; 90a4
	defb 0dch,0cch,0cch,0cbh	; 90a8
	defb 0edh,0ddh,0ddh,0dch	; 90ac
	defb 0cch,0cbh,0dch,0cch	; 90b0
	defb 0ddh,0dch,0edh,0ddh	; 90b4
	defb 0dch,0cch,0cch,0cbh	; 90b8
	defb 0edh,0ddh,0ddh,0dch	; 90bc
	defb 0cch,0cbh,0dch,0cch	; 90c0
	defb 0ddh,0dch,0edh,0ddh	; 90c4
	defb 0dch,0cch,0cch,0cbh	; 90c8
	defb 0edh,0ddh,0ddh,0dch	; 90cc
	defb 0cch,0cbh,0dch,0cch	; 90d0
	defb 0ddh,0dch,0edh,0ddh	; 90d4
	defb 0dch,0cch,0cch,0cbh	; 90d8
	defb 0edh,0ddh,0ddh,0dch	; 90dc
	defb 0cch,0cbh,0dch,0cch	; 90e0
	defb 0ddh,0dch,0edh,0ddh	; 90e4
	defb 0dch,0cch,0cch,0cbh	; 90e8
	defb 0edh,0ddh,0ddh,0dch	; 90ec
	defb 0cch,0cbh,0dch,0cch	; 90f0
	defb 0ddh,0dch,0edh,0ddh	; 90f4
	defb 0dch,0cch,0cch,0cbh	; 90f8
	defb 0edh,0ddh,0ddh,0dch	; 90fc
	defb 0cch,0cbh,0dch,0cch	; 9100
	defb 0ddh,0dch,0edh,0ddh	; 9104
	defb 0dch,0cch,0cch,0cbh	; 9108
	defb 0edh,0ddh,0ddh,0dch	; 910c
	defb 0cch,0cbh,0dch,0cch	; 9110
	defb 0ddh,0dch,0edh,0ddh	; 9114
	defb 0dch,0cch,0cch,0cbh	; 9118
	defb 0edh,0ddh,0ddh,0dch	; 911c
	defb 0cch,0cbh,0dch,0cch	; 9120
	defb 0ddh,0dch,0edh,0ddh	; 9124
	defb 0dch,0cch,0cch,0cbh	; 9128
	defb 0edh,0ddh,0ddh,0dch	; 912c
	defb 0cch,0cbh,0dch,0cch	; 9130
	defb 0ddh,0dch,0edh,0ddh	; 9134
	defb 0dch,0cch,0cch,0cbh	; 9138
	defb 0edh,0ddh,0ddh,0dch	; 913c
	defb 0cch,0cbh,0dch,0cch	; 9140
	defb 0ddh,0dch,0edh,0ddh	; 9144
	defb 0dch,0cch,0cch,0cbh	; 9148
	defb 0edh,0ddh,0ddh,0dch	; 914c
	defb 0cch,0cbh,0dch,0cch	; 9150
	defb 0ddh,0dch,0edh,0ddh	; 9154
	defb 0dch,0cch,0cch,0cbh	; 9158
	defb 0edh,0ddh,0ddh,0dch	; 915c
	defb 0cch,0cbh,0dch,055h	; 9160
	defb 0ddh,0dch,055h,0bbh	; 9164
	defb 0dch,0c5h,088h,088h	; 9168
	defb 0edh,058h,088h,088h	; 916c
	defb 0c5h,0bbh,0bch,0cch	; 9170
	defb 0d5h,0bch,0cch,0bbh	; 9174
	defb 05bh,0cch,0bbh,0bbh	; 9178
	defb 055h,055h,055h,055h	; 917c
	defb 0cch,0cbh,0dch,0cch	; 9180
	defb 0ddh,0dch,0edh,0ddh	; 9184
	defb 0dch,0cch,0cch,0cbh	; 9188
	defb 0edh,0ddh,0ddh,0dch	; 918c
	defb 0cch,0cbh,0dch,0cch	; 9190
	defb 0ddh,0dch,0edh,0ddh	; 9194
	defb 0dch,0cch,0cch,0cbh	; 9198
	defb 055h,0ddh,055h,0dch	; 919c
	defb 0cch,0cbh,0dch,0cch	; 91a0
	defb 0ddh,0dch,0edh,0ddh	; 91a4
	defb 0dch,0cch,0cch,0cbh	; 91a8
	defb 0edh,0ddh,0ddh,0dch	; 91ac
	defb 0cch,0cbh,0dch,0cch	; 91b0
	defb 0ddh,0dch,0edh,0ddh	; 91b4
	defb 0dch,0cch,0cch,0cbh	; 91b8
	defb 0edh,0ddh,0ddh,0dch	; 91bc
	defb 0bbh,055h,0d5h,0cch	; 91c0
	defb 0bbh,0bch,0c5h,0ddh	; 91c4
	defb 088h,088h,0cbh,055h	; 91c8
	defb 088h,088h,0bbh,05ch	; 91cc
	defb 0b8h,08bh,0b5h,0cch	; 91d0
	defb 0b8h,085h,05dh,0ddh	; 91d4
	defb 055h,05ch,0cch,0cbh	; 91d8
	defb 0edh,0ddh,0ddh,0dch	; 91dc
	defb 0cch,0cbh,0dch,0cch	; 91e0
	defb 0ddh,0dch,0edh,0ddh	; 91e4
	defb 0dch,0cch,0cch,0cbh	; 91e8
	defb 0edh,0ddh,0ddh,0dch	; 91ec
	defb 0cch,0cbh,0dch,0cch	; 91f0
	defb 0ddh,0dch,0edh,0ddh	; 91f4
	defb 0dch,0cch,0cch,0cbh	; 91f8
	defb 0edh,0ddh,0ddh,0dch	; 91fc
	defb 0bbh,0b0h,0cbh,0bbh	; 9200
	defb 0cch,0cbh,0dch,0cch	; 9204
	defb 0cbh,0bbh,0bbh,0b0h	; 9208
	defb 0dch,0cch,0cch,0cbh	; 920c
	defb 0bbh,0b0h,0cbh,0bbh	; 9210
	defb 0cch,0cbh,0dch,0cch	; 9214
	defb 0cbh,0bbh,0bbh,0b0h	; 9218
	defb 0dch,0cch,0cch,0cbh	; 921c
	defb 0bbh,0b0h,0cbh,0bbh	; 9220
	defb 0cch,0cbh,0dch,0cch	; 9224
	defb 0cbh,0bbh,0bbh,0b0h	; 9228
	defb 0dch,0cch,0cch,0cbh	; 922c
	defb 0bbh,0b0h,0cbh,0bbh	; 9230
	defb 0cch,0cbh,0dch,0cch	; 9234
	defb 0cbh,0bbh,0bbh,0b0h	; 9238
	defb 0dch,0cch,0cch,0cbh	; 923c
	defb 0bbh,0b0h,0cbh,0bbh	; 9240
	defb 0cch,0cbh,0dch,0cch	; 9244
	defb 0cbh,0bbh,0bbh,0b0h	; 9248
	defb 0dch,0cch,0cch,0cbh	; 924c
	defb 0bbh,0b0h,0cbh,0bbh	; 9250
	defb 0cch,0cbh,0dch,0cch	; 9254
	defb 0cbh,0bbh,0bbh,0b0h	; 9258
	defb 0dch,0cch,0cch,0cbh	; 925c
	defb 0bbh,0b0h,0cbh,0bbh	; 9260
	defb 0cch,0cbh,0dch,0cch	; 9264
	defb 0cbh,0bbh,0bbh,0b0h	; 9268
	defb 0dch,0cch,0cch,0cbh	; 926c
	defb 0bbh,0b0h,0cbh,0bbh	; 9270
	defb 0cch,0cbh,0dch,0cch	; 9274
	defb 0cbh,0bbh,0bbh,0b0h	; 9278
	defb 0dch,0cch,0cch,0cbh	; 927c
	defb 0cch,0cbh,0dch,0cch	; 9280
	defb 0ddh,0dch,0edh,0ddh	; 9284
	defb 0dch,0cch,0cch,0cbh	; 9288
	defb 0edh,0ddh,0ddh,0dch	; 928c
	defb 0cch,0cbh,0dch,0cch	; 9290
	defb 0ddh,0dch,0edh,0ddh	; 9294
	defb 0dch,0cch,0cch,0cbh	; 9298
	defb 0edh,0ddh,0ddh,0dch	; 929c
	defb 0cch,0cbh,0dch,0cch	; 92a0
	defb 0ddh,0dch,0edh,0ddh	; 92a4
	defb 0dch,0cch,0cch,0cbh	; 92a8
	defb 0edh,0ddh,0ddh,0dch	; 92ac
	defb 0cch,0cbh,0dch,0cch	; 92b0
	defb 0ddh,0dch,0edh,0ddh	; 92b4
	defb 0dch,0cch,0cch,0cbh	; 92b8
	defb 0edh,0ddh,0ddh,0dch	; 92bc
	defb 0cch,0cbh,0dch,0cch	; 92c0
	defb 0ddh,0dch,0edh,0ddh	; 92c4
	defb 0dch,0cch,0cch,0cbh	; 92c8
	defb 0edh,0ddh,0ddh,0dch	; 92cc
	defb 0cch,0cbh,0dch,0cch	; 92d0
	defb 0ddh,0dch,0edh,0ddh	; 92d4
	defb 0dch,0cch,0cch,0cbh	; 92d8
	defb 0edh,0ddh,0ddh,0dch	; 92dc
	defb 0cch,0cbh,0dch,0cch	; 92e0
	defb 0ddh,0dch,0edh,0ddh	; 92e4
	defb 0dch,0cch,0cch,0cbh	; 92e8
	defb 0edh,0ddh,0ddh,0dch	; 92ec
	defb 0cch,0cbh,0dch,0cch	; 92f0
	defb 0ddh,0dch,0edh,0ddh	; 92f4
	defb 0dch,0cch,0cch,0cbh	; 92f8
	defb 0edh,0ddh,0ddh,0dch	; 92fc
	defb 0bbh,0b0h,0cbh,0bbh	; 9300
	defb 0cch,0cbh,0dch,0cch	; 9304
	defb 0cbh,0bbh,0bbh,0b0h	; 9308
	defb 0dch,0cch,0cch,0cbh	; 930c
	defb 0bbh,0b0h,0cbh,0bbh	; 9310
	defb 0cch,0cbh,0dch,0cch	; 9314
	defb 0cbh,0bbh,0bbh,0b0h	; 9318
	defb 0dch,0cch,0cch,0cbh	; 931c
	defb 0bbh,0b0h,0cbh,0bch	; 9320
	defb 0cch,0cbh,0dch,0ddh	; 9324
	defb 0cbh,0bbh,0bch,0cbh	; 9328
	defb 0dch,0cch,0ddh,0dch	; 932c
	defb 0bbh,0bbh,0dch,0cch	; 9330
	defb 0cch,0dch,0edh,0ddh	; 9334
	defb 0cch,0cch,0cch,0cbh	; 9338
	defb 0edh,0ddh,0ddh,055h	; 933c
	defb 0bbh,0b0h,0cbh,0bch	; 9340
	defb 0cch,0cbh,0dch,0ddh	; 9344
	defb 0cbh,0bbh,0bch,0cbh	; 9348
	defb 0dch,0cch,0ddh,0dch	; 934c
	defb 0bbh,0bbh,0dch,0cch	; 9350
	defb 0cch,0dch,0edh,0ddh	; 9354
	defb 0cch,0cch,0cch,0cbh	; 9358
	defb 0edh,0ddh,0ddh,0dch	; 935c
	defb 0cch,0cbh,0d5h,0feh	; 9360
	defb 0ddh,0dch,055h,0e5h	; 9364
	defb 0dch,0cch,051h,055h	; 9368
	defb 0edh,0ddh,055h,011h	; 936c
	defb 0cch,0cbh,055h,051h	; 9370
	defb 0ddh,0dch,0e5h,05dh	; 9374
	defb 0dch,0cch,0deh,0ech	; 9378
	defb 0edh,0ddh,0ddh,055h	; 937c
	defb 0cch,0cbh,0dch,0cch	; 9380
	defb 0ddh,0dch,0edh,0ddh	; 9384
	defb 0dch,0cch,0cch,0cbh	; 9388
	defb 0edh,0ddh,0ddh,0dch	; 938c
	defb 0cch,0cbh,0dch,0cch	; 9390
	defb 0ddh,0dch,0edh,0ddh	; 9394
	defb 0dch,0cch,0cch,0cbh	; 9398
	defb 0ddh,0ddh,0ddh,0dch	; 939c
	defb 0cch,0cbh,0dch,0cch	; 93a0
	defb 0ddh,0dch,0edh,0ddh	; 93a4
	defb 0dch,0cch,0cch,0cbh	; 93a8
	defb 0edh,0ddh,0ddh,0dch	; 93ac
	defb 0cch,0cbh,0dch,0cch	; 93b0
	defb 0ddh,0dch,0edh,0ddh	; 93b4
	defb 0dch,0cch,0cch,0cbh	; 93b8
	defb 0edh,0ddh,0ddh,0dch	; 93bc
	defb 05dh,0cbh,0dch,0cch	; 93c0
	defb 05dh,0cch,0edh,0ddh	; 93c4
	defb 0d1h,0cch,0cch,0cbh	; 93c8
	defb 01dh,0cdh,0ddh,0dch	; 93cc
	defb 0dch,0c1h,011h,0cch	; 93d0
	defb 0dch,011h,011h,01dh	; 93d4
	defb 0cdh,0c1h,01ch,0cbh	; 93d8
	defb 051h,0ddh,0ddh,0dch	; 93dc
	defb 0cch,0cbh,0dch,0cch	; 93e0
	defb 0ddh,0dch,0edh,0ddh	; 93e4
	defb 0dch,0cch,0cch,0cbh	; 93e8
	defb 0edh,0ddh,0ddh,0dch	; 93ec
	defb 0cch,0cbh,0dch,0cch	; 93f0
	defb 0ddh,0dch,0edh,0ddh	; 93f4
	defb 0dch,0cch,0cch,0cbh	; 93f8
	defb 0edh,0ddh,0ddh,0dch	; 93fc
	defb 0cch,0cbh,0dch,0cch	; 9400
	defb 0ddh,0dch,0edh,0ddh	; 9404
	defb 0dch,0cch,0cch,0cbh	; 9408
	defb 0edh,0ddh,0ddh,0dch	; 940c
	defb 0cch,0cbh,0dch,0cch	; 9410
	defb 0ddh,0dch,0edh,0ddh	; 9414
	defb 0dch,0cch,0cch,0cbh	; 9418
	defb 0edh,0ddh,0ddh,0dch	; 941c
	defb 0cch,0cbh,0dch,0cch	; 9420
	defb 0ddh,0dch,0edh,0ddh	; 9424
	defb 0dch,0cch,0cch,0cbh	; 9428
	defb 0edh,0ddh,0ddh,0dch	; 942c
	defb 0cch,0cbh,0dch,0cch	; 9430
	defb 0ddh,0dch,0edh,0ddh	; 9434
	defb 0dch,0cch,0cch,0cbh	; 9438
	defb 0edh,0ddh,0ddh,0dch	; 943c
	defb 0cch,0cbh,0dch,0cch	; 9440
	defb 0ddh,0dch,0edh,0eeh	; 9444
	defb 0dch,0cch,0cch,0feh	; 9448
	defb 0edh,0ddh,0ddh,0ffh	; 944c
	defb 0cch,0cbh,0dch,0ffh	; 9450
	defb 0ddh,0dch,0ech,0ffh	; 9454
	defb 0cch,0cch,0cch,0cfh	; 9458
	defb 0ech,0cch,0cch,0cch	; 945c
	defb 0cfh,0ffh,0fch,0cch	; 9460
	defb 0ffh,0f1h,011h,0ddh	; 9464
	defb 011h,016h,061h,0cbh	; 9468
	defb 016h,061h,011h,0dch	; 946c
	defb 011h,016h,061h,0cbh	; 9470
	defb 016h,061h,011h,0bch	; 9474
	defb 011h,01bh,0bfh,0fdh	; 9478
	defb 0dfh,0ddh,0ffh,0dfh	; 947c
	defb 0cch,0cbh,0dch,0cch	; 9480
	defb 0ddh,0dch,0edh,0ddh	; 9484
	defb 0dch,0cch,0cch,0cbh	; 9488
	defb 0edh,0ddh,0ddh,0dch	; 948c
	defb 0cch,0cbh,0dch,0cch	; 9490
	defb 0ddh,0dch,0edh,0ddh	; 9494
	defb 0dch,0cch,0cch,0cbh	; 9498
	defb 0edh,0ddh,0ddh,0dch	; 949c
	defb 0cch,0cbh,0dch,0cch	; 94a0
	defb 0ddh,0dch,0edh,0ddh	; 94a4
	defb 0dch,0cch,0cch,0cbh	; 94a8
	defb 0edh,0ddh,0ddh,0dch	; 94ac
	defb 0cch,0cbh,0dch,0cch	; 94b0
	defb 0ddh,0dch,0edh,0ddh	; 94b4
	defb 0dch,0cch,0cch,0cbh	; 94b8
	defb 0edh,0ddh,0ddh,0dch	; 94bc
	defb 0cch,0cbh,0dch,0cch	; 94c0
	defb 0ddh,0dch,0edh,0ddh	; 94c4
	defb 0dch,0cch,0cch,0cch	; 94c8
	defb 0cch,0cch,0cch,0ffh	; 94cc
	defb 0bbh,0efh,0ffh,0eeh	; 94d0
	defb 0cch,0ceh,0eeh,0ffh	; 94d4
	defb 0fch,0cch,0efh,0ffh	; 94d8
	defb 0dfh,0cch,0ceh,0ffh	; 94dc
	defb 0cch,0cbh,0dch,0cch	; 94e0
	defb 0ddh,0dch,0edh,0ddh	; 94e4
	defb 0cch,0cch,0cch,0cbh	; 94e8
	defb 0bch,0ddh,0ddh,0dch	; 94ec
	defb 0ebh,0cbh,0dch,0cch	; 94f0
	defb 0feh,0fch,0edh,0ddh	; 94f4
	defb 0ffh,0efh,0cch,0cbh	; 94f8
	defb 0ffh,0eeh,0ech,0dch	; 94fc
	defb 0c3h,0cch,0cch,0cch	; 9500
	defb 0d5h,03ch,0cch,0cch	; 9504
	defb 0d5h,033h,0cch,0cch	; 9508
	defb 0e5h,033h,03ch,0cch	; 950c
	defb 0c5h,033h,033h,0cch	; 9510
	defb 0d5h,033h,033h,035h	; 9514
	defb 0d5h,033h,033h,035h	; 9518
	defb 0e5h,033h,033h,035h	; 951c
	defb 0cch,0ceh,0fdh,0fdh	; 9520
	defb 0cch,0efh,0dfh,0deh	; 9524
	defb 0cch,0ceh,0eeh,0ech	; 9528
	defb 0cch,0cch,0cch,0cch	; 952c
	defb 0cch,0c1h,011h,01ch	; 9530
	defb 031h,011h,011h,01ch	; 9534
	defb 031h,011h,011h,011h	; 9538
	defb 031h,011h,011h,011h	; 953c
	defb 0c5h,0c3h,033h,035h	; 9540
	defb 0ddh,0dch,033h,035h	; 9544
	defb 0dch,0cch,0c3h,035h	; 9548
	defb 0edh,0ddh,0ddh,035h	; 954c
	defb 0cch,0cbh,0dch,0c5h	; 9550
	defb 0ddh,0dch,0edh,0d5h	; 9554
	defb 0dch,0cch,0cch,0c5h	; 9558
	defb 0edh,0ddh,0ddh,0dch	; 955c
	defb 031h,011h,011h,011h	; 9560
	defb 031h,011h,0edh,0ddh	; 9564
	defb 03ch,0cch,0cch,0cbh	; 9568
	defb 03dh,0ddh,0ddh,0dch	; 956c
	defb 03ch,0cbh,0dch,0cch	; 9570
	defb 03dh,0dch,0edh,0ddh	; 9574
	defb 03ch,0cch,0cch,0cbh	; 9578
	defb 0edh,0ddh,0ddh,0dch	; 957c
	defb 0fch,0cch,0cch,0eeh	; 9580
	defb 0cch,0cch,0cch,0cch	; 9584
	defb 0cch,0cch,0c5h,03dh	; 9588
	defb 011h,011h,015h,03fh	; 958c
	defb 011h,011h,0c5h,03fh	; 9590
	defb 011h,01ch,0c5h,03fh	; 9594
	defb 011h,0cch,0c5h,03dh	; 9598
	defb 011h,01ch,0c5h,03fh	; 959c
	defb 0eeh,0cch,0cch,0cch	; 95a0
	defb 0cch,0ddh,05ch,0ddh	; 95a4
	defb 0ddh,08fh,05ch,0cbh	; 95a8
	defb 08fh,01fh,05ch,0dch	; 95ac
	defb 01fh,01fh,05ch,01ch	; 95b0
	defb 01dh,0efh,05ch,011h	; 95b4
	defb 0efh,01fh,05ch,011h	; 95b8
	defb 01fh,01fh,05ch,011h	; 95bc
	defb 0cch,0cbh,0c5h,03fh	; 95c0
	defb 0ddh,0dch,0e5h,03fh	; 95c4
	defb 0dch,0cch,0c5h,033h	; 95c8
	defb 0edh,0ddh,0d5h,03ch	; 95cc
	defb 0cch,0cbh,0dch,0cch	; 95d0
	defb 0ddh,0dch,0edh,0ddh	; 95d4
	defb 0dch,0cch,0cch,0cbh	; 95d8
	defb 0edh,0ddh,0ddh,0dch	; 95dc
	defb 01fh,0ffh,05ch,01ch	; 95e0
	defb 0ffh,033h,03ch,01dh	; 95e4
	defb 033h,0cch,05ch,0cbh	; 95e8
	defb 0edh,0ddh,0ddh,0dch	; 95ec
	defb 0cch,0cbh,0dch,0cch	; 95f0
	defb 0ddh,0dch,0edh,0ddh	; 95f4
	defb 0dch,0cch,0cch,0cbh	; 95f8
	defb 0edh,0ddh,0ddh,0dch	; 95fc
	defb 0ffh,0edh,0ffh,0ffh	; 9600
	defb 0ffh,0edh,0ffh,0ffh	; 9604
	defb 0ffh,0edh,0ffh,0ffh	; 9608
	defb 0eeh,0ech,0ffh,0eeh	; 960c
	defb 0eeh,0dfh,0deh,0eeh	; 9610
	defb 0eeh,0ddh,0c1h,0eeh	; 9614
	defb 0eeh,0dch,0e1h,0eeh	; 9618
	defb 0eeh,0dbh,0d1h,0eeh	; 961c
	defb 0ffh,0ffh,0ffh,0ffh	; 9620
	defb 0ffh,0ffh,0ffh,0ffh	; 9624
	defb 0ffh,0ffh,0ffh,0ffh	; 9628
	defb 0eeh,0eeh,0eeh,0eeh	; 962c
	defb 0eeh,0eeh,0eeh,0eeh	; 9630
	defb 0eeh,0eeh,0eeh,0eeh	; 9634
	defb 0eeh,0eeh,0eeh,0eeh	; 9638
	defb 0eeh,0eeh,0eeh,0eeh	; 963c
	defb 0eeh,0dfh,0c1h,0eeh	; 9640
	defb 0edh,0ddh,0e1h,0eeh	; 9644
	defb 0cch,0cch,0d1h,0cch	; 9648
	defb 0eeh,0ebh,0c1h,0eeh	; 964c
	defb 0eeh,0efh,0e1h,0eeh	; 9650
	defb 0ddh,0dch,0d1h,0ddh	; 9654
	defb 0ddh,0dfh,0e1h,0ddh	; 9658
	defb 0ddh,0f1h,01dh,0ddh	; 965c
	defb 0eeh,0eeh,0eeh,0eeh	; 9660
	defb 0eeh,0eeh,0eeh,0eeh	; 9664
	defb 0cch,0cch,0cch,0cch	; 9668
	defb 0eeh,0dch,0eeh,0eeh	; 966c
	defb 0eeh,0dch,0eeh,0eeh	; 9670
	defb 0ddh,0dbh,0eeh,0ddh	; 9674
	defb 0ddh,0cbh,0edh,0ddh	; 9678
	defb 0ddh,0cbh,0edh,0ddh	; 967c
	defb 0ffh,0edh,0ffh,0ffh	; 9680
	defb 0ffh,0edh,0ffh,0ffh	; 9684
	defb 0ffh,0edh,0ffh,0ffh	; 9688
	defb 0eeh,0ech,0ffh,0eeh	; 968c
	defb 0eeh,0dfh,0deh,0eeh	; 9690
	defb 0eeh,0ddh,0c1h,0eeh	; 9694
	defb 0eeh,0dch,0e1h,0eeh	; 9698
	defb 0eeh,0dbh,0d1h,0eeh	; 969c
	defb 0ffh,0ffh,0ffh,0ffh	; 96a0
	defb 0ffh,0ffh,0ffh,0ffh	; 96a4
	defb 0ffh,0ffh,0ffh,0ffh	; 96a8
	defb 0eeh,0eeh,0eeh,0eeh	; 96ac
	defb 0eeh,0eeh,0eeh,0eeh	; 96b0
	defb 0eeh,0eeh,0eeh,0eeh	; 96b4
	defb 0eeh,0eeh,0eeh,0eeh	; 96b8
	defb 0eeh,0eeh,0eeh,0eeh	; 96bc
	defb 0eeh,0dfh,0c1h,0eeh	; 96c0
	defb 0edh,0ddh,0e1h,0eeh	; 96c4
	defb 0cch,0cch,0d1h,0cch	; 96c8
	defb 0eeh,0ebh,0c1h,0eeh	; 96cc
	defb 0eeh,0efh,0e1h,0eeh	; 96d0
	defb 0ddh,0dch,0d1h,0ddh	; 96d4
	defb 0ddh,0dfh,0e1h,0ddh	; 96d8
	defb 0ddh,0f1h,01dh,0ddh	; 96dc
	defb 0eeh,0e8h,0eeh,0eeh	; 96e0
	defb 0eeh,081h,08eh,0eeh	; 96e4
	defb 0cch,081h,081h,0cch	; 96e8
	defb 0eeh,081h,081h,0eeh	; 96ec
	defb 0e8h,081h,081h,0eeh	; 96f0
	defb 0d8h,081h,081h,0ddh	; 96f4
	defb 0d8h,081h,081h,0ddh	; 96f8
	defb 0d8h,081h,081h,0ddh	; 96fc
	defb 0ddh,0e1h,0ddh,01dh	; 9700
	defb 0ddh,0ddh,0ddh,01dh	; 9704
	defb 0ddh,0ddh,011h,0ddh	; 9708
	defb 0bbh,0bbh,0bbh,0bbh	; 970c
	defb 0ddh,0cbh,0ddh,0ddh	; 9710
	defb 0cch,0c0h,0ddh,0cch	; 9714
	defb 0cch,0b0h,0dch,0cch	; 9718
	defb 0cch,0b0h,0dch,0cch	; 971c
	defb 0ddh,0cbh,0edh,0ddh	; 9720
	defb 0ddh,0cbh,0edh,0ddh	; 9724
	defb 0dch,0cbh,0ddh,0ddh	; 9728
	defb 0bbh,0bbh,0bbh,0bbh	; 972c
	defb 0ddh,0ddh,0ddh,0ddh	; 9730
	defb 0cch,0cch,0cch,0cch	; 9734
	defb 0cch,0cch,0cch,0cch	; 9738
	defb 0cch,0cch,0cch,0cch	; 973c
	defb 0cch,0b0h,0dch,0cch	; 9740
	defb 0cbh,0b0h,0cch,0cch	; 9744
	defb 000h,000h,000h,000h	; 9748
	defb 0cch,0cch,0cch,0cch	; 974c
	defb 0bbh,0bbh,0bbh,0bfh	; 9750
	defb 0bbh,0bbh,0bbh,0f1h	; 9754
	defb 0bbh,0bbh,0bbh,0e1h	; 9758
	defb 000h,000h,000h,00dh	; 975c
	defb 0cch,0cch,0cch,0cch	; 9760
	defb 0cch,0cch,0cch,0cch	; 9764
	defb 000h,000h,000h,000h	; 9768
	defb 0cch,0b0h,0cch,0cch	; 976c
	defb 0ebh,0b0h,0cch,0bfh	; 9770
	defb 01dh,000h,0cbh,0f1h	; 9774
	defb 0bdh,010h,0bbh,0e1h	; 9778
	defb 0d1h,000h,000h,00dh	; 977c
	defb 0ddh,0e1h,0ddh,01dh	; 9780
	defb 0ddh,0ddh,0ddh,01dh	; 9784
	defb 0ddh,0ddh,011h,0ddh	; 9788
	defb 0bbh,0bbh,0bbh,0bbh	; 978c
	defb 0ddh,0cbh,0ddh,0ddh	; 9790
	defb 0cch,0c0h,0ddh,0cch	; 9794
	defb 0cch,0b0h,0dch,0cch	; 9798
	defb 0cch,0b0h,0dch,0cch	; 979c
	defb 0d8h,081h,081h,0ddh	; 97a0
	defb 0ddh,0cbh,081h,0ddh	; 97a4
	defb 0dch,0cbh,081h,0ddh	; 97a8
	defb 0bbh,0bbh,081h,0bbh	; 97ac
	defb 0ddh,0ddh,088h,0ddh	; 97b0
	defb 0cch,0c8h,018h,01ch	; 97b4
	defb 0cch,0c8h,088h,01ch	; 97b8
	defb 0cch,0c8h,081h,0cch	; 97bc
	defb 0cch,0b0h,0dch,0cch	; 97c0
	defb 0cbh,0b0h,0cch,0cch	; 97c4
	defb 000h,000h,000h,000h	; 97c8
	defb 0cch,0cch,0cch,0cch	; 97cc
	defb 0ebh,0bbh,0bbh,0bbh	; 97d0
	defb 01dh,0bbh,0bbh,0bbh	; 97d4
	defb 0bdh,01bh,0bbh,0bbh	; 97d8
	defb 0d1h,000h,000h,000h	; 97dc
	defb 0cch,081h,081h,0cch	; 97e0
	defb 0cch,0c8h,081h,0cch	; 97e4
	defb 000h,008h,018h,000h	; 97e8
	defb 0cch,081h,0c8h,01ch	; 97ec
	defb 0bbh,0b1h,0cch,01bh	; 97f0
	defb 0bbh,000h,0cbh,0bbh	; 97f4
	defb 0b0h,000h,0bbh,0bbh	; 97f8
	defb 000h,000h,000h,000h	; 97fc
	defb 0ffh,0e8h,083h,0ffh	; 9800
	defb 0ffh,0e8h,083h,0ffh	; 9804
	defb 0ffh,0e8h,083h,088h	; 9808
	defb 0eeh,0e8h,083h,033h	; 980c
	defb 0eeh,0d8h,083h,01eh	; 9810
	defb 0eeh,0d8h,083h,01eh	; 9814
	defb 0eeh,0d8h,083h,088h	; 9818
	defb 0eeh,0d8h,083h,033h	; 981c
	defb 0ffh,0ffh,0ffh,0ffh	; 9820
	defb 0ffh,0ffh,0ffh,0ffh	; 9824
	defb 088h,088h,088h,088h	; 9828
	defb 033h,033h,033h,033h	; 982c
	defb 0eeh,0eeh,0eeh,0eeh	; 9830
	defb 0eeh,0eeh,0eeh,0eeh	; 9834
	defb 088h,088h,088h,088h	; 9838
	defb 033h,033h,033h,033h	; 983c
	defb 0eeh,0d8h,083h,01eh	; 9840
	defb 0edh,0d8h,083h,01eh	; 9844
	defb 0cch,0c8h,083h,088h	; 9848
	defb 0eeh,0e8h,083h,033h	; 984c
	defb 0eeh,0e8h,083h,011h	; 9850
	defb 0ddh,0d8h,083h,011h	; 9854
	defb 0ddh,0d8h,083h,088h	; 9858
	defb 0ddh,0d8h,083h,033h	; 985c
	defb 0eeh,0eeh,0eeh,0eeh	; 9860
	defb 0eeh,0eeh,0eeh,0eeh	; 9864
	defb 088h,088h,088h,088h	; 9868
	defb 033h,033h,033h,033h	; 986c
	defb 0eeh,0dch,0eeh,0eeh	; 9870
	defb 0ddh,0dbh,0eeh,0ddh	; 9874
	defb 088h,088h,088h,088h	; 9878
	defb 033h,033h,033h,033h	; 987c
	defb 0ffh,0edh,0ffh,0ffh	; 9880
	defb 0ffh,0edh,0ffh,0ffh	; 9884
	defb 088h,088h,088h,088h	; 9888
	defb 033h,033h,033h,033h	; 988c
	defb 0eeh,0dch,0feh,0eeh	; 9890
	defb 0eeh,0dch,0feh,0eeh	; 9894
	defb 088h,088h,088h,088h	; 9898
	defb 033h,033h,033h,033h	; 989c
	defb 0ffh,088h,03fh,0ffh	; 98a0
	defb 0ffh,088h,03fh,0ffh	; 98a4
	defb 088h,088h,03fh,0ffh	; 98a8
	defb 033h,088h,03eh,0eeh	; 98ac
	defb 0eeh,088h,031h,0eeh	; 98b0
	defb 0eeh,088h,031h,0eeh	; 98b4
	defb 088h,088h,031h,0eeh	; 98b8
	defb 033h,088h,031h,0eeh	; 98bc
	defb 0eeh,0dch,0feh,0eeh	; 98c0
	defb 0edh,0dch,0eeh,0eeh	; 98c4
	defb 088h,088h,088h,088h	; 98c8
	defb 033h,033h,033h,033h	; 98cc
	defb 0eeh,0eeh,0eeh,0eeh	; 98d0
	defb 0ddh,0ddh,0ddh,0ddh	; 98d4
	defb 088h,088h,088h,088h	; 98d8
	defb 033h,033h,033h,033h	; 98dc
	defb 0eeh,088h,031h,0eeh	; 98e0
	defb 0eeh,088h,031h,0eeh	; 98e4
	defb 088h,088h,031h,0cch	; 98e8
	defb 033h,088h,031h,0eeh	; 98ec
	defb 0eeh,088h,031h,01eh	; 98f0
	defb 0ddh,088h,031h,01dh	; 98f4
	defb 088h,088h,031h,01dh	; 98f8
	defb 033h,088h,031h,01dh	; 98fc
	defb 0ddh,0d8h,083h,011h	; 9900
	defb 0ddh,0d8h,083h,011h	; 9904
	defb 0ddh,0d8h,083h,088h	; 9908
	defb 0bbh,0b8h,083h,033h	; 990c
	defb 0ddh,0c8h,083h,0d1h	; 9910
	defb 0cch,0c8h,083h,0c1h	; 9914
	defb 0cch,0b8h,083h,088h	; 9918
	defb 0cch,0b8h,083h,033h	; 991c
	defb 011h,011h,011h,011h	; 9920
	defb 0ddh,0cbh,0edh,0ddh	; 9924
	defb 088h,088h,088h,088h	; 9928
	defb 033h,033h,033h,033h	; 992c
	defb 011h,011h,011h,011h	; 9930
	defb 01ch,0cch,0cch,0cch	; 9934
	defb 088h,088h,088h,088h	; 9938
	defb 033h,033h,033h,033h	; 993c
	defb 0cch,0b8h,083h,0c1h	; 9940
	defb 0cbh,0b8h,083h,0c1h	; 9944
	defb 000h,008h,083h,088h	; 9948
	defb 0cch,0c8h,083h,033h	; 994c
	defb 0bbh,0b8h,083h,011h	; 9950
	defb 0bbh,0b8h,083h,011h	; 9954
	defb 0bbh,0b8h,083h,088h	; 9958
	defb 000h,008h,083h,033h	; 995c
	defb 011h,011h,011h,011h	; 9960
	defb 01ch,0cch,0cch,0cch	; 9964
	defb 088h,088h,088h,088h	; 9968
	defb 033h,033h,033h,033h	; 996c
	defb 01bh,0b0h,0cch,0bbh	; 9970
	defb 011h,011h,011h,011h	; 9974
	defb 088h,088h,088h,088h	; 9978
	defb 033h,033h,033h,033h	; 997c
	defb 011h,011h,011h,011h	; 9980
	defb 0ddh,0ddh,0ddh,0ddh	; 9984
	defb 088h,088h,088h,088h	; 9988
	defb 033h,033h,033h,033h	; 998c
	defb 011h,011h,011h,011h	; 9990
	defb 0cch,0c0h,0ddh,0cch	; 9994
	defb 088h,088h,088h,088h	; 9998
	defb 033h,033h,033h,033h	; 999c
	defb 011h,088h,031h,01dh	; 99a0
	defb 0ddh,088h,031h,01dh	; 99a4
	defb 088h,088h,031h,01dh	; 99a8
	defb 033h,088h,031h,01bh	; 99ac
	defb 011h,088h,031h,011h	; 99b0
	defb 0cch,088h,03ch,011h	; 99b4
	defb 088h,088h,03ch,011h	; 99b8
	defb 033h,088h,03ch,011h	; 99bc
	defb 011h,011h,011h,011h	; 99c0
	defb 0cbh,0b0h,0cch,0cch	; 99c4
	defb 088h,088h,088h,088h	; 99c8
	defb 033h,033h,033h,033h	; 99cc
	defb 0bbh,0bbh,0bbh,0bbh	; 99d0
	defb 011h,011h,011h,011h	; 99d4
	defb 088h,088h,088h,088h	; 99d8
	defb 033h,033h,033h,033h	; 99dc
	defb 011h,088h,031h,011h	; 99e0
	defb 0cch,088h,03ch,011h	; 99e4
	defb 088h,088h,030h,011h	; 99e8
	defb 033h,088h,03ch,011h	; 99ec
	defb 0bbh,088h,031h,011h	; 99f0
	defb 011h,088h,031h,01bh	; 99f4
	defb 088h,088h,031h,0bbh	; 99f8
	defb 033h,088h,030h,000h	; 99fc
	defb 0ffh,0edh,0ffh,0ffh	; 9a00
	defb 0ffh,0edh,0ffh,0ffh	; 9a04
	defb 0ffh,0edh,0ffh,0ffh	; 9a08
	defb 0eeh,0ech,0ffh,0eeh	; 9a0c
	defb 0eeh,0dch,0feh,0eeh	; 9a10
	defb 0eeh,0dch,0feh,0eeh	; 9a14
	defb 0eeh,0dch,0feh,0eeh	; 9a18
	defb 0eeh,0dch,0feh,0eeh	; 9a1c
	defb 0ffh,0ffh,0ffh,0ffh	; 9a20
	defb 0ffh,0ffh,0ffh,0ffh	; 9a24
	defb 0ffh,0ffh,0ffh,0ffh	; 9a28
	defb 0eeh,0eeh,0eeh,0eeh	; 9a2c
	defb 0eeh,0eeh,0eeh,0eeh	; 9a30
	defb 0eeh,0eeh,0eeh,0eeh	; 9a34
	defb 0eeh,0eeh,0eeh,0eeh	; 9a38
	defb 0eeh,0eeh,0eeh,0eeh	; 9a3c
	defb 0eeh,0dch,0feh,0eeh	; 9a40
	defb 0edh,0dch,0eeh,0eeh	; 9a44
	defb 0cch,0cch,0cch,0cch	; 9a48
	defb 0eeh,0eeh,0eeh,0eeh	; 9a4c
	defb 0eeh,0eeh,0eeh,0eeh	; 9a50
	defb 0ddh,0ddh,0ddh,0ddh	; 9a54
	defb 0ddh,0ddh,0ddh,0ddh	; 9a58
	defb 0ddh,0ddh,0ddh,0ddh	; 9a5c
	defb 0eeh,0eeh,0eeh,0eeh	; 9a60
	defb 0eeh,0eeh,0eeh,0eeh	; 9a64
	defb 0cch,0cch,0cch,0cch	; 9a68
	defb 0eeh,0dch,0eeh,0eeh	; 9a6c
	defb 0eeh,0dch,0eeh,0eeh	; 9a70
	defb 0ddh,0dbh,0eeh,0ddh	; 9a74
	defb 0ddh,0cbh,0edh,0ddh	; 9a78
	defb 0ddh,0cbh,0edh,0ddh	; 9a7c
	defb 0ffh,0edh,0ffh,0ffh	; 9a80
	defb 0ffh,0edh,0ffh,0ffh	; 9a84
	defb 0ffh,0edh,0ffh,0ffh	; 9a88
	defb 0eeh,0ech,0ffh,0eeh	; 9a8c
	defb 0eeh,0dch,0feh,0eeh	; 9a90
	defb 0eeh,0dch,0feh,0eeh	; 9a94
	defb 0eeh,0dch,0feh,0eeh	; 9a98
	defb 0eeh,0dch,0feh,0eeh	; 9a9c
	defb 0ffh,0ffh,0ffh,0ffh	; 9aa0
	defb 0ffh,0ffh,0ffh,0ffh	; 9aa4
	defb 0ffh,0ffh,0ffh,0ffh	; 9aa8
	defb 0eeh,0eeh,0eeh,0eeh	; 9aac
	defb 0eeh,0eeh,0eeh,0eeh	; 9ab0
	defb 0eeh,0eeh,0eeh,0eeh	; 9ab4
	defb 0eeh,0eeh,0eeh,0eeh	; 9ab8
	defb 0eeh,0eeh,0eeh,0eeh	; 9abc
	defb 0eeh,0dch,0feh,0eeh	; 9ac0
	defb 0edh,0dch,0eeh,0eeh	; 9ac4
	defb 0cch,0cch,0cch,0cch	; 9ac8
	defb 0eeh,0eeh,0eeh,0eeh	; 9acc
	defb 0eeh,0eeh,0eeh,0eeh	; 9ad0
	defb 0ddh,0ddh,0ddh,0ddh	; 9ad4
	defb 0ddh,0ddh,0ddh,0ddh	; 9ad8
	defb 0ddh,0ddh,0ddh,0ddh	; 9adc
	defb 0eeh,0eeh,0eeh,0eeh	; 9ae0
	defb 0eeh,0eeh,0eeh,0eeh	; 9ae4
	defb 0cch,0cch,0cch,0cch	; 9ae8
	defb 0eeh,0dch,0eeh,0eeh	; 9aec
	defb 0eeh,0dch,0eeh,0eeh	; 9af0
	defb 0ddh,0dbh,0eeh,0ddh	; 9af4
	defb 0ddh,0cbh,0edh,0ddh	; 9af8
	defb 0ddh,0cbh,0edh,0ddh	; 9afc
	defb 0d8h,088h,088h,088h	; 9b00
	defb 0d3h,033h,033h,033h	; 9b04
	defb 0ddh,0d8h,031h,018h	; 9b08
	defb 0bbh,0b8h,031h,0b8h	; 9b0c
	defb 0ddh,0c8h,031h,0d8h	; 9b10
	defb 0cch,0c8h,031h,0c8h	; 9b14
	defb 0cch,0b8h,031h,0c8h	; 9b18
	defb 0cch,0b8h,031h,0c8h	; 9b1c
	defb 08fh,088h,088h,088h	; 9b20
	defb 03fh,033h,033h,033h	; 9b24
	defb 03fh,018h,031h,018h	; 9b28
	defb 031h,0b8h,031h,0b8h	; 9b2c
	defb 031h,0d8h,031h,0d8h	; 9b30
	defb 031h,0c8h,031h,0c8h	; 9b34
	defb 031h,0c8h,031h,0c8h	; 9b38
	defb 031h,0c8h,031h,0c8h	; 9b3c
	defb 0cch,0b8h,031h,0c8h	; 9b40
	defb 0cbh,0b8h,031h,0c8h	; 9b44
	defb 000h,008h,031h,008h	; 9b48
	defb 0cch,0c8h,031h,0c8h	; 9b4c
	defb 0b8h,088h,088h,088h	; 9b50
	defb 0b3h,033h,033h,033h	; 9b54
	defb 0bbh,0b1h,011h,011h	; 9b58
	defb 000h,000h,000h,000h	; 9b5c
	defb 031h,0c8h,031h,0c8h	; 9b60
	defb 031h,0c8h,031h,0c8h	; 9b64
	defb 031h,008h,031h,008h	; 9b68
	defb 031h,0b8h,031h,0c8h	; 9b6c
	defb 088h,088h,088h,088h	; 9b70
	defb 033h,033h,033h,033h	; 9b74
	defb 011h,011h,011h,011h	; 9b78
	defb 000h,000h,000h,000h	; 9b7c
	defb 088h,088h,088h,0f8h	; 9b80
	defb 033h,033h,033h,0f3h	; 9b84
	defb 031h,018h,031h,0f8h	; 9b88
	defb 031h,0b8h,031h,0b8h	; 9b8c
	defb 031h,0c8h,031h,0d8h	; 9b90
	defb 031h,0c8h,031h,0c8h	; 9b94
	defb 031h,0b8h,031h,0c8h	; 9b98
	defb 031h,0b8h,031h,0c8h	; 9b9c
	defb 088h,088h,088h,08dh	; 9ba0
	defb 033h,033h,033h,031h	; 9ba4
	defb 031h,018h,031h,011h	; 9ba8
	defb 031h,0b8h,031h,0bbh	; 9bac
	defb 031h,0d8h,031h,0ddh	; 9bb0
	defb 031h,0c8h,031h,0cch	; 9bb4
	defb 031h,0c8h,031h,0cch	; 9bb8
	defb 031h,0c8h,031h,0cch	; 9bbc
	defb 031h,0b8h,031h,0c8h	; 9bc0
	defb 031h,0b8h,031h,0c8h	; 9bc4
	defb 031h,008h,031h,008h	; 9bc8
	defb 031h,0c8h,031h,0c8h	; 9bcc
	defb 088h,088h,088h,088h	; 9bd0
	defb 033h,033h,033h,033h	; 9bd4
	defb 011h,011h,011h,011h	; 9bd8
	defb 000h,000h,000h,000h	; 9bdc
	defb 031h,0c8h,031h,0cch	; 9be0
	defb 031h,0c8h,031h,0cch	; 9be4
	defb 031h,008h,031h,000h	; 9be8
	defb 031h,0b8h,031h,0cch	; 9bec
	defb 088h,088h,088h,08bh	; 9bf0
	defb 033h,033h,033h,031h	; 9bf4
	defb 011h,011h,011h,011h	; 9bf8
	defb 000h,000h,000h,000h	; 9bfc

; ----------------------------------------------------------------------
; DATOS CASILLAS_FIN: El cofre cerrado y el cofre abierto
;   0x9c00..0xa000  (1024 bytes)
DATA_CASILLAS_FIN:
	defb 0ffh,0edh,0ffh,0ffh	; 9c00
	defb 0ffh,0edh,0ffh,0ffh	; 9c04
	defb 0ffh,0edh,0ffh,0ffh	; 9c08
	defb 0eeh,0ech,0ffh,0eeh	; 9c0c
	defb 0eeh,0dch,0feh,0eeh	; 9c10
	defb 0eeh,0dch,0feh,0eeh	; 9c14
	defb 0eeh,0dch,0feh,0eeh	; 9c18
	defb 0eeh,0dch,0feh,0eeh	; 9c1c
	defb 0ffh,0ffh,0ffh,0ffh	; 9c20
	defb 0ffh,0ffh,0ffh,0ffh	; 9c24
	defb 0ffh,0ffh,0ffh,0ffh	; 9c28
	defb 0eeh,0eeh,0eeh,0eeh	; 9c2c
	defb 0eeh,0eeh,0eeh,0eeh	; 9c30
	defb 0eeh,0eeh,0eeh,0eeh	; 9c34
	defb 0eeh,0eeh,0eeh,0eeh	; 9c38
	defb 0eeh,0eeh,0eeh,0eeh	; 9c3c
	defb 0eeh,0dch,0feh,0eeh	; 9c40
	defb 0edh,0dch,0eeh,0eeh	; 9c44
	defb 0cch,0cch,0cch,0cch	; 9c48
	defb 0eeh,0eeh,0eeh,0eeh	; 9c4c
	defb 0eeh,0eeh,0eeh,0eeh	; 9c50
	defb 0ddh,0ddh,0ddh,0ddh	; 9c54
	defb 0ddh,0ddh,0ddh,0ddh	; 9c58
	defb 0ddh,0ddh,0ddh,0d1h	; 9c5c
	defb 0eeh,0eeh,0eeh,0eeh	; 9c60
	defb 0eeh,0eeh,0eeh,0eeh	; 9c64
	defb 0cch,0cch,0cch,0cch	; 9c68
	defb 0eeh,0dch,0eeh,0eeh	; 9c6c
	defb 0eeh,0dch,0eeh,0eeh	; 9c70
	defb 0ddh,0d1h,011h,011h	; 9c74
	defb 0d1h,011h,011h,011h	; 9c78
	defb 011h,011h,011h,011h	; 9c7c
	defb 0ffh,0edh,0ffh,0ffh	; 9c80
	defb 0ffh,0edh,0ffh,0ffh	; 9c84
	defb 0ffh,0edh,0ffh,0ffh	; 9c88
	defb 0eeh,0ech,0ffh,0eeh	; 9c8c
	defb 0eeh,0dch,0feh,0eeh	; 9c90
	defb 0eeh,0dch,0feh,0eeh	; 9c94
	defb 0eeh,0dch,0feh,0eeh	; 9c98
	defb 0eeh,0dch,0feh,0eeh	; 9c9c
	defb 0ffh,0ffh,0ffh,0ffh	; 9ca0
	defb 0ffh,0ffh,0ffh,0ffh	; 9ca4
	defb 0ffh,0ffh,0ffh,0ffh	; 9ca8
	defb 0eeh,0eeh,0eeh,0eeh	; 9cac
	defb 0eeh,0eeh,0eeh,0eeh	; 9cb0
	defb 0eeh,0eeh,0eeh,0eeh	; 9cb4
	defb 0eeh,0eeh,0eeh,0eeh	; 9cb8
	defb 0eeh,0eeh,0eeh,0eeh	; 9cbc
	defb 0eeh,0dch,0feh,0eeh	; 9cc0
	defb 0edh,0dch,0eeh,0eeh	; 9cc4
	defb 0cch,0cch,0cch,0cch	; 9cc8
	defb 0eeh,0eeh,0eeh,0eeh	; 9ccc
	defb 0eeh,0eeh,0eeh,0eeh	; 9cd0
	defb 011h,011h,0ddh,0ddh	; 9cd4
	defb 011h,011h,011h,01dh	; 9cd8
	defb 011h,011h,011h,011h	; 9cdc
	defb 0eeh,0eeh,0eeh,0eeh	; 9ce0
	defb 0eeh,0eeh,0eeh,0eeh	; 9ce4
	defb 0cch,0cch,0cch,0cch	; 9ce8
	defb 0eeh,0dch,0eeh,0eeh	; 9cec
	defb 0eeh,0dch,0eeh,0eeh	; 9cf0
	defb 0ddh,0dbh,0eeh,0ddh	; 9cf4
	defb 0ddh,0cbh,0edh,0ddh	; 9cf8
	defb 0ddh,0cbh,0edh,0ddh	; 9cfc
	defb 0ddh,0ddh,0ddh,011h	; 9d00
	defb 0ddh,0ddh,0ddh,011h	; 9d04
	defb 0ddh,0ddh,0d1h,011h	; 9d08
	defb 0bbh,0bbh,0b1h,011h	; 9d0c
	defb 0ddh,0cbh,011h,011h	; 9d10
	defb 0cch,0c0h,011h,011h	; 9d14
	defb 0cch,0b0h,011h,011h	; 9d18
	defb 0cch,0b1h,011h,011h	; 9d1c
	defb 011h,055h,088h,077h	; 9d20
	defb 015h,088h,077h,086h	; 9d24
	defb 015h,087h,088h,067h	; 9d28
	defb 051h,087h,077h,055h	; 9d2c
	defb 051h,088h,051h,063h	; 9d30
	defb 051h,088h,056h,063h	; 9d34
	defb 055h,055h,083h,038h	; 9d38
	defb 031h,011h,055h,055h	; 9d3c
	defb 0cch,0b1h,011h,011h	; 9d40
	defb 0cbh,0b1h,011h,01bh	; 9d44
	defb 000h,011h,011h,01bh	; 9d48
	defb 0cch,011h,011h,0bbh	; 9d4c
	defb 0bbh,0b1h,01bh,0bbh	; 9d50
	defb 0bbh,0b1h,01bh,01bh	; 9d54
	defb 0bbh,0b1h,0bbh,0bch	; 9d58
	defb 000h,001h,0bch,0cch	; 9d5c
	defb 031h,088h,051h,033h	; 9d60
	defb 031h,088h,013h,031h	; 9d64
	defb 031h,088h,086h,078h	; 9d68
	defb 033h,033h,086h,068h	; 9d6c
	defb 0bbh,0bch,033h,033h	; 9d70
	defb 0bch,0cch,0cch,0cch	; 9d74
	defb 0cch,0bch,0cch,0cch	; 9d78
	defb 0cch,0cch,0cch,0bch	; 9d7c
	defb 011h,011h,011h,011h	; 9d80
	defb 067h,077h,011h,011h	; 9d84
	defb 077h,088h,075h,031h	; 9d88
	defb 078h,077h,051h,013h	; 9d8c
	defb 077h,088h,051h,013h	; 9d90
	defb 088h,075h,011h,033h	; 9d94
	defb 088h,085h,013h,013h	; 9d98
	defb 088h,083h,031h,013h	; 9d9c
	defb 01dh,0cbh,0edh,0ddh	; 9da0
	defb 01dh,0cbh,0edh,0ddh	; 9da4
	defb 011h,0cbh,0ddh,0ddh	; 9da8
	defb 011h,01bh,0bbh,0bbh	; 9dac
	defb 011h,011h,0ddh,0ddh	; 9db0
	defb 011h,011h,0cch,0cch	; 9db4
	defb 011h,011h,01ch,0cch	; 9db8
	defb 011h,011h,01ch,0cch	; 9dbc
	defb 055h,033h,013h,013h	; 9dc0
	defb 011h,013h,011h,013h	; 9dc4
	defb 088h,083h,011h,031h	; 9dc8
	defb 088h,083h,013h,011h	; 9dcc
	defb 088h,083h,031h,01bh	; 9dd0
	defb 033h,033h,01bh,0bbh	; 9dd4
	defb 0cch,0cch,0cch,0cch	; 9dd8
	defb 0cch,0cch,0cbh,0cch	; 9ddc
	defb 011h,011h,01ch,0cch	; 9de0
	defb 011h,01bh,011h,0cch	; 9de4
	defb 011h,0bbh,010h,000h	; 9de8
	defb 01bh,0bbh,0cch,0cch	; 9dec
	defb 0bbh,0bbh,0bch,0bbh	; 9df0
	defb 0bbh,01bh,0bbh,0bbh	; 9df4
	defb 0bbh,0bbh,0bbh,0bbh	; 9df8
	defb 0cch,0cbh,000h,000h	; 9dfc
	defb 0ffh,0edh,0ffh,0ffh	; 9e00
	defb 0ffh,0edh,0ffh,0ffh	; 9e04
	defb 0ffh,0edh,0ffh,0ffh	; 9e08
	defb 0eeh,0ech,0ffh,0eeh	; 9e0c
	defb 0eeh,0dch,0feh,0eeh	; 9e10
	defb 0eeh,0dch,0feh,0eeh	; 9e14
	defb 0eeh,0dch,0feh,0eeh	; 9e18
	defb 0eeh,0dch,0feh,0eeh	; 9e1c
	defb 0ffh,0ffh,0ffh,0ffh	; 9e20
	defb 0ffh,0ffh,0ffh,0ffh	; 9e24
	defb 0ffh,0ffh,0ffh,0ffh	; 9e28
	defb 0eeh,0eeh,0eeh,0eeh	; 9e2c
	defb 0eeh,0eeh,0eeh,0eeh	; 9e30
	defb 0eeh,0eeh,0eeh,0eeh	; 9e34
	defb 0eeh,0eeh,0eeh,0eeh	; 9e38
	defb 0eeh,0eeh,0eeh,0eeh	; 9e3c
	defb 0eeh,0dch,0feh,0eeh	; 9e40
	defb 0edh,0dch,0eeh,0eeh	; 9e44
	defb 0cch,0cch,0cch,0cch	; 9e48
	defb 0eeh,0eeh,0eeh,0eeh	; 9e4c
	defb 0eeh,0eeh,0eeh,0eeh	; 9e50
	defb 0ddh,0ddh,0ddh,0ddh	; 9e54
	defb 0ddh,0ddh,0ddh,0ddh	; 9e58
	defb 0ddh,0ddh,0ddh,0d1h	; 9e5c
	defb 0eeh,0eeh,0eeh,0eeh	; 9e60
	defb 0eeh,0eeh,0eeh,0eeh	; 9e64
	defb 0cch,0cch,0cch,0cch	; 9e68
	defb 0eeh,0dch,0eeh,0eeh	; 9e6c
	defb 0eeh,0dch,0eeh,0eeh	; 9e70
	defb 0ddh,0d1h,011h,011h	; 9e74
	defb 0d1h,011h,011h,011h	; 9e78
	defb 011h,011h,011h,011h	; 9e7c
	defb 0ffh,0edh,0ffh,0ffh	; 9e80
	defb 0ffh,0edh,0ffh,0ffh	; 9e84
	defb 0ffh,0edh,0ffh,0ffh	; 9e88
	defb 0eeh,0ech,0ffh,0eeh	; 9e8c
	defb 0eeh,0dch,0feh,0eeh	; 9e90
	defb 0eeh,0dch,0feh,0eeh	; 9e94
	defb 0eeh,0dch,0feh,0eeh	; 9e98
	defb 0eeh,0dch,0feh,0eeh	; 9e9c
	defb 0ffh,0ffh,0ffh,0ffh	; 9ea0
	defb 0ffh,0ffh,0ffh,0ffh	; 9ea4
	defb 0ffh,0ffh,0ffh,0ffh	; 9ea8
	defb 0eeh,0eeh,0eeh,0eeh	; 9eac
	defb 0eeh,0eeh,0eeh,0eeh	; 9eb0
	defb 0eeh,0eeh,0eeh,0eeh	; 9eb4
	defb 0eeh,0eeh,0eeh,0eeh	; 9eb8
	defb 0eeh,0eeh,0eeh,0eeh	; 9ebc
	defb 0eeh,0dch,0feh,0eeh	; 9ec0
	defb 0edh,0dch,0eeh,0eeh	; 9ec4
	defb 0cch,0cch,0cch,0cch	; 9ec8
	defb 0eeh,0eeh,0eeh,0eeh	; 9ecc
	defb 0eeh,0eeh,0eeh,0eeh	; 9ed0
	defb 011h,011h,0ddh,0ddh	; 9ed4
	defb 011h,011h,011h,01dh	; 9ed8
	defb 011h,011h,011h,011h	; 9edc
	defb 0eeh,0eeh,0eeh,0eeh	; 9ee0
	defb 0eeh,0eeh,0eeh,0eeh	; 9ee4
	defb 0cch,0cch,0cch,0cch	; 9ee8
	defb 0eeh,0dch,0eeh,0eeh	; 9eec
	defb 0eeh,0dch,0eeh,0eeh	; 9ef0
	defb 0ddh,0dbh,0eeh,0ddh	; 9ef4
	defb 0ddh,0cbh,0edh,0ddh	; 9ef8
	defb 0ddh,0cbh,0edh,0ddh	; 9efc
	defb 0ddh,0ddh,0ddh,011h	; 9f00
	defb 0ddh,0ddh,0ddh,011h	; 9f04
	defb 0ddh,0ddh,0d1h,011h	; 9f08
	defb 0bbh,0bbh,0b1h,011h	; 9f0c
	defb 0ddh,0cbh,011h,011h	; 9f10
	defb 0cch,0c0h,011h,011h	; 9f14
	defb 0cch,0b0h,011h,011h	; 9f18
	defb 0cch,0b1h,011h,011h	; 9f1c
	defb 011h,011h,011h,011h	; 9f20
	defb 011h,011h,011h,011h	; 9f24
	defb 011h,011h,011h,011h	; 9f28
	defb 011h,011h,011h,011h	; 9f2c
	defb 011h,011h,011h,011h	; 9f30
	defb 011h,011h,011h,011h	; 9f34
	defb 011h,011h,011h,011h	; 9f38
	defb 011h,011h,011h,0bbh	; 9f3c
	defb 0cch,0b1h,011h,011h	; 9f40
	defb 0cbh,0b1h,011h,011h	; 9f44
	defb 000h,011h,011h,01bh	; 9f48
	defb 0cch,011h,011h,0bbh	; 9f4c
	defb 0bbh,0b1h,01bh,0bbh	; 9f50
	defb 0bbh,0b1h,01bh,01bh	; 9f54
	defb 0bbh,0b1h,0bbh,0bch	; 9f58
	defb 000h,001h,0bch,0cch	; 9f5c
	defb 011h,0bbh,0bbh,0bbh	; 9f60
	defb 0bbh,0b1h,0bbh,0bbh	; 9f64
	defb 0bbh,0bbh,0bbh,0bbh	; 9f68
	defb 0bbh,0bbh,0bbh,0cch	; 9f6c
	defb 0bbh,0bch,0cch,0cch	; 9f70
	defb 0bch,0cch,0cch,0bch	; 9f74
	defb 0cch,0bch,0cch,0cch	; 9f78
	defb 0cch,0cch,0cch,0bch	; 9f7c
	defb 011h,011h,011h,011h	; 9f80
	defb 011h,011h,011h,011h	; 9f84
	defb 011h,011h,011h,011h	; 9f88
	defb 011h,011h,011h,011h	; 9f8c
	defb 011h,011h,011h,011h	; 9f90
	defb 011h,011h,011h,011h	; 9f94
	defb 011h,0bbh,0bbh,0bbh	; 9f98
	defb 0bbh,0bbh,01bh,0bbh	; 9f9c
	defb 01dh,0cbh,0edh,0ddh	; 9fa0
	defb 01dh,0cbh,0edh,0ddh	; 9fa4
	defb 011h,0cbh,0ddh,0ddh	; 9fa8
	defb 011h,01bh,0bbh,0bbh	; 9fac
	defb 011h,011h,0ddh,0ddh	; 9fb0
	defb 011h,011h,0cch,0cch	; 9fb4
	defb 011h,011h,01ch,0cch	; 9fb8
	defb 0bbh,011h,01ch,0cch	; 9fbc
	defb 0bbh,0bbh,0bbh,0bbh	; 9fc0
	defb 0bbh,0bbh,0bbh,0bbh	; 9fc4
	defb 0bbh,0cch,0cch,0cbh	; 9fc8
	defb 0cch,0cbh,0cch,0cch	; 9fcc
	defb 01ch,0cch,0cbh,0cch	; 9fd0
	defb 0cch,0cch,0cch,0cch	; 9fd4
	defb 0cch,0cch,0cch,0cch	; 9fd8
	defb 0cch,0cch,0cbh,0cch	; 9fdc
	defb 01bh,0b1h,01ch,0cch	; 9fe0
	defb 0bbh,0bbh,011h,0cch	; 9fe4
	defb 0bbh,0bbh,010h,000h	; 9fe8
	defb 0cbh,0bbh,0cch,0cch	; 9fec
	defb 0bch,0bbh,0bch,0bbh	; 9ff0
	defb 0cbh,01bh,0bbh,0bbh	; 9ff4
	defb 0bch,0bbh,0bbh,0bbh	; 9ff8
	defb 0cch,0cbh,000h,000h	; 9ffc

; ----------------------------------------------------------------------
; DATOS ICONOS: Los dibujos de los 64 hechizos, de 16 x 16
;   0xa000..0xc000  (8192 bytes)
DATA_ICONOS:
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a000  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a008  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a010  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a018  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a020  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a028  ........
	defb 010h,000h,083h,080h,000h,000h,000h,001h	; a030  ........
	defb 010h,003h,053h,058h,088h,000h,000h,001h	; a038  ..SX....
	defb 010h,003h,035h,053h,038h,088h,080h,001h	; a040  ..5S8...
	defb 010h,000h,083h,088h,080h,000h,000h,001h	; a048  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a050  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a058  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a060  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a068  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a070  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a078  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a080  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a088  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a090  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a098  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a0a0  ........
	defb 010h,000h,00dh,0ddh,0ddh,0d0h,000h,001h	; a0a8  ........
	defb 010h,00dh,0ddh,0ddh,0ddh,0ddh,0d0h,001h	; a0b0  ........
	defb 010h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,001h	; a0b8  ........
	defb 010h,0edh,0ddh,0ddh,0ddh,0ddh,0dch,001h	; a0c0  ........
	defb 010h,00eh,0edh,0ddh,0ddh,0ddh,0c0h,001h	; a0c8  ........
	defb 010h,000h,00eh,0eeh,0eeh,0d0h,000h,001h	; a0d0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a0d8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a0e0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a0e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a0f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a0f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a100  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a108  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a110  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a118  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a120  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a128  ........
	defb 010h,077h,070h,000h,007h,000h,000h,001h	; a130  .wp.....
	defb 010h,000h,007h,077h,070h,000h,000h,001h	; a138  ...wp...
	defb 010h,000h,000h,007h,077h,070h,000h,001h	; a140  ....wp..
	defb 010h,000h,000h,070h,000h,007h,077h,001h	; a148  ...p..w.
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a150  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a158  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a160  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a168  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a170  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a178  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a180  ........
	defb 010h,008h,000h,000h,000h,000h,080h,001h	; a188  ........
	defb 010h,000h,030h,030h,003h,000h,000h,001h	; a190  ..00....
	defb 010h,000h,080h,038h,003h,003h,000h,001h	; a198  ...8....
	defb 010h,000h,000h,080h,003h,053h,000h,001h	; a1a0  .....S..
	defb 010h,000h,030h,000h,083h,053h,000h,001h	; a1a8  ..0..S..
	defb 010h,000h,030h,083h,008h,033h,080h,001h	; a1b0  ..0..3..
	defb 010h,008h,030h,053h,008h,008h,080h,001h	; a1b8  ..0S....
	defb 010h,003h,055h,053h,050h,008h,000h,001h	; a1c0  ..USP...
	defb 010h,083h,055h,053h,083h,030h,008h,001h	; a1c8  ..US.0..
	defb 010h,083h,055h,033h,083h,053h,000h,001h	; a1d0  ..U3.S..
	defb 010h,008h,033h,088h,053h,055h,038h,001h	; a1d8  ..3.SU8.
	defb 010h,008h,088h,035h,053h,053h,038h,001h	; a1e0  ...5SS8.
	defb 010h,000h,088h,033h,033h,038h,088h,001h	; a1e8  ...338..
	defb 010h,000h,008h,088h,088h,088h,000h,001h	; a1f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a1f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a200  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a208  ........
	defb 010h,000h,000h,00fh,0d0h,000h,000h,001h	; a210  ........
	defb 010h,000h,000h,0ceh,0cbh,000h,000h,001h	; a218  ........
	defb 010h,000h,00fh,0dch,0cbh,010h,000h,001h	; a220  ........
	defb 010h,000h,00fh,0eeh,0dbh,010h,000h,001h	; a228  ........
	defb 010h,000h,0feh,0feh,0cbh,011h,000h,001h	; a230  ........
	defb 010h,000h,0feh,0feh,0cbh,011h,000h,001h	; a238  ........
	defb 010h,000h,0feh,0feh,0cbh,011h,000h,001h	; a240  ........
	defb 010h,00fh,0feh,0feh,0cbh,011h,000h,001h	; a248  ........
	defb 010h,00fh,0efh,0edh,0cbh,011h,010h,001h	; a250  ........
	defb 010h,00fh,0efh,0edh,0cbh,011h,010h,001h	; a258  ........
	defb 010h,000h,0efh,0edh,0cbh,011h,000h,001h	; a260  ........
	defb 010h,000h,000h,0edh,0cbh,000h,000h,001h	; a268  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a270  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a278  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a280  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a288  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a290  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a298  ........
	defb 010h,000h,000h,000h,050h,000h,000h,001h	; a2a0  ....P...
	defb 010h,000h,008h,050h,050h,080h,000h,001h	; a2a8  ...PP...
	defb 010h,000h,000h,005h,050h,050h,000h,001h	; a2b0  ....PP..
	defb 010h,000h,055h,055h,055h,000h,000h,001h	; a2b8  ..UUU...
	defb 010h,000h,000h,055h,055h,055h,000h,001h	; a2c0  ...UUU..
	defb 010h,000h,005h,005h,050h,000h,000h,001h	; a2c8  ....P...
	defb 010h,000h,008h,005h,005h,080h,000h,001h	; a2d0  ........
	defb 010h,000h,000h,005h,000h,000h,000h,001h	; a2d8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a2e0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a2e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a2f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a2f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a300  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a308  ........
	defb 010h,000h,000h,000h,000h,000h,007h,001h	; a310  ........
	defb 010h,000h,000h,000h,000h,000h,0f0h,001h	; a318  ........
	defb 010h,000h,000h,000h,00fh,00fh,070h,001h	; a320  ......p.
	defb 010h,000h,000h,000h,000h,070h,000h,001h	; a328  .....p..
	defb 010h,000h,000h,0f0h,070h,0ffh,000h,001h	; a330  ....p...
	defb 010h,000h,000h,00fh,000h,070h,000h,001h	; a338  .....p..
	defb 010h,070h,0f0h,070h,000h,000h,000h,001h	; a340  .p.p....
	defb 010h,000h,000h,007h,00fh,000h,000h,001h	; a348  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a350  ........
	defb 010h,070h,00fh,00fh,000h,000h,000h,001h	; a358  .p......
	defb 010h,000h,070h,000h,000h,000h,000h,001h	; a360  ..p.....
	defb 010h,000h,00fh,000h,000h,000h,000h,001h	; a368  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a370  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a378  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a380  ........
	defb 010h,000h,00fh,00fh,0f0h,0f0h,000h,001h	; a388  ........
	defb 010h,000h,00fh,0ffh,0ffh,0f0h,000h,001h	; a390  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a398  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a3a0  ........
	defb 010h,000h,0ffh,0ffh,0ffh,0ffh,000h,001h	; a3a8  ........
	defb 010h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h	; a3b0  ........
	defb 010h,0ffh,0f0h,0ffh,0ffh,00fh,0ffh,001h	; a3b8  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a3c0  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a3c8  ........
	defb 010h,000h,00fh,0ffh,0ffh,0f0h,000h,001h	; a3d0  ........
	defb 010h,000h,00fh,0f0h,00fh,0f1h,010h,001h	; a3d8  ........
	defb 010h,000h,00fh,0f0h,01fh,0f1h,011h,001h	; a3e0  ........
	defb 010h,000h,0ffh,0f1h,01fh,0ffh,011h,001h	; a3e8  ........
	defb 010h,000h,0ffh,0f1h,00fh,0ffh,010h,001h	; a3f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a3f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a400  ........
	defb 010h,000h,000h,000h,008h,000h,000h,001h	; a408  ........
	defb 010h,080h,000h,000h,008h,000h,000h,001h	; a410  ........
	defb 010h,008h,000h,080h,088h,000h,000h,001h	; a418  ........
	defb 010h,008h,088h,033h,038h,000h,000h,001h	; a420  ...38...
	defb 010h,000h,083h,053h,055h,038h,000h,081h	; a428  ...SU8..
	defb 010h,000h,035h,053h,035h,038h,088h,001h	; a430  ..5S58..
	defb 010h,000h,035h,083h,033h,055h,080h,001h	; a438  ..5.3U..
	defb 010h,008h,035h,035h,033h,053h,000h,001h	; a440  ..553S..
	defb 010h,088h,035h,053h,035h,053h,000h,001h	; a448  ..5S5S..
	defb 018h,088h,033h,035h,058h,058h,080h,001h	; a450  ..35XX..
	defb 010h,000h,008h,035h,033h,038h,088h,001h	; a458  ...538..
	defb 010h,000h,000h,003h,088h,000h,000h,001h	; a460  ........
	defb 010h,000h,000h,008h,080h,000h,000h,001h	; a468  ........
	defb 010h,000h,000h,008h,000h,000h,000h,001h	; a470  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a478  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a480  ........
	defb 010h,000h,000h,000h,000h,000h,007h,001h	; a488  ........
	defb 010h,000h,000h,000h,000h,000h,007h,001h	; a490  ........
	defb 010h,000h,000h,000h,000h,077h,070h,001h	; a498  .....wp.
	defb 010h,000h,000h,000h,077h,007h,000h,001h	; a4a0  ....w...
	defb 010h,000h,007h,077h,000h,007h,000h,001h	; a4a8  ...w....
	defb 010h,000h,070h,000h,000h,070h,000h,001h	; a4b0  ..p..p..
	defb 010h,007h,070h,000h,000h,070h,000h,001h	; a4b8  ..p..p..
	defb 010h,070h,007h,000h,007h,000h,000h,001h	; a4c0  .p......
	defb 010h,070h,007h,000h,000h,070h,000h,001h	; a4c8  .p...p..
	defb 017h,000h,007h,000h,000h,070h,000h,001h	; a4d0  .....p..
	defb 010h,000h,070h,000h,000h,007h,000h,001h	; a4d8  ..p.....
	defb 010h,000h,070h,000h,000h,007h,000h,001h	; a4e0  ..p.....
	defb 010h,000h,000h,000h,000h,077h,000h,001h	; a4e8  .....w..
	defb 010h,000h,000h,000h,007h,000h,070h,001h	; a4f0  ......p.
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a4f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a500  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a508  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a510  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a518  ........
	defb 010h,000h,000h,000h,011h,010h,000h,001h	; a520  ........
	defb 010h,000h,011h,011h,011h,011h,010h,001h	; a528  ........
	defb 010h,001h,011h,011h,011h,011h,011h,001h	; a530  ........
	defb 010h,011h,011h,011h,011h,011h,011h,001h	; a538  ........
	defb 010h,011h,011h,011h,011h,011h,011h,001h	; a540  ........
	defb 010h,011h,011h,011h,011h,011h,010h,001h	; a548  ........
	defb 010h,001h,011h,011h,011h,010h,000h,001h	; a550  ........
	defb 010h,000h,001h,011h,010h,000h,000h,001h	; a558  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a560  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a568  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a570  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a578  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a580  ........
	defb 010h,000h,000h,0eeh,0eeh,000h,000h,001h	; a588  ........
	defb 010h,000h,0efh,0edh,0ddh,0cch,000h,001h	; a590  ........
	defb 010h,00eh,0feh,0ddh,0dch,0cch,0b0h,001h	; a598  ........
	defb 010h,00eh,0e1h,01dh,0c1h,01ch,0b0h,001h	; a5a0  ........
	defb 010h,00eh,0edh,01dh,0c1h,0cbh,0b0h,001h	; a5a8  ........
	defb 010h,000h,0ddh,0ddh,0cch,0bbh,000h,001h	; a5b0  ........
	defb 010h,000h,00dh,0dch,0bch,0b0h,000h,001h	; a5b8  ........
	defb 010h,0d0h,00ch,0ddh,0cbh,0b0h,000h,001h	; a5c0  ........
	defb 010h,0c0h,000h,0cch,0bbh,000h,00dh,001h	; a5c8  ........
	defb 010h,00ch,000h,000h,000h,00dh,0d0h,001h	; a5d0  ........
	defb 010h,00ch,000h,000h,00dh,0d0h,000h,001h	; a5d8  ........
	defb 010h,000h,000h,00dh,0d0h,000h,000h,001h	; a5e0  ........
	defb 010h,000h,0edh,0d0h,000h,000h,000h,001h	; a5e8  ........
	defb 010h,000h,0cbh,000h,000h,000h,000h,001h	; a5f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a5f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a600  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a608  ........
	defb 010h,000h,000h,088h,088h,000h,000h,001h	; a610  ........
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; a618  ........
	defb 010h,008h,088h,033h,033h,088h,080h,001h	; a620  ...33...
	defb 010h,008h,083h,055h,055h,038h,080h,001h	; a628  ...UU8..
	defb 010h,088h,035h,05eh,0e5h,053h,088h,001h	; a630  ..5^.S..
	defb 010h,088h,035h,0efh,0feh,053h,088h,001h	; a638  ..5..S..
	defb 010h,088h,035h,0efh,0feh,053h,088h,001h	; a640  ..5..S..
	defb 010h,088h,035h,05eh,0e5h,053h,088h,001h	; a648  ..5^.S..
	defb 010h,008h,083h,055h,055h,038h,080h,001h	; a650  ...UU8..
	defb 010h,008h,088h,033h,033h,088h,080h,001h	; a658  ...33...
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; a660  ........
	defb 010h,000h,000h,088h,088h,000h,000h,001h	; a668  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a670  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a678  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a680  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a688  ........
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; a690  ....P...
	defb 010h,000h,005h,05ch,0c5h,050h,000h,001h	; a698  ...\.P..
	defb 010h,055h,05ch,0cch,0cch,0c5h,055h,001h	; a6a0  .U\...U.
	defb 010h,05ch,0cch,0cch,0cch,0cch,015h,001h	; a6a8  .\......
	defb 010h,05ch,0cch,0cch,0cch,0cch,015h,001h	; a6b0  .\......
	defb 010h,05ch,0cch,0cch,0cch,0cch,015h,001h	; a6b8  .\......
	defb 010h,05ch,0cch,0cch,0cch,0cch,015h,001h	; a6c0  .\......
	defb 010h,05ch,0cch,0cch,0cch,0cch,015h,001h	; a6c8  .\......
	defb 010h,005h,0cch,0cch,0cch,0c1h,050h,001h	; a6d0  ......P.
	defb 010h,000h,05ch,0cch,0c1h,015h,000h,001h	; a6d8  ..\.....
	defb 010h,000h,005h,05ch,015h,050h,000h,001h	; a6e0  ...\.P..
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; a6e8  ....P...
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a6f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a6f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a700  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a708  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a710  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a718  ........
	defb 010h,000h,00fh,000h,000h,0f0h,000h,001h	; a720  ........
	defb 010h,000h,0f0h,000h,000h,00fh,000h,001h	; a728  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a730  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a738  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a740  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a748  ........
	defb 010h,000h,0f0h,000h,000h,00fh,000h,001h	; a750  ........
	defb 010h,000h,00fh,000h,000h,0f0h,000h,001h	; a758  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a760  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a768  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a770  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a778  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a780  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a788  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a790  ........
	defb 010h,000h,000h,0f0h,000h,000h,000h,001h	; a798  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a7a0  ........
	defb 010h,000h,000h,000h,080h,00fh,000h,001h	; a7a8  ........
	defb 010h,000h,008h,000h,000h,000h,000h,001h	; a7b0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a7b8  ........
	defb 010h,008h,000h,00fh,000h,000h,080h,001h	; a7c0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a7c8  ........
	defb 010h,000h,0f0h,000h,000h,000h,000h,001h	; a7d0  ........
	defb 010h,000h,000h,000h,000h,0f0h,000h,001h	; a7d8  ........
	defb 010h,000h,000h,008h,000h,000h,000h,001h	; a7e0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a7e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a7f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a7f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a800  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a808  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a810  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a818  ........
	defb 010h,000h,00eh,0eeh,0eeh,0e0h,000h,001h	; a820  ........
	defb 010h,000h,00eh,022h,022h,010h,000h,001h	; a828  ...""...
	defb 010h,000h,00eh,027h,077h,010h,000h,001h	; a830  ...'w...
	defb 010h,000h,00eh,027h,077h,010h,000h,001h	; a838  ...'w...
	defb 010h,000h,00eh,027h,077h,010h,000h,001h	; a840  ...'w...
	defb 010h,000h,00eh,027h,077h,010h,000h,001h	; a848  ...'w...
	defb 010h,000h,00eh,027h,077h,010h,000h,001h	; a850  ...'w...
	defb 010h,000h,00eh,011h,011h,010h,000h,001h	; a858  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a860  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a868  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a870  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a878  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a880  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a888  ........
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; a890  ....P...
	defb 010h,000h,005h,05ch,015h,050h,000h,001h	; a898  ...\.P..
	defb 010h,055h,05ch,0cch,011h,015h,055h,001h	; a8a0  .U\...U.
	defb 010h,05ch,0cch,0cch,018h,011h,015h,001h	; a8a8  .\......
	defb 010h,05ch,0cch,0cch,088h,081h,015h,001h	; a8b0  .\......
	defb 010h,05ch,0cch,0c8h,088h,088h,015h,001h	; a8b8  .\......
	defb 010h,05ch,0cch,088h,081h,088h,085h,001h	; a8c0  .\......
	defb 010h,05ch,0c8h,088h,011h,018h,085h,001h	; a8c8  .\......
	defb 010h,005h,088h,08ch,011h,011h,050h,001h	; a8d0  ......P.
	defb 010h,000h,058h,0cch,011h,015h,000h,001h	; a8d8  ..X.....
	defb 010h,000h,005h,05ch,015h,050h,000h,001h	; a8e0  ...\.P..
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; a8e8  ....P...
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a8f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a8f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a900  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a908  ........
	defb 010h,000h,0ffh,000h,000h,0ffh,000h,001h	; a910  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a918  ........
	defb 010h,0f0h,000h,000h,000h,000h,00fh,001h	; a920  ........
	defb 010h,0f0h,000h,000h,000h,000h,00fh,001h	; a928  ........
	defb 01fh,000h,000h,000h,000h,000h,000h,0f1h	; a930  ........
	defb 01fh,000h,000h,000h,000h,000h,000h,0f1h	; a938  ........
	defb 01fh,000h,000h,000h,000h,000h,000h,0f1h	; a940  ........
	defb 01fh,000h,000h,000h,000h,000h,000h,0f1h	; a948  ........
	defb 010h,0f0h,000h,000h,000h,000h,00fh,001h	; a950  ........
	defb 010h,0f0h,000h,000h,000h,000h,00fh,001h	; a958  ........
	defb 010h,00fh,000h,000h,000h,000h,0f0h,001h	; a960  ........
	defb 010h,000h,0ffh,000h,000h,0ffh,000h,001h	; a968  ........
	defb 010h,000h,000h,0ffh,0ffh,000h,000h,001h	; a970  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a978  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a980  ........
	defb 010h,000h,000h,000h,080h,000h,000h,001h	; a988  ........
	defb 010h,000h,0f0h,080h,000h,000h,000h,001h	; a990  ........
	defb 010h,000h,000h,000h,00fh,008h,000h,001h	; a998  ........
	defb 010h,008h,000h,008h,000h,000h,000h,001h	; a9a0  ........
	defb 010h,000h,00fh,000h,000h,080h,0f0h,001h	; a9a8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; a9b0  ........
	defb 01fh,000h,080h,000h,0f0h,080h,080h,001h	; a9b8  ........
	defb 010h,000h,000h,080h,000h,000h,000h,081h	; a9c0  ........
	defb 010h,000h,000h,000h,0f0h,00fh,000h,001h	; a9c8  ........
	defb 010h,080h,0f0h,000h,000h,000h,00fh,001h	; a9d0  ........
	defb 010h,000h,000h,0f0h,080h,000h,000h,001h	; a9d8  ........
	defb 010h,00fh,000h,000h,000h,0f0h,080h,001h	; a9e0  ........
	defb 010h,000h,008h,000h,000h,000h,000h,001h	; a9e8  ........
	defb 010h,000h,000h,000h,0f0h,000h,000h,001h	; a9f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; a9f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aa00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aa08  ........
	defb 010h,000h,0ffh,0ffh,0ffh,0ffh,000h,001h	; aa10  ........
	defb 010h,000h,0f2h,022h,022h,021h,000h,001h	; aa18  ...""!..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa20  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa28  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa30  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa38  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa40  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa48  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa50  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa58  ...wwq..
	defb 010h,000h,0f2h,077h,077h,071h,000h,001h	; aa60  ...wwq..
	defb 010h,000h,0f1h,011h,011h,011h,000h,001h	; aa68  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aa70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aa78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aa80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aa88  ........
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; aa90  ....P...
	defb 010h,000h,005h,05ch,015h,050h,000h,001h	; aa98  ...\.P..
	defb 010h,055h,05ch,0cch,011h,015h,055h,001h	; aaa0  .U\...U.
	defb 010h,05ch,0cch,0cch,017h,011h,015h,001h	; aaa8  .\......
	defb 010h,05ch,0cch,0cch,077h,071h,015h,001h	; aab0  .\..wq..
	defb 010h,05ch,0cch,0c7h,077h,077h,015h,001h	; aab8  .\..ww..
	defb 010h,05ch,0cch,077h,071h,077h,075h,001h	; aac0  .\.wqwu.
	defb 010h,05ch,0c7h,077h,011h,017h,075h,001h	; aac8  .\.w..u.
	defb 010h,005h,077h,07ch,011h,011h,050h,001h	; aad0  ..w|..P.
	defb 010h,000h,057h,0cch,011h,015h,000h,001h	; aad8  ..W.....
	defb 010h,000h,005h,05ch,015h,050h,000h,001h	; aae0  ...\.P..
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; aae8  ....P...
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aaf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aaf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ab00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ab08  ........
	defb 010h,0f0h,000h,000h,000h,000h,000h,001h	; ab10  ........
	defb 010h,00fh,0f0h,000h,000h,000h,000h,001h	; ab18  ........
	defb 010h,00eh,0ffh,0f0h,000h,000h,000h,001h	; ab20  ........
	defb 010h,000h,0efh,0feh,000h,000h,000h,001h	; ab28  ........
	defb 010h,000h,0eeh,0eeh,000h,000h,000h,001h	; ab30  ........
	defb 010h,000h,00dh,0deh,0e0h,000h,000h,001h	; ab38  ........
	defb 010h,000h,000h,00dh,0eeh,000h,050h,001h	; ab40  ......P.
	defb 010h,000h,000h,000h,0deh,0e5h,000h,001h	; ab48  ........
	defb 010h,000h,000h,000h,00dh,058h,000h,001h	; ab50  .....X..
	defb 010h,000h,000h,000h,005h,088h,080h,001h	; ab58  ........
	defb 010h,000h,000h,000h,050h,008h,085h,001h	; ab60  ....P...
	defb 010h,000h,000h,000h,000h,000h,055h,001h	; ab68  ......U.
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ab70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ab78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ab80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ab88  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ab90  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ab98  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aba0  ........
	defb 010h,077h,077h,077h,077h,077h,000h,001h	; aba8  .wwwww..
	defb 010h,077h,077h,077h,077h,070h,000h,001h	; abb0  .wwwwp..
	defb 010h,000h,000h,007h,077h,000h,000h,001h	; abb8  ....w...
	defb 010h,000h,000h,077h,070h,000h,000h,001h	; abc0  ...wp...
	defb 010h,000h,007h,077h,077h,077h,077h,001h	; abc8  ...wwww.
	defb 010h,000h,077h,077h,077h,077h,077h,001h	; abd0  ..wwwww.
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; abd8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; abe0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; abe8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; abf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; abf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ac00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac08  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac10  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac18  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac20  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac28  ........
	defb 010h,010h,000h,010h,001h,000h,001h,001h	; ac30  ........
	defb 010h,001h,011h,000h,000h,011h,010h,001h	; ac38  ........
	defb 010h,000h,000h,001h,000h,000h,000h,001h	; ac40  ........
	defb 010h,000h,000h,010h,000h,000h,000h,001h	; ac48  ........
	defb 010h,000h,000h,011h,010h,000h,000h,001h	; ac50  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac58  ........
	defb 010h,000h,008h,088h,088h,080h,000h,001h	; ac60  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac68  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ac78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ac80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac88  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac90  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ac98  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; aca0  ........
	defb 010h,000h,000h,000h,0f0h,000h,000h,001h	; aca8  ........
	defb 010h,000h,000h,0efh,0ddh,000h,000h,001h	; acb0  ........
	defb 010h,000h,00eh,0ebh,0bbh,0b0h,000h,001h	; acb8  ........
	defb 010h,000h,0ddh,0cch,0bbh,011h,000h,001h	; acc0  ........
	defb 010h,000h,0ddh,0cch,0c1h,011h,000h,001h	; acc8  ........
	defb 010h,000h,00dh,0dch,0c1h,000h,000h,001h	; acd0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; acd8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ace0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ace8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; acf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; acf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ad00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ad08  ........
	defb 010h,000h,000h,070h,000h,000h,000h,001h	; ad10  ...p....
	defb 010h,000h,000h,007h,000h,000h,000h,001h	; ad18  ........
	defb 010h,000h,000h,007h,070h,000h,000h,001h	; ad20  ....p...
	defb 010h,000h,000h,007h,070h,000h,000h,001h	; ad28  ....p...
	defb 010h,000h,000h,077h,070h,000h,000h,001h	; ad30  ...wp...
	defb 010h,000h,000h,077h,000h,000h,000h,001h	; ad38  ...w....
	defb 010h,000h,000h,007h,000h,000h,000h,001h	; ad40  ........
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; ad48  ....p...
	defb 010h,000h,000h,007h,077h,000h,000h,001h	; ad50  ....w...
	defb 010h,000h,000h,077h,000h,000h,000h,001h	; ad58  ...w....
	defb 010h,000h,000h,070h,000h,000h,000h,001h	; ad60  ...p....
	defb 010h,000h,000h,007h,000h,000h,000h,001h	; ad68  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ad70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ad78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ad80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ad88  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ad90  ........
	defb 010h,000h,001h,011h,001h,010h,000h,001h	; ad98  ........
	defb 010h,000h,01dh,0ddh,01dh,0d1h,010h,001h	; ada0  ........
	defb 010h,001h,01dh,0d1h,0ddh,0ddh,0d1h,001h	; ada8  ........
	defb 010h,01dh,01dh,0d1h,0ddh,01dh,0ddh,011h	; adb0  ........
	defb 011h,0ddh,0ddh,01dh,0d1h,0ddh,01dh,011h	; adb8  ........
	defb 011h,0ddh,0ddh,0ddh,0d1h,0ddh,0d1h,011h	; adc0  ........
	defb 010h,01dh,0d1h,0ddh,0ddh,0d1h,0ddh,011h	; adc8  ........
	defb 010h,001h,01dh,0d1h,0ddh,0ddh,011h,001h	; add0  ........
	defb 010h,000h,001h,0ddh,011h,0ddh,010h,001h	; add8  ........
	defb 010h,000h,000h,011h,000h,011h,000h,001h	; ade0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ade8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; adf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; adf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ae00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ae08  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ae10  ........
	defb 010h,000h,000h,000h,0f0h,000h,000h,001h	; ae18  ........
	defb 010h,000h,000h,00fh,0ddh,000h,000h,001h	; ae20  ........
	defb 010h,000h,000h,0ech,0cdh,0c0h,000h,001h	; ae28  ........
	defb 010h,000h,00eh,0ech,0cch,0cbh,000h,001h	; ae30  ........
	defb 010h,000h,0eeh,0ech,0cbh,0bbh,010h,001h	; ae38  ........
	defb 010h,00dh,0eeh,0cbh,0bbh,0bbh,010h,001h	; ae40  ........
	defb 010h,0ddh,0ddh,0cch,0bbh,0b1h,010h,001h	; ae48  ........
	defb 010h,0ddh,0ddh,0cch,0cbh,0b1h,011h,001h	; ae50  ........
	defb 010h,00dh,0ddh,0cch,0cch,011h,011h,001h	; ae58  ........
	defb 010h,000h,00dh,0cch,0cch,000h,000h,001h	; ae60  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ae68  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ae70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ae78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ae80  ........
	defb 010h,000h,0d0h,000h,000h,00dh,000h,001h	; ae88  ........
	defb 010h,000h,0d0h,000h,000h,00dh,000h,001h	; ae90  ........
	defb 010h,000h,0ddh,00dh,0d0h,0ddh,000h,001h	; ae98  ........
	defb 010h,000h,0ddh,0ddh,0ddh,0ddh,000h,001h	; aea0  ........
	defb 010h,0d0h,0ddh,0ddh,0ddh,0ddh,00dh,001h	; aea8  ........
	defb 010h,0ddh,0d8h,0ddh,0ddh,08dh,0ddh,001h	; aeb0  ........
	defb 010h,00dh,0ddh,08dh,0d8h,0ddh,0d0h,001h	; aeb8  ........
	defb 010h,00dh,0ddh,0ddh,0ddh,0ddh,0d0h,001h	; aec0  ........
	defb 010h,000h,0ddh,0ddh,0ddh,0ddh,000h,001h	; aec8  ........
	defb 010h,000h,0d1h,0ddh,0ddh,01dh,000h,001h	; aed0  ........
	defb 010h,000h,0ddh,01dh,0d1h,0ddh,000h,001h	; aed8  ........
	defb 010h,000h,00dh,011h,011h,0d0h,000h,001h	; aee0  ........
	defb 010h,000h,00dh,0d1h,01dh,0d0h,000h,001h	; aee8  ........
	defb 010h,000h,000h,0ddh,0ddh,000h,000h,001h	; aef0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aef8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; af00  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; af08  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; af10  ........
	defb 010h,000h,0e0h,000h,000h,000h,000h,001h	; af18  ........
	defb 010h,00eh,0edh,0d0h,000h,000h,000h,001h	; af20  ........
	defb 010h,0ddh,0cdh,0cch,000h,000h,000h,001h	; af28  ........
	defb 010h,0ddh,0cch,0bbh,000h,000h,000h,001h	; af30  ........
	defb 010h,00ch,0cbh,0b0h,000h,000h,000h,001h	; af38  ........
	defb 010h,000h,000h,001h,001h,000h,000h,001h	; af40  ........
	defb 010h,000h,000h,000h,011h,000h,000h,001h	; af48  ........
	defb 010h,000h,000h,001h,011h,008h,000h,001h	; af50  ........
	defb 010h,000h,000h,000h,005h,088h,080h,001h	; af58  ........
	defb 010h,000h,000h,000h,088h,058h,058h,001h	; af60  .....XX.
	defb 010h,000h,000h,008h,005h,088h,080h,001h	; af68  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; af70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; af78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; af80  ........
	defb 010h,000h,088h,000h,0b0h,000h,000h,001h	; af88  ........
	defb 010h,008h,080h,00bh,010h,000h,000h,001h	; af90  ........
	defb 010h,098h,000h,0bbh,010h,000h,090h,001h	; af98  ........
	defb 018h,09bh,000h,011h,010h,00bh,090h,001h	; afa0  ........
	defb 018h,0bbh,0b1h,019h,011h,0bbh,011h,001h	; afa8  ........
	defb 010h,0bbh,0b1h,0e9h,0e1h,0bbh,011h,001h	; afb0  ........
	defb 010h,0bbh,0bbh,0eeh,0ebh,0b1h,011h,001h	; afb8  ........
	defb 010h,001h,01bh,0beh,0b1h,011h,010h,001h	; afc0  ........
	defb 010h,000h,000h,0bbh,011h,000h,000h,001h	; afc8  ........
	defb 010h,000h,000h,0bbh,011h,011h,010h,001h	; afd0  ........
	defb 010h,000h,000h,0bbh,0b1h,011h,011h,001h	; afd8  ........
	defb 010h,000h,00bh,0bbh,0b1h,011h,010h,001h	; afe0  ........
	defb 010h,000h,00bh,0bbh,0b1h,010h,000h,001h	; afe8  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; aff0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; aff8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b000  ........
	defb 010h,000h,080h,000h,000h,000h,000h,001h	; b008  ........
	defb 010h,008h,080h,000h,000h,000h,000h,001h	; b010  ........
	defb 010h,083h,080h,000h,000h,000h,000h,001h	; b018  ........
	defb 010h,085h,033h,080h,000h,000h,000h,001h	; b020  ..3.....
	defb 010h,083h,053h,080h,000h,000h,000h,001h	; b028  ..S.....
	defb 010h,083h,055h,038h,000h,000h,000h,001h	; b030  ..U8....
	defb 018h,035h,0ffh,053h,000h,000h,000h,001h	; b038  .5.S....
	defb 018h,083h,035h,058h,000h,000h,000h,001h	; b040  ..5X....
	defb 010h,008h,085h,0cch,000h,000h,000h,001h	; b048  ........
	defb 010h,000h,08bh,0bch,0c0h,000h,000h,001h	; b050  ........
	defb 010h,000h,000h,0bbh,0bch,0c0h,000h,001h	; b058  ........
	defb 010h,000h,000h,000h,00bh,0bch,000h,001h	; b060  ........
	defb 010h,000h,000h,000h,000h,00bh,0bch,001h	; b068  ........
	defb 010h,000h,000h,000h,000h,000h,00bh,001h	; b070  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b078  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b080  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b088  ........
	defb 010h,000h,000h,0b8h,0b8h,000h,000h,001h	; b090  ........
	defb 010h,000h,0b8h,0b5h,058h,0b8h,000h,001h	; b098  ....X...
	defb 010h,008h,0b8h,051h,015h,0b8h,0b0h,001h	; b0a0  ...Q....
	defb 010h,008h,0b8h,0b5h,058h,0b8h,0b0h,001h	; b0a8  ....X...
	defb 010h,0b8h,0b8h,0b8h,0b8h,0b8h,0b5h,001h	; b0b0  ........
	defb 010h,055h,055h,055h,055h,055h,055h,001h	; b0b8  .UUUUUU.
	defb 010h,0b8h,0b8h,0b8h,0b8h,0b8h,0b5h,001h	; b0c0  ........
	defb 010h,055h,058h,0b8h,0b8h,0b8h,0b8h,001h	; b0c8  .UX.....
	defb 010h,055h,018h,0b8h,0b8h,0b8h,0b8h,001h	; b0d0  .U......
	defb 010h,0b8h,0b8h,0b8h,0b8h,0b8h,0b5h,001h	; b0d8  ........
	defb 010h,055h,055h,055h,055h,055h,055h,001h	; b0e0  .UUUUUU.
	defb 010h,0b8h,0b8h,0b8h,0b8h,0b8h,0b5h,001h	; b0e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b0f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b0f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b100  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b108  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b110  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b118  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b120  ........
	defb 010h,000h,0d0h,000h,000h,000h,00dh,001h	; b128  ........
	defb 010h,00fh,0ddh,000h,00fh,0ddh,00dh,001h	; b130  ........
	defb 010h,0e7h,077h,0ddh,0e7h,077h,0deh,001h	; b138  ..w..w..
	defb 010h,0d7h,077h,0d0h,0d7h,077h,0d0h,001h	; b140  ..w..w..
	defb 010h,0d7h,077h,0d0h,0d7h,077h,0d0h,001h	; b148  ..w..w..
	defb 010h,00dh,0ddh,000h,00dh,0ddh,000h,001h	; b150  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b158  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b160  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b168  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b170  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b178  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b180  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b188  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b190  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b198  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1a0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1a8  ........
	defb 010h,000h,000h,000h,055h,055h,000h,001h	; b1b0  ....UU..
	defb 010h,000h,000h,000h,057h,075h,050h,001h	; b1b8  ....WuP.
	defb 010h,000h,000h,055h,055h,055h,000h,001h	; b1c0  ...UUU..
	defb 010h,000h,055h,055h,000h,000h,000h,001h	; b1c8  ..UU....
	defb 010h,000h,005h,050h,000h,000h,000h,001h	; b1d0  ...P....
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1d8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1e0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b1f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b1f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b200  ........
	defb 010h,000h,000h,008h,088h,000h,000h,001h	; b208  ........
	defb 010h,000h,000h,083h,080h,000h,000h,001h	; b210  ........
	defb 010h,000h,008h,035h,038h,000h,000h,001h	; b218  ...58...
	defb 010h,000h,008h,05fh,058h,000h,000h,001h	; b220  ..._X...
	defb 010h,000h,003h,0ffh,0f3h,000h,000h,001h	; b228  ........
	defb 010h,000h,000h,05fh,050h,000h,000h,001h	; b230  ..._P...
	defb 010h,000h,000h,0d1h,0d0h,000h,000h,001h	; b238  ........
	defb 010h,000h,00eh,0eeh,0edh,000h,000h,001h	; b240  ........
	defb 010h,000h,00eh,0edh,0edh,000h,000h,001h	; b248  ........
	defb 010h,000h,000h,0edh,0edh,000h,000h,001h	; b250  ........
	defb 010h,000h,000h,0ddh,0deh,000h,000h,001h	; b258  ........
	defb 010h,000h,000h,0deh,0d0h,000h,000h,001h	; b260  ........
	defb 010h,000h,00eh,0edh,0deh,000h,000h,001h	; b268  ........
	defb 010h,000h,000h,0eeh,0e0h,000h,000h,001h	; b270  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b278  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b280  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b288  ........
	defb 010h,000h,000h,011h,011h,000h,000h,001h	; b290  ........
	defb 010h,000h,011h,011h,011h,011h,000h,001h	; b298  ........
	defb 010h,001h,011h,011h,011h,011h,010h,001h	; b2a0  ........
	defb 010h,001h,081h,011h,011h,018h,010h,001h	; b2a8  ........
	defb 010h,011h,018h,011h,011h,081h,011h,001h	; b2b0  ........
	defb 010h,011h,011h,081h,018h,011h,011h,001h	; b2b8  ........
	defb 010h,011h,011h,018h,081h,011h,011h,001h	; b2c0  ........
	defb 010h,011h,011h,018h,081h,011h,011h,001h	; b2c8  ........
	defb 010h,011h,011h,081h,018h,011h,011h,001h	; b2d0  ........
	defb 010h,011h,018h,011h,011h,081h,011h,001h	; b2d8  ........
	defb 010h,011h,081h,011h,011h,018h,011h,001h	; b2e0  ........
	defb 010h,011h,011h,011h,011h,011h,011h,001h	; b2e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b2f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b2f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b300  ........
	defb 010h,000h,000h,00fh,050h,000h,000h,001h	; b308  ....P...
	defb 010h,000h,000h,050h,005h,000h,000h,001h	; b310  ...P....
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; b318  ....P...
	defb 010h,000h,000h,0f5h,055h,000h,000h,001h	; b320  ....U...
	defb 010h,00fh,0ffh,055h,055h,055h,050h,001h	; b328  ...UUUP.
	defb 010h,000h,050h,000h,080h,005h,000h,001h	; b330  ..P.....
	defb 010h,000h,050h,003h,030h,005h,000h,001h	; b338  ..P.0...
	defb 010h,000h,050h,085h,053h,005h,000h,001h	; b340  ..P.S...
	defb 010h,000h,050h,03fh,058h,005h,000h,001h	; b348  ..P?X...
	defb 010h,000h,005h,005h,0f0h,050h,000h,001h	; b350  .....P..
	defb 010h,000h,005h,005h,050h,050h,000h,001h	; b358  ....PP..
	defb 010h,000h,005h,005h,050h,050h,000h,001h	; b360  ....PP..
	defb 010h,000h,00fh,0f5h,055h,050h,000h,001h	; b368  ....UP..
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; b370  ....P...
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b378  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b380  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b388  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b390  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b398  ........
	defb 010h,000h,000h,077h,000h,000h,000h,001h	; b3a0  ...w....
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; b3a8  ....p...
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; b3b0  ....p...
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; b3b8  ....p...
	defb 010h,000h,001h,071h,071h,070h,000h,001h	; b3c0  ...qqp..
	defb 010h,000h,011h,017h,077h,011h,000h,001h	; b3c8  ....w...
	defb 010h,001h,011h,011h,071h,011h,010h,001h	; b3d0  ....q...
	defb 010h,011h,011h,011h,011h,011h,011h,001h	; b3d8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b3e0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b3e8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b3f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b3f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b400  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b408  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b410  ........
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; b418  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b420  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b428  ........
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; b430  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b438  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b440  ........
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; b448  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b450  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b458  ........
	defb 010h,000h,088h,088h,088h,088h,000h,001h	; b460  ........
	defb 010h,000h,080h,000h,000h,008h,000h,001h	; b468  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b470  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b478  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b480  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b488  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b490  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b498  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b4a0  ........
	defb 010h,000h,000h,0fbh,0beh,000h,000h,001h	; b4a8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b4b0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b4b8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b4c0  ........
	defb 010h,000h,000h,0f2h,02eh,000h,000h,001h	; b4c8  ........
	defb 010h,000h,000h,0f7h,07eh,000h,000h,001h	; b4d0  ....~...
	defb 010h,000h,000h,0f7h,07eh,000h,000h,001h	; b4d8  ....~...
	defb 010h,000h,000h,0f7h,07eh,000h,000h,001h	; b4e0  ....~...
	defb 010h,000h,000h,0f7h,07eh,000h,000h,001h	; b4e8  ....~...
	defb 010h,000h,000h,00eh,0e0h,000h,000h,001h	; b4f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b4f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b500  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b508  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b510  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b518  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b520  ........
	defb 010h,000h,000h,0fbh,0beh,000h,000h,001h	; b528  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b530  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b538  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b540  ........
	defb 010h,000h,000h,0f3h,03eh,000h,000h,001h	; b548  ....>...
	defb 010h,000h,000h,0f8h,08eh,000h,000h,001h	; b550  ........
	defb 010h,000h,000h,0f8h,08eh,000h,000h,001h	; b558  ........
	defb 010h,000h,000h,0f8h,08eh,000h,000h,001h	; b560  ........
	defb 010h,000h,000h,0f8h,08eh,000h,000h,001h	; b568  ........
	defb 010h,000h,000h,00eh,0e0h,000h,000h,001h	; b570  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b578  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b580  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b588  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b590  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b598  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b5a0  ........
	defb 010h,000h,000h,0fbh,0beh,000h,000h,001h	; b5a8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5b0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5b8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5c0  ........
	defb 010h,000h,000h,0f2h,02eh,000h,000h,001h	; b5c8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5d0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5d8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5e0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b5e8  ........
	defb 010h,000h,000h,00eh,0e0h,000h,000h,001h	; b5f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b5f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b600  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b608  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b610  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b618  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b620  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b628  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b630  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b638  ........
	defb 010h,000h,00fh,022h,022h,0e0h,000h,001h	; b640  ...""...
	defb 010h,000h,00fh,0f7h,077h,0e0h,000h,001h	; b648  ....w...
	defb 010h,000h,0f7h,0f7h,077h,07eh,000h,001h	; b650  ....w~..
	defb 010h,000h,0f7h,077h,077h,07eh,000h,001h	; b658  ...ww~..
	defb 010h,000h,0f7h,077h,077h,07eh,000h,001h	; b660  ...ww~..
	defb 010h,000h,00fh,077h,077h,0e0h,000h,001h	; b668  ...ww...
	defb 010h,000h,000h,0eeh,0eeh,000h,000h,001h	; b670  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b678  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b680  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b688  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b690  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b698  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b6a0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b6a8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b6b0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b6b8  ........
	defb 010h,000h,00fh,033h,033h,0e0h,000h,001h	; b6c0  ...33...
	defb 010h,000h,00fh,0f8h,088h,0e0h,000h,001h	; b6c8  ........
	defb 010h,000h,0f8h,0f8h,088h,08eh,000h,001h	; b6d0  ........
	defb 010h,000h,0f8h,088h,088h,08eh,000h,001h	; b6d8  ........
	defb 010h,000h,0f8h,088h,088h,08eh,000h,001h	; b6e0  ........
	defb 010h,000h,00fh,088h,088h,0e0h,000h,001h	; b6e8  ........
	defb 010h,000h,000h,0eeh,0eeh,000h,000h,001h	; b6f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b6f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b700  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b708  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b710  ........
	defb 010h,000h,000h,000h,000h,005h,055h,001h	; b718  ......U.
	defb 010h,000h,000h,000h,005h,055h,055h,051h	; b720  .....UUQ
	defb 010h,000h,000h,00eh,0eeh,055h,055h,051h	; b728  .....UUQ
	defb 010h,000h,000h,0e5h,015h,05dh,055h,001h	; b730  .....]U.
	defb 010h,000h,00eh,051h,051h,05dh,050h,001h	; b738  ...QQ]P.
	defb 010h,000h,0e5h,015h,015h,0ddh,000h,001h	; b740  ........
	defb 010h,005h,0e5h,051h,05dh,000h,000h,001h	; b748  ...Q]...
	defb 010h,055h,05eh,0eeh,0d0h,000h,000h,001h	; b750  .U^.....
	defb 015h,055h,055h,055h,000h,000h,000h,001h	; b758  .UUU....
	defb 015h,055h,055h,050h,000h,000h,000h,001h	; b760  .UUP....
	defb 010h,055h,050h,000h,000h,000h,000h,001h	; b768  .UP.....
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; b770  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b778  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b780  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b788  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b790  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b798  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b7a0  ........
	defb 010h,000h,000h,0fbh,0beh,000h,000h,001h	; b7a8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b7b0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b7b8  ........
	defb 010h,000h,00fh,022h,022h,0e0h,000h,001h	; b7c0  ...""...
	defb 010h,000h,0f7h,022h,022h,07eh,000h,001h	; b7c8  ...""~..
	defb 010h,00fh,077h,0f7h,077h,077h,0e0h,001h	; b7d0  ..w.ww..
	defb 010h,0f7h,07fh,077h,077h,077h,07eh,001h	; b7d8  ...www~.
	defb 010h,0f7h,077h,077h,077h,077h,07eh,001h	; b7e0  ..wwww~.
	defb 010h,00eh,0e7h,077h,077h,07eh,0e0h,001h	; b7e8  ...ww~..
	defb 010h,000h,00eh,0eeh,0eeh,0e0h,000h,001h	; b7f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b7f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b800  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b808  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b810  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b818  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b820  ........
	defb 010h,000h,000h,0fbh,0beh,000h,000h,001h	; b828  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b830  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b838  ........
	defb 010h,000h,00fh,033h,033h,0e0h,000h,001h	; b840  ...33...
	defb 010h,000h,0f8h,033h,033h,08eh,000h,001h	; b848  ...33...
	defb 010h,00fh,088h,0f8h,088h,088h,0e0h,001h	; b850  ........
	defb 010h,0f8h,08fh,088h,088h,088h,08eh,001h	; b858  ........
	defb 010h,0f8h,088h,088h,088h,088h,08eh,001h	; b860  ........
	defb 010h,00eh,0e8h,088h,088h,08eh,0e0h,001h	; b868  ........
	defb 010h,000h,00eh,0eeh,0eeh,0e0h,000h,001h	; b870  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b878  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b880  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b888  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b890  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b898  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b8a0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b8a8  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b8b0  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; b8b8  ........
	defb 010h,000h,00fh,000h,000h,0e0h,000h,001h	; b8c0  ........
	defb 010h,000h,0f0h,0f0h,000h,00eh,000h,001h	; b8c8  ........
	defb 010h,00fh,0dfh,0deh,0e1h,011h,0e0h,001h	; b8d0  ........
	defb 010h,0f0h,000h,0e0h,00eh,011h,01eh,001h	; b8d8  ........
	defb 01fh,000h,00eh,000h,000h,0e1h,011h,0e1h	; b8e0  ........
	defb 01fh,000h,0e0h,000h,000h,00eh,011h,0e1h	; b8e8  ........
	defb 010h,0feh,000h,000h,000h,000h,0eeh,001h	; b8f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b8f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b900  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b908  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b910  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b918  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b920  ........
	defb 010h,000h,00eh,000h,000h,0e0h,000h,001h	; b928  ........
	defb 010h,000h,0f0h,0f0h,000h,00eh,000h,001h	; b930  ........
	defb 010h,00fh,02fh,022h,022h,022h,0e0h,001h	; b938  ../"""..
	defb 010h,00fh,072h,022h,022h,027h,0e0h,001h	; b940  ..r""'..
	defb 010h,00fh,077h,077h,077h,077h,0e0h,001h	; b948  ..wwww..
	defb 010h,00fh,077h,077h,077h,077h,0e0h,001h	; b950  ..wwww..
	defb 010h,00fh,077h,077h,077h,077h,0e0h,001h	; b958  ..wwww..
	defb 010h,00fh,077h,077h,077h,077h,0e0h,001h	; b960  ..wwww..
	defb 010h,000h,0feh,077h,077h,0eeh,000h,001h	; b968  ...ww...
	defb 010h,000h,000h,0eeh,0eeh,000h,000h,001h	; b970  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b978  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b980  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; b988  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; b990  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; b998  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; b9a0  ........
	defb 010h,000h,00eh,000h,000h,0e0h,000h,001h	; b9a8  ........
	defb 010h,000h,0f0h,0f0h,000h,00eh,000h,001h	; b9b0  ........
	defb 010h,00fh,03fh,033h,033h,033h,0e0h,001h	; b9b8  ..?333..
	defb 010h,00fh,083h,033h,033h,038h,0e0h,001h	; b9c0  ...338..
	defb 010h,00fh,088h,088h,088h,088h,0e0h,001h	; b9c8  ........
	defb 010h,00fh,088h,088h,088h,088h,0e0h,001h	; b9d0  ........
	defb 010h,00fh,088h,088h,088h,088h,0e0h,001h	; b9d8  ........
	defb 010h,00fh,088h,088h,088h,088h,0e0h,001h	; b9e0  ........
	defb 010h,000h,0feh,088h,088h,0eeh,000h,001h	; b9e8  ........
	defb 010h,000h,000h,0eeh,0eeh,000h,000h,001h	; b9f0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; b9f8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ba00  ........
	defb 010h,000h,000h,00bh,0b0h,000h,000h,001h	; ba08  ........
	defb 010h,000h,000h,0bbh,0bbh,000h,000h,001h	; ba10  ........
	defb 010h,000h,00fh,0ebh,0beh,0e0h,000h,001h	; ba18  ........
	defb 010h,000h,000h,0ffh,0eeh,000h,000h,001h	; ba20  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; ba28  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; ba30  ........
	defb 010h,000h,000h,0f0h,00eh,000h,000h,001h	; ba38  ........
	defb 010h,000h,00fh,000h,000h,0e0h,000h,001h	; ba40  ........
	defb 010h,000h,0f0h,0f0h,000h,00eh,000h,001h	; ba48  ........
	defb 010h,00fh,05fh,05eh,0e1h,011h,0e0h,001h	; ba50  .._^....
	defb 010h,0f5h,055h,0e0h,00eh,011h,01eh,001h	; ba58  ..U.....
	defb 01fh,055h,05eh,000h,000h,0e1h,011h,0e1h	; ba60  .U^.....
	defb 01fh,055h,0e0h,000h,000h,00eh,011h,0e1h	; ba68  .U......
	defb 010h,0feh,000h,000h,000h,000h,0eeh,001h	; ba70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ba78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; ba80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; ba88  ........
	defb 010h,000h,000h,00fh,070h,000h,000h,001h	; ba90  ....p...
	defb 010h,000h,000h,0f7h,077h,000h,000h,001h	; ba98  ....w...
	defb 010h,000h,000h,077h,077h,000h,000h,001h	; baa0  ...ww...
	defb 010h,000h,000h,007h,070h,000h,000h,001h	; baa8  ....p...
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; bab0  ....P...
	defb 010h,000h,000h,005h,0c0h,000h,000h,001h	; bab8  ........
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; bac0  ....P...
	defb 010h,000h,000h,00ch,050h,000h,000h,001h	; bac8  ....P...
	defb 010h,000h,000h,05ch,0c5h,000h,000h,001h	; bad0  ...\....
	defb 010h,000h,000h,055h,0c5h,000h,000h,001h	; bad8  ...U....
	defb 010h,000h,000h,055h,0c5h,000h,000h,001h	; bae0  ...U....
	defb 010h,000h,000h,005h,050h,000h,000h,001h	; bae8  ....P...
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; baf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; baf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bb00  ........
	defb 010h,000h,002h,005h,050h,020h,000h,001h	; bb08  ....P ..
	defb 010h,000h,007h,057h,055h,070h,000h,001h	; bb10  ...WUp..
	defb 010h,000h,005h,055h,05dh,070h,000h,001h	; bb18  ...U]p..
	defb 010h,000h,005h,019h,015h,070h,000h,001h	; bb20  .....p..
	defb 010h,000h,005h,099h,095h,0d0h,000h,001h	; bb28  ........
	defb 010h,000h,000h,055h,0ddh,000h,000h,001h	; bb30  ...U....
	defb 010h,000h,005h,055h,077h,055h,000h,001h	; bb38  ...UwU..
	defb 010h,000h,007h,057h,0ddh,05dh,000h,001h	; bb40  ...W.]..
	defb 010h,000h,055h,027h,075h,077h,000h,001h	; bb48  ..U'uw..
	defb 010h,000h,05dh,055h,0d5h,0d5h,000h,001h	; bb50  ..]U....
	defb 010h,000h,000h,05dh,05dh,052h,000h,001h	; bb58  ...]]R..
	defb 010h,000h,000h,077h,077h,020h,000h,001h	; bb60  ...ww ..
	defb 010h,000h,005h,055h,05dh,0d0h,000h,001h	; bb68  ...U]...
	defb 010h,000h,005h,0d5h,05dh,0d0h,000h,001h	; bb70  ....]...
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bb78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bb80  ........
	defb 010h,000h,000h,011h,011h,010h,000h,001h	; bb88  ........
	defb 010h,000h,011h,011h,011h,011h,010h,001h	; bb90  ........
	defb 010h,001h,011h,015h,085h,011h,011h,001h	; bb98  ........
	defb 010h,005h,055h,055h,085h,055h,055h,001h	; bba0  ..UU.UU.
	defb 010h,011h,011h,019h,011h,011h,011h,011h	; bba8  ........
	defb 011h,011h,011h,099h,099h,091h,011h,011h	; bbb0  ........
	defb 011h,011h,019h,091h,091h,099h,011h,011h	; bbb8  ........
	defb 011h,011h,019h,099h,099h,099h,011h,011h	; bbc0  ........
	defb 011h,011h,011h,099h,089h,091h,011h,011h	; bbc8  ........
	defb 010h,077h,011h,019h,099h,011h,011h,011h	; bbd0  .w......
	defb 010h,077h,01dh,05dh,0ddh,05dh,011h,011h	; bbd8  .w.].]..
	defb 010h,005h,0ddh,0d5h,0d5h,0ddh,0d1h,001h	; bbe0  ........
	defb 010h,005h,0ddh,0ddh,07dh,0ddh,0d0h,001h	; bbe8  ....}...
	defb 010h,005h,0ddh,0ddh,0ddh,0ddh,0d0h,001h	; bbf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bbf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bc00  ........
	defb 010h,000h,000h,00eh,050h,000h,000h,001h	; bc08  ....P...
	defb 010h,000h,000h,0e7h,01dh,000h,000h,001h	; bc10  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc18  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc20  ........
	defb 010h,00eh,000h,005h,0d0h,000h,050h,001h	; bc28  ......P.
	defb 010h,0e5h,055h,055h,055h,055h,055h,001h	; bc30  ..UUUUU.
	defb 010h,055h,0ddh,0d5h,0ddh,0ddh,05dh,001h	; bc38  .U....].
	defb 010h,005h,000h,005h,0d0h,000h,0d0h,001h	; bc40  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc48  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc50  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc58  ........
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc60  ........
	defb 010h,000h,000h,055h,05dh,000h,000h,001h	; bc68  ...U]...
	defb 010h,000h,000h,005h,0d0h,000h,000h,001h	; bc70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bc78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bc80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bc88  ........
	defb 010h,000h,000h,000h,000h,051h,010h,001h	; bc90  .....Q..
	defb 010h,000h,000h,000h,005h,011h,011h,001h	; bc98  ........
	defb 010h,000h,000h,000h,051h,051h,011h,001h	; bca0  ....QQ..
	defb 010h,000h,000h,000h,015h,011h,010h,001h	; bca8  ........
	defb 010h,000h,000h,001h,051h,011h,000h,001h	; bcb0  ....Q...
	defb 010h,000h,000h,015h,011h,010h,000h,001h	; bcb8  ........
	defb 010h,000h,005h,051h,011h,000h,000h,001h	; bcc0  ...Q....
	defb 010h,000h,015h,015h,010h,000h,000h,001h	; bcc8  ........
	defb 010h,001h,051h,015h,000h,000h,000h,001h	; bcd0  ..Q.....
	defb 010h,001h,011h,010h,000h,000h,000h,001h	; bcd8  ........
	defb 010h,051h,051h,000h,000h,000h,000h,001h	; bce0  .QQ.....
	defb 010h,055h,010h,000h,000h,000h,000h,001h	; bce8  .U......
	defb 015h,000h,000h,000h,000h,000h,000h,001h	; bcf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bcf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bd00  ........
	defb 010h,000h,000h,000h,001h,011h,011h,001h	; bd08  ........
	defb 010h,000h,000h,001h,011h,011h,011h,011h	; bd10  ........
	defb 010h,000h,000h,011h,011h,058h,051h,011h	; bd18  .....XQ.
	defb 010h,000h,000h,055h,055h,058h,055h,055h	; bd20  ...UUXUU
	defb 010h,0d0h,001h,011h,011h,091h,011h,011h	; bd28  ........
	defb 01dh,000h,0d1h,011h,019h,099h,099h,011h	; bd30  ........
	defb 01dh,00dh,011h,0d9h,099h,019h,019h,091h	; bd38  ........
	defb 01dh,000h,0d1h,091h,099h,099h,099h,091h	; bd40  ........
	defb 010h,0d0h,011h,01dh,019h,098h,099h,011h	; bd48  ........
	defb 010h,000h,001h,0ddh,011h,099h,091h,011h	; bd50  ........
	defb 010h,000h,001h,0ddh,0d5h,0ddh,0d5h,0d1h	; bd58  ........
	defb 010h,000h,000h,01dh,0ddh,05dh,05dh,0d1h	; bd60  .....]].
	defb 010h,000h,000h,000h,0ddh,0d7h,0ddh,0d1h	; bd68  ........
	defb 010h,000h,000h,000h,0ddh,0ddh,0ddh,0d1h	; bd70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bd78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bd80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bd88  ........
	defb 010h,000h,00eh,0eeh,0eeh,0eeh,0eeh,001h	; bd90  ........
	defb 010h,000h,0eeh,0eeh,0eeh,0eeh,0e0h,001h	; bd98  ........
	defb 010h,00eh,0eeh,0eeh,0eeh,0eeh,000h,001h	; bda0  ........
	defb 010h,0eeh,0eeh,0eeh,0eeh,0e0h,000h,001h	; bda8  ........
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; bdb0  ....p...
	defb 010h,000h,000h,000h,070h,000h,000h,001h	; bdb8  ....p...
	defb 010h,000h,000h,007h,070h,000h,000h,001h	; bdc0  ....p...
	defb 010h,000h,000h,007h,000h,000h,000h,001h	; bdc8  ........
	defb 010h,000h,00eh,0e7h,0eeh,0eeh,0eeh,001h	; bdd0  ........
	defb 010h,000h,0eeh,0e7h,0eeh,0eeh,0e0h,001h	; bdd8  ........
	defb 010h,00eh,0eeh,0eeh,0eeh,0eeh,000h,001h	; bde0  ........
	defb 010h,0eeh,0eeh,0eeh,0eeh,0e0h,000h,001h	; bde8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bdf0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bdf8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; be00  ........
	defb 010h,000h,000h,00dh,0ddh,000h,000h,001h	; be08  ........
	defb 010h,00dh,000h,0d0h,0d0h,0c0h,00dh,001h	; be10  ........
	defb 010h,0ddh,000h,00dh,00ch,000h,00ch,0c1h	; be18  ........
	defb 010h,000h,0ddh,0ddh,0ddh,0dch,0c0h,001h	; be20  ........
	defb 010h,000h,000h,0ddh,0ddh,0c0h,000h,001h	; be28  ........
	defb 010h,000h,000h,0ddh,0dch,0c0h,000h,001h	; be30  ........
	defb 010h,000h,000h,00dh,0dch,000h,000h,001h	; be38  ........
	defb 010h,0cch,0c0h,00dh,0c0h,000h,000h,001h	; be40  ........
	defb 01ch,000h,00ch,0cch,000h,000h,000h,001h	; be48  ........
	defb 010h,0c0h,000h,000h,000h,000h,055h,001h	; be50  ......U.
	defb 010h,055h,000h,000h,050h,005h,000h,051h	; be58  .U..P..Q
	defb 010h,000h,055h,055h,055h,055h,055h,001h	; be60  ..UUUUU.
	defb 010h,000h,000h,055h,055h,050h,000h,001h	; be68  ...UUP..
	defb 010h,000h,000h,005h,055h,000h,000h,001h	; be70  ....U...
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; be78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; be80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; be88  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; be90  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; be98  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bea0  ........
	defb 010h,000h,000h,0ddh,0ddh,000h,000h,001h	; bea8  ........
	defb 010h,000h,0dfh,0f8h,0ddh,0ech,000h,001h	; beb0  ........
	defb 010h,00dh,0ffh,058h,05eh,0dch,0c0h,001h	; beb8  ...X^...
	defb 010h,00eh,0e5h,0ddh,0ddh,0dch,0c1h,001h	; bec0  ........
	defb 010h,00dh,0ddh,0ddh,0ddh,0cch,0c1h,001h	; bec8  ........
	defb 010h,000h,0dch,0cch,0cch,0cch,010h,001h	; bed0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bed8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bee0  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bee8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bef0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bef8  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bf00  ........
	defb 010h,000h,000h,005h,055h,000h,000h,001h	; bf08  ....U...
	defb 010h,000h,000h,050h,000h,050h,000h,001h	; bf10  ...P.P..
	defb 010h,000h,005h,000h,000h,005h,050h,001h	; bf18  ......P.
	defb 010h,000h,050h,000h,000h,000h,005h,001h	; bf20  ..P.....
	defb 010h,000h,005h,000h,055h,000h,000h,051h	; bf28  ....U..Q
	defb 010h,000h,055h,055h,000h,050h,000h,051h	; bf30  ..UU.P.Q
	defb 010h,000h,005h,000h,000h,050h,005h,001h	; bf38  .....P..
	defb 010h,000h,0ffh,0d0h,000h,050h,005h,001h	; bf40  .....P..
	defb 010h,00eh,0e1h,0edh,000h,005h,000h,051h	; bf48  .......Q
	defb 010h,0feh,0e1h,0eeh,0d0h,005h,000h,051h	; bf50  .......Q
	defb 010h,0feh,0e1h,011h,0c0h,005h,000h,051h	; bf58  .......Q
	defb 010h,0deh,0eeh,0eeh,0c0h,000h,055h,001h	; bf60  ......U.
	defb 010h,00dh,0eeh,0ech,000h,000h,000h,001h	; bf68  ........
	defb 010h,000h,0dch,0c0h,000h,000h,000h,001h	; bf70  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bf78  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bf80  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bf88  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bf90  ........
	defb 010h,000h,000h,070h,077h,077h,000h,001h	; bf98  ...pww..
	defb 010h,007h,007h,000h,000h,070h,000h,001h	; bfa0  .....p..
	defb 010h,007h,070h,000h,000h,007h,000h,001h	; bfa8  ..p.....
	defb 010h,007h,000h,001h,010h,000h,070h,001h	; bfb0  ......p.
	defb 010h,007h,000h,011h,011h,000h,000h,001h	; bfb8  ........
	defb 010h,000h,000h,011h,011h,000h,070h,001h	; bfc0  ......p.
	defb 010h,007h,000h,001h,010h,000h,070h,001h	; bfc8  ......p.
	defb 010h,000h,070h,000h,000h,007h,070h,001h	; bfd0  ..p...p.
	defb 010h,000h,007h,000h,000h,070h,070h,001h	; bfd8  .....pp.
	defb 010h,000h,077h,077h,007h,000h,000h,001h	; bfe0  ..ww....
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bfe8  ........
	defb 010h,000h,000h,000h,000h,000h,000h,001h	; bff0  ........
	defb 001h,011h,011h,011h,011h,011h,011h,010h	; bff8  ........
