; ==========================================================================
; The Return of Ishtar - Namcot (1988) - MSX2 - MegaROM de 256 KB (ASCII 16 KB) - banco 0B
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS TITULO: El titulo: casillas de 8 x 8 a 16 colores, solo las que marca
;   b03:B051
;   0x8000..0xa780  (10112 bytes)
DATA_TITULO:
	defb 066h,006h,066h,066h	; 8000
	defb 066h,006h,066h,066h	; 8004
	defb 066h,000h,066h,066h	; 8008
	defb 066h,000h,066h,066h	; 800c
	defb 066h,000h,066h,066h	; 8010
	defb 066h,000h,066h,066h	; 8014
	defb 060h,000h,006h,066h	; 8018
	defb 060h,004h,006h,066h	; 801c
	defb 066h,066h,066h,066h	; 8020
	defb 066h,066h,066h,066h	; 8024
	defb 066h,066h,066h,066h	; 8028
	defb 066h,066h,066h,066h	; 802c
	defb 066h,066h,066h,066h	; 8030
	defb 066h,066h,066h,066h	; 8034
	defb 066h,066h,066h,066h	; 8038
	defb 066h,066h,060h,000h	; 803c
	defb 066h,066h,066h,066h	; 8040
	defb 066h,066h,066h,066h	; 8044
	defb 066h,066h,066h,066h	; 8048
	defb 066h,066h,066h,066h	; 804c
	defb 066h,066h,066h,066h	; 8050
	defb 066h,066h,066h,066h	; 8054
	defb 066h,066h,060h,000h	; 8058
	defb 000h,000h,000h,000h	; 805c
	defb 066h,066h,066h,066h	; 8060
	defb 066h,066h,066h,066h	; 8064
	defb 066h,066h,066h,066h	; 8068
	defb 066h,066h,066h,066h	; 806c
	defb 066h,066h,066h,066h	; 8070
	defb 066h,066h,066h,066h	; 8074
	defb 000h,000h,000h,000h	; 8078
	defb 000h,000h,000h,000h	; 807c
	defb 066h,066h,066h,066h	; 8080
	defb 066h,066h,066h,066h	; 8084
	defb 066h,066h,066h,066h	; 8088
	defb 066h,066h,066h,066h	; 808c
	defb 066h,066h,066h,066h	; 8090
	defb 060h,000h,000h,000h	; 8094
	defb 000h,000h,000h,000h	; 8098
	defb 000h,000h,000h,000h	; 809c
	defb 066h,066h,066h,066h	; 80a0
	defb 066h,066h,066h,066h	; 80a4
	defb 066h,066h,066h,066h	; 80a8
	defb 066h,066h,066h,066h	; 80ac
	defb 066h,066h,066h,066h	; 80b0
	defb 000h,000h,000h,000h	; 80b4
	defb 000h,000h,000h,000h	; 80b8
	defb 000h,000h,000h,000h	; 80bc
	defb 066h,066h,066h,066h	; 80c0
	defb 066h,066h,066h,066h	; 80c4
	defb 066h,066h,066h,066h	; 80c8
	defb 066h,066h,066h,066h	; 80cc
	defb 000h,000h,000h,000h	; 80d0
	defb 000h,000h,000h,000h	; 80d4
	defb 000h,000h,000h,000h	; 80d8
	defb 000h,000h,000h,000h	; 80dc
	defb 066h,066h,066h,066h	; 80e0
	defb 066h,066h,066h,066h	; 80e4
	defb 066h,066h,066h,066h	; 80e8
	defb 066h,066h,066h,066h	; 80ec
	defb 000h,000h,000h,000h	; 80f0
	defb 000h,000h,000h,000h	; 80f4
	defb 000h,000h,000h,000h	; 80f8
	defb 000h,000h,000h,000h	; 80fc
	defb 066h,066h,066h,066h	; 8100
	defb 066h,066h,066h,066h	; 8104
	defb 066h,066h,066h,066h	; 8108
	defb 066h,066h,066h,066h	; 810c
	defb 000h,000h,000h,066h	; 8110
	defb 000h,000h,000h,000h	; 8114
	defb 000h,000h,000h,000h	; 8118
	defb 000h,000h,000h,000h	; 811c
	defb 066h,066h,066h,066h	; 8120
	defb 066h,066h,066h,066h	; 8124
	defb 066h,066h,066h,066h	; 8128
	defb 066h,066h,066h,066h	; 812c
	defb 066h,066h,066h,066h	; 8130
	defb 000h,000h,000h,066h	; 8134
	defb 000h,000h,000h,000h	; 8138
	defb 000h,000h,000h,000h	; 813c
	defb 060h,004h,006h,066h	; 8140
	defb 060h,004h,000h,066h	; 8144
	defb 060h,004h,000h,066h	; 8148
	defb 060h,004h,000h,066h	; 814c
	defb 060h,004h,000h,006h	; 8150
	defb 060h,004h,040h,006h	; 8154
	defb 000h,004h,040h,006h	; 8158
	defb 000h,004h,040h,000h	; 815c
	defb 066h,066h,066h,066h	; 8160
	defb 066h,066h,000h,066h	; 8164
	defb 066h,066h,060h,066h	; 8168
	defb 066h,066h,060h,006h	; 816c
	defb 066h,066h,060h,000h	; 8170
	defb 066h,066h,066h,000h	; 8174
	defb 066h,066h,066h,000h	; 8178
	defb 006h,066h,066h,000h	; 817c
	defb 066h,066h,066h,066h	; 8180
	defb 066h,066h,066h,066h	; 8184
	defb 066h,066h,066h,066h	; 8188
	defb 066h,066h,066h,066h	; 818c
	defb 066h,066h,066h,066h	; 8190
	defb 006h,066h,066h,066h	; 8194
	defb 000h,066h,066h,066h	; 8198
	defb 000h,066h,066h,066h	; 819c
	defb 066h,066h,066h,066h	; 81a0
	defb 066h,066h,066h,066h	; 81a4
	defb 066h,066h,066h,066h	; 81a8
	defb 066h,066h,066h,066h	; 81ac
	defb 066h,066h,066h,066h	; 81b0
	defb 066h,066h,066h,066h	; 81b4
	defb 066h,066h,066h,000h	; 81b8
	defb 066h,066h,000h,004h	; 81bc
	defb 066h,066h,066h,066h	; 81c0
	defb 066h,066h,066h,066h	; 81c4
	defb 066h,066h,066h,066h	; 81c8
	defb 066h,000h,000h,066h	; 81cc
	defb 060h,004h,044h,000h	; 81d0
	defb 000h,004h,044h,044h	; 81d4
	defb 004h,044h,044h,044h	; 81d8
	defb 044h,044h,044h,044h	; 81dc
	defb 066h,066h,066h,066h	; 81e0
	defb 066h,066h,066h,000h	; 81e4
	defb 060h,000h,000h,000h	; 81e8
	defb 066h,066h,066h,077h	; 81ec
	defb 006h,066h,060h,066h	; 81f0
	defb 000h,006h,060h,006h	; 81f4
	defb 044h,000h,060h,006h	; 81f8
	defb 000h,006h,000h,000h	; 81fc
	defb 066h,066h,060h,000h	; 8200
	defb 000h,000h,000h,000h	; 8204
	defb 000h,000h,000h,000h	; 8208
	defb 077h,004h,040h,044h	; 820c
	defb 066h,004h,044h,040h	; 8210
	defb 066h,004h,044h,000h	; 8214
	defb 066h,004h,040h,006h	; 8218
	defb 066h,004h,040h,000h	; 821c
	defb 000h,000h,000h,000h	; 8220
	defb 000h,000h,000h,000h	; 8224
	defb 000h,000h,000h,000h	; 8228
	defb 044h,000h,000h,000h	; 822c
	defb 000h,077h,077h,077h	; 8230
	defb 066h,066h,077h,077h	; 8234
	defb 066h,000h,000h,000h	; 8238
	defb 000h,004h,044h,000h	; 823c
	defb 000h,000h,000h,000h	; 8240
	defb 000h,000h,000h,000h	; 8244
	defb 000h,000h,000h,000h	; 8248
	defb 000h,000h,000h,000h	; 824c
	defb 077h,077h,070h,000h	; 8250
	defb 077h,077h,077h,077h	; 8254
	defb 007h,077h,077h,077h	; 8258
	defb 066h,066h,066h,077h	; 825c
	defb 000h,000h,000h,000h	; 8260
	defb 000h,000h,000h,000h	; 8264
	defb 000h,000h,000h,000h	; 8268
	defb 000h,000h,000h,000h	; 826c
	defb 000h,000h,000h,000h	; 8270
	defb 077h,077h,070h,000h	; 8274
	defb 077h,077h,077h,077h	; 8278
	defb 077h,077h,077h,077h	; 827c
	defb 000h,000h,000h,000h	; 8280
	defb 000h,000h,000h,000h	; 8284
	defb 000h,000h,000h,000h	; 8288
	defb 000h,000h,000h,000h	; 828c
	defb 000h,000h,000h,000h	; 8290
	defb 000h,000h,000h,000h	; 8294
	defb 077h,070h,000h,000h	; 8298
	defb 077h,077h,077h,077h	; 829c
	defb 000h,000h,000h,000h	; 82a0
	defb 000h,000h,000h,000h	; 82a4
	defb 000h,000h,000h,000h	; 82a8
	defb 000h,000h,000h,000h	; 82ac
	defb 000h,000h,000h,000h	; 82b0
	defb 000h,000h,000h,000h	; 82b4
	defb 000h,000h,000h,000h	; 82b8
	defb 000h,000h,000h,000h	; 82bc
	defb 000h,000h,000h,000h	; 82c0
	defb 000h,000h,000h,000h	; 82c4
	defb 000h,000h,000h,000h	; 82c8
	defb 000h,000h,000h,000h	; 82cc
	defb 000h,000h,000h,000h	; 82d0
	defb 000h,000h,000h,000h	; 82d4
	defb 000h,000h,000h,000h	; 82d8
	defb 000h,000h,000h,000h	; 82dc
	defb 000h,000h,000h,000h	; 82e0
	defb 000h,000h,000h,000h	; 82e4
	defb 000h,000h,000h,000h	; 82e8
	defb 000h,000h,000h,000h	; 82ec
	defb 000h,000h,000h,000h	; 82f0
	defb 000h,000h,000h,000h	; 82f4
	defb 000h,000h,000h,000h	; 82f8
	defb 000h,000h,000h,000h	; 82fc
	defb 000h,000h,000h,000h	; 8300
	defb 000h,000h,000h,000h	; 8304
	defb 000h,000h,000h,000h	; 8308
	defb 000h,000h,000h,004h	; 830c
	defb 000h,000h,000h,004h	; 8310
	defb 000h,000h,000h,004h	; 8314
	defb 000h,000h,000h,004h	; 8318
	defb 000h,000h,000h,004h	; 831c
	defb 000h,000h,000h,000h	; 8320
	defb 000h,000h,000h,000h	; 8324
	defb 040h,000h,000h,000h	; 8328
	defb 040h,000h,000h,000h	; 832c
	defb 044h,000h,000h,000h	; 8330
	defb 044h,000h,000h,000h	; 8334
	defb 044h,000h,000h,000h	; 8338
	defb 044h,040h,000h,000h	; 833c
	defb 000h,004h,040h,000h	; 8340
	defb 000h,004h,040h,000h	; 8344
	defb 000h,004h,040h,000h	; 8348
	defb 000h,004h,040h,000h	; 834c
	defb 000h,004h,040h,000h	; 8350
	defb 000h,004h,040h,000h	; 8354
	defb 000h,004h,044h,000h	; 8358
	defb 000h,004h,044h,000h	; 835c
	defb 000h,006h,066h,060h	; 8360
	defb 000h,000h,000h,060h	; 8364
	defb 000h,000h,000h,000h	; 8368
	defb 000h,000h,000h,000h	; 836c
	defb 000h,000h,000h,000h	; 8370
	defb 000h,000h,000h,000h	; 8374
	defb 000h,000h,000h,000h	; 8378
	defb 000h,000h,000h,000h	; 837c
	defb 000h,006h,066h,066h	; 8380
	defb 000h,000h,066h,066h	; 8384
	defb 000h,000h,006h,066h	; 8388
	defb 000h,000h,006h,066h	; 838c
	defb 000h,000h,000h,066h	; 8390
	defb 000h,000h,000h,006h	; 8394
	defb 000h,000h,000h,006h	; 8398
	defb 000h,000h,000h,000h	; 839c
	defb 066h,066h,066h,066h	; 83a0
	defb 066h,066h,066h,066h	; 83a4
	defb 066h,066h,066h,066h	; 83a8
	defb 066h,066h,066h,066h	; 83ac
	defb 066h,066h,066h,066h	; 83b0
	defb 066h,066h,066h,066h	; 83b4
	defb 066h,067h,066h,066h	; 83b8
	defb 066h,067h,076h,066h	; 83bc
	defb 066h,066h,066h,066h	; 83c0
	defb 066h,066h,066h,066h	; 83c4
	defb 066h,066h,066h,000h	; 83c8
	defb 066h,066h,000h,044h	; 83cc
	defb 066h,000h,000h,000h	; 83d0
	defb 060h,000h,006h,060h	; 83d4
	defb 066h,066h,066h,000h	; 83d8
	defb 066h,066h,060h,000h	; 83dc
	defb 066h,000h,004h,044h	; 83e0
	defb 000h,004h,044h,044h	; 83e4
	defb 004h,044h,044h,004h	; 83e8
	defb 044h,000h,000h,004h	; 83ec
	defb 000h,066h,060h,004h	; 83f0
	defb 006h,066h,060h,004h	; 83f4
	defb 006h,066h,060h,004h	; 83f8
	defb 066h,066h,060h,004h	; 83fc
	defb 044h,044h,040h,000h	; 8400
	defb 044h,040h,000h,004h	; 8404
	defb 044h,000h,066h,004h	; 8408
	defb 044h,006h,066h,004h	; 840c
	defb 044h,006h,060h,004h	; 8410
	defb 044h,000h,000h,004h	; 8414
	defb 044h,000h,000h,004h	; 8418
	defb 044h,040h,000h,044h	; 841c
	defb 040h,066h,000h,040h	; 8420
	defb 040h,066h,000h,040h	; 8424
	defb 040h,000h,000h,044h	; 8428
	defb 044h,000h,004h,044h	; 842c
	defb 044h,000h,004h,044h	; 8430
	defb 044h,000h,004h,044h	; 8434
	defb 044h,004h,044h,044h	; 8438
	defb 044h,044h,044h,044h	; 843c
	defb 000h,004h,044h,000h	; 8440
	defb 000h,004h,044h,044h	; 8444
	defb 006h,004h,044h,044h	; 8448
	defb 006h,004h,044h,000h	; 844c
	defb 000h,004h,044h,000h	; 8450
	defb 040h,004h,044h,000h	; 8454
	defb 040h,004h,044h,044h	; 8458
	defb 040h,004h,044h,044h	; 845c
	defb 044h,044h,000h,066h	; 8460
	defb 044h,000h,066h,066h	; 8464
	defb 000h,000h,000h,000h	; 8468
	defb 000h,000h,000h,000h	; 846c
	defb 000h,000h,000h,044h	; 8470
	defb 044h,044h,044h,040h	; 8474
	defb 044h,044h,000h,000h	; 8478
	defb 040h,000h,000h,000h	; 847c
	defb 066h,066h,066h,066h	; 8480
	defb 066h,000h,000h,000h	; 8484
	defb 000h,000h,000h,000h	; 8488
	defb 000h,000h,000h,000h	; 848c
	defb 040h,000h,000h,000h	; 8490
	defb 000h,000h,000h,000h	; 8494
	defb 000h,000h,000h,000h	; 8498
	defb 000h,000h,000h,000h	; 849c
	defb 066h,077h,077h,077h	; 84a0
	defb 000h,000h,000h,077h	; 84a4
	defb 000h,000h,066h,066h	; 84a8
	defb 000h,066h,066h,066h	; 84ac
	defb 000h,000h,000h,000h	; 84b0
	defb 000h,000h,000h,000h	; 84b4
	defb 000h,000h,000h,004h	; 84b8
	defb 000h,000h,000h,004h	; 84bc
	defb 077h,077h,077h,077h	; 84c0
	defb 077h,077h,077h,077h	; 84c4
	defb 067h,077h,077h,077h	; 84c8
	defb 066h,066h,077h,077h	; 84cc
	defb 000h,000h,000h,000h	; 84d0
	defb 000h,000h,004h,000h	; 84d4
	defb 044h,000h,004h,000h	; 84d8
	defb 044h,040h,004h,000h	; 84dc
	defb 077h,007h,077h,000h	; 84e0
	defb 077h,000h,077h,077h	; 84e4
	defb 077h,000h,007h,077h	; 84e8
	defb 077h,004h,000h,077h	; 84ec
	defb 000h,004h,040h,007h	; 84f0
	defb 000h,000h,040h,000h	; 84f4
	defb 000h,000h,044h,000h	; 84f8
	defb 000h,000h,004h,040h	; 84fc
	defb 000h,000h,000h,000h	; 8500
	defb 000h,000h,000h,000h	; 8504
	defb 077h,000h,000h,004h	; 8508
	defb 000h,000h,044h,044h	; 850c
	defb 070h,004h,044h,000h	; 8510
	defb 000h,004h,040h,007h	; 8514
	defb 000h,004h,040h,000h	; 8518
	defb 000h,000h,040h,000h	; 851c
	defb 000h,000h,000h,000h	; 8520
	defb 000h,004h,044h,044h	; 8524
	defb 044h,044h,000h,004h	; 8528
	defb 040h,000h,000h,000h	; 852c
	defb 000h,077h,000h,000h	; 8530
	defb 077h,077h,077h,070h	; 8534
	defb 077h,077h,070h,004h	; 8538
	defb 007h,070h,004h,044h	; 853c
	defb 000h,000h,000h,000h	; 8540
	defb 040h,000h,000h,000h	; 8544
	defb 044h,000h,000h,000h	; 8548
	defb 044h,040h,000h,000h	; 854c
	defb 004h,044h,040h,000h	; 8550
	defb 004h,044h,040h,000h	; 8554
	defb 044h,044h,000h,000h	; 8558
	defb 044h,044h,000h,000h	; 855c
	defb 044h,044h,000h,000h	; 8560
	defb 044h,044h,000h,000h	; 8564
	defb 044h,044h,040h,000h	; 8568
	defb 044h,004h,044h,000h	; 856c
	defb 044h,004h,044h,000h	; 8570
	defb 044h,000h,044h,040h	; 8574
	defb 044h,000h,044h,044h	; 8578
	defb 044h,000h,004h,044h	; 857c
	defb 000h,004h,044h,000h	; 8580
	defb 000h,004h,044h,000h	; 8584
	defb 000h,004h,044h,000h	; 8588
	defb 000h,004h,044h,000h	; 858c
	defb 000h,004h,044h,000h	; 8590
	defb 000h,004h,044h,000h	; 8594
	defb 000h,004h,044h,040h	; 8598
	defb 040h,004h,044h,040h	; 859c
	defb 000h,000h,000h,000h	; 85a0
	defb 000h,000h,000h,000h	; 85a4
	defb 000h,000h,000h,000h	; 85a8
	defb 000h,000h,000h,000h	; 85ac
	defb 000h,000h,000h,000h	; 85b0
	defb 000h,000h,000h,000h	; 85b4
	defb 000h,000h,000h,000h	; 85b8
	defb 000h,000h,000h,000h	; 85bc
	defb 000h,000h,000h,000h	; 85c0
	defb 000h,000h,000h,000h	; 85c4
	defb 000h,000h,000h,000h	; 85c8
	defb 000h,000h,000h,000h	; 85cc
	defb 000h,000h,000h,000h	; 85d0
	defb 000h,000h,000h,000h	; 85d4
	defb 000h,000h,000h,000h	; 85d8
	defb 000h,000h,000h,000h	; 85dc
	defb 066h,066h,077h,066h	; 85e0
	defb 006h,066h,077h,066h	; 85e4
	defb 000h,066h,077h,076h	; 85e8
	defb 000h,066h,077h,077h	; 85ec
	defb 000h,006h,067h,077h	; 85f0
	defb 000h,006h,067h,077h	; 85f4
	defb 000h,000h,067h,077h	; 85f8
	defb 000h,000h,007h,077h	; 85fc
	defb 066h,066h,066h,066h	; 8600
	defb 066h,066h,066h,066h	; 8604
	defb 066h,066h,066h,066h	; 8608
	defb 066h,066h,066h,060h	; 860c
	defb 066h,066h,066h,000h	; 8610
	defb 076h,066h,066h,000h	; 8614
	defb 077h,066h,066h,000h	; 8618
	defb 077h,066h,060h,000h	; 861c
	defb 066h,066h,000h,000h	; 8620
	defb 066h,066h,000h,000h	; 8624
	defb 066h,060h,000h,000h	; 8628
	defb 066h,000h,000h,000h	; 862c
	defb 066h,000h,000h,000h	; 8630
	defb 060h,000h,000h,000h	; 8634
	defb 060h,000h,000h,000h	; 8638
	defb 000h,000h,000h,000h	; 863c
	defb 066h,060h,000h,004h	; 8640
	defb 066h,000h,000h,004h	; 8644
	defb 060h,000h,000h,004h	; 8648
	defb 000h,000h,000h,004h	; 864c
	defb 000h,000h,000h,000h	; 8650
	defb 000h,000h,000h,000h	; 8654
	defb 000h,000h,000h,000h	; 8658
	defb 000h,000h,000h,000h	; 865c
	defb 044h,040h,000h,044h	; 8660
	defb 044h,040h,044h,044h	; 8664
	defb 044h,044h,044h,044h	; 8668
	defb 044h,044h,000h,004h	; 866c
	defb 044h,044h,000h,004h	; 8670
	defb 044h,044h,000h,004h	; 8674
	defb 044h,044h,000h,004h	; 8678
	defb 044h,044h,000h,000h	; 867c
	defb 044h,040h,000h,044h	; 8680
	defb 044h,000h,000h,004h	; 8684
	defb 044h,000h,000h,004h	; 8688
	defb 044h,000h,000h,004h	; 868c
	defb 044h,000h,000h,004h	; 8690
	defb 044h,000h,000h,000h	; 8694
	defb 044h,000h,000h,000h	; 8698
	defb 040h,000h,000h,000h	; 869c
	defb 000h,004h,044h,000h	; 86a0
	defb 000h,000h,000h,000h	; 86a4
	defb 000h,000h,000h,000h	; 86a8
	defb 000h,000h,000h,000h	; 86ac
	defb 000h,000h,000h,000h	; 86b0
	defb 000h,000h,000h,004h	; 86b4
	defb 000h,000h,044h,044h	; 86b8
	defb 044h,044h,044h,044h	; 86bc
	defb 000h,000h,000h,000h	; 86c0
	defb 000h,000h,000h,000h	; 86c4
	defb 000h,000h,000h,000h	; 86c8
	defb 000h,000h,000h,000h	; 86cc
	defb 000h,000h,000h,004h	; 86d0
	defb 040h,000h,004h,044h	; 86d4
	defb 040h,000h,000h,000h	; 86d8
	defb 040h,000h,000h,000h	; 86dc
	defb 000h,000h,000h,000h	; 86e0
	defb 000h,000h,000h,000h	; 86e4
	defb 000h,000h,000h,044h	; 86e8
	defb 000h,044h,044h,044h	; 86ec
	defb 044h,044h,044h,000h	; 86f0
	defb 040h,000h,000h,000h	; 86f4
	defb 000h,000h,000h,000h	; 86f8
	defb 000h,000h,000h,000h	; 86fc
	defb 000h,000h,044h,044h	; 8700
	defb 044h,044h,044h,044h	; 8704
	defb 044h,044h,044h,044h	; 8708
	defb 044h,044h,040h,000h	; 870c
	defb 004h,040h,000h,000h	; 8710
	defb 004h,044h,000h,000h	; 8714
	defb 004h,044h,000h,000h	; 8718
	defb 004h,044h,000h,000h	; 871c
	defb 044h,044h,004h,000h	; 8720
	defb 044h,044h,004h,000h	; 8724
	defb 000h,000h,044h,000h	; 8728
	defb 000h,000h,044h,000h	; 872c
	defb 000h,000h,040h,000h	; 8730
	defb 000h,000h,040h,000h	; 8734
	defb 000h,004h,040h,000h	; 8738
	defb 000h,004h,040h,000h	; 873c
	defb 000h,000h,004h,040h	; 8740
	defb 000h,000h,000h,044h	; 8744
	defb 000h,000h,000h,044h	; 8748
	defb 000h,000h,000h,044h	; 874c
	defb 000h,000h,000h,004h	; 8750
	defb 000h,000h,000h,004h	; 8754
	defb 000h,000h,000h,004h	; 8758
	defb 000h,000h,000h,000h	; 875c
	defb 000h,000h,040h,007h	; 8760
	defb 000h,000h,040h,000h	; 8764
	defb 040h,000h,040h,000h	; 8768
	defb 040h,000h,044h,000h	; 876c
	defb 040h,000h,044h,000h	; 8770
	defb 044h,000h,044h,000h	; 8774
	defb 044h,040h,044h,040h	; 8778
	defb 044h,040h,044h,040h	; 877c
	defb 070h,004h,044h,044h	; 8780
	defb 004h,044h,040h,000h	; 8784
	defb 004h,040h,000h,007h	; 8788
	defb 000h,040h,000h,000h	; 878c
	defb 000h,044h,000h,000h	; 8790
	defb 000h,004h,000h,000h	; 8794
	defb 000h,004h,040h,000h	; 8798
	defb 000h,004h,044h,000h	; 879c
	defb 000h,000h,077h,070h	; 87a0
	defb 077h,077h,077h,077h	; 87a4
	defb 077h,077h,077h,077h	; 87a8
	defb 000h,007h,077h,077h	; 87ac
	defb 000h,000h,000h,077h	; 87b0
	defb 000h,000h,000h,000h	; 87b4
	defb 000h,000h,000h,000h	; 87b8
	defb 000h,000h,000h,000h	; 87bc
	defb 044h,040h,000h,044h	; 87c0
	defb 004h,040h,000h,044h	; 87c4
	defb 004h,040h,000h,004h	; 87c8
	defb 004h,044h,000h,004h	; 87cc
	defb 004h,044h,000h,000h	; 87d0
	defb 004h,044h,000h,000h	; 87d4
	defb 004h,044h,000h,000h	; 87d8
	defb 004h,044h,000h,000h	; 87dc
	defb 044h,004h,044h,040h	; 87e0
	defb 044h,004h,044h,040h	; 87e4
	defb 044h,044h,044h,040h	; 87e8
	defb 044h,044h,044h,000h	; 87ec
	defb 044h,044h,044h,000h	; 87f0
	defb 044h,044h,044h,000h	; 87f4
	defb 004h,044h,044h,000h	; 87f8
	defb 000h,044h,044h,000h	; 87fc
	defb 000h,000h,000h,000h	; 8800
	defb 000h,000h,000h,000h	; 8804
	defb 000h,000h,000h,000h	; 8808
	defb 000h,000h,000h,000h	; 880c
	defb 000h,000h,000h,000h	; 8810
	defb 000h,000h,000h,000h	; 8814
	defb 000h,000h,000h,000h	; 8818
	defb 000h,000h,000h,000h	; 881c
	defb 000h,000h,000h,000h	; 8820
	defb 000h,000h,000h,000h	; 8824
	defb 000h,000h,000h,000h	; 8828
	defb 000h,000h,000h,000h	; 882c
	defb 000h,000h,000h,000h	; 8830
	defb 000h,000h,000h,000h	; 8834
	defb 000h,000h,000h,000h	; 8838
	defb 000h,000h,000h,000h	; 883c
	defb 000h,000h,007h,077h	; 8840
	defb 000h,000h,007h,077h	; 8844
	defb 000h,000h,000h,077h	; 8848
	defb 000h,000h,000h,077h	; 884c
	defb 000h,000h,000h,007h	; 8850
	defb 000h,000h,000h,007h	; 8854
	defb 000h,000h,000h,000h	; 8858
	defb 000h,000h,000h,000h	; 885c
	defb 077h,076h,060h,000h	; 8860
	defb 077h,077h,000h,000h	; 8864
	defb 077h,070h,000h,006h	; 8868
	defb 077h,070h,000h,006h	; 886c
	defb 077h,000h,000h,006h	; 8870
	defb 070h,000h,000h,006h	; 8874
	defb 070h,000h,000h,006h	; 8878
	defb 000h,000h,000h,006h	; 887c
	defb 066h,066h,066h,066h	; 8880
	defb 066h,066h,066h,060h	; 8884
	defb 066h,066h,066h,060h	; 8888
	defb 066h,066h,066h,000h	; 888c
	defb 066h,066h,066h,000h	; 8890
	defb 066h,066h,060h,000h	; 8894
	defb 066h,066h,060h,000h	; 8898
	defb 066h,066h,000h,000h	; 889c
	defb 000h,000h,000h,000h	; 88a0
	defb 000h,000h,000h,000h	; 88a4
	defb 000h,000h,000h,000h	; 88a8
	defb 000h,000h,000h,000h	; 88ac
	defb 000h,000h,000h,000h	; 88b0
	defb 000h,000h,000h,000h	; 88b4
	defb 000h,000h,000h,000h	; 88b8
	defb 000h,000h,000h,000h	; 88bc
	defb 000h,000h,000h,000h	; 88c0
	defb 000h,000h,000h,000h	; 88c4
	defb 000h,000h,000h,000h	; 88c8
	defb 000h,000h,000h,000h	; 88cc
	defb 000h,000h,000h,000h	; 88d0
	defb 000h,000h,000h,000h	; 88d4
	defb 000h,000h,000h,000h	; 88d8
	defb 000h,000h,000h,000h	; 88dc
	defb 044h,044h,000h,000h	; 88e0
	defb 044h,040h,000h,000h	; 88e4
	defb 044h,040h,000h,044h	; 88e8
	defb 044h,040h,000h,044h	; 88ec
	defb 044h,040h,000h,044h	; 88f0
	defb 044h,040h,000h,044h	; 88f4
	defb 044h,000h,000h,044h	; 88f8
	defb 044h,000h,000h,044h	; 88fc
	defb 040h,000h,004h,044h	; 8900
	defb 044h,044h,044h,044h	; 8904
	defb 044h,044h,044h,044h	; 8908
	defb 044h,044h,044h,000h	; 890c
	defb 044h,044h,000h,000h	; 8910
	defb 044h,000h,000h,000h	; 8914
	defb 040h,000h,000h,000h	; 8918
	defb 040h,000h,000h,004h	; 891c
	defb 044h,044h,040h,004h	; 8920
	defb 044h,040h,000h,004h	; 8924
	defb 040h,000h,000h,044h	; 8928
	defb 000h,000h,004h,044h	; 892c
	defb 000h,004h,044h,044h	; 8930
	defb 000h,044h,044h,044h	; 8934
	defb 044h,044h,044h,040h	; 8938
	defb 044h,044h,040h,000h	; 893c
	defb 044h,040h,000h,000h	; 8940
	defb 044h,044h,000h,000h	; 8944
	defb 044h,044h,040h,000h	; 8948
	defb 044h,044h,000h,000h	; 894c
	defb 044h,040h,000h,000h	; 8950
	defb 040h,040h,000h,004h	; 8954
	defb 000h,004h,044h,044h	; 8958
	defb 000h,004h,044h,040h	; 895c
	defb 000h,000h,000h,000h	; 8960
	defb 000h,000h,000h,000h	; 8964
	defb 000h,000h,000h,000h	; 8968
	defb 000h,000h,000h,000h	; 896c
	defb 000h,000h,044h,000h	; 8970
	defb 044h,044h,040h,000h	; 8974
	defb 044h,000h,000h,000h	; 8978
	defb 000h,000h,000h,000h	; 897c
	defb 004h,044h,000h,000h	; 8980
	defb 004h,044h,000h,000h	; 8984
	defb 004h,044h,040h,000h	; 8988
	defb 000h,044h,040h,000h	; 898c
	defb 000h,044h,040h,000h	; 8990
	defb 000h,044h,040h,000h	; 8994
	defb 000h,044h,040h,000h	; 8998
	defb 000h,044h,040h,000h	; 899c
	defb 000h,004h,040h,000h	; 89a0
	defb 000h,004h,040h,000h	; 89a4
	defb 000h,004h,040h,000h	; 89a8
	defb 000h,044h,040h,000h	; 89ac
	defb 000h,044h,000h,000h	; 89b0
	defb 000h,044h,000h,000h	; 89b4
	defb 004h,044h,044h,040h	; 89b8
	defb 004h,044h,044h,044h	; 89bc
	defb 000h,000h,000h,000h	; 89c0
	defb 000h,000h,000h,000h	; 89c4
	defb 000h,000h,000h,000h	; 89c8
	defb 000h,000h,000h,000h	; 89cc
	defb 000h,000h,000h,000h	; 89d0
	defb 000h,000h,000h,044h	; 89d4
	defb 000h,000h,004h,044h	; 89d8
	defb 040h,000h,044h,044h	; 89dc
	defb 044h,044h,044h,040h	; 89e0
	defb 004h,044h,044h,040h	; 89e4
	defb 004h,044h,044h,040h	; 89e8
	defb 004h,044h,044h,040h	; 89ec
	defb 044h,044h,044h,040h	; 89f0
	defb 044h,044h,004h,040h	; 89f4
	defb 044h,000h,004h,040h	; 89f8
	defb 040h,000h,004h,040h	; 89fc
	defb 000h,000h,044h,000h	; 8a00
	defb 000h,000h,044h,040h	; 8a04
	defb 000h,000h,044h,044h	; 8a08
	defb 000h,000h,004h,044h	; 8a0c
	defb 000h,000h,004h,044h	; 8a10
	defb 000h,000h,000h,044h	; 8a14
	defb 000h,000h,000h,044h	; 8a18
	defb 000h,000h,000h,004h	; 8a1c
	defb 000h,000h,000h,000h	; 8a20
	defb 000h,000h,000h,000h	; 8a24
	defb 000h,000h,000h,000h	; 8a28
	defb 000h,000h,000h,000h	; 8a2c
	defb 040h,000h,000h,000h	; 8a30
	defb 044h,000h,000h,000h	; 8a34
	defb 044h,044h,000h,000h	; 8a38
	defb 044h,044h,044h,000h	; 8a3c
	defb 000h,044h,040h,000h	; 8a40
	defb 000h,044h,040h,000h	; 8a44
	defb 000h,044h,040h,000h	; 8a48
	defb 000h,044h,040h,000h	; 8a4c
	defb 000h,044h,040h,000h	; 8a50
	defb 000h,044h,040h,000h	; 8a54
	defb 000h,044h,000h,000h	; 8a58
	defb 000h,044h,000h,000h	; 8a5c
	defb 000h,044h,044h,000h	; 8a60
	defb 000h,004h,044h,000h	; 8a64
	defb 000h,000h,044h,000h	; 8a68
	defb 000h,000h,000h,000h	; 8a6c
	defb 000h,000h,000h,000h	; 8a70
	defb 000h,000h,000h,000h	; 8a74
	defb 000h,000h,000h,000h	; 8a78
	defb 000h,000h,000h,000h	; 8a7c
	defb 000h,000h,000h,000h	; 8a80
	defb 000h,000h,000h,000h	; 8a84
	defb 000h,000h,000h,000h	; 8a88
	defb 000h,000h,000h,000h	; 8a8c
	defb 000h,000h,000h,000h	; 8a90
	defb 000h,000h,000h,000h	; 8a94
	defb 000h,000h,000h,000h	; 8a98
	defb 000h,000h,000h,000h	; 8a9c
	defb 000h,000h,000h,000h	; 8aa0
	defb 000h,000h,000h,000h	; 8aa4
	defb 000h,000h,000h,000h	; 8aa8
	defb 000h,000h,000h,000h	; 8aac
	defb 000h,000h,000h,000h	; 8ab0
	defb 000h,000h,000h,000h	; 8ab4
	defb 000h,000h,000h,000h	; 8ab8
	defb 000h,000h,000h,000h	; 8abc
	defb 000h,000h,000h,000h	; 8ac0
	defb 000h,000h,000h,000h	; 8ac4
	defb 000h,000h,000h,000h	; 8ac8
	defb 000h,000h,000h,000h	; 8acc
	defb 000h,000h,000h,000h	; 8ad0
	defb 000h,000h,000h,000h	; 8ad4
	defb 000h,000h,000h,000h	; 8ad8
	defb 000h,000h,000h,000h	; 8adc
	defb 000h,000h,000h,076h	; 8ae0
	defb 000h,000h,000h,077h	; 8ae4
	defb 000h,000h,000h,077h	; 8ae8
	defb 000h,000h,000h,077h	; 8aec
	defb 000h,000h,007h,077h	; 8af0
	defb 000h,000h,007h,077h	; 8af4
	defb 000h,000h,007h,077h	; 8af8
	defb 000h,000h,077h,077h	; 8afc
	defb 066h,066h,066h,066h	; 8b00
	defb 066h,066h,066h,066h	; 8b04
	defb 066h,066h,066h,066h	; 8b08
	defb 076h,066h,066h,066h	; 8b0c
	defb 076h,066h,066h,066h	; 8b10
	defb 077h,066h,066h,066h	; 8b14
	defb 077h,066h,066h,066h	; 8b18
	defb 077h,066h,066h,066h	; 8b1c
	defb 066h,066h,066h,066h	; 8b20
	defb 066h,066h,066h,066h	; 8b24
	defb 066h,066h,066h,066h	; 8b28
	defb 066h,066h,066h,066h	; 8b2c
	defb 066h,066h,066h,066h	; 8b30
	defb 066h,066h,066h,066h	; 8b34
	defb 066h,066h,067h,066h	; 8b38
	defb 066h,066h,067h,066h	; 8b3c
	defb 066h,066h,066h,066h	; 8b40
	defb 066h,066h,066h,066h	; 8b44
	defb 066h,066h,066h,066h	; 8b48
	defb 066h,066h,066h,066h	; 8b4c
	defb 066h,066h,066h,060h	; 8b50
	defb 066h,066h,066h,000h	; 8b54
	defb 066h,066h,066h,000h	; 8b58
	defb 066h,066h,066h,000h	; 8b5c
	defb 066h,060h,000h,006h	; 8b60
	defb 066h,000h,000h,000h	; 8b64
	defb 060h,000h,000h,000h	; 8b68
	defb 000h,000h,000h,000h	; 8b6c
	defb 000h,000h,000h,000h	; 8b70
	defb 000h,000h,000h,000h	; 8b74
	defb 000h,000h,000h,000h	; 8b78
	defb 000h,000h,000h,000h	; 8b7c
	defb 066h,066h,000h,000h	; 8b80
	defb 006h,066h,000h,000h	; 8b84
	defb 000h,060h,000h,000h	; 8b88
	defb 000h,000h,000h,000h	; 8b8c
	defb 000h,000h,000h,000h	; 8b90
	defb 000h,000h,000h,000h	; 8b94
	defb 000h,000h,000h,000h	; 8b98
	defb 000h,000h,000h,000h	; 8b9c
	defb 000h,000h,000h,000h	; 8ba0
	defb 000h,000h,000h,000h	; 8ba4
	defb 000h,000h,000h,000h	; 8ba8
	defb 000h,000h,000h,000h	; 8bac
	defb 000h,000h,000h,000h	; 8bb0
	defb 000h,000h,000h,000h	; 8bb4
	defb 000h,000h,000h,000h	; 8bb8
	defb 000h,000h,000h,007h	; 8bbc
	defb 000h,000h,000h,000h	; 8bc0
	defb 000h,000h,000h,000h	; 8bc4
	defb 000h,000h,000h,000h	; 8bc8
	defb 000h,000h,000h,000h	; 8bcc
	defb 000h,000h,000h,000h	; 8bd0
	defb 000h,000h,000h,000h	; 8bd4
	defb 007h,070h,000h,000h	; 8bd8
	defb 077h,070h,000h,000h	; 8bdc
	defb 004h,000h,000h,044h	; 8be0
	defb 004h,000h,000h,044h	; 8be4
	defb 004h,000h,000h,044h	; 8be8
	defb 004h,000h,000h,044h	; 8bec
	defb 004h,000h,000h,044h	; 8bf0
	defb 000h,000h,000h,044h	; 8bf4
	defb 000h,000h,000h,044h	; 8bf8
	defb 000h,000h,000h,044h	; 8bfc
	defb 040h,000h,000h,044h	; 8c00
	defb 040h,000h,004h,044h	; 8c04
	defb 040h,000h,000h,044h	; 8c08
	defb 044h,000h,000h,004h	; 8c0c
	defb 044h,000h,000h,004h	; 8c10
	defb 044h,000h,000h,000h	; 8c14
	defb 044h,000h,000h,000h	; 8c18
	defb 044h,000h,000h,000h	; 8c1c
	defb 044h,000h,000h,000h	; 8c20
	defb 000h,000h,000h,000h	; 8c24
	defb 000h,000h,000h,000h	; 8c28
	defb 000h,000h,000h,000h	; 8c2c
	defb 040h,000h,000h,000h	; 8c30
	defb 044h,000h,000h,000h	; 8c34
	defb 004h,040h,000h,000h	; 8c38
	defb 004h,044h,000h,000h	; 8c3c
	defb 000h,004h,040h,000h	; 8c40
	defb 000h,004h,040h,000h	; 8c44
	defb 000h,004h,040h,000h	; 8c48
	defb 000h,004h,044h,044h	; 8c4c
	defb 000h,004h,044h,044h	; 8c50
	defb 000h,004h,044h,044h	; 8c54
	defb 000h,000h,044h,000h	; 8c58
	defb 000h,000h,044h,000h	; 8c5c
	defb 000h,000h,000h,000h	; 8c60
	defb 000h,000h,000h,000h	; 8c64
	defb 000h,000h,000h,000h	; 8c68
	defb 044h,040h,000h,000h	; 8c6c
	defb 044h,040h,000h,000h	; 8c70
	defb 000h,000h,000h,000h	; 8c74
	defb 000h,000h,000h,000h	; 8c78
	defb 000h,000h,000h,000h	; 8c7c
	defb 000h,044h,040h,000h	; 8c80
	defb 000h,044h,040h,000h	; 8c84
	defb 000h,044h,040h,000h	; 8c88
	defb 000h,044h,040h,000h	; 8c8c
	defb 000h,044h,040h,000h	; 8c90
	defb 000h,044h,040h,000h	; 8c94
	defb 000h,004h,000h,000h	; 8c98
	defb 000h,004h,000h,000h	; 8c9c
	defb 004h,044h,044h,044h	; 8ca0
	defb 000h,044h,044h,044h	; 8ca4
	defb 000h,000h,000h,044h	; 8ca8
	defb 000h,000h,000h,000h	; 8cac
	defb 000h,000h,000h,000h	; 8cb0
	defb 000h,000h,000h,000h	; 8cb4
	defb 000h,000h,000h,000h	; 8cb8
	defb 000h,000h,004h,044h	; 8cbc
	defb 044h,044h,044h,044h	; 8cc0
	defb 044h,044h,044h,040h	; 8cc4
	defb 044h,044h,044h,040h	; 8cc8
	defb 044h,044h,044h,000h	; 8ccc
	defb 004h,044h,040h,000h	; 8cd0
	defb 000h,044h,000h,000h	; 8cd4
	defb 000h,000h,000h,000h	; 8cd8
	defb 000h,000h,000h,000h	; 8cdc
	defb 000h,000h,004h,040h	; 8ce0
	defb 000h,000h,004h,040h	; 8ce4
	defb 000h,000h,004h,040h	; 8ce8
	defb 000h,000h,004h,000h	; 8cec
	defb 000h,000h,004h,000h	; 8cf0
	defb 000h,000h,000h,000h	; 8cf4
	defb 000h,000h,000h,000h	; 8cf8
	defb 000h,000h,000h,000h	; 8cfc
	defb 000h,000h,000h,000h	; 8d00
	defb 000h,000h,000h,000h	; 8d04
	defb 000h,000h,000h,000h	; 8d08
	defb 000h,000h,000h,000h	; 8d0c
	defb 000h,000h,000h,000h	; 8d10
	defb 000h,000h,000h,000h	; 8d14
	defb 000h,000h,000h,000h	; 8d18
	defb 000h,000h,000h,000h	; 8d1c
	defb 004h,044h,044h,044h	; 8d20
	defb 000h,000h,000h,044h	; 8d24
	defb 000h,000h,000h,000h	; 8d28
	defb 000h,000h,000h,000h	; 8d2c
	defb 000h,000h,000h,000h	; 8d30
	defb 000h,000h,055h,000h	; 8d34
	defb 000h,000h,055h,050h	; 8d38
	defb 000h,005h,055h,055h	; 8d3c
	defb 040h,044h,000h,000h	; 8d40
	defb 044h,044h,000h,000h	; 8d44
	defb 000h,044h,044h,000h	; 8d48
	defb 000h,044h,004h,040h	; 8d4c
	defb 000h,004h,000h,000h	; 8d50
	defb 000h,004h,000h,000h	; 8d54
	defb 000h,004h,000h,000h	; 8d58
	defb 000h,004h,000h,000h	; 8d5c
	defb 000h,000h,000h,000h	; 8d60
	defb 000h,000h,000h,000h	; 8d64
	defb 000h,000h,000h,000h	; 8d68
	defb 000h,000h,000h,000h	; 8d6c
	defb 000h,000h,000h,000h	; 8d70
	defb 000h,000h,000h,000h	; 8d74
	defb 000h,000h,000h,000h	; 8d78
	defb 000h,000h,000h,000h	; 8d7c
	defb 000h,000h,000h,000h	; 8d80
	defb 000h,000h,000h,000h	; 8d84
	defb 000h,000h,000h,000h	; 8d88
	defb 000h,000h,000h,000h	; 8d8c
	defb 000h,000h,000h,000h	; 8d90
	defb 000h,000h,000h,000h	; 8d94
	defb 000h,000h,000h,005h	; 8d98
	defb 000h,055h,055h,055h	; 8d9c
	defb 000h,000h,000h,000h	; 8da0
	defb 000h,000h,000h,000h	; 8da4
	defb 000h,000h,000h,000h	; 8da8
	defb 000h,000h,000h,000h	; 8dac
	defb 000h,000h,000h,000h	; 8db0
	defb 000h,000h,000h,000h	; 8db4
	defb 055h,055h,055h,050h	; 8db8
	defb 055h,055h,055h,050h	; 8dbc
	defb 000h,000h,000h,000h	; 8dc0
	defb 000h,000h,000h,000h	; 8dc4
	defb 000h,000h,000h,000h	; 8dc8
	defb 000h,000h,000h,000h	; 8dcc
	defb 000h,000h,000h,000h	; 8dd0
	defb 000h,000h,000h,000h	; 8dd4
	defb 000h,000h,000h,000h	; 8dd8
	defb 000h,000h,000h,000h	; 8ddc
	defb 000h,000h,077h,077h	; 8de0
	defb 000h,000h,077h,077h	; 8de4
	defb 000h,007h,077h,077h	; 8de8
	defb 000h,007h,077h,077h	; 8dec
	defb 000h,077h,077h,077h	; 8df0
	defb 000h,077h,077h,077h	; 8df4
	defb 000h,077h,077h,077h	; 8df8
	defb 007h,077h,077h,077h	; 8dfc
	defb 077h,076h,066h,066h	; 8e00
	defb 077h,076h,066h,066h	; 8e04
	defb 077h,076h,066h,066h	; 8e08
	defb 077h,077h,066h,066h	; 8e0c
	defb 077h,077h,066h,066h	; 8e10
	defb 077h,077h,066h,066h	; 8e14
	defb 077h,077h,076h,066h	; 8e18
	defb 077h,077h,076h,066h	; 8e1c
	defb 066h,066h,067h,066h	; 8e20
	defb 066h,066h,077h,066h	; 8e24
	defb 066h,066h,077h,066h	; 8e28
	defb 066h,067h,076h,066h	; 8e2c
	defb 066h,077h,076h,066h	; 8e30
	defb 066h,077h,076h,066h	; 8e34
	defb 067h,077h,076h,066h	; 8e38
	defb 077h,077h,066h,066h	; 8e3c
	defb 066h,066h,066h,000h	; 8e40
	defb 066h,066h,060h,000h	; 8e44
	defb 066h,066h,060h,000h	; 8e48
	defb 066h,066h,060h,000h	; 8e4c
	defb 066h,066h,060h,000h	; 8e50
	defb 066h,066h,060h,000h	; 8e54
	defb 066h,066h,060h,000h	; 8e58
	defb 066h,066h,060h,000h	; 8e5c
	defb 000h,000h,000h,000h	; 8e60
	defb 000h,000h,000h,000h	; 8e64
	defb 000h,000h,000h,000h	; 8e68
	defb 000h,000h,000h,000h	; 8e6c
	defb 000h,000h,060h,000h	; 8e70
	defb 000h,006h,060h,000h	; 8e74
	defb 000h,006h,066h,000h	; 8e78
	defb 000h,066h,066h,000h	; 8e7c
	defb 000h,000h,000h,000h	; 8e80
	defb 000h,000h,000h,000h	; 8e84
	defb 000h,000h,000h,000h	; 8e88
	defb 000h,000h,000h,000h	; 8e8c
	defb 000h,000h,000h,000h	; 8e90
	defb 000h,000h,000h,000h	; 8e94
	defb 000h,000h,000h,000h	; 8e98
	defb 000h,000h,000h,000h	; 8e9c
	defb 000h,000h,000h,077h	; 8ea0
	defb 000h,000h,000h,077h	; 8ea4
	defb 000h,000h,007h,077h	; 8ea8
	defb 000h,000h,007h,077h	; 8eac
	defb 000h,000h,007h,077h	; 8eb0
	defb 000h,000h,000h,000h	; 8eb4
	defb 000h,000h,000h,000h	; 8eb8
	defb 000h,000h,000h,000h	; 8ebc
	defb 077h,077h,000h,000h	; 8ec0
	defb 077h,077h,000h,000h	; 8ec4
	defb 077h,077h,070h,000h	; 8ec8
	defb 077h,077h,070h,000h	; 8ecc
	defb 077h,077h,070h,000h	; 8ed0
	defb 000h,077h,070h,000h	; 8ed4
	defb 000h,007h,000h,000h	; 8ed8
	defb 000h,007h,000h,000h	; 8edc
	defb 000h,000h,000h,044h	; 8ee0
	defb 000h,000h,000h,044h	; 8ee4
	defb 000h,000h,000h,044h	; 8ee8
	defb 000h,000h,000h,044h	; 8eec
	defb 000h,000h,000h,044h	; 8ef0
	defb 000h,000h,000h,044h	; 8ef4
	defb 000h,000h,000h,044h	; 8ef8
	defb 000h,000h,000h,044h	; 8efc
	defb 044h,000h,000h,000h	; 8f00
	defb 044h,000h,000h,000h	; 8f04
	defb 044h,000h,000h,000h	; 8f08
	defb 044h,000h,000h,000h	; 8f0c
	defb 044h,000h,000h,000h	; 8f10
	defb 044h,000h,000h,000h	; 8f14
	defb 044h,000h,000h,000h	; 8f18
	defb 044h,000h,000h,000h	; 8f1c
	defb 000h,044h,000h,000h	; 8f20
	defb 000h,004h,040h,000h	; 8f24
	defb 000h,004h,044h,000h	; 8f28
	defb 000h,000h,044h,040h	; 8f2c
	defb 000h,000h,044h,044h	; 8f30
	defb 000h,000h,004h,044h	; 8f34
	defb 000h,000h,000h,044h	; 8f38
	defb 000h,000h,000h,044h	; 8f3c
	defb 000h,000h,044h,044h	; 8f40
	defb 000h,000h,044h,044h	; 8f44
	defb 000h,000h,044h,044h	; 8f48
	defb 000h,000h,044h,040h	; 8f4c
	defb 000h,000h,000h,000h	; 8f50
	defb 040h,000h,000h,000h	; 8f54
	defb 044h,000h,000h,000h	; 8f58
	defb 044h,044h,000h,000h	; 8f5c
	defb 044h,044h,044h,044h	; 8f60
	defb 044h,044h,040h,000h	; 8f64
	defb 044h,000h,000h,000h	; 8f68
	defb 000h,000h,000h,004h	; 8f6c
	defb 000h,000h,000h,044h	; 8f70
	defb 000h,000h,000h,044h	; 8f74
	defb 000h,000h,004h,040h	; 8f78
	defb 000h,000h,004h,000h	; 8f7c
	defb 000h,004h,000h,000h	; 8f80
	defb 000h,004h,000h,000h	; 8f84
	defb 000h,004h,000h,000h	; 8f88
	defb 040h,004h,000h,000h	; 8f8c
	defb 044h,044h,000h,000h	; 8f90
	defb 000h,044h,000h,000h	; 8f94
	defb 000h,004h,040h,000h	; 8f98
	defb 000h,004h,044h,000h	; 8f9c
	defb 000h,000h,044h,044h	; 8fa0
	defb 044h,044h,044h,044h	; 8fa4
	defb 044h,044h,044h,044h	; 8fa8
	defb 044h,000h,000h,000h	; 8fac
	defb 044h,000h,000h,000h	; 8fb0
	defb 044h,000h,044h,044h	; 8fb4
	defb 044h,000h,044h,044h	; 8fb8
	defb 004h,004h,044h,044h	; 8fbc
	defb 044h,000h,000h,000h	; 8fc0
	defb 044h,040h,000h,000h	; 8fc4
	defb 040h,000h,000h,000h	; 8fc8
	defb 000h,000h,000h,000h	; 8fcc
	defb 000h,000h,000h,000h	; 8fd0
	defb 000h,000h,000h,000h	; 8fd4
	defb 040h,000h,000h,000h	; 8fd8
	defb 040h,000h,000h,000h	; 8fdc
	defb 000h,000h,000h,000h	; 8fe0
	defb 000h,000h,000h,000h	; 8fe4
	defb 000h,000h,000h,000h	; 8fe8
	defb 000h,000h,000h,000h	; 8fec
	defb 000h,000h,000h,000h	; 8ff0
	defb 000h,000h,000h,000h	; 8ff4
	defb 000h,000h,000h,000h	; 8ff8
	defb 000h,000h,000h,000h	; 8ffc
	defb 000h,000h,000h,000h	; 9000
	defb 000h,000h,000h,000h	; 9004
	defb 000h,000h,000h,000h	; 9008
	defb 000h,000h,000h,000h	; 900c
	defb 000h,000h,000h,000h	; 9010
	defb 000h,000h,000h,000h	; 9014
	defb 000h,055h,000h,000h	; 9018
	defb 055h,055h,055h,000h	; 901c
	defb 000h,005h,055h,055h	; 9020
	defb 000h,005h,055h,055h	; 9024
	defb 000h,005h,055h,055h	; 9028
	defb 000h,055h,055h,055h	; 902c
	defb 000h,055h,055h,055h	; 9030
	defb 000h,055h,055h,055h	; 9034
	defb 000h,055h,055h,055h	; 9038
	defb 000h,055h,055h,055h	; 903c
	defb 000h,000h,000h,000h	; 9040
	defb 000h,000h,000h,000h	; 9044
	defb 000h,000h,000h,000h	; 9048
	defb 000h,000h,000h,000h	; 904c
	defb 000h,000h,000h,000h	; 9050
	defb 000h,000h,000h,000h	; 9054
	defb 000h,000h,000h,000h	; 9058
	defb 000h,000h,000h,000h	; 905c
	defb 000h,000h,005h,055h	; 9060
	defb 000h,055h,055h,055h	; 9064
	defb 055h,055h,055h,055h	; 9068
	defb 055h,055h,055h,055h	; 906c
	defb 055h,055h,055h,055h	; 9070
	defb 055h,055h,055h,055h	; 9074
	defb 055h,055h,055h,050h	; 9078
	defb 055h,055h,055h,000h	; 907c
	defb 055h,055h,055h,055h	; 9080
	defb 055h,055h,055h,055h	; 9084
	defb 055h,055h,055h,055h	; 9088
	defb 055h,055h,050h,000h	; 908c
	defb 055h,050h,000h,000h	; 9090
	defb 050h,000h,000h,000h	; 9094
	defb 000h,000h,000h,000h	; 9098
	defb 000h,000h,000h,055h	; 909c
	defb 055h,055h,055h,055h	; 90a0
	defb 055h,005h,055h,055h	; 90a4
	defb 000h,000h,055h,055h	; 90a8
	defb 000h,000h,055h,055h	; 90ac
	defb 000h,000h,055h,055h	; 90b0
	defb 000h,055h,055h,055h	; 90b4
	defb 055h,055h,055h,055h	; 90b8
	defb 055h,055h,055h,055h	; 90bc
	defb 000h,000h,000h,000h	; 90c0
	defb 055h,000h,000h,000h	; 90c4
	defb 055h,050h,000h,000h	; 90c8
	defb 055h,055h,000h,000h	; 90cc
	defb 055h,055h,000h,000h	; 90d0
	defb 055h,055h,050h,007h	; 90d4
	defb 055h,055h,050h,007h	; 90d8
	defb 055h,055h,000h,007h	; 90dc
	defb 007h,077h,077h,077h	; 90e0
	defb 007h,077h,077h,077h	; 90e4
	defb 007h,077h,077h,077h	; 90e8
	defb 077h,077h,077h,077h	; 90ec
	defb 077h,077h,077h,077h	; 90f0
	defb 077h,077h,077h,077h	; 90f4
	defb 077h,077h,077h,077h	; 90f8
	defb 077h,077h,077h,077h	; 90fc
	defb 077h,077h,077h,066h	; 9100
	defb 077h,077h,077h,067h	; 9104
	defb 077h,077h,077h,077h	; 9108
	defb 077h,077h,077h,077h	; 910c
	defb 077h,077h,077h,077h	; 9110
	defb 077h,077h,077h,077h	; 9114
	defb 077h,077h,077h,077h	; 9118
	defb 077h,077h,077h,077h	; 911c
	defb 077h,077h,066h,066h	; 9120
	defb 077h,077h,066h,066h	; 9124
	defb 077h,077h,066h,066h	; 9128
	defb 077h,076h,066h,066h	; 912c
	defb 077h,076h,066h,066h	; 9130
	defb 077h,076h,066h,066h	; 9134
	defb 077h,066h,066h,066h	; 9138
	defb 077h,066h,066h,066h	; 913c
	defb 066h,066h,066h,000h	; 9140
	defb 066h,066h,066h,000h	; 9144
	defb 066h,066h,060h,000h	; 9148
	defb 066h,066h,060h,000h	; 914c
	defb 066h,066h,060h,000h	; 9150
	defb 066h,066h,060h,000h	; 9154
	defb 066h,066h,060h,006h	; 9158
	defb 066h,066h,060h,006h	; 915c
	defb 000h,066h,066h,000h	; 9160
	defb 000h,066h,060h,000h	; 9164
	defb 006h,066h,060h,000h	; 9168
	defb 006h,066h,060h,000h	; 916c
	defb 066h,066h,060h,001h	; 9170
	defb 066h,066h,060h,001h	; 9174
	defb 066h,066h,060h,001h	; 9178
	defb 066h,066h,060h,001h	; 917c
	defb 000h,000h,000h,000h	; 9180
	defb 000h,000h,000h,000h	; 9184
	defb 000h,000h,000h,000h	; 9188
	defb 000h,000h,000h,077h	; 918c
	defb 000h,000h,007h,077h	; 9190
	defb 000h,000h,077h,077h	; 9194
	defb 000h,000h,077h,077h	; 9198
	defb 010h,000h,000h,007h	; 919c
	defb 000h,000h,000h,000h	; 91a0
	defb 000h,000h,000h,000h	; 91a4
	defb 000h,000h,000h,000h	; 91a8
	defb 070h,000h,000h,000h	; 91ac
	defb 070h,000h,000h,006h	; 91b0
	defb 000h,000h,000h,007h	; 91b4
	defb 000h,000h,000h,067h	; 91b8
	defb 000h,000h,000h,067h	; 91bc
	defb 000h,077h,000h,000h	; 91c0
	defb 007h,070h,000h,000h	; 91c4
	defb 066h,070h,000h,000h	; 91c8
	defb 066h,070h,000h,000h	; 91cc
	defb 066h,000h,000h,000h	; 91d0
	defb 066h,000h,000h,000h	; 91d4
	defb 070h,000h,000h,000h	; 91d8
	defb 070h,000h,000h,000h	; 91dc
	defb 000h,000h,000h,044h	; 91e0
	defb 000h,000h,000h,044h	; 91e4
	defb 000h,000h,000h,044h	; 91e8
	defb 000h,000h,000h,004h	; 91ec
	defb 000h,000h,000h,004h	; 91f0
	defb 000h,000h,000h,004h	; 91f4
	defb 000h,000h,000h,004h	; 91f8
	defb 000h,000h,000h,004h	; 91fc
	defb 044h,000h,000h,000h	; 9200
	defb 044h,000h,000h,000h	; 9204
	defb 040h,000h,000h,000h	; 9208
	defb 040h,000h,000h,000h	; 920c
	defb 040h,000h,000h,000h	; 9210
	defb 040h,000h,000h,000h	; 9214
	defb 040h,000h,000h,000h	; 9218
	defb 000h,000h,000h,000h	; 921c
	defb 000h,000h,000h,004h	; 9220
	defb 000h,000h,000h,000h	; 9224
	defb 000h,000h,000h,000h	; 9228
	defb 000h,000h,000h,000h	; 922c
	defb 000h,000h,000h,000h	; 9230
	defb 000h,000h,000h,000h	; 9234
	defb 000h,000h,000h,000h	; 9238
	defb 000h,000h,000h,000h	; 923c
	defb 044h,044h,044h,040h	; 9240
	defb 044h,044h,000h,000h	; 9244
	defb 000h,000h,000h,000h	; 9248
	defb 000h,000h,000h,000h	; 924c
	defb 000h,000h,000h,000h	; 9250
	defb 000h,000h,000h,000h	; 9254
	defb 000h,000h,000h,000h	; 9258
	defb 000h,000h,000h,000h	; 925c
	defb 000h,000h,040h,000h	; 9260
	defb 000h,000h,040h,000h	; 9264
	defb 000h,004h,040h,000h	; 9268
	defb 000h,044h,040h,000h	; 926c
	defb 000h,044h,044h,000h	; 9270
	defb 000h,004h,044h,040h	; 9274
	defb 000h,000h,004h,044h	; 9278
	defb 000h,000h,000h,004h	; 927c
	defb 000h,000h,044h,000h	; 9280
	defb 000h,000h,044h,040h	; 9284
	defb 000h,000h,044h,040h	; 9288
	defb 000h,004h,044h,040h	; 928c
	defb 000h,044h,044h,000h	; 9290
	defb 004h,044h,044h,000h	; 9294
	defb 004h,044h,040h,000h	; 9298
	defb 044h,044h,000h,000h	; 929c
	defb 004h,044h,044h,044h	; 92a0
	defb 004h,044h,000h,000h	; 92a4
	defb 004h,000h,000h,000h	; 92a8
	defb 004h,040h,000h,000h	; 92ac
	defb 004h,040h,000h,000h	; 92b0
	defb 004h,040h,000h,000h	; 92b4
	defb 004h,040h,000h,055h	; 92b8
	defb 004h,000h,000h,005h	; 92bc
	defb 000h,000h,000h,000h	; 92c0
	defb 000h,000h,000h,000h	; 92c4
	defb 000h,000h,000h,000h	; 92c8
	defb 000h,000h,000h,000h	; 92cc
	defb 000h,000h,005h,055h	; 92d0
	defb 055h,055h,055h,055h	; 92d4
	defb 055h,055h,055h,055h	; 92d8
	defb 055h,055h,055h,055h	; 92dc
	defb 000h,000h,000h,005h	; 92e0
	defb 000h,000h,000h,005h	; 92e4
	defb 000h,000h,005h,055h	; 92e8
	defb 000h,055h,055h,055h	; 92ec
	defb 055h,055h,055h,055h	; 92f0
	defb 055h,055h,055h,055h	; 92f4
	defb 055h,055h,055h,055h	; 92f8
	defb 055h,055h,055h,055h	; 92fc
	defb 055h,055h,055h,055h	; 9300
	defb 055h,055h,055h,055h	; 9304
	defb 055h,055h,055h,055h	; 9308
	defb 055h,055h,055h,055h	; 930c
	defb 055h,055h,055h,055h	; 9310
	defb 055h,055h,055h,055h	; 9314
	defb 055h,055h,055h,050h	; 9318
	defb 055h,055h,050h,000h	; 931c
	defb 000h,055h,055h,055h	; 9320
	defb 055h,055h,055h,055h	; 9324
	defb 055h,055h,055h,055h	; 9328
	defb 055h,055h,055h,050h	; 932c
	defb 055h,055h,055h,050h	; 9330
	defb 050h,055h,055h,000h	; 9334
	defb 005h,055h,055h,000h	; 9338
	defb 005h,055h,055h,000h	; 933c
	defb 050h,000h,000h,000h	; 9340
	defb 050h,000h,000h,000h	; 9344
	defb 050h,000h,000h,000h	; 9348
	defb 055h,000h,000h,000h	; 934c
	defb 055h,000h,000h,000h	; 9350
	defb 055h,050h,000h,000h	; 9354
	defb 055h,050h,000h,000h	; 9358
	defb 055h,050h,000h,000h	; 935c
	defb 005h,055h,000h,000h	; 9360
	defb 005h,055h,000h,000h	; 9364
	defb 005h,055h,000h,000h	; 9368
	defb 005h,055h,000h,000h	; 936c
	defb 005h,055h,000h,005h	; 9370
	defb 005h,055h,050h,000h	; 9374
	defb 005h,055h,050h,000h	; 9378
	defb 005h,055h,050h,000h	; 937c
	defb 000h,000h,005h,055h	; 9380
	defb 000h,005h,055h,055h	; 9384
	defb 005h,055h,055h,055h	; 9388
	defb 055h,055h,055h,055h	; 938c
	defb 055h,055h,055h,055h	; 9390
	defb 055h,055h,055h,000h	; 9394
	defb 005h,055h,055h,000h	; 9398
	defb 000h,005h,055h,055h	; 939c
	defb 055h,055h,055h,055h	; 93a0
	defb 055h,055h,055h,050h	; 93a4
	defb 055h,055h,000h,000h	; 93a8
	defb 055h,000h,000h,000h	; 93ac
	defb 000h,000h,000h,000h	; 93b0
	defb 000h,000h,000h,000h	; 93b4
	defb 000h,000h,000h,000h	; 93b8
	defb 000h,000h,000h,000h	; 93bc
	defb 055h,000h,000h,077h	; 93c0
	defb 000h,000h,000h,077h	; 93c4
	defb 000h,000h,000h,077h	; 93c8
	defb 000h,000h,007h,077h	; 93cc
	defb 000h,000h,007h,077h	; 93d0
	defb 000h,000h,077h,077h	; 93d4
	defb 000h,007h,077h,077h	; 93d8
	defb 000h,007h,077h,077h	; 93dc
	defb 077h,077h,077h,077h	; 93e0
	defb 077h,077h,077h,077h	; 93e4
	defb 077h,077h,077h,077h	; 93e8
	defb 077h,077h,077h,077h	; 93ec
	defb 077h,077h,077h,077h	; 93f0
	defb 077h,077h,077h,077h	; 93f4
	defb 077h,077h,077h,077h	; 93f8
	defb 077h,077h,077h,077h	; 93fc
	defb 077h,077h,077h,077h	; 9400
	defb 077h,077h,077h,077h	; 9404
	defb 077h,077h,077h,077h	; 9408
	defb 077h,077h,077h,077h	; 940c
	defb 077h,077h,077h,077h	; 9410
	defb 077h,077h,077h,076h	; 9414
	defb 077h,077h,077h,066h	; 9418
	defb 077h,077h,077h,066h	; 941c
	defb 077h,066h,066h,066h	; 9420
	defb 076h,066h,066h,066h	; 9424
	defb 076h,066h,066h,066h	; 9428
	defb 066h,066h,066h,066h	; 942c
	defb 066h,066h,066h,066h	; 9430
	defb 066h,066h,066h,066h	; 9434
	defb 066h,066h,066h,066h	; 9438
	defb 066h,066h,066h,066h	; 943c
	defb 066h,066h,000h,066h	; 9440
	defb 066h,066h,000h,066h	; 9444
	defb 066h,066h,006h,066h	; 9448
	defb 066h,066h,006h,066h	; 944c
	defb 066h,066h,066h,066h	; 9450
	defb 066h,066h,066h,066h	; 9454
	defb 066h,066h,066h,000h	; 9458
	defb 066h,066h,060h,000h	; 945c
	defb 066h,066h,060h,001h	; 9460
	defb 066h,066h,060h,001h	; 9464
	defb 066h,066h,060h,000h	; 9468
	defb 066h,066h,000h,000h	; 946c
	defb 066h,060h,000h,000h	; 9470
	defb 000h,000h,000h,000h	; 9474
	defb 000h,000h,000h,000h	; 9478
	defb 000h,066h,066h,066h	; 947c
	defb 010h,000h,070h,000h	; 9480
	defb 010h,000h,077h,000h	; 9484
	defb 010h,000h,066h,060h	; 9488
	defb 000h,000h,000h,000h	; 948c
	defb 000h,000h,000h,066h	; 9490
	defb 000h,000h,006h,066h	; 9494
	defb 000h,000h,066h,066h	; 9498
	defb 066h,066h,066h,066h	; 949c
	defb 000h,000h,007h,067h	; 94a0
	defb 000h,000h,007h,076h	; 94a4
	defb 000h,000h,077h,077h	; 94a8
	defb 007h,077h,077h,066h	; 94ac
	defb 066h,077h,066h,060h	; 94b0
	defb 066h,066h,066h,060h	; 94b4
	defb 066h,066h,066h,000h	; 94b8
	defb 066h,066h,066h,000h	; 94bc
	defb 070h,000h,000h,000h	; 94c0
	defb 000h,000h,000h,000h	; 94c4
	defb 000h,000h,000h,000h	; 94c8
	defb 000h,000h,000h,000h	; 94cc
	defb 000h,000h,000h,000h	; 94d0
	defb 000h,000h,000h,000h	; 94d4
	defb 000h,000h,000h,000h	; 94d8
	defb 000h,000h,000h,000h	; 94dc
	defb 000h,000h,000h,004h	; 94e0
	defb 000h,000h,000h,004h	; 94e4
	defb 000h,000h,000h,004h	; 94e8
	defb 000h,000h,000h,000h	; 94ec
	defb 000h,000h,000h,000h	; 94f0
	defb 000h,000h,000h,000h	; 94f4
	defb 000h,000h,000h,000h	; 94f8
	defb 000h,000h,000h,000h	; 94fc
	defb 000h,000h,000h,000h	; 9500
	defb 000h,000h,000h,000h	; 9504
	defb 000h,000h,000h,000h	; 9508
	defb 000h,000h,000h,000h	; 950c
	defb 000h,000h,000h,000h	; 9510
	defb 000h,000h,000h,000h	; 9514
	defb 000h,000h,000h,000h	; 9518
	defb 000h,000h,000h,000h	; 951c
	defb 000h,000h,000h,000h	; 9520
	defb 000h,000h,000h,000h	; 9524
	defb 000h,000h,000h,000h	; 9528
	defb 000h,000h,000h,000h	; 952c
	defb 000h,000h,000h,000h	; 9530
	defb 000h,000h,000h,000h	; 9534
	defb 000h,000h,000h,000h	; 9538
	defb 000h,000h,000h,000h	; 953c
	defb 000h,000h,000h,000h	; 9540
	defb 000h,000h,000h,000h	; 9544
	defb 000h,000h,000h,000h	; 9548
	defb 000h,000h,000h,000h	; 954c
	defb 000h,000h,000h,000h	; 9550
	defb 000h,000h,000h,005h	; 9554
	defb 000h,000h,005h,055h	; 9558
	defb 000h,005h,055h,055h	; 955c
	defb 000h,000h,000h,000h	; 9560
	defb 000h,000h,000h,000h	; 9564
	defb 000h,000h,000h,000h	; 9568
	defb 000h,000h,000h,000h	; 956c
	defb 000h,000h,000h,000h	; 9570
	defb 055h,000h,000h,000h	; 9574
	defb 055h,055h,000h,000h	; 9578
	defb 055h,050h,000h,000h	; 957c
	defb 044h,040h,000h,000h	; 9580
	defb 004h,040h,000h,000h	; 9584
	defb 000h,000h,000h,000h	; 9588
	defb 000h,000h,000h,000h	; 958c
	defb 000h,000h,000h,000h	; 9590
	defb 000h,000h,000h,000h	; 9594
	defb 000h,000h,000h,000h	; 9598
	defb 000h,000h,000h,000h	; 959c
	defb 000h,000h,000h,000h	; 95a0
	defb 000h,000h,000h,000h	; 95a4
	defb 000h,000h,000h,000h	; 95a8
	defb 000h,005h,055h,000h	; 95ac
	defb 000h,005h,055h,050h	; 95b0
	defb 000h,055h,055h,055h	; 95b4
	defb 000h,055h,055h,055h	; 95b8
	defb 000h,055h,055h,055h	; 95bc
	defb 055h,055h,055h,055h	; 95c0
	defb 000h,055h,055h,055h	; 95c4
	defb 000h,000h,055h,050h	; 95c8
	defb 000h,000h,000h,000h	; 95cc
	defb 000h,000h,000h,000h	; 95d0
	defb 000h,000h,000h,000h	; 95d4
	defb 000h,000h,000h,000h	; 95d8
	defb 000h,000h,000h,000h	; 95dc
	defb 055h,055h,055h,055h	; 95e0
	defb 055h,055h,055h,055h	; 95e4
	defb 000h,005h,055h,055h	; 95e8
	defb 000h,005h,055h,055h	; 95ec
	defb 000h,005h,055h,055h	; 95f0
	defb 000h,005h,055h,055h	; 95f4
	defb 000h,005h,055h,055h	; 95f8
	defb 000h,005h,055h,055h	; 95fc
	defb 055h,000h,000h,000h	; 9600
	defb 055h,000h,000h,000h	; 9604
	defb 055h,000h,000h,000h	; 9608
	defb 055h,000h,000h,000h	; 960c
	defb 055h,000h,000h,000h	; 9610
	defb 055h,000h,000h,000h	; 9614
	defb 055h,000h,000h,000h	; 9618
	defb 055h,000h,000h,000h	; 961c
	defb 005h,055h,055h,000h	; 9620
	defb 005h,055h,050h,000h	; 9624
	defb 005h,055h,050h,000h	; 9628
	defb 005h,055h,050h,000h	; 962c
	defb 005h,055h,050h,000h	; 9630
	defb 055h,055h,050h,000h	; 9634
	defb 055h,055h,000h,000h	; 9638
	defb 055h,055h,000h,005h	; 963c
	defb 005h,055h,000h,000h	; 9640
	defb 005h,055h,000h,000h	; 9644
	defb 005h,055h,050h,000h	; 9648
	defb 005h,055h,050h,055h	; 964c
	defb 000h,055h,055h,050h	; 9650
	defb 000h,055h,055h,050h	; 9654
	defb 005h,055h,055h,050h	; 9658
	defb 055h,055h,055h,050h	; 965c
	defb 000h,055h,050h,000h	; 9660
	defb 000h,055h,055h,000h	; 9664
	defb 000h,055h,055h,000h	; 9668
	defb 000h,055h,055h,000h	; 966c
	defb 000h,055h,055h,050h	; 9670
	defb 000h,055h,055h,050h	; 9674
	defb 000h,055h,055h,055h	; 9678
	defb 000h,055h,055h,055h	; 967c
	defb 000h,000h,055h,055h	; 9680
	defb 000h,000h,055h,055h	; 9684
	defb 000h,000h,005h,055h	; 9688
	defb 000h,000h,000h,055h	; 968c
	defb 000h,000h,000h,055h	; 9690
	defb 000h,000h,000h,005h	; 9694
	defb 000h,000h,000h,005h	; 9698
	defb 000h,000h,000h,000h	; 969c
	defb 050h,000h,000h,000h	; 96a0
	defb 055h,000h,000h,000h	; 96a4
	defb 055h,000h,000h,000h	; 96a8
	defb 055h,050h,000h,000h	; 96ac
	defb 055h,055h,000h,007h	; 96b0
	defb 055h,055h,000h,077h	; 96b4
	defb 055h,055h,050h,007h	; 96b8
	defb 055h,055h,055h,000h	; 96bc
	defb 000h,077h,077h,077h	; 96c0
	defb 007h,077h,077h,077h	; 96c4
	defb 007h,077h,077h,077h	; 96c8
	defb 077h,077h,077h,077h	; 96cc
	defb 077h,077h,077h,077h	; 96d0
	defb 077h,077h,077h,077h	; 96d4
	defb 077h,077h,077h,077h	; 96d8
	defb 077h,077h,077h,077h	; 96dc
	defb 077h,077h,077h,077h	; 96e0
	defb 077h,077h,077h,077h	; 96e4
	defb 077h,077h,077h,077h	; 96e8
	defb 077h,077h,077h,077h	; 96ec
	defb 077h,077h,077h,077h	; 96f0
	defb 077h,077h,077h,077h	; 96f4
	defb 077h,077h,077h,077h	; 96f8
	defb 077h,077h,077h,077h	; 96fc
	defb 077h,077h,076h,066h	; 9700
	defb 077h,077h,076h,066h	; 9704
	defb 077h,077h,066h,066h	; 9708
	defb 077h,077h,066h,066h	; 970c
	defb 077h,076h,066h,066h	; 9710
	defb 077h,076h,066h,066h	; 9714
	defb 077h,066h,066h,066h	; 9718
	defb 077h,066h,066h,066h	; 971c
	defb 066h,066h,066h,000h	; 9720
	defb 066h,066h,060h,000h	; 9724
	defb 066h,066h,060h,000h	; 9728
	defb 066h,066h,060h,000h	; 972c
	defb 066h,066h,000h,000h	; 9730
	defb 066h,066h,000h,000h	; 9734
	defb 066h,066h,000h,000h	; 9738
	defb 066h,066h,000h,000h	; 973c
	defb 000h,000h,000h,000h	; 9740
	defb 000h,000h,000h,000h	; 9744
	defb 000h,000h,000h,000h	; 9748
	defb 000h,000h,000h,000h	; 974c
	defb 000h,000h,000h,000h	; 9750
	defb 000h,000h,000h,005h	; 9754
	defb 000h,000h,000h,005h	; 9758
	defb 000h,000h,000h,000h	; 975c
	defb 000h,000h,000h,000h	; 9760
	defb 000h,000h,000h,005h	; 9764
	defb 000h,000h,055h,055h	; 9768
	defb 000h,055h,055h,055h	; 976c
	defb 055h,055h,055h,055h	; 9770
	defb 055h,055h,055h,055h	; 9774
	defb 055h,055h,055h,055h	; 9778
	defb 055h,055h,055h,055h	; 977c
	defb 000h,005h,055h,050h	; 9780
	defb 055h,055h,055h,055h	; 9784
	defb 055h,055h,055h,055h	; 9788
	defb 055h,055h,055h,050h	; 978c
	defb 055h,055h,055h,000h	; 9790
	defb 055h,055h,050h,000h	; 9794
	defb 055h,055h,000h,000h	; 9798
	defb 055h,050h,000h,005h	; 979c
	defb 000h,000h,000h,000h	; 97a0
	defb 000h,000h,000h,005h	; 97a4
	defb 000h,000h,000h,055h	; 97a8
	defb 000h,000h,005h,055h	; 97ac
	defb 000h,005h,055h,055h	; 97b0
	defb 000h,055h,055h,055h	; 97b4
	defb 005h,055h,055h,055h	; 97b8
	defb 055h,055h,055h,055h	; 97bc
	defb 005h,055h,055h,055h	; 97c0
	defb 055h,055h,055h,055h	; 97c4
	defb 055h,055h,055h,050h	; 97c8
	defb 055h,055h,055h,000h	; 97cc
	defb 055h,055h,050h,000h	; 97d0
	defb 055h,055h,000h,000h	; 97d4
	defb 055h,050h,000h,000h	; 97d8
	defb 055h,000h,000h,000h	; 97dc
	defb 055h,000h,000h,000h	; 97e0
	defb 050h,000h,000h,000h	; 97e4
	defb 000h,000h,000h,000h	; 97e8
	defb 000h,000h,000h,005h	; 97ec
	defb 000h,000h,000h,005h	; 97f0
	defb 000h,000h,000h,005h	; 97f4
	defb 000h,000h,000h,055h	; 97f8
	defb 000h,000h,000h,055h	; 97fc
	defb 000h,000h,000h,000h	; 9800
	defb 000h,000h,000h,000h	; 9804
	defb 055h,050h,000h,000h	; 9808
	defb 055h,050h,000h,000h	; 980c
	defb 055h,055h,000h,000h	; 9810
	defb 055h,055h,000h,000h	; 9814
	defb 055h,055h,000h,000h	; 9818
	defb 055h,055h,000h,000h	; 981c
	defb 000h,055h,055h,055h	; 9820
	defb 005h,055h,055h,055h	; 9824
	defb 005h,055h,055h,055h	; 9828
	defb 005h,055h,055h,055h	; 982c
	defb 055h,055h,055h,055h	; 9830
	defb 055h,055h,055h,055h	; 9834
	defb 055h,055h,055h,055h	; 9838
	defb 055h,055h,055h,055h	; 983c
	defb 050h,000h,000h,000h	; 9840
	defb 050h,000h,000h,000h	; 9844
	defb 050h,000h,000h,000h	; 9848
	defb 050h,000h,000h,000h	; 984c
	defb 050h,000h,000h,000h	; 9850
	defb 050h,000h,000h,000h	; 9854
	defb 050h,000h,000h,000h	; 9858
	defb 050h,000h,000h,000h	; 985c
	defb 000h,005h,055h,055h	; 9860
	defb 000h,005h,055h,055h	; 9864
	defb 000h,005h,055h,055h	; 9868
	defb 000h,005h,055h,055h	; 986c
	defb 000h,005h,055h,055h	; 9870
	defb 000h,005h,055h,055h	; 9874
	defb 000h,005h,055h,055h	; 9878
	defb 000h,005h,055h,055h	; 987c
	defb 055h,000h,000h,000h	; 9880
	defb 055h,000h,000h,000h	; 9884
	defb 055h,000h,000h,000h	; 9888
	defb 055h,000h,000h,000h	; 988c
	defb 055h,000h,000h,005h	; 9890
	defb 055h,000h,000h,055h	; 9894
	defb 055h,000h,000h,055h	; 9898
	defb 055h,000h,000h,005h	; 989c
	defb 055h,055h,005h,055h	; 98a0
	defb 055h,055h,055h,055h	; 98a4
	defb 055h,055h,055h,055h	; 98a8
	defb 055h,055h,055h,055h	; 98ac
	defb 055h,055h,055h,000h	; 98b0
	defb 055h,055h,000h,000h	; 98b4
	defb 055h,050h,000h,000h	; 98b8
	defb 055h,050h,000h,000h	; 98bc
	defb 055h,055h,055h,055h	; 98c0
	defb 055h,055h,055h,050h	; 98c4
	defb 055h,055h,055h,050h	; 98c8
	defb 050h,005h,055h,055h	; 98cc
	defb 000h,000h,055h,055h	; 98d0
	defb 000h,000h,055h,055h	; 98d4
	defb 000h,000h,005h,055h	; 98d8
	defb 000h,000h,005h,055h	; 98dc
	defb 000h,055h,055h,055h	; 98e0
	defb 000h,055h,055h,055h	; 98e4
	defb 000h,055h,055h,055h	; 98e8
	defb 000h,005h,055h,055h	; 98ec
	defb 000h,005h,055h,055h	; 98f0
	defb 050h,005h,055h,055h	; 98f4
	defb 050h,005h,055h,055h	; 98f8
	defb 050h,005h,055h,055h	; 98fc
	defb 000h,000h,000h,000h	; 9900
	defb 000h,000h,000h,000h	; 9904
	defb 000h,000h,000h,000h	; 9908
	defb 000h,000h,000h,000h	; 990c
	defb 000h,000h,000h,000h	; 9910
	defb 000h,007h,077h,077h	; 9914
	defb 007h,077h,077h,077h	; 9918
	defb 000h,077h,077h,077h	; 991c
	defb 005h,055h,055h,000h	; 9920
	defb 005h,055h,055h,050h	; 9924
	defb 000h,055h,055h,055h	; 9928
	defb 000h,005h,055h,055h	; 992c
	defb 000h,000h,055h,055h	; 9930
	defb 077h,000h,055h,055h	; 9934
	defb 077h,070h,005h,055h	; 9938
	defb 077h,070h,005h,055h	; 993c
	defb 077h,077h,077h,077h	; 9940
	defb 007h,077h,077h,077h	; 9944
	defb 000h,077h,077h,077h	; 9948
	defb 000h,007h,077h,077h	; 994c
	defb 050h,000h,077h,077h	; 9950
	defb 055h,000h,000h,007h	; 9954
	defb 055h,055h,000h,000h	; 9958
	defb 055h,055h,055h,055h	; 995c
	defb 077h,077h,077h,077h	; 9960
	defb 077h,077h,077h,077h	; 9964
	defb 077h,077h,077h,077h	; 9968
	defb 077h,077h,077h,077h	; 996c
	defb 077h,077h,077h,076h	; 9970
	defb 077h,077h,077h,076h	; 9974
	defb 000h,077h,077h,066h	; 9978
	defb 000h,000h,076h,066h	; 997c
	defb 076h,066h,066h,066h	; 9980
	defb 076h,066h,066h,066h	; 9984
	defb 066h,066h,066h,066h	; 9988
	defb 066h,066h,066h,066h	; 998c
	defb 066h,066h,066h,066h	; 9990
	defb 066h,066h,066h,066h	; 9994
	defb 066h,066h,066h,066h	; 9998
	defb 066h,066h,066h,066h	; 999c
	defb 066h,066h,066h,066h	; 99a0
	defb 066h,066h,066h,060h	; 99a4
	defb 066h,066h,066h,060h	; 99a8
	defb 066h,066h,066h,060h	; 99ac
	defb 066h,066h,066h,060h	; 99b0
	defb 066h,066h,066h,060h	; 99b4
	defb 066h,066h,066h,000h	; 99b8
	defb 066h,066h,066h,000h	; 99bc
	defb 066h,060h,000h,000h	; 99c0
	defb 066h,060h,000h,000h	; 99c4
	defb 066h,060h,000h,000h	; 99c8
	defb 066h,000h,000h,000h	; 99cc
	defb 006h,000h,000h,000h	; 99d0
	defb 000h,000h,000h,000h	; 99d4
	defb 000h,000h,000h,000h	; 99d8
	defb 000h,000h,000h,000h	; 99dc
	defb 000h,000h,000h,000h	; 99e0
	defb 000h,000h,000h,000h	; 99e4
	defb 000h,000h,000h,000h	; 99e8
	defb 000h,000h,000h,000h	; 99ec
	defb 000h,000h,000h,000h	; 99f0
	defb 000h,000h,000h,000h	; 99f4
	defb 000h,000h,000h,000h	; 99f8
	defb 000h,000h,000h,000h	; 99fc
	defb 000h,055h,055h,055h	; 9a00
	defb 000h,055h,055h,055h	; 9a04
	defb 000h,055h,055h,055h	; 9a08
	defb 000h,055h,055h,055h	; 9a0c
	defb 000h,005h,055h,055h	; 9a10
	defb 000h,005h,055h,055h	; 9a14
	defb 000h,005h,055h,055h	; 9a18
	defb 000h,005h,055h,055h	; 9a1c
	defb 055h,050h,000h,055h	; 9a20
	defb 055h,050h,000h,055h	; 9a24
	defb 055h,050h,005h,055h	; 9a28
	defb 055h,050h,005h,055h	; 9a2c
	defb 055h,050h,005h,055h	; 9a30
	defb 055h,050h,005h,055h	; 9a34
	defb 055h,050h,005h,055h	; 9a38
	defb 055h,050h,000h,055h	; 9a3c
	defb 055h,055h,055h,055h	; 9a40
	defb 055h,055h,055h,055h	; 9a44
	defb 055h,055h,055h,055h	; 9a48
	defb 055h,055h,055h,050h	; 9a4c
	defb 055h,055h,055h,050h	; 9a50
	defb 055h,055h,055h,050h	; 9a54
	defb 055h,055h,055h,050h	; 9a58
	defb 055h,055h,055h,055h	; 9a5c
	defb 050h,000h,000h,000h	; 9a60
	defb 050h,000h,000h,000h	; 9a64
	defb 000h,000h,000h,000h	; 9a68
	defb 000h,000h,000h,000h	; 9a6c
	defb 000h,000h,000h,000h	; 9a70
	defb 000h,000h,000h,000h	; 9a74
	defb 000h,000h,000h,000h	; 9a78
	defb 050h,000h,000h,000h	; 9a7c
	defb 000h,000h,000h,055h	; 9a80
	defb 000h,000h,005h,055h	; 9a84
	defb 000h,000h,005h,055h	; 9a88
	defb 000h,000h,055h,055h	; 9a8c
	defb 000h,000h,055h,055h	; 9a90
	defb 000h,000h,055h,055h	; 9a94
	defb 000h,000h,055h,055h	; 9a98
	defb 000h,000h,055h,055h	; 9a9c
	defb 055h,055h,000h,000h	; 9aa0
	defb 055h,055h,000h,005h	; 9aa4
	defb 055h,055h,005h,055h	; 9aa8
	defb 055h,055h,055h,055h	; 9aac
	defb 055h,055h,055h,055h	; 9ab0
	defb 055h,055h,055h,050h	; 9ab4
	defb 055h,055h,000h,000h	; 9ab8
	defb 055h,055h,000h,000h	; 9abc
	defb 055h,055h,055h,055h	; 9ac0
	defb 055h,055h,055h,055h	; 9ac4
	defb 055h,055h,055h,055h	; 9ac8
	defb 055h,055h,055h,055h	; 9acc
	defb 055h,055h,055h,055h	; 9ad0
	defb 005h,055h,055h,055h	; 9ad4
	defb 005h,055h,055h,055h	; 9ad8
	defb 005h,055h,055h,055h	; 9adc
	defb 050h,000h,000h,000h	; 9ae0
	defb 050h,000h,000h,000h	; 9ae4
	defb 050h,000h,000h,000h	; 9ae8
	defb 050h,000h,000h,000h	; 9aec
	defb 050h,000h,000h,000h	; 9af0
	defb 050h,000h,077h,077h	; 9af4
	defb 050h,007h,077h,077h	; 9af8
	defb 055h,007h,077h,077h	; 9afc
	defb 000h,005h,055h,055h	; 9b00
	defb 000h,005h,055h,055h	; 9b04
	defb 000h,005h,055h,055h	; 9b08
	defb 000h,005h,055h,055h	; 9b0c
	defb 070h,005h,055h,055h	; 9b10
	defb 070h,005h,055h,055h	; 9b14
	defb 070h,005h,055h,055h	; 9b18
	defb 070h,005h,055h,055h	; 9b1c
	defb 055h,000h,000h,005h	; 9b20
	defb 055h,000h,000h,005h	; 9b24
	defb 055h,000h,000h,005h	; 9b28
	defb 055h,000h,005h,055h	; 9b2c
	defb 055h,005h,055h,055h	; 9b30
	defb 055h,055h,055h,055h	; 9b34
	defb 055h,055h,055h,055h	; 9b38
	defb 055h,055h,055h,055h	; 9b3c
	defb 055h,050h,000h,077h	; 9b40
	defb 055h,050h,007h,077h	; 9b44
	defb 055h,050h,007h,077h	; 9b48
	defb 055h,000h,007h,077h	; 9b4c
	defb 055h,000h,077h,077h	; 9b50
	defb 055h,000h,077h,077h	; 9b54
	defb 055h,000h,077h,077h	; 9b58
	defb 050h,007h,077h,077h	; 9b5c
	defb 077h,077h,005h,055h	; 9b60
	defb 077h,077h,000h,055h	; 9b64
	defb 077h,077h,000h,055h	; 9b68
	defb 077h,077h,000h,055h	; 9b6c
	defb 077h,077h,000h,055h	; 9b70
	defb 077h,077h,070h,000h	; 9b74
	defb 077h,077h,077h,077h	; 9b78
	defb 077h,077h,077h,077h	; 9b7c
	defb 055h,055h,055h,055h	; 9b80
	defb 055h,055h,055h,055h	; 9b84
	defb 055h,055h,055h,055h	; 9b88
	defb 055h,055h,055h,055h	; 9b8c
	defb 000h,005h,055h,055h	; 9b90
	defb 007h,000h,055h,055h	; 9b94
	defb 077h,000h,055h,050h	; 9b98
	defb 077h,000h,055h,050h	; 9b9c
	defb 000h,007h,077h,077h	; 9ba0
	defb 055h,000h,007h,077h	; 9ba4
	defb 055h,055h,000h,007h	; 9ba8
	defb 055h,055h,050h,000h	; 9bac
	defb 000h,000h,000h,007h	; 9bb0
	defb 007h,077h,077h,077h	; 9bb4
	defb 007h,077h,077h,077h	; 9bb8
	defb 007h,077h,077h,077h	; 9bbc
	defb 077h,077h,000h,055h	; 9bc0
	defb 077h,077h,000h,005h	; 9bc4
	defb 077h,077h,070h,005h	; 9bc8
	defb 077h,077h,077h,000h	; 9bcc
	defb 077h,077h,077h,070h	; 9bd0
	defb 077h,077h,077h,070h	; 9bd4
	defb 077h,077h,077h,077h	; 9bd8
	defb 077h,077h,077h,077h	; 9bdc
	defb 055h,055h,055h,055h	; 9be0
	defb 055h,055h,055h,055h	; 9be4
	defb 055h,055h,055h,055h	; 9be8
	defb 055h,055h,055h,055h	; 9bec
	defb 005h,055h,055h,055h	; 9bf0
	defb 005h,055h,055h,055h	; 9bf4
	defb 000h,055h,055h,055h	; 9bf8
	defb 070h,000h,000h,000h	; 9bfc
	defb 055h,050h,006h,066h	; 9c00
	defb 055h,055h,000h,066h	; 9c04
	defb 055h,055h,050h,006h	; 9c08
	defb 055h,055h,055h,000h	; 9c0c
	defb 055h,055h,055h,050h	; 9c10
	defb 055h,055h,055h,055h	; 9c14
	defb 055h,055h,055h,050h	; 9c18
	defb 000h,000h,000h,000h	; 9c1c
	defb 066h,066h,066h,066h	; 9c20
	defb 066h,066h,066h,066h	; 9c24
	defb 066h,066h,066h,066h	; 9c28
	defb 066h,066h,066h,066h	; 9c2c
	defb 006h,066h,066h,066h	; 9c30
	defb 000h,066h,066h,066h	; 9c34
	defb 000h,066h,066h,066h	; 9c38
	defb 000h,066h,066h,066h	; 9c3c
	defb 066h,066h,066h,000h	; 9c40
	defb 066h,066h,066h,000h	; 9c44
	defb 066h,066h,066h,000h	; 9c48
	defb 066h,066h,060h,000h	; 9c4c
	defb 066h,066h,060h,000h	; 9c50
	defb 066h,066h,060h,000h	; 9c54
	defb 066h,066h,060h,000h	; 9c58
	defb 066h,066h,060h,000h	; 9c5c
	defb 000h,000h,000h,000h	; 9c60
	defb 000h,000h,000h,000h	; 9c64
	defb 000h,000h,000h,000h	; 9c68
	defb 000h,000h,000h,000h	; 9c6c
	defb 000h,000h,000h,000h	; 9c70
	defb 000h,000h,000h,000h	; 9c74
	defb 000h,000h,000h,000h	; 9c78
	defb 000h,000h,000h,000h	; 9c7c
	defb 000h,000h,000h,000h	; 9c80
	defb 000h,000h,000h,000h	; 9c84
	defb 000h,000h,000h,000h	; 9c88
	defb 000h,000h,000h,000h	; 9c8c
	defb 000h,000h,000h,000h	; 9c90
	defb 000h,000h,000h,000h	; 9c94
	defb 000h,000h,000h,000h	; 9c98
	defb 000h,000h,000h,000h	; 9c9c
	defb 000h,005h,055h,055h	; 9ca0
	defb 000h,005h,055h,055h	; 9ca4
	defb 000h,005h,055h,055h	; 9ca8
	defb 000h,005h,055h,055h	; 9cac
	defb 000h,005h,055h,055h	; 9cb0
	defb 000h,005h,055h,055h	; 9cb4
	defb 000h,005h,055h,055h	; 9cb8
	defb 000h,005h,055h,055h	; 9cbc
	defb 055h,050h,000h,005h	; 9cc0
	defb 055h,050h,000h,000h	; 9cc4
	defb 055h,050h,000h,000h	; 9cc8
	defb 055h,050h,000h,000h	; 9ccc
	defb 055h,050h,000h,000h	; 9cd0
	defb 055h,050h,000h,000h	; 9cd4
	defb 055h,050h,000h,000h	; 9cd8
	defb 055h,050h,000h,000h	; 9cdc
	defb 055h,055h,055h,055h	; 9ce0
	defb 055h,055h,055h,055h	; 9ce4
	defb 005h,055h,055h,055h	; 9ce8
	defb 005h,055h,055h,055h	; 9cec
	defb 000h,055h,055h,055h	; 9cf0
	defb 000h,005h,055h,055h	; 9cf4
	defb 000h,005h,055h,055h	; 9cf8
	defb 000h,000h,055h,055h	; 9cfc
	defb 055h,000h,000h,000h	; 9d00
	defb 055h,050h,000h,000h	; 9d04
	defb 055h,055h,000h,000h	; 9d08
	defb 055h,055h,000h,000h	; 9d0c
	defb 055h,055h,050h,000h	; 9d10
	defb 055h,055h,055h,000h	; 9d14
	defb 055h,055h,055h,050h	; 9d18
	defb 055h,055h,055h,050h	; 9d1c
	defb 000h,000h,005h,055h	; 9d20
	defb 000h,000h,005h,055h	; 9d24
	defb 000h,000h,005h,055h	; 9d28
	defb 000h,077h,000h,055h	; 9d2c
	defb 077h,077h,070h,055h	; 9d30
	defb 077h,077h,070h,055h	; 9d34
	defb 077h,077h,070h,005h	; 9d38
	defb 007h,077h,077h,005h	; 9d3c
	defb 055h,055h,000h,077h	; 9d40
	defb 055h,055h,000h,077h	; 9d44
	defb 055h,055h,050h,077h	; 9d48
	defb 055h,055h,050h,077h	; 9d4c
	defb 055h,055h,050h,077h	; 9d50
	defb 055h,055h,050h,077h	; 9d54
	defb 055h,055h,000h,077h	; 9d58
	defb 055h,055h,000h,077h	; 9d5c
	defb 000h,055h,055h,055h	; 9d60
	defb 000h,055h,055h,055h	; 9d64
	defb 000h,055h,055h,055h	; 9d68
	defb 070h,005h,055h,055h	; 9d6c
	defb 070h,005h,055h,055h	; 9d70
	defb 077h,000h,055h,055h	; 9d74
	defb 077h,000h,055h,055h	; 9d78
	defb 077h,070h,005h,055h	; 9d7c
	defb 055h,000h,077h,077h	; 9d80
	defb 055h,000h,077h,077h	; 9d84
	defb 055h,050h,077h,077h	; 9d88
	defb 055h,050h,007h,077h	; 9d8c
	defb 055h,050h,007h,077h	; 9d90
	defb 055h,050h,007h,077h	; 9d94
	defb 055h,050h,007h,077h	; 9d98
	defb 055h,050h,007h,077h	; 9d9c
	defb 070h,005h,055h,055h	; 9da0
	defb 077h,005h,055h,055h	; 9da4
	defb 077h,005h,055h,055h	; 9da8
	defb 077h,005h,055h,055h	; 9dac
	defb 077h,005h,055h,055h	; 9db0
	defb 077h,000h,055h,055h	; 9db4
	defb 077h,000h,055h,055h	; 9db8
	defb 077h,070h,005h,055h	; 9dbc
	defb 055h,055h,055h,050h	; 9dc0
	defb 055h,055h,000h,000h	; 9dc4
	defb 055h,050h,000h,077h	; 9dc8
	defb 055h,050h,007h,077h	; 9dcc
	defb 055h,050h,007h,077h	; 9dd0
	defb 055h,050h,077h,077h	; 9dd4
	defb 055h,050h,077h,077h	; 9dd8
	defb 055h,050h,077h,077h	; 9ddc
	defb 000h,077h,077h,077h	; 9de0
	defb 077h,077h,077h,077h	; 9de4
	defb 077h,077h,077h,077h	; 9de8
	defb 077h,066h,067h,077h	; 9dec
	defb 077h,066h,077h,077h	; 9df0
	defb 077h,077h,077h,077h	; 9df4
	defb 077h,077h,077h,077h	; 9df8
	defb 077h,077h,077h,077h	; 9dfc
	defb 077h,077h,077h,077h	; 9e00
	defb 077h,077h,077h,077h	; 9e04
	defb 077h,077h,077h,077h	; 9e08
	defb 077h,077h,077h,077h	; 9e0c
	defb 077h,077h,077h,066h	; 9e10
	defb 077h,077h,066h,066h	; 9e14
	defb 077h,076h,066h,066h	; 9e18
	defb 077h,066h,066h,066h	; 9e1c
	defb 077h,000h,055h,050h	; 9e20
	defb 077h,000h,055h,050h	; 9e24
	defb 077h,070h,055h,050h	; 9e28
	defb 066h,060h,055h,050h	; 9e2c
	defb 066h,060h,055h,000h	; 9e30
	defb 066h,060h,055h,000h	; 9e34
	defb 066h,060h,000h,007h	; 9e38
	defb 066h,066h,000h,077h	; 9e3c
	defb 007h,077h,077h,077h	; 9e40
	defb 007h,077h,077h,077h	; 9e44
	defb 007h,077h,077h,077h	; 9e48
	defb 007h,077h,077h,077h	; 9e4c
	defb 077h,077h,077h,077h	; 9e50
	defb 077h,077h,077h,077h	; 9e54
	defb 077h,077h,077h,077h	; 9e58
	defb 077h,077h,077h,077h	; 9e5c
	defb 077h,077h,077h,077h	; 9e60
	defb 077h,077h,077h,077h	; 9e64
	defb 077h,077h,077h,077h	; 9e68
	defb 076h,066h,066h,066h	; 9e6c
	defb 076h,066h,066h,066h	; 9e70
	defb 076h,066h,066h,066h	; 9e74
	defb 076h,066h,066h,066h	; 9e78
	defb 066h,066h,066h,066h	; 9e7c
	defb 077h,000h,007h,076h	; 9e80
	defb 077h,077h,077h,077h	; 9e84
	defb 077h,077h,077h,077h	; 9e88
	defb 077h,077h,077h,077h	; 9e8c
	defb 067h,077h,077h,077h	; 9e90
	defb 067h,077h,077h,077h	; 9e94
	defb 066h,077h,077h,077h	; 9e98
	defb 066h,067h,077h,077h	; 9e9c
	defb 066h,066h,066h,066h	; 9ea0
	defb 066h,066h,066h,066h	; 9ea4
	defb 066h,066h,066h,066h	; 9ea8
	defb 076h,066h,066h,066h	; 9eac
	defb 076h,066h,066h,066h	; 9eb0
	defb 077h,066h,066h,066h	; 9eb4
	defb 077h,066h,066h,066h	; 9eb8
	defb 077h,076h,066h,066h	; 9ebc
	defb 066h,066h,060h,000h	; 9ec0
	defb 066h,066h,060h,000h	; 9ec4
	defb 066h,066h,060h,000h	; 9ec8
	defb 066h,066h,000h,000h	; 9ecc
	defb 066h,066h,000h,000h	; 9ed0
	defb 066h,066h,000h,000h	; 9ed4
	defb 066h,066h,000h,000h	; 9ed8
	defb 066h,066h,000h,000h	; 9edc
	defb 000h,000h,000h,000h	; 9ee0
	defb 000h,000h,000h,000h	; 9ee4
	defb 000h,000h,000h,000h	; 9ee8
	defb 000h,000h,000h,000h	; 9eec
	defb 000h,000h,000h,000h	; 9ef0
	defb 000h,000h,000h,000h	; 9ef4
	defb 000h,000h,000h,000h	; 9ef8
	defb 000h,000h,000h,000h	; 9efc
	defb 000h,000h,000h,000h	; 9f00
	defb 000h,000h,000h,000h	; 9f04
	defb 000h,000h,000h,000h	; 9f08
	defb 000h,000h,000h,000h	; 9f0c
	defb 000h,000h,000h,000h	; 9f10
	defb 000h,000h,000h,000h	; 9f14
	defb 000h,000h,000h,000h	; 9f18
	defb 000h,000h,000h,000h	; 9f1c
	defb 000h,005h,055h,055h	; 9f20
	defb 000h,005h,055h,055h	; 9f24
	defb 000h,005h,055h,055h	; 9f28
	defb 000h,005h,055h,055h	; 9f2c
	defb 000h,005h,055h,055h	; 9f30
	defb 000h,005h,055h,055h	; 9f34
	defb 000h,005h,055h,055h	; 9f38
	defb 000h,005h,055h,055h	; 9f3c
	defb 055h,050h,000h,000h	; 9f40
	defb 055h,055h,000h,000h	; 9f44
	defb 055h,055h,000h,000h	; 9f48
	defb 055h,055h,000h,000h	; 9f4c
	defb 055h,055h,000h,007h	; 9f50
	defb 055h,055h,000h,077h	; 9f54
	defb 055h,055h,007h,077h	; 9f58
	defb 055h,055h,007h,077h	; 9f5c
	defb 000h,000h,055h,055h	; 9f60
	defb 000h,000h,005h,055h	; 9f64
	defb 000h,007h,005h,055h	; 9f68
	defb 007h,077h,000h,055h	; 9f6c
	defb 077h,077h,070h,005h	; 9f70
	defb 077h,077h,070h,005h	; 9f74
	defb 077h,077h,077h,000h	; 9f78
	defb 077h,077h,076h,000h	; 9f7c
	defb 055h,055h,055h,055h	; 9f80
	defb 055h,055h,055h,055h	; 9f84
	defb 055h,055h,055h,055h	; 9f88
	defb 055h,055h,055h,055h	; 9f8c
	defb 055h,055h,055h,055h	; 9f90
	defb 055h,055h,055h,055h	; 9f94
	defb 055h,055h,055h,055h	; 9f98
	defb 055h,055h,055h,055h	; 9f9c
	defb 000h,077h,077h,000h	; 9fa0
	defb 000h,007h,077h,070h	; 9fa4
	defb 050h,007h,077h,076h	; 9fa8
	defb 050h,000h,077h,076h	; 9fac
	defb 055h,000h,077h,077h	; 9fb0
	defb 055h,000h,077h,077h	; 9fb4
	defb 055h,000h,077h,077h	; 9fb8
	defb 055h,000h,077h,077h	; 9fbc
	defb 055h,050h,007h,077h	; 9fc0
	defb 000h,000h,077h,077h	; 9fc4
	defb 000h,006h,077h,077h	; 9fc8
	defb 066h,066h,077h,077h	; 9fcc
	defb 066h,066h,067h,077h	; 9fd0
	defb 066h,066h,067h,077h	; 9fd4
	defb 066h,066h,067h,077h	; 9fd8
	defb 066h,066h,066h,077h	; 9fdc
	defb 077h,077h,005h,055h	; 9fe0
	defb 077h,077h,000h,055h	; 9fe4
	defb 077h,077h,070h,000h	; 9fe8
	defb 077h,077h,077h,000h	; 9fec
	defb 077h,077h,077h,066h	; 9ff0
	defb 077h,077h,076h,066h	; 9ff4
	defb 077h,077h,066h,066h	; 9ff8
	defb 077h,076h,066h,066h	; 9ffc
	defb 055h,000h,077h,077h	; a000
	defb 050h,007h,077h,077h	; a004
	defb 000h,077h,077h,077h	; a008
	defb 006h,077h,077h,077h	; a00c
	defb 066h,077h,077h,077h	; a010
	defb 066h,077h,077h,077h	; a014
	defb 066h,077h,077h,077h	; a018
	defb 066h,067h,077h,077h	; a01c
	defb 077h,070h,005h,055h	; a020
	defb 077h,077h,005h,055h	; a024
	defb 077h,076h,000h,055h	; a028
	defb 077h,066h,060h,055h	; a02c
	defb 077h,066h,060h,005h	; a030
	defb 076h,066h,066h,000h	; a034
	defb 076h,066h,066h,060h	; a038
	defb 066h,066h,066h,060h	; a03c
	defb 055h,000h,077h,077h	; a040
	defb 055h,000h,077h,077h	; a044
	defb 055h,000h,077h,077h	; a048
	defb 055h,000h,077h,077h	; a04c
	defb 055h,000h,077h,077h	; a050
	defb 055h,000h,077h,077h	; a054
	defb 005h,000h,077h,077h	; a058
	defb 000h,000h,077h,077h	; a05c
	defb 077h,077h,077h,077h	; a060
	defb 077h,077h,077h,077h	; a064
	defb 077h,077h,077h,077h	; a068
	defb 077h,077h,077h,077h	; a06c
	defb 077h,077h,077h,066h	; a070
	defb 077h,077h,076h,066h	; a074
	defb 077h,076h,066h,066h	; a078
	defb 077h,066h,066h,066h	; a07c
	defb 077h,066h,066h,066h	; a080
	defb 077h,066h,066h,066h	; a084
	defb 076h,066h,066h,066h	; a088
	defb 066h,066h,066h,066h	; a08c
	defb 066h,066h,066h,066h	; a090
	defb 066h,066h,066h,066h	; a094
	defb 066h,066h,066h,066h	; a098
	defb 066h,066h,066h,066h	; a09c
	defb 066h,067h,077h,077h	; a0a0
	defb 066h,077h,077h,077h	; a0a4
	defb 066h,067h,077h,077h	; a0a8
	defb 066h,066h,067h,077h	; a0ac
	defb 066h,066h,066h,066h	; a0b0
	defb 066h,066h,066h,066h	; a0b4
	defb 066h,066h,066h,066h	; a0b8
	defb 066h,066h,066h,066h	; a0bc
	defb 077h,077h,077h,077h	; a0c0
	defb 077h,077h,077h,077h	; a0c4
	defb 077h,077h,077h,077h	; a0c8
	defb 077h,077h,077h,077h	; a0cc
	defb 077h,077h,077h,077h	; a0d0
	defb 077h,077h,077h,077h	; a0d4
	defb 077h,077h,077h,076h	; a0d8
	defb 077h,077h,077h,076h	; a0dc
	defb 066h,066h,066h,066h	; a0e0
	defb 077h,076h,066h,066h	; a0e4
	defb 077h,077h,066h,066h	; a0e8
	defb 077h,077h,076h,066h	; a0ec
	defb 077h,077h,076h,066h	; a0f0
	defb 066h,066h,066h,066h	; a0f4
	defb 066h,066h,066h,066h	; a0f8
	defb 066h,066h,066h,066h	; a0fc
	defb 066h,067h,077h,077h	; a100
	defb 066h,066h,077h,077h	; a104
	defb 066h,066h,067h,077h	; a108
	defb 066h,066h,067h,077h	; a10c
	defb 066h,066h,067h,077h	; a110
	defb 066h,066h,066h,077h	; a114
	defb 066h,066h,066h,067h	; a118
	defb 066h,066h,066h,067h	; a11c
	defb 077h,077h,066h,066h	; a120
	defb 077h,077h,076h,066h	; a124
	defb 077h,077h,077h,077h	; a128
	defb 077h,077h,077h,077h	; a12c
	defb 077h,077h,077h,077h	; a130
	defb 077h,077h,077h,077h	; a134
	defb 077h,077h,077h,077h	; a138
	defb 077h,077h,077h,077h	; a13c
	defb 066h,066h,066h,066h	; a140
	defb 066h,066h,066h,066h	; a144
	defb 066h,066h,066h,066h	; a148
	defb 077h,076h,066h,066h	; a14c
	defb 077h,077h,066h,066h	; a150
	defb 077h,077h,066h,066h	; a154
	defb 077h,077h,076h,066h	; a158
	defb 077h,077h,077h,066h	; a15c
	defb 066h,066h,000h,000h	; a160
	defb 066h,066h,000h,000h	; a164
	defb 066h,066h,000h,000h	; a168
	defb 066h,066h,000h,000h	; a16c
	defb 066h,060h,000h,000h	; a170
	defb 066h,060h,000h,000h	; a174
	defb 066h,060h,000h,000h	; a178
	defb 066h,060h,000h,000h	; a17c
	defb 000h,000h,000h,000h	; a180
	defb 000h,000h,000h,000h	; a184
	defb 000h,000h,000h,000h	; a188
	defb 000h,000h,000h,000h	; a18c
	defb 000h,000h,000h,000h	; a190
	defb 000h,000h,000h,000h	; a194
	defb 000h,000h,000h,000h	; a198
	defb 000h,000h,000h,000h	; a19c
	defb 000h,000h,000h,000h	; a1a0
	defb 000h,000h,000h,000h	; a1a4
	defb 000h,000h,000h,000h	; a1a8
	defb 000h,000h,000h,000h	; a1ac
	defb 000h,000h,000h,000h	; a1b0
	defb 000h,000h,000h,000h	; a1b4
	defb 000h,000h,000h,000h	; a1b8
	defb 000h,000h,000h,077h	; a1bc
	defb 000h,005h,055h,055h	; a1c0
	defb 000h,005h,055h,055h	; a1c4
	defb 000h,005h,055h,055h	; a1c8
	defb 007h,005h,055h,055h	; a1cc
	defb 007h,005h,055h,055h	; a1d0
	defb 077h,005h,055h,055h	; a1d4
	defb 077h,005h,055h,055h	; a1d8
	defb 077h,005h,055h,055h	; a1dc
	defb 055h,055h,007h,077h	; a1e0
	defb 055h,055h,007h,077h	; a1e4
	defb 055h,055h,000h,077h	; a1e8
	defb 055h,055h,000h,077h	; a1ec
	defb 055h,055h,000h,077h	; a1f0
	defb 055h,055h,000h,077h	; a1f4
	defb 055h,055h,000h,077h	; a1f8
	defb 055h,055h,000h,077h	; a1fc
	defb 077h,077h,066h,005h	; a200
	defb 077h,076h,060h,005h	; a204
	defb 077h,076h,060h,055h	; a208
	defb 077h,076h,000h,055h	; a20c
	defb 077h,066h,005h,055h	; a210
	defb 077h,060h,005h,055h	; a214
	defb 077h,000h,055h,055h	; a218
	defb 077h,005h,055h,055h	; a21c
	defb 055h,055h,055h,055h	; a220
	defb 055h,055h,055h,055h	; a224
	defb 055h,055h,055h,055h	; a228
	defb 055h,055h,055h,055h	; a22c
	defb 055h,055h,055h,050h	; a230
	defb 055h,055h,055h,000h	; a234
	defb 055h,055h,000h,007h	; a238
	defb 055h,050h,000h,077h	; a23c
	defb 055h,000h,077h,077h	; a240
	defb 055h,007h,077h,077h	; a244
	defb 050h,007h,077h,077h	; a248
	defb 000h,077h,077h,077h	; a24c
	defb 007h,077h,077h,077h	; a250
	defb 077h,077h,077h,077h	; a254
	defb 077h,077h,077h,077h	; a258
	defb 077h,077h,077h,076h	; a25c
	defb 066h,066h,066h,067h	; a260
	defb 066h,066h,066h,066h	; a264
	defb 076h,066h,066h,066h	; a268
	defb 076h,066h,066h,066h	; a26c
	defb 076h,066h,066h,066h	; a270
	defb 076h,066h,066h,066h	; a274
	defb 066h,066h,066h,066h	; a278
	defb 066h,066h,066h,066h	; a27c
	defb 077h,066h,066h,066h	; a280
	defb 066h,066h,066h,066h	; a284
	defb 066h,066h,066h,066h	; a288
	defb 066h,066h,066h,066h	; a28c
	defb 066h,066h,066h,066h	; a290
	defb 066h,066h,066h,066h	; a294
	defb 066h,066h,066h,066h	; a298
	defb 066h,066h,066h,066h	; a29c
	defb 066h,067h,077h,066h	; a2a0
	defb 066h,066h,066h,066h	; a2a4
	defb 066h,066h,066h,066h	; a2a8
	defb 066h,066h,066h,066h	; a2ac
	defb 066h,066h,066h,066h	; a2b0
	defb 066h,066h,066h,066h	; a2b4
	defb 066h,066h,066h,066h	; a2b8
	defb 066h,066h,066h,066h	; a2bc
	defb 066h,066h,066h,067h	; a2c0
	defb 066h,066h,066h,067h	; a2c4
	defb 066h,066h,066h,067h	; a2c8
	defb 066h,066h,066h,066h	; a2cc
	defb 066h,066h,066h,066h	; a2d0
	defb 066h,066h,066h,066h	; a2d4
	defb 066h,066h,066h,066h	; a2d8
	defb 066h,066h,066h,066h	; a2dc
	defb 000h,007h,077h,077h	; a2e0
	defb 077h,077h,077h,077h	; a2e4
	defb 077h,077h,077h,077h	; a2e8
	defb 077h,077h,077h,077h	; a2ec
	defb 077h,077h,077h,077h	; a2f0
	defb 067h,077h,077h,077h	; a2f4
	defb 066h,077h,077h,077h	; a2f8
	defb 066h,067h,077h,077h	; a2fc
	defb 077h,066h,066h,066h	; a300
	defb 077h,066h,066h,066h	; a304
	defb 076h,066h,066h,066h	; a308
	defb 076h,066h,066h,066h	; a30c
	defb 076h,066h,066h,066h	; a310
	defb 076h,066h,066h,066h	; a314
	defb 076h,066h,066h,066h	; a318
	defb 066h,066h,066h,066h	; a31c
	defb 066h,066h,066h,066h	; a320
	defb 066h,066h,066h,066h	; a324
	defb 066h,066h,066h,066h	; a328
	defb 066h,066h,066h,066h	; a32c
	defb 066h,066h,066h,066h	; a330
	defb 066h,066h,066h,066h	; a334
	defb 066h,066h,066h,066h	; a338
	defb 066h,066h,066h,066h	; a33c
	defb 066h,066h,066h,066h	; a340
	defb 066h,066h,066h,066h	; a344
	defb 066h,066h,066h,066h	; a348
	defb 066h,066h,066h,066h	; a34c
	defb 066h,066h,066h,066h	; a350
	defb 066h,066h,066h,066h	; a354
	defb 066h,066h,066h,066h	; a358
	defb 066h,066h,066h,066h	; a35c
	defb 077h,077h,077h,066h	; a360
	defb 077h,077h,077h,066h	; a364
	defb 077h,077h,076h,066h	; a368
	defb 077h,077h,076h,066h	; a36c
	defb 067h,077h,066h,066h	; a370
	defb 067h,077h,066h,066h	; a374
	defb 067h,076h,066h,066h	; a378
	defb 066h,066h,066h,066h	; a37c
	defb 066h,066h,066h,066h	; a380
	defb 066h,066h,066h,066h	; a384
	defb 066h,066h,066h,066h	; a388
	defb 066h,066h,066h,066h	; a38c
	defb 066h,066h,066h,066h	; a390
	defb 066h,066h,066h,066h	; a394
	defb 066h,066h,066h,066h	; a398
	defb 066h,066h,066h,066h	; a39c
	defb 066h,066h,066h,066h	; a3a0
	defb 066h,066h,066h,066h	; a3a4
	defb 066h,066h,066h,066h	; a3a8
	defb 066h,066h,066h,066h	; a3ac
	defb 066h,066h,066h,066h	; a3b0
	defb 066h,066h,066h,066h	; a3b4
	defb 066h,066h,066h,066h	; a3b8
	defb 066h,066h,066h,066h	; a3bc
	defb 077h,077h,077h,077h	; a3c0
	defb 067h,077h,077h,077h	; a3c4
	defb 066h,077h,077h,077h	; a3c8
	defb 066h,066h,067h,077h	; a3cc
	defb 066h,066h,066h,066h	; a3d0
	defb 066h,066h,066h,066h	; a3d4
	defb 066h,066h,066h,066h	; a3d8
	defb 066h,066h,066h,066h	; a3dc
	defb 077h,077h,077h,066h	; a3e0
	defb 077h,077h,077h,076h	; a3e4
	defb 077h,077h,077h,076h	; a3e8
	defb 077h,077h,077h,076h	; a3ec
	defb 066h,066h,066h,066h	; a3f0
	defb 066h,066h,066h,066h	; a3f4
	defb 066h,066h,066h,066h	; a3f8
	defb 066h,066h,066h,066h	; a3fc
	defb 066h,066h,066h,066h	; a400
	defb 066h,066h,066h,066h	; a404
	defb 066h,066h,066h,066h	; a408
	defb 066h,066h,066h,066h	; a40c
	defb 066h,066h,060h,000h	; a410
	defb 066h,066h,000h,000h	; a414
	defb 066h,000h,000h,000h	; a418
	defb 060h,000h,000h,060h	; a41c
	defb 066h,060h,000h,000h	; a420
	defb 066h,060h,000h,000h	; a424
	defb 066h,060h,000h,000h	; a428
	defb 066h,060h,000h,000h	; a42c
	defb 000h,060h,000h,000h	; a430
	defb 000h,060h,000h,000h	; a434
	defb 000h,000h,000h,000h	; a438
	defb 000h,000h,000h,000h	; a43c
	defb 000h,000h,000h,000h	; a440
	defb 000h,000h,000h,000h	; a444
	defb 000h,000h,000h,000h	; a448
	defb 000h,000h,000h,000h	; a44c
	defb 000h,000h,000h,000h	; a450
	defb 000h,000h,000h,000h	; a454
	defb 000h,000h,000h,007h	; a458
	defb 000h,000h,000h,077h	; a45c
	defb 000h,000h,077h,077h	; a460
	defb 000h,007h,077h,077h	; a464
	defb 000h,077h,077h,077h	; a468
	defb 007h,077h,077h,077h	; a46c
	defb 077h,077h,077h,066h	; a470
	defb 077h,077h,066h,066h	; a474
	defb 077h,076h,066h,066h	; a478
	defb 076h,066h,066h,066h	; a47c
	defb 077h,005h,055h,055h	; a480
	defb 077h,005h,055h,055h	; a484
	defb 077h,005h,055h,055h	; a488
	defb 060h,005h,055h,055h	; a48c
	defb 060h,055h,055h,055h	; a490
	defb 000h,055h,055h,055h	; a494
	defb 000h,055h,055h,055h	; a498
	defb 005h,055h,055h,055h	; a49c
	defb 055h,055h,007h,077h	; a4a0
	defb 055h,050h,007h,077h	; a4a4
	defb 055h,050h,007h,070h	; a4a8
	defb 055h,050h,077h,070h	; a4ac
	defb 055h,050h,077h,000h	; a4b0
	defb 055h,000h,077h,005h	; a4b4
	defb 050h,007h,077h,000h	; a4b8
	defb 000h,077h,077h,000h	; a4bc
	defb 070h,005h,055h,055h	; a4c0
	defb 000h,055h,055h,055h	; a4c4
	defb 005h,055h,055h,055h	; a4c8
	defb 055h,055h,055h,050h	; a4cc
	defb 055h,055h,055h,000h	; a4d0
	defb 055h,055h,000h,007h	; a4d4
	defb 055h,000h,007h,077h	; a4d8
	defb 000h,000h,077h,077h	; a4dc
	defb 055h,000h,007h,077h	; a4e0
	defb 050h,000h,077h,077h	; a4e4
	defb 000h,077h,077h,077h	; a4e8
	defb 007h,077h,077h,077h	; a4ec
	defb 077h,077h,077h,077h	; a4f0
	defb 077h,077h,077h,077h	; a4f4
	defb 077h,077h,077h,066h	; a4f8
	defb 077h,077h,076h,066h	; a4fc
	defb 077h,077h,077h,066h	; a500
	defb 077h,077h,076h,066h	; a504
	defb 077h,077h,066h,066h	; a508
	defb 077h,066h,066h,066h	; a50c
	defb 076h,066h,066h,066h	; a510
	defb 066h,066h,066h,066h	; a514
	defb 066h,066h,066h,066h	; a518
	defb 066h,066h,066h,066h	; a51c
	defb 066h,066h,066h,066h	; a520
	defb 066h,066h,066h,066h	; a524
	defb 066h,066h,066h,066h	; a528
	defb 066h,066h,066h,066h	; a52c
	defb 066h,066h,066h,066h	; a530
	defb 066h,066h,066h,066h	; a534
	defb 066h,066h,066h,066h	; a538
	defb 066h,066h,066h,066h	; a53c
	defb 066h,066h,066h,066h	; a540
	defb 066h,066h,066h,066h	; a544
	defb 066h,066h,066h,066h	; a548
	defb 066h,066h,066h,066h	; a54c
	defb 066h,066h,066h,066h	; a550
	defb 066h,066h,066h,066h	; a554
	defb 066h,066h,066h,066h	; a558
	defb 066h,066h,066h,066h	; a55c
	defb 066h,066h,066h,066h	; a560
	defb 066h,066h,066h,066h	; a564
	defb 066h,066h,066h,066h	; a568
	defb 066h,066h,066h,066h	; a56c
	defb 066h,066h,066h,066h	; a570
	defb 066h,066h,066h,066h	; a574
	defb 066h,066h,066h,066h	; a578
	defb 066h,066h,066h,066h	; a57c
	defb 066h,066h,066h,066h	; a580
	defb 066h,066h,066h,066h	; a584
	defb 066h,066h,066h,066h	; a588
	defb 066h,066h,066h,066h	; a58c
	defb 066h,066h,066h,066h	; a590
	defb 066h,066h,066h,066h	; a594
	defb 066h,066h,066h,066h	; a598
	defb 066h,066h,066h,066h	; a59c
	defb 066h,066h,077h,077h	; a5a0
	defb 066h,066h,067h,077h	; a5a4
	defb 066h,066h,066h,077h	; a5a8
	defb 066h,066h,066h,066h	; a5ac
	defb 066h,066h,066h,066h	; a5b0
	defb 066h,066h,066h,066h	; a5b4
	defb 066h,066h,066h,066h	; a5b8
	defb 066h,066h,066h,066h	; a5bc
	defb 066h,066h,066h,066h	; a5c0
	defb 066h,066h,066h,066h	; a5c4
	defb 066h,066h,066h,066h	; a5c8
	defb 066h,066h,066h,066h	; a5cc
	defb 066h,066h,066h,066h	; a5d0
	defb 066h,066h,066h,000h	; a5d4
	defb 066h,066h,066h,000h	; a5d8
	defb 066h,066h,066h,000h	; a5dc
	defb 060h,000h,000h,060h	; a5e0
	defb 060h,000h,000h,000h	; a5e4
	defb 060h,000h,000h,000h	; a5e8
	defb 060h,000h,060h,000h	; a5ec
	defb 000h,000h,060h,000h	; a5f0
	defb 000h,000h,066h,000h	; a5f4
	defb 000h,000h,006h,000h	; a5f8
	defb 000h,000h,000h,000h	; a5fc
	defb 000h,000h,000h,000h	; a600
	defb 000h,000h,000h,000h	; a604
	defb 000h,000h,000h,000h	; a608
	defb 000h,000h,000h,000h	; a60c
	defb 000h,000h,000h,000h	; a610
	defb 000h,000h,000h,000h	; a614
	defb 000h,000h,000h,000h	; a618
	defb 000h,000h,000h,000h	; a61c
	defb 000h,000h,007h,076h	; a620
	defb 000h,000h,077h,066h	; a624
	defb 000h,007h,066h,066h	; a628
	defb 000h,006h,066h,066h	; a62c
	defb 000h,006h,066h,066h	; a630
	defb 000h,066h,066h,066h	; a634
	defb 000h,000h,066h,066h	; a638
	defb 000h,000h,006h,066h	; a63c
	defb 066h,066h,066h,060h	; a640
	defb 066h,066h,066h,060h	; a644
	defb 066h,066h,066h,060h	; a648
	defb 066h,066h,066h,060h	; a64c
	defb 066h,066h,066h,060h	; a650
	defb 066h,066h,066h,066h	; a654
	defb 066h,066h,066h,066h	; a658
	defb 066h,066h,066h,066h	; a65c
	defb 005h,055h,055h,050h	; a660
	defb 005h,055h,055h,000h	; a664
	defb 005h,055h,050h,007h	; a668
	defb 055h,055h,000h,077h	; a66c
	defb 055h,050h,007h,076h	; a670
	defb 000h,000h,076h,066h	; a674
	defb 060h,006h,066h,066h	; a678
	defb 066h,066h,066h,066h	; a67c
	defb 007h,077h,077h,070h	; a680
	defb 077h,077h,076h,077h	; a684
	defb 077h,076h,066h,067h	; a688
	defb 076h,066h,066h,066h	; a68c
	defb 066h,066h,066h,066h	; a690
	defb 066h,066h,066h,066h	; a694
	defb 066h,066h,066h,066h	; a698
	defb 066h,066h,066h,066h	; a69c
	defb 000h,077h,077h,077h	; a6a0
	defb 077h,077h,077h,077h	; a6a4
	defb 077h,077h,077h,066h	; a6a8
	defb 066h,066h,066h,066h	; a6ac
	defb 066h,066h,066h,066h	; a6b0
	defb 066h,066h,066h,066h	; a6b4
	defb 066h,066h,066h,066h	; a6b8
	defb 066h,066h,066h,066h	; a6bc
	defb 077h,076h,066h,066h	; a6c0
	defb 076h,066h,066h,066h	; a6c4
	defb 066h,066h,066h,066h	; a6c8
	defb 066h,066h,066h,066h	; a6cc
	defb 066h,066h,066h,066h	; a6d0
	defb 066h,066h,066h,066h	; a6d4
	defb 066h,066h,066h,066h	; a6d8
	defb 066h,066h,066h,066h	; a6dc
	defb 066h,066h,066h,000h	; a6e0
	defb 066h,066h,066h,060h	; a6e4
	defb 066h,066h,066h,060h	; a6e8
	defb 066h,066h,066h,060h	; a6ec
	defb 066h,066h,066h,060h	; a6f0
	defb 066h,066h,066h,066h	; a6f4
	defb 066h,066h,066h,066h	; a6f8
	defb 066h,066h,066h,066h	; a6fc
	defb 000h,000h,000h,000h	; a700
	defb 006h,000h,000h,000h	; a704
	defb 006h,060h,000h,000h	; a708
	defb 006h,066h,000h,000h	; a70c
	defb 006h,066h,066h,066h	; a710
	defb 000h,066h,066h,066h	; a714
	defb 066h,066h,066h,066h	; a718
	defb 066h,066h,066h,066h	; a71c
	defb 000h,000h,000h,000h	; a720
	defb 000h,000h,000h,000h	; a724
	defb 000h,000h,000h,000h	; a728
	defb 000h,000h,000h,000h	; a72c
	defb 060h,000h,066h,060h	; a730
	defb 066h,066h,066h,066h	; a734
	defb 066h,066h,066h,066h	; a738
	defb 066h,066h,066h,066h	; a73c
	defb 000h,000h,006h,066h	; a740
	defb 000h,000h,006h,066h	; a744
	defb 000h,000h,006h,066h	; a748
	defb 000h,000h,000h,066h	; a74c
	defb 000h,000h,000h,066h	; a750
	defb 000h,000h,006h,066h	; a754
	defb 060h,000h,006h,066h	; a758
	defb 060h,000h,066h,066h	; a75c
	defb 060h,000h,066h,066h	; a760
	defb 060h,006h,066h,066h	; a764
	defb 060h,006h,066h,066h	; a768
	defb 000h,066h,066h,066h	; a76c
	defb 006h,066h,066h,066h	; a770
	defb 006h,066h,066h,066h	; a774
	defb 066h,066h,066h,066h	; a778
	defb 066h,066h,066h,066h	; a77c

; ----------------------------------------------------------------------
; DATOS FINAL: 22 dibujos de 16 x 16 de la pantalla de fin
;   0xa780..0xb280  (2816 bytes)
DATA_FINAL:
	defb 0bbh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; a780  ........
	defb 0bbh,0bfh,0ffh,0ffh,0f0h,000h,000h,000h	; a788  ........
	defb 0bbh,0bbh,0ffh,0ffh,0ffh,000h,000h,000h	; a790  ........
	defb 0bbh,0bbh,0bfh,0ffh,0ffh,0f0h,000h,000h	; a798  ........
	defb 0dbh,0bbh,0bbh,0ffh,0ffh,0ffh,000h,000h	; a7a0  ........
	defb 0fdh,0bbh,0bbh,0bfh,0ffh,0ffh,0f0h,000h	; a7a8  ........
	defb 0ffh,0dbh,0bbh,0bbh,0ffh,0ffh,0ffh,000h	; a7b0  ........
	defb 0ffh,0ffh,0fbh,0bbh,0bfh,0ffh,0ffh,0ffh	; a7b8  ........
	defb 0bbh,0bbh,0dbh,0bbh,0bbh,0bbh,0bbh,0b0h	; a7c0  ........
	defb 0bbh,0bdh,0ddh,0bbh,0bbh,0bbh,0b0h,000h	; a7c8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0b0h,000h,000h	; a7d0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0b0h,000h,000h,000h	; a7d8  ........
	defb 0bbh,0bbh,0bbh,0b0h,000h,000h,000h,000h	; a7e0  ........
	defb 0bbh,0bbh,0b0h,000h,000h,000h,000h,000h	; a7e8  ........
	defb 0bbh,0b0h,000h,000h,000h,000h,000h,000h	; a7f0  ........
	defb 0b0h,000h,000h,000h,000h,000h,000h,000h	; a7f8  ........
	defb 000h,000h,000h,000h,000h,00fh,0ffh,0ffh	; a800  ........
	defb 000h,000h,000h,000h,000h,0fbh,0ffh,0fbh	; a808  ........
	defb 000h,000h,000h,000h,000h,0bfh,0fbh,0bbh	; a810  ........
	defb 000h,000h,000h,000h,000h,0ffh,0bbh,0ddh	; a818  ........
	defb 000h,000h,000h,000h,000h,0ffh,0bbh,0dfh	; a820  ........
	defb 000h,000h,000h,000h,00fh,0fbh,0bdh,0dfh	; a828  ........
	defb 000h,000h,000h,000h,0ffh,0fbh,0dfh,0ffh	; a830  ........
	defb 000h,000h,000h,000h,0bbh,0bbh,0ddh,0bbh	; a838  ........
	defb 000h,000h,00fh,0ffh,0ffh,0ffh,0fdh,0bbh	; a840  ........
	defb 000h,000h,00bh,0bfh,0ffh,0fbh,0bbh,0dfh	; a848  ........
	defb 000h,000h,000h,0ffh,0ffh,0bbh,0bbh,0ffh	; a850  ........
	defb 000h,000h,00fh,0ffh,0ffh,0bbh,0dfh,0fbh	; a858  ........
	defb 000h,000h,00fh,0ffh,0fbh,0bdh,0dfh,0fbh	; a860  ........
	defb 000h,000h,0ffh,0ffh,0bbh,0bdh,0ffh,0fbh	; a868  ........
	defb 000h,00fh,0ffh,0ffh,0bbh,0ddh,0ffh,0fbh	; a870  ........
	defb 000h,00fh,0ffh,0fbh,0bbh,0ddh,0ffh,0fbh	; a878  ........
	defb 0ffh,0f0h,0ffh,0f0h,0ffh,0ffh,0f0h,000h	; a880  ........
	defb 0bfh,0b0h,0bfh,0bbh,0ffh,0bbh,0f0h,000h	; a888  ........
	defb 0ffh,0bbh,0ffh,0bbh,0fbh,0bdh,0bbh,0ddh	; a890  ........
	defb 0ffh,0ffh,0fbh,0bfh,0ffh,0fdh,0dbh,0ddh	; a898  ........
	defb 0fbh,0bfh,0fbh,0bfh,0fbh,0bbh,0ddh,0ddh	; a8a0  ........
	defb 0bbh,0bfh,0bbh,0dfh,0bbh,0bfh,0ddh,0ddh	; a8a8  ........
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0fbh,0bdh,0dfh	; a8b0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0ddh,0dbh	; a8b8  ........
	defb 0ffh,0ffh,0ffh,0fbh,0ffh,0bfh,0ffh,0ffh	; a8c0  ........
	defb 0fbh,0bbh,0bfh,0ffh,0fbh,0bbh,0ffh,0ffh	; a8c8  ........
	defb 0bbh,0bbh,0bbh,0ffh,0fbh,0bdh,0ffh,0ffh	; a8d0  ........
	defb 0bbh,0ddh,0ddh,0ffh,0bbh,0ddh,0ffh,0ffh	; a8d8  ........
	defb 0bdh,0ddh,0ddh,0ffh,0bbh,0dfh,0ffh,0fbh	; a8e0  ........
	defb 0ddh,0ddh,0ddh,0ffh,0bbh,0dfh,0ffh,0fbh	; a8e8  ........
	defb 0ddh,0ddh,0ddh,0fbh,0bdh,0dfh,0ffh,0fbh	; a8f0  ........
	defb 0ddh,0ddh,0ddh,0fbh,0bdh,0ffh,0ffh,0fbh	; a8f8  ........
	defb 00fh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0ffh	; a900  ........
	defb 00bh,0fbh,0ffh,00bh,0ffh,0bfh,0bfh,0bfh	; a908  ........
	defb 0dfh,0fbh,0ffh,0dbh,0ffh,0bbh,0bbh,0bfh	; a910  ........
	defb 0dfh,0ffh,0fbh,0ddh,0ffh,0fbh,0dbh,0dfh	; a918  ........
	defb 0dfh,0ffh,0fbh,0ddh,0fbh,0bdh,0ddh,0dfh	; a920  ........
	defb 0ffh,0bfh,0fdh,0ddh,0fbh,0bfh,0ddh,0dfh	; a928  ........
	defb 0ffh,0bbh,0ffh,0dfh,0ffh,0ffh,0ddh,0ffh	; a930  ........
	defb 0bbh,0bbh,0bbh,0dbh,0bbh,0bbh,0ddh,0bbh	; a938  ........
	defb 0ffh,0fdh,0bfh,0ffh,0ffh,0ffh,0fdh,0ffh	; a940  ........
	defb 0bbh,0bdh,0dbh,0ffh,0ffh,0fbh,0bdh,0ffh	; a948  ........
	defb 0bbh,0bbh,0dbh,0bfh,0ffh,0bbh,0bdh,0ffh	; a950  ........
	defb 0bdh,0ddh,0ddh,0ffh,0ffh,0bdh,0ddh,0ffh	; a958  ........
	defb 0ddh,0ddh,0ddh,0ffh,0ffh,0bdh,0ddh,0fbh	; a960  ........
	defb 0ddh,0ddh,0ddh,0ffh,0ffh,0bdh,0ddh,0fdh	; a968  ........
	defb 0ddh,0ddh,0ddh,0ffh,0ffh,0bdh,0dfh,0fdh	; a970  ........
	defb 0ddh,0ddh,0ddh,0ffh,0ffh,0bdh,0dfh,0ddh	; a978  ........
	defb 0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0f0h	; a980  ........
	defb 0fbh,0fbh,0fbh,00bh,0fbh,0bfh,0bbh,0ffh	; a988  ........
	defb 0fbh,0bbh,0fdh,0dbh,0fbh,0bfh,0fbh,0ffh	; a990  ........
	defb 0fdh,0bdh,0fdh,0ddh,0fdh,0bfh,0ffh,0fdh	; a998  ........
	defb 0fdh,0ddh,0ffh,0ddh,0fdh,0bfh,0ffh,0fdh	; a9a0  ........
	defb 0fdh,0ddh,0ffh,0ddh,0fdh,0bfh,0fbh,0ffh	; a9a8  ........
	defb 0ffh,0ddh,0bfh,0ffh,0fdh,0ffh,0ffh,0bfh	; a9b0  ........
	defb 0bbh,0ddh,0bbh,0bbh,0bdh,0bbh,0bbh,0bbh	; a9b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bbh,0dbh	; a9c0  ........
	defb 0fbh,0bfh,0ffh,0fbh,0bfh,0ffh,0ddh,0ddh	; a9c8  ........
	defb 0bbh,0bfh,0ffh,0fbh,0bbh,0ffh,0ddh,0ddh	; a9d0  ........
	defb 0bdh,0dfh,0ffh,0fdh,0dbh,0bfh,0fdh,0ddh	; a9d8  ........
	defb 0ddh,0dfh,0ffh,0fdh,0ddh,0bfh,0fdh,0ddh	; a9e0  ........
	defb 0ddh,0dfh,0ffh,0fdh,0ddh,0bbh,0fdh,0ddh	; a9e8  ........
	defb 0ddh,0dfh,0ffh,0fdh,0ddh,0dbh,0fdh,0ddh	; a9f0  ........
	defb 0ddh,0dfh,0ffh,0fdh,0ddh,0dbh,0fdh,0ddh	; a9f8  ........
	defb 0ffh,0f0h,00fh,0f0h,000h,000h,0ffh,0f0h	; aa00  ........
	defb 0bfh,0ffh,0bbh,0f0h,000h,00fh,0fbh,0bfh	; aa08  ........
	defb 0bfh,0bfh,0fbh,0fdh,0ddh,0bfh,0fbh,0bbh	; aa10  ........
	defb 0bbh,0fbh,0ffh,0bfh,0ddh,0bbh,0fdh,0bbh	; aa18  ........
	defb 0bbh,0fbh,0bfh,0ffh,0ddh,0dbh,0ffh,0dbh	; aa20  ........
	defb 0dbh,0fdh,0bbh,0ffh,0ddh,0dbh,0bfh,0fbh	; aa28  ........
	defb 0fbh,0ffh,0fbh,0bfh,0fdh,0ddh,0bbh,0ffh	; aa30  ........
	defb 0bbh,0bbh,0bdh,0bbh,0bdh,0ddh,0dbh,0bbh	; aa38  ........
	defb 0bfh,0fbh,0ddh,0bbh,0ddh,0dfh,0ffh,0ffh	; aa40  ........
	defb 0dfh,0ffh,0ddh,0ddh,0ddh,0bbh,0bbh,0ffh	; aa48  ........
	defb 0bfh,0ffh,0ddh,0ddh,0ddh,0bbh,0bbh,0bfh	; aa50  ........
	defb 0bfh,0ffh,0fdh,0ddh,0ddh,0ddh,0dbh,0bfh	; aa58  ........
	defb 0bfh,0ffh,0fdh,0ddh,0ddh,0ddh,0ddh,0bbh	; aa60  ........
	defb 0bfh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh,0bbh	; aa68  ........
	defb 0bfh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh,0dbh	; aa70  ........
	defb 0bfh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh,0dbh	; aa78  ........
	defb 0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; aa80  ........
	defb 0fbh,0fbh,0bfh,000h,000h,000h,000h,000h	; aa88  ........
	defb 0fbh,0ffh,0b0h,000h,000h,000h,000h,000h	; aa90  ........
	defb 0ffh,0bfh,0ffh,000h,000h,000h,000h,000h	; aa98  ........
	defb 0bfh,0bfh,0fbh,000h,000h,000h,000h,000h	; aaa0  ........
	defb 0bfh,0bbh,0f0h,000h,000h,000h,000h,000h	; aaa8  ........
	defb 0ffh,0bfh,0ffh,0f0h,000h,000h,000h,000h	; aab0  ........
	defb 0bbh,0bbh,0bbh,000h,000h,000h,000h,000h	; aab8  ........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; aac0  ........
	defb 0ffh,0bbh,0bfh,0ffh,000h,000h,000h,000h	; aac8  ........
	defb 0ffh,0bbh,0bbh,0ffh,0ffh,000h,000h,000h	; aad0  ........
	defb 0ffh,0fdh,0bbh,0bfh,0ffh,0f0h,000h,000h	; aad8  ........
	defb 0ffh,0fdh,0dbh,0bbh,0ffh,0f0h,000h,000h	; aae0  ........
	defb 0ffh,0ffh,0ddh,0bbh,0ffh,0ffh,000h,000h	; aae8  ........
	defb 0bfh,0ffh,0fdh,0dbh,0bfh,0ffh,0f0h,000h	; aaf0  ........
	defb 0bfh,0ffh,0fdh,0dbh,0bbh,0ffh,0f0h,000h	; aaf8  ........
	defb 0ffh,0ddh,0ddh,0bbh,0bfh,0ffh,0ffh,0bbh	; ab00  ........
	defb 0ffh,0ddh,0ddh,0dbh,0bbh,0ffh,0ffh,0fbh	; ab08  ........
	defb 0ffh,0fdh,0ddh,0dbh,0bbh,0ffh,0ffh,0fbh	; ab10  ........
	defb 0ffh,0fdh,0ddh,0dbh,0bbh,0ffh,0ffh,0ffh	; ab18  ........
	defb 0ffh,0ffh,0ddh,0ddh,0bbh,0bfh,0ffh,0ffh	; ab20  ........
	defb 0ffh,0ffh,0ddh,0ddh,0bbh,0bfh,0ffh,0ffh	; ab28  ........
	defb 0ffh,0ffh,0fdh,0ddh,0dbh,0bfh,0ffh,0ffh	; ab30  ........
	defb 0ffh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0ffh	; ab38  ........
	defb 0bbh,0bbh,0bbh,0dbh,0bbh,0bbh,0bbh,0bbh	; ab40  ........
	defb 0bbh,0bbh,0bdh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab48  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab50  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab58  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab60  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab68  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab70  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aba0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,00fh	; aba8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; abb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; abb8  ........
	defb 000h,000h,000h,000h,000h,000h,00fh,0ffh	; abc0  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; abc8  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; abd0  ........
	defb 000h,000h,000h,000h,000h,00fh,0ffh,0ffh	; abd8  ........
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; abe0  ........
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0fbh	; abe8  ........
	defb 000h,000h,000h,000h,00fh,0ffh,0ffh,0fbh	; abf0  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0bbh	; abf8  ........
	defb 000h,0ffh,0ffh,0fbh,0bdh,0ddh,0ffh,0fbh	; ac00  ........
	defb 000h,0ffh,0ffh,0bbh,0bdh,0ddh,0ffh,0ffh	; ac08  ........
	defb 00fh,0ffh,0ffh,0bbh,0ddh,0ddh,0ffh,0ffh	; ac10  ........
	defb 0ffh,0ffh,0fbh,0bbh,0ddh,0ddh,0ffh,0ffh	; ac18  ........
	defb 0ffh,0ffh,0bbh,0bdh,0ddh,0ddh,0ffh,0ffh	; ac20  ........
	defb 0ffh,0ffh,0bbh,0bdh,0ddh,0ddh,0ffh,0ffh	; ac28  ........
	defb 0ffh,0fbh,0bbh,0ddh,0ddh,0ddh,0dfh,0ffh	; ac30  ........
	defb 0ffh,0fbh,0bbh,0ddh,0ddh,0ddh,0dfh,0ffh	; ac38  ........
	defb 0ffh,0bbh,0bdh,0ddh,0ddh,0ddh,0dfh,0ffh	; ac40  ........
	defb 0fbh,0bbh,0bdh,0ddh,0ddh,0ddh,0dfh,0ffh	; ac48  ........
	defb 0fbh,0bbh,0ddh,0ddh,0ddh,0ddh,0dfh,0ffh	; ac50  ........
	defb 0bbh,0bbh,0ddh,0ddh,0ddh,0ddh,0ddh,0ffh	; ac58  ........
	defb 0bbh,0bdh,0ddh,0ddh,0ddh,0ddh,0ddh,0ffh	; ac60  ........
	defb 0bbh,0bdh,0ddh,0ddh,0ddh,0ddh,0ddh,0ffh	; ac68  ........
	defb 0bbh,0fdh,0ddh,0ddh,0ddh,0ddh,0ddh,0ffh	; ac70  ........
	defb 0bbh,0fbh,0ddh,0ddh,0ddh,0ddh,0ddh,0ffh	; ac78  ........
	defb 0ddh,0ddh,0ddh,0fbh,0bdh,0ffh,0ffh,0fdh	; ac80  ........
	defb 0bdh,0ddh,0ddh,0bbh,0ddh,0ffh,0ffh,0bdh	; ac88  ........
	defb 0bdh,0ddh,0ddh,0dbh,0dfh,0ffh,0ffh,0bdh	; ac90  ........
	defb 0bdh,0ddh,0ddh,0ddh,0dfh,0ffh,0ffh,0bdh	; ac98  ........
	defb 0bdh,0ddh,0ddh,0ddh,0dfh,0ffh,0ffh,0bdh	; aca0  ........
	defb 0bdh,0ddh,0ddh,0ddh,0dfh,0ffh,0fbh,0ddh	; aca8  ........
	defb 0bbh,0ddh,0ddh,0ddh,0ffh,0ffh,0fbh,0ddh	; acb0  ........
	defb 0fbh,0ddh,0ddh,0ddh,0ffh,0ffh,0ffh,0ffh	; acb8  ........
	defb 0fbh,0ddh,0ddh,0ddh,0ffh,0ffh,0ffh,0ffh	; acc0  ........
	defb 0fbh,0ddh,0ddh,0dfh,0ffh,0ffh,0bbh,0bbh	; acc8  ........
	defb 0fbh,0ddh,0ddh,0dfh,0ffh,0ffh,0bbh,0bbh	; acd0  ........
	defb 0fbh,0bdh,0ddh,0dfh,0ffh,0ffh,0bdh,0ddh	; acd8  ........
	defb 0fbh,0bdh,0ddh,0ffh,0ffh,0ffh,0bdh,0ddh	; ace0  ........
	defb 0ffh,0bdh,0ddh,0ffh,0ffh,0fbh,0bdh,0ddh	; ace8  ........
	defb 0ffh,0bdh,0ddh,0ffh,0ffh,0fbh,0ddh,0ddh	; acf0  ........
	defb 0ffh,0bdh,0dfh,0ffh,0ffh,0fbh,0ddh,0ddh	; acf8  ........
	defb 0ddh,0ddh,0ddh,0ffh,0ffh,0ddh,0dfh,0ddh	; ad00  ........
	defb 0ddh,0ddh,0dfh,0ffh,0ffh,0ddh,0dbh,0ddh	; ad08  ........
	defb 0ddh,0ddh,0dfh,0ffh,0ffh,0ddh,0dbh,0ddh	; ad10  ........
	defb 0ddh,0ddh,0dfh,0ffh,0ffh,0ddh,0ddh,0ddh	; ad18  ........
	defb 0ddh,0ddh,0dfh,0ffh,0ffh,0ddh,0ddh,0ddh	; ad20  ........
	defb 0ddh,0ddh,0dfh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad28  ........
	defb 0ddh,0ddh,0dfh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad30  ........
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad38  ........
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad40  ........
	defb 0bbh,0bbh,0ffh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad48  ........
	defb 0bbh,0bbh,0ffh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad50  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fbh,0ddh,0ddh,0ddh	; ad58  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ad60  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ad68  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ad70  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ad78  ........
	defb 0ddh,0dfh,0ffh,0fdh,0ddh,0dbh,0ffh,0ddh	; ad80  ........
	defb 0ddh,0dfh,0ffh,0ffh,0ddh,0ddh,0bbh,0ddh	; ad88  ........
	defb 0ddh,0dfh,0ffh,0ffh,0ddh,0ddh,0bdh,0ddh	; ad90  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; ad98  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; ada0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; ada8  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; adb0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; adb8  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; adc0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; adc8  ........
	defb 0ddh,0dbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; add0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; add8  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ade0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ade8  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; adf0  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; adf8  ........
	defb 0bfh,0ffh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; ae00  ........
	defb 0bfh,0fbh,0ffh,0ffh,0ddh,0ddh,0ddh,0ddh	; ae08  ........
	defb 0bfh,0fbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; ae10  ........
	defb 0bfh,0fbh,0bfh,0ffh,0ffh,0ddh,0ddh,0ddh	; ae18  ........
	defb 0bfh,0fdh,0bfh,0ffh,0ffh,0ddh,0ddh,0ddh	; ae20  ........
	defb 0bfh,0fdh,0bbh,0ffh,0ffh,0fdh,0ddh,0ddh	; ae28  ........
	defb 0bfh,0fdh,0dbh,0ffh,0ffh,0ffh,0ddh,0ddh	; ae30  ........
	defb 0bfh,0fdh,0dbh,0bfh,0ffh,0ffh,0ddh,0ddh	; ae38  ........
	defb 0bfh,0fdh,0ddh,0bbh,0ffh,0ffh,0fdh,0ddh	; ae40  ........
	defb 0bfh,0fdh,0ddh,0bbh,0ffh,0ffh,0fdh,0ddh	; ae48  ........
	defb 0bfh,0fdh,0ddh,0dbh,0bfh,0ffh,0ffh,0ddh	; ae50  ........
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; ae58  ........
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; ae60  ........
	defb 0bfh,0fbh,0bbh,0bbh,0bbh,0bfh,0ffh,0ffh	; ae68  ........
	defb 0bfh,0fbh,0bbh,0bbh,0bbh,0bfh,0ffh,0ffh	; ae70  ........
	defb 0bfh,0fdh,0ddh,0ddh,0dbh,0bbh,0ffh,0ffh	; ae78  ........
	defb 0bfh,0ffh,0ffh,0ddh,0bbh,0ffh,0ffh,000h	; ae80  ........
	defb 0bbh,0ffh,0ffh,0ddh,0bbh,0bfh,0ffh,000h	; ae88  ........
	defb 0bbh,0ffh,0ffh,0fdh,0dbh,0bfh,0ffh,0f0h	; ae90  ........
	defb 0dbh,0bfh,0ffh,0fdh,0dbh,0bbh,0ffh,0f0h	; ae98  ........
	defb 0dbh,0bfh,0ffh,0ffh,0ddh,0bbh,0ffh,0ffh	; aea0  ........
	defb 0ddh,0bbh,0ffh,0ffh,0ddh,0bbh,0bfh,0ffh	; aea8  ........
	defb 0ddh,0bbh,0ffh,0ffh,0fdh,0dbh,0ffh,0ffh	; aeb0  ........
	defb 0ddh,0bbh,0bfh,0ffh,0ffh,0ffh,0ffh,0f0h	; aeb8  ........
	defb 0ddh,0dbh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec0  ........
	defb 0ddh,0dbh,0bbh,0ffh,0ffh,0bfh,0ffh,0ffh	; aec8  ........
	defb 0ddh,0ddh,0bbh,0ffh,0ffh,0fbh,0ffh,0ffh	; aed0  ........
	defb 0ddh,0ddh,0bbh,0bfh,0ffh,0ffh,0bfh,0ffh	; aed8  ........
	defb 0ddh,0ddh,0bbh,0bfh,0ffh,0ffh,0bbh,0ffh	; aee0  ........
	defb 0ddh,0ddh,0dbh,0bbh,0ffh,0ffh,0fbh,0bfh	; aee8  ........
	defb 0ddh,0ddh,0dbh,0bbh,0ffh,0ffh,0fbh,0bbh	; aef0  ........
	defb 0fdh,0ddh,0ddh,0bbh,0bfh,0ffh,0ffh,0bbh	; aef8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; af40  ........
	defb 0f0h,000h,000h,000h,000h,000h,000h,000h	; af48  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; af50  ........
	defb 0ffh,0f0h,000h,000h,000h,000h,000h,000h	; af58  ........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h	; af60  ........
	defb 0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; af68  ........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; af70  ........
	defb 0bfh,0ffh,0ffh,0f0h,000h,000h,000h,000h	; af78  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0fbh,0bbh	; af80  ........
	defb 000h,000h,000h,00fh,0ffh,0ffh,0fbh,0bbh	; af88  ........
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0bbh,0bbh	; af90  ........
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0bbh,0bbh	; af98  ........
	defb 000h,000h,00fh,0ffh,0ffh,0fbh,0bbh,0bfh	; afa0  ........
	defb 000h,000h,0ffh,0ffh,0ffh,0bbh,0bbh,0bfh	; afa8  ........
	defb 000h,00fh,0ffh,0ffh,0ffh,0bbh,0bbh,0ffh	; afb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bdh,0fbh	; afb8  ........
	defb 00bh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0dbh	; afc0  ........
	defb 000h,00bh,0bbh,0bbh,0bbh,0bbh,0bbh,0bdh	; afc8  ........
	defb 000h,000h,00bh,0bbh,0bbh,0bbh,0bbh,0bbh	; afd0  ........
	defb 000h,000h,000h,00bh,0bbh,0bbh,0bbh,0bbh	; afd8  ........
	defb 000h,000h,000h,000h,00bh,0bbh,0bbh,0bbh	; afe0  ........
	defb 000h,000h,000h,000h,000h,00bh,0bbh,0bbh	; afe8  ........
	defb 000h,000h,000h,000h,000h,000h,00bh,0bbh	; aff0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,00bh	; aff8  ........
	defb 0bfh,0fbh,0bdh,0ddh,0ddh,0ddh,0ddh,0ffh	; b000  ........
	defb 0bfh,0fbh,0bdh,0ddh,0ddh,0ddh,0ddh,0ffh	; b008  ........
	defb 0ffh,0fbh,0bdh,0ddh,0ddh,0ddh,0ddh,0ffh	; b010  ........
	defb 0ffh,0ffh,0bdh,0ddh,0ddh,0ddh,0ddh,0ffh	; b018  ........
	defb 0ffh,0ffh,0bdh,0ddh,0ddh,0ddh,0dfh,0ffh	; b020  ........
	defb 0ffh,0ffh,0fbh,0ddh,0ddh,0ddh,0ffh,0ffh	; b028  ........
	defb 0ffh,0ffh,0ffh,0fdh,0ddh,0ffh,0ffh,0fbh	; b030  ........
	defb 0bbh,0bfh,0ffh,0ffh,0ffh,0ffh,0fbh,0bbh	; b038  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b040  ........
	defb 0bdh,0ddh,0dbh,0bbh,0bbh,0bbh,0bbh,0bdh	; b048  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b050  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b058  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b060  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b068  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b070  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b078  ........
	defb 0ffh,0bdh,0dfh,0ffh,0ffh,0fbh,0ddh,0ddh	; b080  ........
	defb 0fbh,0bdh,0dfh,0ffh,0ffh,0bbh,0ddh,0ddh	; b088  ........
	defb 0fbh,0bdh,0ffh,0ffh,0ffh,0bbh,0ddh,0ddh	; b090  ........
	defb 0fbh,0bdh,0ffh,0ffh,0ffh,0bdh,0ddh,0ddh	; b098  ........
	defb 0bbh,0bdh,0ffh,0ffh,0ffh,0bdh,0ddh,0ddh	; b0a0  ........
	defb 0bbh,0ddh,0ffh,0ffh,0fbh,0bdh,0ddh,0ddh	; b0a8  ........
	defb 0bbh,0dfh,0ffh,0ffh,0ffh,0bdh,0ddh,0ddh	; b0b0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,0ddh	; b0b8  ........
	defb 0dbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bdh,0ddh	; b0c0  ........
	defb 0ddh,0bbh,0bbh,0bbh,0bbh,0bbh,0bdh,0ddh	; b0c8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0d0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0d8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0e0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0e8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0f0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b0f8  ........
	defb 0ddh,0dfh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b100  ........
	defb 0ddh,0dfh,0ffh,0ffh,0bdh,0ddh,0ddh,0ddh	; b108  ........
	defb 0ddh,0dfh,0ffh,0ffh,0bdh,0ddh,0ddh,0ddh	; b110  ........
	defb 0ddh,0dfh,0ffh,0ffh,0bdh,0ddh,0ddh,0ddh	; b118  ........
	defb 0ddh,0dfh,0ffh,0ffh,0bdh,0ddh,0ddh,0ddh	; b120  ........
	defb 0ddh,0dfh,0ffh,0ffh,0bdh,0ddh,0ddh,0ddh	; b128  ........
	defb 0ddh,0ffh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b130  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ddh,0ddh	; b138  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bdh,0ddh,0ddh	; b140  ........
	defb 0dbh,0bbh,0bbh,0bbh,0bbh,0bdh,0ddh,0ddh	; b148  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b150  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b158  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b160  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b168  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b170  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b178  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b180  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b188  ........
	defb 0ddh,0dbh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b190  ........
	defb 0ddh,0ddh,0ffh,0ffh,0fdh,0ddh,0ddh,0ddh	; b198  ........
	defb 0ddh,0ddh,0ffh,0ffh,0ffh,0ddh,0ddh,0ddh	; b1a0  ........
	defb 0ddh,0ddh,0ffh,0ffh,0ffh,0ddh,0ddh,0ddh	; b1a8  ........
	defb 0ddh,0ddh,0ffh,0ffh,0ffh,0fdh,0ddh,0ddh	; b1b0  ........
	defb 0ddh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0dfh	; b1b8  ........
	defb 0ddh,0bbh,0bbh,0bbh,0bbh,0bbh,0bdh,0bbh	; b1c0  ........
	defb 0ddh,0bbh,0bbh,0bbh,0bbh,0bbh,0ddh,0bbh	; b1c8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1d0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1d8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1e0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1e8  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1f0  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b1f8  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0bbh,0ffh,0ffh	; b200  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0bbh,0bfh,0ffh	; b208  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0dbh,0bfh,0ffh	; b210  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0dbh,0bbh,0ffh	; b218  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0ddh,0bbh,0ffh	; b220  ........
	defb 0bfh,0fdh,0ddh,0ddh,0ddh,0ddh,0bbh,0bfh	; b228  ........
	defb 0bfh,0ffh,0ddh,0ddh,0ddh,0ddh,0dbh,0ffh	; b230  ........
	defb 0ffh,0ffh,0ffh,0fdh,0ddh,0ddh,0ffh,0ffh	; b238  ........
	defb 0bbh,0bbh,0bbh,0bdh,0ddh,0dbh,0bbh,0bbh	; b240  ........
	defb 0bbh,0bbh,0bbh,0ddh,0ddh,0bbh,0bbh,0bbh	; b248  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b250  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b258  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b260  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b268  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b270  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b278  ........

; ----------------------------------------------------------------------
; DATOS LETRAS: 256 letras de 8 x 8
;   0xb280..0xba80  (2048 bytes)
DATA_LETRAS:
	defb 038h,04ch,0c6h,0c6h,0c6h,064h,038h,000h	; b280  8L...d8.
	defb 018h,038h,018h,018h,018h,018h,07eh,000h	; b288  .8....~.
	defb 07ch,0c6h,00eh,03ch,078h,0e0h,0feh,000h	; b290  |..<x...
	defb 07eh,00ch,018h,03ch,006h,0c6h,07ch,000h	; b298  ~..<..|.
	defb 01ch,03ch,06ch,0cch,0feh,00ch,00ch,000h	; b2a0  .<l.....
	defb 0fch,0c0h,0fch,006h,006h,0c6h,07ch,000h	; b2a8  ......|.
	defb 03ch,060h,0c0h,0fch,0c6h,0c6h,07ch,000h	; b2b0  <`....|.
	defb 0feh,0c6h,00ch,018h,030h,030h,030h,000h	; b2b8  ....000.
	defb 078h,0c4h,0e4h,078h,09eh,086h,07ch,000h	; b2c0  x..x..|.
	defb 07ch,0c6h,0c6h,07eh,006h,00ch,078h,000h	; b2c8  |..~..x.
	defb 038h,06ch,0c6h,0c6h,0feh,0c6h,0c6h,000h	; b2d0  8l......
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch,000h	; b2d8  ........
	defb 03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h	; b2e0  <f...f<.
	defb 0f8h,0cch,0c6h,0c6h,0c6h,0cch,0f8h,000h	; b2e8  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; b2f0  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,000h	; b2f8  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; b300  ........
	defb 0f8h,0fch,00ch,00ch,00ch,00ch,00ch,00ch	; b308  ........
	defb 07fh,07fh,003h,07fh,0ffh,0c3h,0ffh,07fh	; b310  ........
	defb 01fh,09fh,099h,099h,099h,099h,099h,099h	; b318  ........
	defb 0f0h,0f9h,099h,099h,099h,099h,099h,098h	; b320  ........
	defb 0feh,0feh,080h,080h,080h,080h,0feh,0feh	; b328  ........
	defb 03fh,07fh,060h,060h,060h,060h,07fh,03fh	; b330  ?.````.?
	defb 08fh,0cfh,0c1h,0c1h,0c1h,0c1h,0c1h,081h	; b338  ........
	defb 0f0h,0f0h,080h,080h,080h,080h,080h,080h	; b340  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b348  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b350  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b358  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b360  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b368  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b370  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b378  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b380  ........
	defb 038h,038h,038h,030h,030h,000h,030h,000h	; b388  88800.0.
	defb 036h,036h,06ch,000h,000h,000h,000h,000h	; b390  66l.....
	defb 06ch,0feh,06ch,06ch,06ch,0feh,06ch,000h	; b398  l.lll.l.
	defb 010h,07ch,0d0h,07ch,016h,0fch,010h,000h	; b3a0  .|.|....
	defb 062h,0a4h,0c8h,010h,026h,04ah,08ch,000h	; b3a8  b...&J..
	defb 070h,0d8h,0d8h,070h,0dah,0cch,07eh,000h	; b3b0  p..p..~.
	defb 030h,030h,060h,000h,000h,000h,000h,000h	; b3b8  00`.....
	defb 00ch,018h,030h,030h,030h,018h,00ch,000h	; b3c0  ..000...
	defb 060h,030h,018h,018h,018h,030h,060h,000h	; b3c8  `0...0`.
	defb 000h,06ch,038h,0feh,038h,06ch,000h,000h	; b3d0  .l8.8l..
	defb 000h,018h,018h,07eh,018h,018h,000h,000h	; b3d8  ...~....
	defb 000h,000h,000h,000h,000h,030h,030h,060h	; b3e0  .....00`
	defb 000h,000h,000h,0feh,000h,000h,000h,000h	; b3e8  ........
	defb 000h,000h,000h,000h,000h,030h,030h,000h	; b3f0  .....00.
	defb 002h,004h,008h,010h,020h,040h,080h,000h	; b3f8  .... @..
	defb 038h,04ch,0c6h,0c6h,0c6h,064h,038h,000h	; b400  8L...d8.
	defb 018h,038h,018h,018h,018h,018h,07eh,000h	; b408  .8....~.
	defb 07ch,0c6h,00eh,03ch,078h,0e0h,0feh,000h	; b410  |..<x...
	defb 07eh,00ch,018h,03ch,006h,0c6h,07ch,000h	; b418  ~..<..|.
	defb 01ch,03ch,06ch,0cch,0feh,00ch,00ch,000h	; b420  .<l.....
	defb 0fch,0c0h,0fch,006h,006h,0c6h,07ch,000h	; b428  ......|.
	defb 03ch,060h,0c0h,0fch,0c6h,0c6h,07ch,000h	; b430  <`....|.
	defb 0feh,0c6h,00ch,018h,030h,030h,030h,000h	; b438  ....000.
	defb 078h,0c4h,0e4h,078h,09eh,086h,07ch,000h	; b440  x..x..|.
	defb 07ch,0c6h,0c6h,07eh,006h,00ch,078h,000h	; b448  |..~..x.
	defb 000h,030h,030h,000h,030h,030h,000h,000h	; b450  .00.00..
	defb 000h,030h,030h,000h,030h,030h,060h,000h	; b458  .00.00`.
	defb 00ch,018h,030h,060h,030h,018h,00ch,000h	; b460  ..0`0...
	defb 000h,000h,0feh,000h,0feh,000h,000h,000h	; b468  ........
	defb 060h,030h,018h,00ch,018h,030h,060h,000h	; b470  `0...0`.
	defb 07ch,0feh,0c6h,00ch,038h,000h,038h,000h	; b478  |...8.8.
	defb 03ch,042h,099h,0a1h,0a1h,099h,042h,03ch	; b480  <B....B<
	defb 038h,06ch,0c6h,0c6h,0feh,0c6h,0c6h,000h	; b488  8l......
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch,000h	; b490  ........
	defb 03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h	; b498  <f...f<.
	defb 0f8h,0cch,0c6h,0c6h,0c6h,0cch,0f8h,000h	; b4a0  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; b4a8  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,000h	; b4b0  ........
	defb 03eh,060h,0c0h,0ceh,0c6h,066h,03eh,000h	; b4b8  >`...f>.
	defb 0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h	; b4c0  ........
	defb 07eh,018h,018h,018h,018h,018h,07eh,000h	; b4c8  ~.....~.
	defb 006h,006h,006h,006h,006h,0c6h,07ch,000h	; b4d0  ......|.
	defb 0c6h,0cch,0d8h,0f0h,0f8h,0dch,0ceh,000h	; b4d8  ........
	defb 060h,060h,060h,060h,060h,060h,07eh,000h	; b4e0  ``````~.
	defb 0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,000h	; b4e8  ........
	defb 0c6h,0e6h,0f6h,0feh,0deh,0ceh,0c6h,000h	; b4f0  ........
	defb 07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; b4f8  |.....|.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,000h	; b500  ........
	defb 07ch,0c6h,0c6h,0c6h,0deh,0cch,07ah,000h	; b508  |.....z.
	defb 0fch,0c6h,0c6h,0ceh,0f8h,0dch,0ceh,000h	; b510  ........
	defb 078h,0cch,0c0h,07ch,006h,0c6h,07ch,000h	; b518  x..|..|.
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; b520  ~.......
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; b528  ......|.
	defb 0c6h,0c6h,0c6h,0eeh,07ch,038h,010h,000h	; b530  ....|8..
	defb 0c6h,0c6h,0d6h,0feh,0feh,0eeh,0c6h,000h	; b538  ........
	defb 0c6h,0eeh,07ch,038h,07ch,0eeh,0c6h,000h	; b540  ..|8|...
	defb 066h,066h,066h,03ch,018h,018h,018h,000h	; b548  fff<....
	defb 0feh,00eh,01ch,038h,070h,0e0h,0feh,000h	; b550  ...8p...
	defb 03ch,030h,030h,030h,030h,030h,03ch,000h	; b558  <00000<.
	defb 080h,040h,020h,010h,008h,004h,002h,000h	; b560  .@ .....
	defb 078h,018h,018h,018h,018h,018h,078h,000h	; b568  x.....x.
	defb 038h,06ch,000h,000h,000h,000h,000h,000h	; b570  8l......
	defb 000h,000h,000h,07ch,000h,000h,000h,000h	; b578  ...|....
	defb 000h,000h,000h,000h,000h,01ch,07ch,000h	; b580  ......|.
	defb 000h,000h,07ch,006h,07eh,0c6h,07eh,000h	; b588  ..|.~.~.
	defb 0c0h,0c0h,0fch,0c6h,0c6h,0c6h,07ch,000h	; b590  ......|.
	defb 000h,000h,07eh,0c0h,0c0h,0c0h,07eh,000h	; b598  ..~...~.
	defb 006h,006h,07eh,0c6h,0c6h,0c6h,07eh,000h	; b5a0  ..~...~.
	defb 000h,000h,07ch,0c6h,0feh,0c0h,07ch,000h	; b5a8  ..|...|.
	defb 00eh,018h,07eh,018h,018h,018h,018h,000h	; b5b0  ..~.....
	defb 000h,000h,07eh,0c6h,0c6h,07eh,006h,07ch	; b5b8  ..~..~.|
	defb 0c0h,0c0h,0fch,0c6h,0c6h,0c6h,0c6h,000h	; b5c0  ........
	defb 018h,000h,038h,018h,018h,018h,07eh,000h	; b5c8  ..8...~.
	defb 00ch,000h,01ch,00ch,00ch,00ch,00ch,078h	; b5d0  .......x
	defb 0c0h,0c0h,0ceh,0fch,0f8h,0dch,0ceh,000h	; b5d8  ........
	defb 038h,018h,018h,018h,018h,018h,07eh,000h	; b5e0  8.....~.
	defb 000h,000h,0fch,0b6h,0b6h,0b6h,0b6h,000h	; b5e8  ........
	defb 000h,000h,0fch,0c6h,0c6h,0c6h,0c6h,000h	; b5f0  ........
	defb 000h,000h,07ch,0c6h,0c6h,0c6h,07ch,000h	; b5f8  ..|...|.
	defb 000h,000h,0fch,0c6h,0c6h,0fch,0c0h,0c0h	; b600  ........
	defb 000h,000h,07eh,0c6h,0c6h,07eh,006h,006h	; b608  ..~..~..
	defb 000h,000h,06eh,070h,060h,060h,060h,000h	; b610  ..np```.
	defb 000h,000h,07ch,0c0h,07ch,006h,0fch,000h	; b618  ..|.|...
	defb 018h,018h,07eh,018h,018h,018h,018h,000h	; b620  ..~.....
	defb 000h,000h,0c6h,0c6h,0c6h,0c6h,07eh,000h	; b628  ......~.
	defb 000h,000h,066h,066h,066h,03ch,018h,000h	; b630  ..fff<..
	defb 000h,000h,0b6h,0b6h,0b6h,0b6h,07eh,000h	; b638  ......~.
	defb 000h,000h,0c6h,0feh,038h,0feh,0c6h,000h	; b640  ....8...
	defb 000h,000h,0c6h,0c6h,0c6h,07eh,006h,07ch	; b648  .....~.|
	defb 000h,000h,0feh,01ch,038h,070h,0feh,000h	; b650  ....8p..
	defb 00ch,018h,018h,030h,018h,018h,00ch,000h	; b658  ...0....
	defb 018h,018h,018h,000h,018h,018h,018h,000h	; b660  ........
	defb 060h,030h,030h,018h,030h,030h,060h,000h	; b668  `00.00`.
	defb 000h,000h,070h,0bah,01ch,000h,000h,000h	; b670  ..p.....
	defb 000h,000h,000h,000h,000h,06ch,06ch,000h	; b678  .....ll.
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh	; b680  ........
	defb 080h,0c0h,0e0h,0f0h,0f8h,03ch,00eh,003h	; b688  .....<..
	defb 0ffh,03fh,00fh,003h,000h,000h,000h,000h	; b690  .?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,03fh,00fh,003h	; b698  .....?..
	defb 001h,003h,007h,00fh,01fh,03ch,070h,0c0h	; b6a0  .....<p.
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh	; b6a8  .....?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h	; b6b0  ........
	defb 0ffh,0fch,0f0h,0c0h,000h,000h,000h,000h	; b6b8  ........
	defb 000h,000h,000h,000h,003h,00fh,03fh,0ffh	; b6c0  ......?.
	defb 003h,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c8  ..?.....
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; b6d0  ........
	defb 003h,00eh,03ch,0f8h,0f0h,0e0h,0c0h,080h	; b6d8  ..<.....
	defb 0c0h,0f0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e0  ........
	defb 000h,000h,000h,000h,0c0h,0f0h,0fch,0ffh	; b6e8  ........
	defb 0c0h,070h,03ch,01fh,00fh,007h,003h,001h	; b6f0  .p<.....
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; b6f8  ..?.....
	defb 007h,01fh,03fh,070h,060h,0c3h,0c7h,089h	; b700  ..?p`...
	defb 0c0h,0f8h,0ffh,07fh,03fh,0afh,0e7h,0c7h	; b708  ....?...
	defb 080h,041h,043h,022h,01eh,00fh,00fh,018h	; b710  .AC"....
	defb 083h,083h,003h,003h,001h,0ffh,0ffh,001h	; b718  ........
	defb 020h,0c0h,0c0h,080h,080h,080h,080h,080h	; b720   .......
	defb 01eh,07fh,0ffh,08fh,007h,007h,00fh,00fh	; b728  ........
	defb 0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h	; b730  ........
	defb 07fh,0ffh,09fh,00fh,00fh,03fh,05fh,00fh	; b738  .....?_.
	defb 008h,0f3h,0cfh,09ch,0bch,038h,078h,07ah	; b740  .....8xz
	defb 0c0h,0f0h,0f8h,0f8h,07ch,03ch,03ch,038h	; b748  ....|<<8
	defb 07ah,07ah,07ah,07bh,07ah,07ah,07bh,072h	; b750  zzz{zz{r
	defb 030h,060h,0f0h,0feh,07ch,03ch,0fch,03ch	; b758  0`..|<.<
	defb 000h,000h,000h,000h,001h,003h,007h,00fh	; b760  ........
	defb 01ch,03fh,07fh,0dfh,0c1h,0c1h,0c3h,0cfh	; b768  .?......
	defb 00fh,01fh,03bh,03bh,07bh,073h,0f3h,0f3h	; b770  ....{s..
	defb 0dfh,0ffh,0c8h,0c8h,0c8h,0c8h,0ceh,0c9h	; b778  ........
	defb 000h,0c0h,0fch,0f8h,0e0h,0c0h,000h,0c0h	; b780  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b788  ........
	defb 0f8h,0fch,0feh,03eh,00fh,007h,00fh,0f3h	; b790  ...>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b798  ........
	defb 030h,03ch,07fh,0ffh,0c7h,0e1h,060h,000h	; b7a0  0<....`.
	defb 000h,000h,080h,0e3h,0fch,0f0h,040h,000h	; b7a8  ......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7b8  ........
	defb 0f0h,0f0h,0f0h,0f2h,0fch,078h,030h,000h	; b7c0  .....x0.
	defb 00eh,00eh,01fh,07fh,0e1h,080h,0e0h,060h	; b7c8  .......`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7d8  ........
	defb 073h,0e2h,0c2h,0feh,0ffh,03fh,00ch,000h	; b7e0  s....?..
	defb 0fch,03ch,03ch,03ch,0fch,000h,000h,000h	; b7e8  .<<<....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b7f8  ........
	defb 0fbh,07bh,07fh,03eh,01fh,00fh,003h,000h	; b800  .{.>....
	defb 0c8h,088h,009h,00eh,008h,0c8h,0f9h,07eh	; b808  .......~
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b818  ........
	defb 003h,002h,0f6h,00ch,008h,030h,0c0h,000h	; b820  .....0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b828  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b830  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b838  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b840  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b848  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b850  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b858  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b860  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b870  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b878  ........
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h	; b880  ........
	defb 0fch,0feh,0ffh,0ffh,00fh,00fh,00fh,00fh	; b888  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; b890  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b898  ........
	defb 003h,003h,003h,003h,000h,000h,003h,007h	; b8a0  ........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh	; b8a8  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,007h,003h	; b8b0  ........
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh	; b8b8  ........
	defb 0f0h,0f8h,0fch,0fch,0fch,0fch,0fch,0fch	; b8c0  ........
	defb 03fh,03fh,03fh,03fh,03ch,03ch,03ch,03ch	; b8c8  ????<<<<
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; b8d0  ........
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; b8d8  <<<<<<<<
	defb 0ffh,0ffh,0ffh,0ffh,03ch,03ch,03ch,03ch	; b8e0  ....<<<<
	defb 0f0h,0f8h,0fch,0fch,03ch,03ch,03ch,03ch	; b8e8  ....<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; b8f0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; b8f8  <<<<<<<<
	defb 00fh,01fh,03fh,03fh,03ch,03ch,03ch,03ch	; b900  ..??<<<<
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; b908  ........
	defb 03ch,03ch,03ch,03ch,03fh,03fh,01fh,00fh	; b910  <<<<??..
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; b918  ........
	defb 0c0h,0c1h,0c3h,0c3h,003h,003h,003h,003h	; b920  ........
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h	; b928  ........
	defb 003h,003h,003h,003h,0c3h,0c3h,0c1h,0c0h	; b930  ........
	defb 0c0h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh	; b938  ........
	defb 0fch,0feh,0ffh,0ffh,00fh,00fh,00fh,00fh	; b940  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b948  ........
	defb 00fh,00fh,00fh,00fh,0ffh,0ffh,0feh,0fch	; b950  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b958  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b960  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b968  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b970  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b978  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b980  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b988  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b990  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b998  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba78  ........

; ----------------------------------------------------------------------
; DATOS BANDA: 11 dibujos de 16 x 16 de la fila del pie
;   0xba80..0xc000  (1408 bytes)
DATA_BANDA:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; ba80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; ba88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; ba90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; ba98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; baa0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0ffh,0eeh	; baa8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bab0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bab8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bac0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bac8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bad0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bad8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bae0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bae8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; baf0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; baf8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bb00  ........
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0dch,0eeh,0eeh	; bb08  ........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; bb10  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb18  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb20  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb28  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb30  ........
	defb 0eeh,0dch,0ffh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb38  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb40  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb48  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb50  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb58  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb60  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb68  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb70  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb78  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb80  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb88  ........
	defb 0edh,0dch,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; bb90  ........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; bb98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; bba0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; bba8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; bbb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0ffh,0ffh	; bbb8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0ffh,0eeh	; bbc0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbc8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbd0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbd8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbe0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbe8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbf0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bbf8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bc00  ........
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0dch,0eeh,0eeh	; bc08  ........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; bc10  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc18  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc20  ........
	defb 0ffh,0ech,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc28  ........
	defb 0eeh,0dch,0ffh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc30  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc38  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc40  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc48  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc50  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc58  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc60  ........
	defb 0eeh,0dch,0feh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc68  ........
	defb 0edh,0dch,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; bc70  ........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; bc78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0edh,0ffh,0ffh	; bc80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0edh,0ffh,0ffh	; bc88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0edh,0ffh,0ffh	; bc90  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0ech,0ffh,0eeh	; bc98  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bca0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bca8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bcb0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bcb8  ........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0feh,0eeh	; bcc0  ........
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0dch,0eeh,0eeh	; bcc8  ........
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; bcd0  ........
	defb 0eeh,0dch,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; bcd8  ........
	defb 0eeh,0dch,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; bce0  ........
	defb 0ddh,0dbh,0eeh,0ddh,0ddh,0ddh,0ddh,0ddh	; bce8  ........
	defb 0ddh,0cbh,0edh,0ddh,0ddh,0ddh,0ddh,0ddh	; bcf0  ........
	defb 0ddh,0cbh,0edh,0ddh,0ddh,0ddh,0ddh,0ddh	; bcf8  ........
	defb 0ddh,0cbh,0edh,0ddh,0ddh,0ddh,0ddh,0ddh	; bd00  ........
	defb 0ddh,0cbh,0edh,0ddh,0ddh,0ddh,0ddh,0ddh	; bd08  ........
	defb 0dch,0cbh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; bd10  ........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bd18  ........
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0cbh,0ddh,0ddh	; bd20  ........
	defb 0cch,0cch,0cch,0cch,0cch,0c0h,0ddh,0cch	; bd28  ........
	defb 0cch,0cch,0cch,0cch,0cch,0b0h,0dch,0cch	; bd30  ........
	defb 0cch,0cch,0cch,0cch,0cch,0b0h,0dch,0cch	; bd38  ........
	defb 0cch,0cch,0cch,0cch,0cch,0b0h,0dch,0cch	; bd40  ........
	defb 0cch,0cch,0cch,0cch,0cbh,0b0h,0cch,0cch	; bd48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd50  ........
	defb 0cch,0b0h,0cch,0cch,0cch,0cch,0cch,0cch	; bd58  ........
	defb 0bbh,0b0h,0cch,0bbh,0bbh,0bbh,0bbh,0bbh	; bd60  ........
	defb 0bbh,000h,0cbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bd68  ........
	defb 0b0h,000h,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bd70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd78  ........
	defb 0bbh,0bbh,0bbh,0bbh,0d8h,080h,0d8h,080h	; bd80  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bd88  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bd90  ........
	defb 000h,000h,0b0h,000h,0d8h,080h,0d8h,080h	; bd98  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bda0  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bda8  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bdb0  ........
	defb 000h,000h,000h,000h,0d8h,080h,0d8h,080h	; bdb8  ........
	defb 000h,000h,000h,000h,0bbh,0b0h,0bbh,0bbh	; bdc0  ........
	defb 000h,000h,000h,000h,000h,000h,0b0h,000h	; bdc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bde0  ........
	defb 000h,000h,000h,000h,000h,000h,0b0h,000h	; bde8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdf8  ........
	defb 0d8h,080h,0d8h,080h,0bbh,0b0h,0bbh,0bbh	; be00  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,0b0h,000h	; be08  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be10  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be18  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be20  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be28  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be30  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be38  ........
	defb 0d8h,080h,0d8h,080h,0b0h,000h,000h,000h	; be40  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be48  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be50  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be58  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be60  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be68  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be70  ........
	defb 0d8h,080h,0d8h,080h,000h,000h,000h,000h	; be78  ........
	defb 022h,022h,022h,022h,022h,022h,02ch,022h	; be80  """""","
	defb 022h,022h,0e2h,022h,022h,022h,022h,022h	; be88  ""."""""
	defb 0f2h,022h,022h,022h,022h,022h,022h,022h	; be90  ."""""""
	defb 022h,022h,022h,022h,022h,022h,0e2h,022h	; be98  """"""."
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bea0  """"""""
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bea8  """"""""
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; beb0  """"""""
	defb 022h,022h,02eh,022h,0d2h,022h,0f2h,022h	; beb8  ""."."."
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bec0  """"""""
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bec8  """"""""
	defb 02dh,022h,022h,022h,022h,022h,022h,022h	; bed0  -"""""""
	defb 022h,022h,022h,022h,022h,0e2h,022h,022h	; bed8  """"".""
	defb 022h,022h,022h,02ch,022h,022h,022h,022h	; bee0  """,""""
	defb 022h,022h,02dh,022h,022h,022h,02bh,022h	; bee8  ""-"""+"
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bef0  """"""""
	defb 022h,022h,022h,022h,022h,022h,022h,022h	; bef8  """"""""
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf00  ffffffff
	defb 066h,066h,066h,068h,066h,066h,066h,066h	; bf08  fffhffff
	defb 056h,066h,066h,066h,066h,066h,066h,066h	; bf10  Vfffffff
	defb 066h,066h,066h,066h,066h,046h,066h,066h	; bf18  fffffFff
	defb 066h,066h,026h,066h,066h,066h,066h,066h	; bf20  ff&fffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf28  ffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf30  ffffffff
	defb 066h,066h,066h,066h,076h,066h,066h,036h	; bf38  ffffvff6
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf40  ffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf48  ffffffff
	defb 066h,062h,066h,066h,065h,066h,066h,066h	; bf50  fbffefff
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf58  ffffffff
	defb 066h,066h,066h,063h,066h,066h,064h,066h	; bf60  fffcffdf
	defb 067h,066h,066h,066h,066h,066h,066h,066h	; bf68  gfffffff
	defb 066h,066h,066h,066h,066h,068h,066h,066h	; bf70  fffffhff
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; bf78  ffffffff
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff8  ........
