; ==========================================================================
; MALAYA NO HIHOU - Pony Canyon (1988) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 0
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l7880h:	equ 0x07880

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4000..0x4004  (4 bytes)
DATA_4000:
	defb 041h,042h,026h,040h	; 4000

; ======================================================================
; CODIGO 0x4004..0x42f1  (749 bytes)
; ======================================================================


L_4004:
	call pon_casa		;4004   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call muestra_pagina_0		;4007   ; muestra_pagina_0: Ensena la pagina 0
	ld a,009h		;400a
	ld d,080h		;400c
	call pon_registro		;400e   ; pon_registro: Registro A del VDP = D
	call reinicia_pistas		;4011   ; reinicia_pistas: Las 4 pistas a cero
	call borra_atributos		;4014   ; borra_atributos: Los 32 atributos con la plantilla de b0
	call sprites_a_vram		;4017   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	call suelta_interrupcion		;401a   ; suelta_interrupcion: Devuelve H.KEYI a como estaba
	call lee_c000_sin_uso		;401d   ; lee_c000_sin_uso: Copiaria la pagina 0 a 0xC000
	call 00156h		;4020   ; BIOS KILBUF - Clears keyboard buffer
	jp 0c003h		;4023
L_4026:
	ld sp,0e470h		;4026
	call cartucho_en_8000		;4029   ; cartucho_en_8000: Pone el slot del cartucho tambien en 0x8000
	call guarda_c000_sin_uso		;402c   ; guarda_c000_sin_uso: Copiaria 0xC000 a la pagina 0
	xor a			;402f
	ld (0f3dbh),a		;4030
	ld a,0ffh		;4033
	ld (0cca0h),a		;4035
	ld a,001h		;4038
	ld (0f3eah),a		;403a
	ld (0f3ebh),a		;403d
	ld a,005h		;4040
	call 0005fh		;4042   ; BIOS CHGMOD - Switches to given screen mode
	ld a,001h		;4045
	ld d,062h		;4047
	call pon_registro		;4049   ; pon_registro: Registro A del VDP = D
	ld a,009h		;404c
	ld d,000h		;404e
	call pon_registro		;4050   ; pon_registro: Registro A del VDP = D
	call borra_atributos		;4053   ; borra_atributos: Los 32 atributos con la plantilla de b0
	call reinicia_pistas		;4056   ; reinicia_pistas: Las 4 pistas a cero
	ld hl,0cd4eh		;4059
	ld b,003h		;405c
	xor a			;405e
	call L_4462		;405f
	xor a			;4062
	ld (0cd3ch),a		;4063
	ld (0cd44h),a		;4066
	ld (0cd46h),a		;4069
	call engancha_interrupcion		;406c   ; engancha_interrupcion: Guarda H.KEYI
	call pon_casa		;406f   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call muestra_pagina_0		;4072   ; muestra_pagina_0: Ensena la pagina 0
	call 0815ch		;4075
	call copia_paletas_de_zona		;4078   ; copia_paletas_de_zona: Copia la paleta de cada zona
L_407B:
	ld sp,0e470h		;407b
	call L_425F		;407e
L_4081:
	call copia_sonido		;4081   ; copia_sonido: Copia las canciones
	call calla_todo		;4084   ; calla_todo: Cancion 0 y efecto 0
	ld a,002h		;4087
	ld c,000h		;4089
	ld b,004h		;408b
	call colores_sprites		;408d   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	call borra_d258		;4090   ; borra_d258: Los 3 bytes de 0xD258 a 0
	call paleta_negra		;4093   ; paleta_negra: Los 16 colores a negro
	call borra_pantalla		;4096   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	call L_4244		;4099
	call pon_casa		;409c   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 08443h		;409f
	call sin_sprites		;40a2   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call 081dch		;40a5
	call pinta_titulo		;40a8   ; pinta_titulo: Pinta el rotulo del titulo
	ld de,00c0ah		;40ab
	ld l,044h		;40ae
	call mensaje		;40b0   ; mensaje: Escribe el mensaje L en DE
	ld de,00312h		;40b3
	ld l,045h		;40b6
	call mensaje		;40b8   ; mensaje: Escribe el mensaje L en DE
	xor a			;40bb
	ld (0cc9fh),a		;40bc
	call paleta_de_zona		;40bf   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call desaparece		;40c2   ; desaparece: Fundido a negro
	xor a			;40c5
	ld (0cd1ah),a		;40c6
	ld c,003h		;40c9
	ld de,00b0ah		;40cb
	ld iy,044a1h		;40ce
	call menu_con_salida		;40d2   ; menu_con_salida: Menu
	call pon_casa		;40d5   ; pon_casa: Banco 1, el de las rutinas de los objetos
	or a			;40d8
	jr z,L_40EF		;40d9
	cp 002h		;40db
	jr z,L_40FC		;40dd
	ld a,(0cd18h)		;40df
	or a			;40e2
	jr z,L_40EF		;40e3
	call 081a5h		;40e5
	ld a,0ffh		;40e8
	ld (0cd1ah),a		;40ea
	jr L_4119		;40ed
L_40EF:
	call 08167h		;40ef
	call copia_paletas_de_zona		;40f2   ; copia_paletas_de_zona: Copia la paleta de cada zona
	ld a,001h		;40f5
	call L_42D8		;40f7
	jr L_4119		;40fa
L_40FC:
	call L_7E25		;40fc
	jp c,L_4081		;40ff
	call 08167h		;4102
	call L_7D3F		;4105
	ld a,(0cd38h)		;4108
	call L_42D8		;410b
	ld a,(0cd28h)		;410e
	or a			;4111
	jr z,L_4119		;4112
	ld a,003h		;4114
	ld (0cd29h),a		;4116
L_4119:
	call 0aaf1h		;4119
	call aparece		;411c   ; aparece: Fundido de negro a la paleta
	call L_4244		;411f
	call pinta_marcador		;4122   ; pinta_marcador: Pinta las casillas del marcador
	call L_7FB0		;4125
	call L_7763		;4128
	call pon_casa		;412b   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_76DE		;412e
	ld a,(0cd1ah)		;4131
	or a			;4134
	call z,081e4h		;4135
	call calla_todo		;4138   ; calla_todo: Cancion 0 y efecto 0
	ld a,001h		;413b
	ld (0cc9fh),a		;413d
L_4140:
	ld sp,0e470h		;4140
	ld hl,(0cd1bh)		;4143
	ld (0cc8eh),hl		;4146
	ld a,(0cd1dh)		;4149
	ld (0cd38h),a		;414c
	call calla_todo		;414f   ; calla_todo: Cancion 0 y efecto 0
	call paleta_negra		;4152   ; paleta_negra: Los 16 colores a negro
	call pon_casa		;4155   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0aafch		;4158
	call 08443h		;415b
	call L_7878		;415e
	call sin_sprites		;4161   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_zona_juego		;4164   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	call pon_casa		;4167   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_7351		;416a
	call 081aeh		;416d
	call 080bch		;4170
	call 08115h		;4173
	call L_7525		;4176
	call 08133h		;4179
	call 0a2fch		;417c
	call 0a307h		;417f
	call L_440B		;4182
	call paleta_de_zona_ya		;4185   ; paleta_de_zona_ya: La paleta de la zona sin fundido
	ld b,064h		;4188
	call espera_cuadros		;418a   ; espera_cuadros: Espera B cuadros
	ld hl,0ffdfh		;418d
	ld (0cca1h),hl		;4190
	call paleta_negra		;4193   ; paleta_negra: Los 16 colores a negro
	ld a,001h		;4196
	or a			;4198
	ld b,03ch		;4199
	call nz,espera_cuadros		;419b   ; espera_cuadros: Espera B cuadros
	call entra_en_pantalla		;419e   ; entra_en_pantalla: Monta la pantalla de 0xCC8E
	call pon_casa		;41a1   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld hl,05020h		;41a4
	ld (0cca1h),hl		;41a7
	ld a,001h		;41aa
	ld (0ccadh),a		;41ac
	call L_6AB5		;41af
	xor a			;41b2
	ld (0cd7ch),a		;41b3
	ld (0cc82h),sp		;41b6
L_41BA:
	xor a			;41ba
	ld (0ccbbh),a		;41bb
	ld (0cd15h),a		;41be
	ld (0cd12h),a		;41c1
	ld (0cd65h),a		;41c4
	call pon_casa		;41c7   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call sigue_fundido		;41ca   ; sigue_fundido: Un paso del fundido de entrada
	call esconde_sprites		;41cd   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call 08424h		;41d0
	call 08307h		;41d3
	call L_6BB8		;41d6
	call L_6A78		;41d9
	call L_7367		;41dc
	call L_7446		;41df
	call 08386h		;41e2
	call L_70B4		;41e5
	call L_7119		;41e8
	call mueve_objetos		;41eb   ; mueve_objetos: Cada cuadro
	call pon_casa		;41ee   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_6AD5		;41f1
	call 080eeh		;41f4
	call 08000h		;41f7
	ld a,(0ccd3h)		;41fa
	or a			;41fd
	call z,L_6B0C		;41fe
	call alterna_sprites_quinto		;4201   ; alterna_sprites_quinto: Si S#0 dice quinto sprite en una linea
	call sprites_a_vram		;4204   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld a,(0cd12h)		;4207
	or a			;420a
	call nz,paleta_16		;420b   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ld a,(0cceeh)		;420e
	or a			;4211
	call nz,sale_de_la_pantalla		;4212   ; sale_de_la_pantalla: El protagonista toca un borde
	ld a,001h		;4215
	or a			;4217
	call z,L_79ED		;4218
	jp c,L_4004		;421b
	call 0bee3h		;421e
	jp L_41BA		;4221
L_4224:
	push hl			;4224
	or a			;4225   ; sin acarreo
	sbc hl,de		;4226   ; HL - DE
	pop hl			;4228
	ret			;4229
L_422A:
	sla d		;422a
	sla d		;422c
	sla d		;422e
L_4230:
	sla e		;4230
	sla e		;4232
	sla e		;4234
	ret			;4236
L_4237:
	sla h		;4237
	sla h		;4239
	sla h		;423b
	sla l		;423d
	sla l		;423f
	sla l		;4241
	ret			;4243
L_4244:
	ld l,040h		;4244
	ld de,00018h		;4246
	call mensaje		;4249   ; mensaje: Escribe el mensaje L en DE
	ld de,00019h		;424c
	call mensaje		;424f   ; mensaje: Escribe el mensaje L en DE
	ld de,01218h		;4252
	call mensaje		;4255   ; mensaje: Escribe el mensaje L en DE
	ld de,01219h		;4258
	call mensaje		;425b   ; mensaje: Escribe el mensaje L en DE
	ret			;425e
L_425F:
	ld a,001h		;425f
	or a			;4261
	call nz,copia_bancos_4_5_a_vram		;4262   ; copia_bancos_4_5_a_vram: Copia los bancos 4 y 5 enteros a la VRAM alta
	ld a,005h		;4265
	call pon_banco		;4267   ; banco 5 en 0x8000
	xor a			;426a
	ld (0cd1fh),a		;426b
	ld hl,09800h		;426e
	ld de,0db4bh		;4271
	ld bc,00800h		;4274
	ldir		;4277
	ld hl,0e34bh		;4279
	ld b,006h		;427c
L_427E:
	push bc			;427e
	ld a,00ah		;427f
	ld b,010h		;4281
	call L_4462		;4283
	ld a,041h		;4286
	ld b,010h		;4288
	call L_4462		;428a
	pop bc			;428d
	djnz L_427E		;428e
	ld a,004h		;4290
	call pon_banco		;4292   ; banco 4 en 0x8000
	ld de,0d74bh		;4295
	ld hl,08580h		;4298
	ld bc,00300h		;429b
	ldir		;429e
	ld hl,08b40h		;42a0
	ld bc,000c0h		;42a3
	ldir		;42a6
	ld hl,08c40h		;42a8
	ld bc,00040h		;42ab
	ldir		;42ae
	call L_78D4		;42b0
	call pon_casa		;42b3   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld a,000h		;42b6
	ld c,010h		;42b8
	ld b,002h		;42ba
	call colores_sprites		;42bc   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	ld a,010h		;42bf
	ld c,014h		;42c1
	ld b,003h		;42c3
	call carga_patrones		;42c5   ; carga_patrones: B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM
	ld a,014h		;42c8
	ld c,028h		;42ca
	ld b,002h		;42cc
	call carga_patrones		;42ce   ; carga_patrones: B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM
	call carga_patrones_espejo		;42d1   ; carga_patrones_espejo: Como carga_patrones, volteados de izquierda a derecha
	call pinta_marcador		;42d4   ; pinta_marcador: Pinta las casillas del marcador
	ret			;42d7
L_42D8:
	cp 006h		;42d8
	jr c,L_42DE		;42da
	ld a,001h		;42dc
L_42DE:
	ld (0cd1dh),a		;42de
	add a,a			;42e1
	ld e,a			;42e2   ; DE = A
	ld d,000h		;42e3
	ld hl,042f1h		;42e5
	add hl,de			;42e8
	ld e,(hl)			;42e9   ; DE = la palabra de (HL)
	inc hl			;42ea
	ld d,(hl)			;42eb
	ld (0cd1bh),de		;42ec
	ret			;42f0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x42f1..0x42fd  (12 bytes)
DATA_42F1:
	defb 043h,0ach,043h,0ach,022h,0b0h,098h,0b4h,090h,0b9h,065h,0bch	; 42f1  C.C.".....e.

; ======================================================================
; CODIGO 0x42fd..0x4408  (267 bytes)
; ======================================================================


L_42FD:
	call aparece		;42fd   ; aparece: Fundido de negro a la paleta
	call sin_sprites		;4300   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_zona_juego		;4303   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	ld de,00904h		;4306
	call L_4444		;4309
	ld l,03dh		;430c
	call mensaje		;430e   ; mensaje: Escribe el mensaje L en DE
	ld hl,0cd38h		;4311
	inc (hl)			;4314
	ld a,(0cd38h)		;4315
	call L_42D8		;4318
	call L_7F96		;431b
	ld de,00a09h		;431e
	ld l,03ch		;4321
	call mensaje		;4323   ; mensaje: Escribe el mensaje L en DE
	call L_7D61		;4326
	ld e,00bh		;4329
	call L_7F55		;432b
	call desaparece		;432e   ; desaparece: Fundido a negro
	ld de,08068h		;4331
	call L_434E		;4334
	call aparece		;4337   ; aparece: Fundido de negro a la paleta
	call L_4244		;433a
	call pinta_marcador		;433d   ; pinta_marcador: Pinta las casillas del marcador
	ld b,078h		;4340
	call espera_cuadros		;4342   ; espera_cuadros: Espera B cuadros
	call pon_casa		;4345   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0aaf1h		;4348
	jp L_4140		;434b
L_434E:
	call espera_cuadro		;434e   ; espera_cuadro: Espera a la siguiente interrupcion
	call tamano_8		;4351   ; tamano_8: Ordenes de 8 x 8
	ld hl,0cd61h		;4354
	inc (hl)			;4357
	bit 3,(hl)		;4358
	ld h,008h		;435a
	jr z,L_4360		;435c
	ld h,010h		;435e
L_4360:
	ld l,0d8h		;4360
	call copia_hmmm		;4362   ; copia_hmmm: HMMM
	call L_79E3		;4365
	or a			;4368
	ret nz			;4369
	jr L_434E		;436a
L_436C:
	call pon_casa		;436c   ; pon_casa: Banco 1, el de las rutinas de los objetos
	xor a			;436f
	ld (0cd78h),a		;4370
	ld (0cd28h),a		;4373
	ld a,002h		;4376
	ld (0cd29h),a		;4378
	xor a			;437b
	ld (0cd25h),a		;437c
	ld hl,0cd24h		;437f
	ld a,(hl)			;4382
	or a			;4383
	jr z,L_4388		;4384
	ld (hl),001h		;4386
L_4388:
	call L_722B		;4388
	ld hl,0ccbch		;438b
	dec (hl)			;438e
	jp m,L_439B		;438f
	ld a,(0ccd2h)		;4392
	ld (0ccd3h),a		;4395
	jp L_4140		;4398
L_439B:
	ld a,008h		;439b
	call pon_cancion		;439d   ; pon_cancion: Cancion A
	call esconde_sprites		;43a0   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call L_6C57		;43a3
	call sprites_a_vram		;43a6   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld hl,04408h		;43a9
	call nibbles_a_colores		;43ac   ; nibbles_a_colores: 6 nibbles de HL a 0xD020
	ld de,07420h		;43af
	ld b,010h		;43b2
	ld a,00ah		;43b4
	call rellena_vram		;43b6   ; rellena_vram: Escribe B veces A en la VRAM DE
	ld de,07440h		;43b9
	ld b,010h		;43bc
	ld a,00ah		;43be
	call rellena_vram		;43c0   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;43c3
	xor a			;43c4
	ld (0cd04h),a		;43c5
	ld b,003h		;43c8
L_43CA:
	push bc			;43ca
	ld hl,0cd04h		;43cb
	inc (hl)			;43ce
	call paleta_menos_10_11		;43cf   ; paleta_menos_10_11: Los 16 colores oscurecidos menos el 10 y el 11
	ld b,005h		;43d2
	call espera_o_tecla		;43d4   ; espera_o_tecla: Espera B cuadros
	pop bc			;43d7
	djnz L_43CA		;43d8
	ld c,00bh		;43da
	ld de,00705h		;43dc
	ld l,047h		;43df
	call mensaje_color		;43e1   ; mensaje_color: El mensaje L en DE con el color C
	jr c,L_43FA		;43e4
	ld b,0f0h		;43e6
	call espera_o_tecla		;43e8   ; espera_o_tecla: Espera B cuadros
	jr c,L_43FA		;43eb
	ld b,0b4h		;43ed
	call espera_o_tecla		;43ef   ; espera_o_tecla: Espera B cuadros
	jr c,L_43FA		;43f2
	call 082a0h		;43f4
	call aparece_desde		;43f7   ; aparece_desde: Fundido desde la oscuridad de 0xCD04
L_43FA:
	ld a,000h		;43fa
	call pon_cancion		;43fc   ; pon_cancion: Cancion A
	call esconde_sprites		;43ff   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call sprites_a_vram		;4402   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	jp L_407B		;4405

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4408..0x440b  (3 bytes)
DATA_4408:
	defb 014h,047h,077h	; 4408

; ======================================================================
; CODIGO 0x440b..0x44a1  (150 bytes)
; ======================================================================


L_440B:
	ld de,00c04h		;440b
	call L_4444		;440e
	call pon_casa		;4411   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 08133h		;4414
	ld hl,06034h		;4417
	ld (0cca1h),hl		;441a
	ld a,001h		;441d
	ld (0ccadh),a		;441f
	xor a			;4422
	ld (0ccbdh),a		;4423
	ld (0ccb8h),a		;4426
	call esconde_sprites		;4429   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call L_6C57		;442c
	call sprites_a_vram		;442f   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld de,00f08h		;4432
	ld l,03fh		;4435
	call mensaje		;4437   ; mensaje: Escribe el mensaje L en DE
	ld a,(0ccbch)		;443a
	ld de,08040h		;443d
	call pinta_numero_2		;4440   ; pinta_numero_2: A
	ret			;4443
L_4444:
	push de			;4444
	ld l,03eh		;4445
	call mensaje		;4447   ; mensaje: Escribe el mensaje L en DE
	pop de			;444a
	push de			;444b
	ld a,d			;444c
	add a,005h		;444d
	rlca			;444f
	rlca			;4450
	rlca			;4451
	ld d,a			;4452
	call L_4230		;4453
	ld a,(0cd38h)		;4456
	call pinta_numero_2		;4459   ; pinta_numero_2: A
	pop de			;445c
	ld a,d			;445d
	add a,008h		;445e
	ld d,a			;4460
	ret			;4461
L_4462:
	ld (hl),a			;4462
	inc hl			;4463
	djnz L_4462		;4464
	ret			;4466
L_4467:
	push de			;4467
	ld d,a			;4468
L_4469:
	ld (hl),d			;4469
	inc hl			;446a
	dec bc			;446b
	ld a,b			;446c   ; BC = 0?
	or c			;446d
	jr nz,L_4469		;446e
	pop de			;4470
	ret			;4471

; ----------------------------------------------------------------------
; ===== Arranque de la musica: copia las tablas de sonido a la RAM =====
; ----------------------------------------------------------------------
copia_sonido:		; Copia las canciones (b5:8780, 0x880 bytes) a 0xC000 y los efectos (b7:9F00, 0x400) a 0xC880
	ld a,005h		;4472
	call pon_banco		;4474   ; banco 5
	di			;4477
	ld hl,08780h		;4478   ; b5:8780 -> 0xC000: las canciones y sus pistas
	ld de,0c000h		;447b
	ld bc,00880h		;447e
	ldir		;4481
	ld a,007h		;4483
	call pon_banco		;4485   ; banco 7
	di			;4488
	ld hl,09f00h		;4489   ; b7:9F00 -> 0xC880: los efectos
	ld de,0c880h		;448c
	ld bc,00400h		;448f
	ldir		;4492
	call calla_todo		;4494   ; calla_todo: Cancion 0 y efecto 0
	ret			;4497
calla_todo:		; Cancion 0 y efecto 0: silencio
	xor a			;4498
	call pon_cancion		;4499   ; pon_cancion: Cancion A
	xor a			;449c
	call efecto		;449d   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;44a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x44a1..0x44a7  (6 bytes)
DATA_44A1:
	defb 000h,000h,000h,002h,000h,004h	; 44a1

; ======================================================================
; CODIGO 0x44a7..0x453e  (151 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Cuadros: la interrupcion y las esperas =====
; ----------------------------------------------------------------------
pon_reloj_a_0:		; 0xCC9D (cuadros desde...) a 0
	xor a			;44a7
	ld (0cc9dh),a		;44a8
	ret			;44ab
espera_reloj:		; Espera a que 0xCC9D llegue a C cuadros
	ei			;44ac
	ld a,(0cc9dh)		;44ad
	cp c			;44b0
	jr c,espera_reloj		;44b1
	ret			;44b3
espera_cuadro:		; Espera a la siguiente interrupcion (0xCC9C lo pone a 1)
	ei			;44b4
	push af			;44b5
	xor a			;44b6
	ld (0cc9ch),a		;44b7
L_44BA:
	ld a,(0cc9ch)		;44ba
	or a			;44bd
	jr z,L_44BA		;44be
	pop af			;44c0
	ret			;44c1
espera_cuadros:		; Espera B cuadros
	call espera_cuadro		;44c2   ; espera_cuadro: Espera a la siguiente interrupcion
	djnz espera_cuadros		;44c5
	ret			;44c7
espera_o_tecla:		; Espera B cuadros; CF si se pulsa algo antes (b0:79E3)
	ei			;44c8
L_44C9:
	push bc			;44c9
	call L_79E3		;44ca
	pop bc			;44cd
	scf			;44ce
	ret nz			;44cf
	call espera_cuadro		;44d0   ; espera_cuadro: Espera a la siguiente interrupcion
	djnz L_44C9		;44d3
	or a			;44d5
	ret			;44d6
engancha_interrupcion:		; Guarda H.KEYI (0xFD9A) en 0xCC91 y pone `jp 44FE`
	di			;44d7
	ld hl,0fd9ah		;44d8
	ld de,0cc91h		;44db
	ld bc,00005h		;44de
	ldir		;44e1
	ld a,0c3h		;44e3
	ld (0fd9ah),a		;44e5
	ld hl,interrupcion		;44e8
	ld (0fd9bh),hl		;44eb
	ei			;44ee
	ret			;44ef
suelta_interrupcion:		; Devuelve H.KEYI a como estaba
	di			;44f0
	ld hl,0cc91h		;44f1
	ld de,0fd9ah		;44f4
	ld bc,00005h		;44f7
	ldir		;44fa
	ei			;44fc
	ret			;44fd
interrupcion:		; Cada cuadro: marca el cuadro, cuenta el reloj, toca el sonido y lee S#0
	di			;44fe
	ld a,001h		;44ff   ; el cuadro ha llegado (b0:44B4)
	ld (0cc9ch),a		;4501
	ld hl,0cc9dh		;4504   ; el reloj
	inc (hl)			;4507
	call toca_sonido		;4508   ; el motor de sonido
	call lee_estado_0		;450b   ; S#0 (borra el aviso del VDP) en 0xCC8D
	ld (0cc8dh),a		;450e
	ld a,(0cd3ch)		;4511   ; 0xCD3C: algo mas que hacer en cada cuadro (b0:7C72)
	or a			;4514
	ret z			;4515
	call L_7C72		;4516
	ret			;4519
guarda_c000_sin_uso:		; Copiaria 0xC000 a la pagina 0: `ld a,1 / or a / ret nz` sale siempre
	ld a,001h		;451a
	or a			;451c
	ret nz			;451d
	ld hl,0c000h		;451e
	ld de,00000h		;4521
	ld bc,01900h		;4524
	call copia_con_ram_en_0		;4527   ; copia_con_ram_en_0: ldir con la RAM en las paginas 0 y 3
	ret			;452a
lee_c000_sin_uso:		; Copiaria la pagina 0 a 0xC000: `ld a,1 / or a / ret nz` sale siempre
	ld a,001h		;452b
	or a			;452d
	ret nz			;452e
	ld hl,00000h		;452f
	ld de,0c000h		;4532
	ld bc,01900h		;4535
	call copia_con_ram_en_0		;4538   ; copia_con_ram_en_0: ldir con la RAM en las paginas 0 y 3
	ret			;453b
pon_banco:		; A = banco de 16 KB en 0x8000-0xBFFF (salta a b0:45A6)
	jr $+106		;453c

; ----------------------------------------------------------------------
; DATOS hueco: Ceros y restos sin uso entre pon_banco y su final
;   0x453e..0x45a6  (104 bytes)
DATA_hueco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 453e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 454e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 455e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0edh,079h,00dh,0fbh	; 456e  .............y..
	defb 021h,000h,080h,016h,040h,006h,000h,0edh,0b2h,015h,020h,0f9h,0e1h,0d1h,0c1h,0fbh	; 457e  !...@..... .....
	defb 0c9h,000h,007h,002h,003h,004h,005h,006h,000h,0f3h,021h,000h,000h,011h,000h,080h	; 458e  ..........!.....
	defb 001h,000h,040h,0cdh,0dch,045h,018h,0e4h	; 459e  ..@..E..

; ======================================================================
; CODIGO 0x45a6..0x4a42  (1180 bytes)
; ======================================================================


pon_banco_fin:		; Escribe el banco en el mapper (0x7000)
	ld (07000h),a		;45a6
	ei			;45a9
	ret			;45aa
cartucho_en_8000:		; Pone el slot del cartucho tambien en 0x8000 (ENASLT), con el subslot si esta expandido
	ld a,001h		;45ab
	or a			;45ad
	ret z			;45ae
	di			;45af
	call 00138h		;45b0   ; BIOS RSLREG - Reads the primary slot register
	and 00ch		;45b3   ; el slot primario de la pagina 1 (la del cartucho)
	rrca			;45b5
	rrca			;45b6
	ld c,a			;45b7
	ld b,000h		;45b8
	ld hl,0fcc1h		;45ba   ; EXPTBL: expandido?
	add hl,bc			;45bd
	bit 7,(hl)		;45be
	jr z,L_45CD		;45c0
	ld c,a			;45c2
	inc hl			;45c3   ; el subslot de SLTTBL
	inc hl			;45c4
	inc hl			;45c5
	inc hl			;45c6
	ld a,(hl)			;45c7
	and 00ch		;45c8
	or c			;45ca
	or 080h		;45cb   ; slot expandido: bit 7
L_45CD:
	ld hl,08000h		;45cd
	call 00024h		;45d0   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;45d3
pon_casa:		; Banco 1, el de las rutinas de los objetos
	push af			;45d4
	ld a,001h		;45d5
	call pon_banco		;45d7   ; banco 1 en 0x8000
	pop af			;45da
	ret			;45db
copia_con_ram_en_0:		; ldir con la RAM en las paginas 0 y 3 (sin uso: solo la llaman las de 451A/452B)
	call ram_en_pagina_0		;45dc   ; ram_en_pagina_0: Pone la RAM
	ldir		;45df
	call bios_en_pagina_0		;45e1   ; bios_en_pagina_0: Devuelve el slot 0 a la pagina 0
	ret			;45e4
ram_en_pagina_0:		; Pone la RAM (slot 3) en la pagina 0
	di			;45e5
	push bc			;45e6
	in a,(0a8h)		;45e7
	ld b,a			;45e9
	and 03fh		;45ea
	or 0c0h		;45ec
	out (0a8h),a		;45ee
	ld a,(0ffffh)		;45f0
	cpl			;45f3
	ld c,a			;45f4
	and 0fch		;45f5
	or 000h		;45f7
	ld (0ffffh),a		;45f9
	ld a,b			;45fc
	out (0a8h),a		;45fd
	ld a,c			;45ff
	and 0fch		;4600
	or 000h		;4602
	ld (0fcc8h),a		;4604
	in a,(0a8h)		;4607
	and 0fch		;4609
	or 003h		;460b
	out (0a8h),a		;460d
	pop bc			;460f
	ret			;4610
bios_en_pagina_0:		; Devuelve el slot 0 a la pagina 0
	di			;4611
	in a,(0a8h)		;4612
	and 0fch		;4614
	out (0a8h),a		;4616
	ret			;4618
copia_bancos_4_5_a_vram:		; Copia los bancos 4 y 5 enteros a la VRAM alta (0x10000 y 0x14000); el `ld a,1 / or a / call nz` de b0:425F la llama siempre
	ld de,00000h		;4619
	ld a,004h		;461c
	call L_4626		;461e
	ld de,04000h		;4621
	ld a,005h		;4624
L_4626:
	call pon_banco		;4626   ; banco 5 en 0x8000
	ld hl,08000h		;4629
	ld bc,04000h		;462c
	call escribe_vram_alta_bc		;462f   ; escribe_vram_alta_bc: Escribe BC bytes de HL en la VRAM alta DE
	ei			;4632
	ret			;4633

; ----------------------------------------------------------------------
; ===== El motor de sonido (desde la interrupcion) =====
; ----------------------------------------------------------------------
toca_sonido:		; Avanza las 4 pistas (0xCF20 + 15 * n) y sus 4 canales del PSG (0xCF5C + 18 * n); el 4o es el de los efectos
	ld ix,0cf20h		;4634
	ld iy,0cf5ch		;4638
	call avanza_pista		;463c   ; avanza_pista: La cuenta de la nota
	ld ix,0cf2fh		;463f
	ld iy,0cf6eh		;4643
	call avanza_pista		;4647   ; avanza_pista: La cuenta de la nota
	ld ix,0cf3eh		;464a
	ld iy,0cf80h		;464e
	call avanza_pista		;4652   ; avanza_pista: La cuenta de la nota
	ld ix,0cf4dh		;4655
	ld iy,0cf92h		;4659
	call avanza_pista		;465d   ; avanza_pista: La cuenta de la nota
	ld iy,0cf5ch		;4660   ; canal A
	call avanza_canal		;4664   ; avanza_canal: Envolventes de tono y volumen y la secuencia de ruido de un canal
	ld iy,0cf6eh		;4667   ; canal B
	call avanza_canal		;466b   ; avanza_canal: Envolventes de tono y volumen y la secuencia de ruido de un canal
	call canal_c_activo		;466e   ; canal C: el de la musica o el del efecto
	call avanza_canal		;4671   ; avanza_canal: Envolventes de tono y volumen y la secuencia de ruido de un canal
	call al_psg		;4674   ; al PSG
	ret			;4677
canal_c_activo:		; IY = el canal del efecto (0xCF92) si suena algo, si no el de la tercera pista (0xCF80)
	ld a,(0cf9eh)		;4678
	bit 7,a		;467b
	jr nz,L_468B		;467d
	ld a,(0cf92h)		;467f
	and 03fh		;4682
	ld iy,0cf80h		;4684
	cp 03fh		;4688   ; 0x3F en el mezclador: el efecto esta callado
	ret z			;468a
L_468B:
	ld iy,0cf92h		;468b
	ret			;468f
al_psg:		; Escribe los periodos (R0-R5), volumenes (R8-R10), ruido (R6) y mezclador (R7) del PSG
	ld iy,0cf5ch		;4690
	ld b,003h		;4694
	ld c,000h		;4696
L_4698:
	ld a,c			;4698
	cp 002h		;4699   ; el tercero: el de musica o el de efecto
	jr nz,L_46A0		;469b
	call canal_c_activo		;469d   ; canal_c_activo: IY = el canal del efecto
L_46A0:
	ld a,c			;46a0
	rlca			;46a1
	ld l,(iy+001h)		;46a2   ; periodo
	ld h,(iy+002h)		;46a5
	call psg_palabra		;46a8   ; psg_palabra: Registros A y A+1 del PSG = L y H
	ld d,(iy+007h)		;46ab   ; volumen
	ld a,(iy+000h)		;46ae   ; callado (0x3F): volumen 0
	cp 03fh		;46b1
	jr nz,L_46B7		;46b3
	ld d,000h		;46b5
L_46B7:
	ld a,c			;46b7
	add a,008h		;46b8
	call psg_registro		;46ba   ; psg_registro: Registro A del PSG = D
	inc c			;46bd
	ld de,00012h		;46be
	add iy,de		;46c1
	djnz L_4698		;46c3
	ld a,(0cfa4h)		;46c5   ; R6: el ruido
	ld d,a			;46c8
	ld a,006h		;46c9
	call psg_registro		;46cb   ; psg_registro: Registro A del PSG = D
	ld a,(0cf5ch)		;46ce   ; R7: los bits de tono y ruido de cada canal
	and 009h		;46d1
	ld c,a			;46d3
	ld a,(0cf6eh)		;46d4
	and 012h		;46d7
	or c			;46d9
	ld c,a			;46da
	call canal_c_activo		;46db   ; canal_c_activo: IY = el canal del efecto
	ld a,(iy+000h)		;46de
	and 024h		;46e1
	or c			;46e3
	or 080h		;46e4   ; bit 7: el puerto B del PSG de salida
	ld d,a			;46e6
	ld a,007h		;46e7
	call psg_registro		;46e9   ; psg_registro: Registro A del PSG = D
	ret			;46ec
psg_palabra:		; Registros A y A+1 del PSG = L y H (puertos 0xA0/0xA1)
	push bc			;46ed
	ld c,0a1h		;46ee
	out (0a0h),a		;46f0
	out (c),l		;46f2
	inc a			;46f4
	out (0a0h),a		;46f5
	out (c),h		;46f7
	pop bc			;46f9
	ret			;46fa
psg_registro:		; Registro A del PSG = D
	out (0a0h),a		;46fb
	ld a,d			;46fd
	out (0a1h),a		;46fe
	ret			;4700
avanza_pista:		; La cuenta de la nota (+1/+2) baja 16 cada cuadro; al acabar lee la siguiente de la pista (+3/+4)
	ld l,(ix+001h)		;4701
	ld h,(ix+002h)		;4704
	ld de,00010h		;4707
	or a			;470a   ; sin acarreo
	sbc hl,de		;470b   ; HL - DE
	ld (ix+001h),l		;470d
	ld (ix+002h),h		;4710
	or a			;4713   ; sin acarreo
	sbc hl,de		;4714   ; HL - DE
	jr z,L_471B		;4716
	jr c,L_471B		;4718
	ret			;471a
L_471B:
	ld l,(ix+003h)		;471b
	ld h,(ix+004h)		;471e
L_4721:
	ld a,(hl)			;4721   ; un byte de la pista: >= 0xEC es una orden
	inc hl			;4722
	cp 0ech		;4723
	jr nc,orden_de_pista		;4725
	push af			;4727
	call duracion_nota		;4728   ; la duracion de la nota
	ld (ix+001h),e		;472b
	ld (ix+002h),d		;472e
	ld (ix+003h),l		;4731
	ld (ix+004h),h		;4734
	pop af			;4737   ; la nota: 0x18 en adelante; lo de antes es silencio
	and 07fh		;4738
	sub 017h		;473a
	jr nc,L_473F		;473c
	xor a			;473e
L_473F:
	add a,a			;473f
	ld e,a			;4740   ; DE = A
	ld d,000h		;4741
	ld hl,04a68h		;4743   ; su periodo en la tabla de b0:4A68
	add hl,de			;4746
	ld e,(hl)			;4747   ; DE = la palabra de (HL)
	inc hl			;4748
	ld d,(hl)			;4749
	ld (iy+001h),e		;474a
	ld (iy+002h),d		;474d
	ld (iy+009h),e		;4750
	ld (iy+00ah),d		;4753
	ld l,(ix+005h)		;4756   ; el canal toma la envolvente de volumen de la pista (+5/+6)
	ld h,(ix+006h)		;4759
	ld (iy+003h),l		;475c
	ld (iy+004h),h		;475f
	ld l,(ix+007h)		;4762   ; y la de tono (+7/+8)
	ld h,(ix+008h)		;4765
	ld (iy+005h),l		;4768
	ld (iy+006h),h		;476b
	or a			;476e
	ld a,038h		;476f   ; sonando (tono) o callado (0x3F)
	jr nz,L_4775		;4771
	ld a,03fh		;4773
L_4775:
	ld (iy+000h),a		;4775
	ld (iy+00bh),001h		;4778
	ld (iy+008h),001h		;477c
	ret			;4780
orden_de_pista:		; Las ordenes de la pista (0xEC-0xFF)
	neg		;4781
	cp 014h		;4783   ; 0xEC: vuelve de la subrutina
	jp z,pista_vuelve		;4785   ; pista_vuelve: 0xEC
	dec a			;4788   ; 0xFF: subrutina
	jp z,pista_subrutina		;4789   ; pista_subrutina: 0xFF nn
	dec a			;478c   ; 0xFE: repite n veces
	jp z,pista_repite		;478d   ; pista_repite: 0xFE n nn
	dec a			;4790   ; 0xFD: envolvente de volumen
	jp z,pista_volumen		;4791   ; pista_volumen: 0xFD nn
	dec a			;4794   ; 0xFC: envolvente de tono
	jp z,pista_tono		;4795   ; pista_tono: 0xFC nn
	dec a			;4798   ; 0xFB: duracion por defecto
	jp z,pista_duracion		;4799   ; pista_duracion: 0xFB n
	dec a			;479c   ; 0xFA: tempo
	jp z,pista_tempo		;479d   ; pista_tempo: 0xFA n
	dec a			;47a0   ; 0xF9: secuencia de ruido nueva
	jp z,pista_ruido		;47a1   ; pista_ruido: 0xF9 nn
	dec a			;47a4   ; 0xF8: la secuencia de ruido otra vez
	jp z,pista_ruido_otra		;47a5   ; pista_ruido_otra: 0xF8
	dec a			;47a8   ; 0xF7: atenuacion
	jp z,pista_atenua		;47a9   ; pista_atenua: 0xF7 n
	dec a			;47ac   ; 0xF6: mas fuerte
	jp z,pista_mas_fuerte		;47ad   ; pista_mas_fuerte: 0xF6
	dec a			;47b0   ; 0xF5: mas flojo
	jp z,pista_mas_flojo		;47b1   ; pista_mas_flojo: 0xF5
	ld (iy+000h),03fh		;47b4   ; 0xED-0xF4: fin de la pista, callada
	ld (ix+001h),010h		;47b8
	ld (ix+002h),000h		;47bc
	ret			;47c0
pista_subrutina:		; 0xFF nn: salta a nn y guarda la vuelta (+0C/+0D, bit 7 de +0B); dentro de otra, se salta la orden
	bit 7,(ix+00bh)		;47c1
	jr nz,L_47D9		;47c5
	ld e,(hl)			;47c7   ; DE = la palabra de (HL)
	inc hl			;47c8
	ld d,(hl)			;47c9
	inc hl			;47ca
	ld (ix+00ch),l		;47cb
	ld (ix+00dh),h		;47ce
	set 7,(ix+00bh)		;47d1
	ex de,hl			;47d5
	jp L_4721		;47d6
L_47D9:
	inc hl			;47d9
	inc hl			;47da
	jp L_4721		;47db
pista_vuelve:		; 0xEC: vuelve de la subrutina
	bit 7,(ix+00bh)		;47de
	jr z,L_47EE		;47e2
	ld l,(ix+00ch)		;47e4
	ld h,(ix+00dh)		;47e7
	res 7,(ix+00bh)		;47ea
L_47EE:
	jp L_4721		;47ee
pista_repite:		; 0xFE n nn: vuelve a nn n veces (cuenta en +0E)
	ld a,(ix+00eh)		;47f1
	or a			;47f4
	jr z,L_4802		;47f5
	inc hl			;47f7
	dec (ix+00eh)		;47f8
	jr nz,L_4807		;47fb
	inc hl			;47fd
	inc hl			;47fe
	jp L_4721		;47ff
L_4802:
	ld a,(hl)			;4802
	inc hl			;4803
	ld (ix+00eh),a		;4804
L_4807:
	ld e,(hl)			;4807   ; DE = la palabra de (HL)
	inc hl			;4808
	ld d,(hl)			;4809
	ex de,hl			;480a
	jp L_4721		;480b
pista_duracion:		; 0xFB n: duracion de las notas que no la llevan
	ld a,(hl)			;480e
	inc hl			;480f
	ld (ix+009h),a		;4810
	ld (ix+00ah),000h		;4813
	jp L_4721		;4817
pista_volumen:		; 0xFD nn: envolvente de volumen
	ld e,(hl)			;481a   ; DE = la palabra de (HL)
	inc hl			;481b
	ld d,(hl)			;481c
	inc hl			;481d
	ld (ix+005h),e		;481e
	ld (ix+006h),d		;4821
	jp L_4721		;4824
pista_tono:		; 0xFC nn: envolvente de tono
	ld e,(hl)			;4827   ; DE = la palabra de (HL)
	inc hl			;4828
	ld d,(hl)			;4829
	inc hl			;482a
	ld (ix+007h),e		;482b
	ld (ix+008h),d		;482e
	jp L_4721		;4831
pista_tempo:		; 0xFA n: el tempo (multiplica las duraciones)
	ld a,(hl)			;4834
	inc hl			;4835
	ld (ix+000h),a		;4836
	jp L_4721		;4839
pista_ruido:		; 0xF9 nn: secuencia de ruido nueva y la empieza
	ld e,(hl)			;483c   ; DE = la palabra de (HL)
	inc hl			;483d
	ld d,(hl)			;483e
	inc hl			;483f
	ld (iy+00fh),e		;4840
	ld (iy+010h),d		;4843
	jr pista_ruido_otra		;4846
pista_ruido_otra:		; 0xF8: empieza otra vez la secuencia de ruido
	ld e,(iy+00fh)		;4848
	ld d,(iy+010h)		;484b
	ld (iy+00dh),e		;484e
	ld (iy+00eh),d		;4851
	set 7,(iy+00ch)		;4854
	jp L_4721		;4858
pista_atenua:		; 0xF7 n: atenuacion = 15 - n
	ld a,00fh		;485b
	sub (hl)			;485d
	ld (iy+011h),a		;485e
	inc hl			;4861
	jp L_4721		;4862
pista_mas_fuerte:		; 0xF6: atenuacion + 1 (hasta 15)
	ld a,(iy+011h)		;4865
	cp 00fh		;4868
	jr nc,L_486D		;486a
	inc a			;486c
L_486D:
	jr L_4876		;486d
pista_mas_flojo:		; 0xF5: atenuacion - 1 (hasta 0)
	ld a,(iy+011h)		;486f
	or a			;4872
	jr z,L_4876		;4873
	dec a			;4875
L_4876:
	ld (iy+011h),a		;4876
	jp L_4721		;4879
duracion_nota:		; DE = la duracion * tempo + lo que sobraba: nota con bit 7 = la de por defecto; si no, la lee (1 byte, o 2 con bit 7)
	or a			;487c
	jp p,L_4888		;487d
	ld e,(ix+009h)		;4880
	ld d,(ix+00ah)		;4883
	jr L_4898		;4886
L_4888:
	ld a,(hl)			;4888
	inc hl			;4889
	or a			;488a
	jp m,L_4893		;488b
	ld e,a			;488e   ; DE = A
	ld d,000h		;488f
	jr L_4898		;4891
L_4893:
	and 07fh		;4893   ; dos bytes: los 7 bits altos y el bajo
	ld d,a			;4895
	ld e,(hl)			;4896
	inc hl			;4897
L_4898:
	push hl			;4898
	ld a,(ix+000h)		;4899   ; multiplica por el tempo (5 bits): suma y desplaza
	ld hl,00000h		;489c
	ld b,005h		;489f
L_48A1:
	rrca			;48a1
	jr nc,L_48A5		;48a2
	add hl,de			;48a4
L_48A5:
	or a			;48a5
	rl e		;48a6
	rl d		;48a8
	djnz L_48A1		;48aa
	ld e,(ix+001h)		;48ac   ; mas lo que le quedaba a la nota de antes
	ld d,000h		;48af
	add hl,de			;48b1
	ex de,hl			;48b2
	pop hl			;48b3
	ret			;48b4
avanza_canal:		; Envolventes de tono y volumen y la secuencia de ruido de un canal
	call envolvente_tono		;48b5   ; envolvente_tono: Cada +0B cuadros un paso de la envolvente de tono
	call envolvente_volumen		;48b8   ; envolvente_volumen: Cada +8 cuadros un volumen de la envolvente
	call canal_ruido		;48bb   ; canal_ruido: La secuencia de ruido
	ret			;48be
canal_ruido:		; La secuencia de ruido: un periodo de ruido (R6) por cuadro hasta 0xFF; 0x20 apaga el tono
	bit 7,(iy+00ch)		;48bf
	ret z			;48c3
	ld l,(iy+00dh)		;48c4
	ld h,(iy+00eh)		;48c7
	ld a,(hl)			;48ca
	cp 0ffh		;48cb
	jr z,L_48EB		;48cd
	inc hl			;48cf
	ld (iy+00dh),l		;48d0
	ld (iy+00eh),h		;48d3
	ld (0cfa4h),a		;48d6
	ld d,000h		;48d9
	cp 020h		;48db   ; 0x20: solo ruido
	jr nz,L_48E1		;48dd
	ld d,038h		;48df
L_48E1:
	ld a,(iy+000h)		;48e1
	and 007h		;48e4
	or d			;48e6
	ld (iy+000h),a		;48e7
	ret			;48ea
L_48EB:
	res 7,(iy+00ch)		;48eb   ; fin: solo tono
	ld a,(iy+000h)		;48ef
	or 038h		;48f2
	ld (iy+000h),a		;48f4
	ret			;48f7
envolvente_tono:		; Cada +0B cuadros un paso de la envolvente de tono (+5/+6): desplazamiento con signo sobre el periodo
	dec (iy+00bh)		;48f8
	ret nz			;48fb
	ld l,(iy+005h)		;48fc
	ld h,(iy+006h)		;48ff
L_4902:
	ld a,(hl)			;4902
	inc hl			;4903
	cp 080h		;4904   ; 0x80: se queda
	ret z			;4906
	cp 081h		;4907   ; 0x81 nn: salta
	jr z,L_493C		;4909
	cp 082h		;490b   ; 0x82 n: espera n cuadros
	jr nz,L_491B		;490d
	ld a,(hl)			;490f
	inc hl			;4910
	ld (iy+00bh),a		;4911
	ld (iy+005h),l		;4914
	ld (iy+006h),h		;4917
	ret			;491a
L_491B:
	ld (iy+00bh),001h		;491b
	ld (iy+005h),l		;491f
	ld (iy+006h),h		;4922
	ld e,a			;4925   ; DE = A
	ld d,000h		;4926
	bit 7,a		;4928
	jr z,L_492E		;492a
	ld d,0ffh		;492c
L_492E:
	ld l,(iy+009h)		;492e
	ld h,(iy+00ah)		;4931
	add hl,de			;4934
	ld (iy+001h),l		;4935
	ld (iy+002h),h		;4938
	ret			;493b
L_493C:
	ld e,(hl)			;493c   ; DE = la palabra de (HL)
	inc hl			;493d
	ld d,(hl)			;493e
	ex de,hl			;493f
	jr L_4902		;4940
envolvente_volumen:		; Cada +8 cuadros un volumen de la envolvente (+3/+4) menos la atenuacion (+11)
	dec (iy+008h)		;4942
	ret nz			;4945
	ld l,(iy+003h)		;4946
	ld h,(iy+004h)		;4949
L_494C:
	ld a,(hl)			;494c
	inc hl			;494d
	or a			;494e
	jp m,L_496F		;494f
	ld e,001h		;4952
	cp 010h		;4954   ; de 0x10 en adelante lleva detras los cuadros que dura
	jr c,L_495A		;4956
	ld e,(hl)			;4958
	inc hl			;4959
L_495A:
	ld (iy+008h),e		;495a
	ld (iy+003h),l		;495d
	ld (iy+004h),h		;4960
	and 00fh		;4963
	sub (iy+011h)		;4965
	jr nc,L_496B		;4968
	xor a			;496a
L_496B:
	ld (iy+007h),a		;496b
	ret			;496e
L_496F:
	cp 0ffh		;496f   ; 0xFF: se queda; si no, salta
	jr z,L_4979		;4971
	ld e,(hl)			;4973   ; DE = la palabra de (HL)
	inc hl			;4974
	ld d,(hl)			;4975
	ex de,hl			;4976
	jr L_494C		;4977
L_4979:
	ld (iy+008h),0ffh		;4979
	ret			;497d
pon_cancion:		; Cancion A: sus 3 pistas desde la tabla de 0xC000 (6 bytes cada una)
	push ix		;497e
	ld (0cd10h),a		;4980
	di			;4983
	ld l,a			;4984   ; * 6
	ld h,000h		;4985
	add hl,hl			;4987
	ld d,h			;4988
	ld e,l			;4989
	add hl,hl			;498a
	add hl,de			;498b
	ld de,0c000h		;498c
	add hl,de			;498f
	ld ix,0cf20h		;4990
	ld de,0000fh		;4994
	ld b,003h		;4997
	ld c,001h		;4999
L_499B:
	ld a,c			;499b
	call reinicia_pista		;499c   ; reinicia_pista: La pista A
	ld a,(hl)			;499f
	inc hl			;49a0
	ld (ix+003h),a		;49a1
	ld a,(hl)			;49a4
	inc hl			;49a5
	ld (ix+004h),a		;49a6
	add ix,de		;49a9
	inc c			;49ab
	djnz L_499B		;49ac
	ei			;49ae
	pop ix		;49af
	ret			;49b1
efecto_ya:		; Efecto A aunque suene otro (prioridad en 0xCFA5)
	ld e,a			;49b2
	ld a,0ffh		;49b3
	ld (0cfa5h),a		;49b5
	jr L_49D0		;49b8
efecto_si_otro:		; Efecto A salvo que sea el mismo que suena
	ld e,a			;49ba
	ld a,(0cd11h)		;49bb
	cp e			;49be
	jr z,L_49C8		;49bf
	call efecto_libre		;49c1   ; efecto_libre: NC si la cuarta pista calla
	ret c			;49c4
	jr L_49C8		;49c5
efecto:		; Efecto A en la cuarta pista si esta libre (o si el que suena no tiene prioridad)
	ld e,a			;49c7
L_49C8:
	call efecto_libre		;49c8   ; efecto_libre: NC si la cuarta pista calla
	ld a,(0cfa5h)		;49cb
	or a			;49ce
	ret nz			;49cf
L_49D0:
	push bc			;49d0
	push de			;49d1
	push hl			;49d2
	ld a,e			;49d3
	ld (0cd11h),a		;49d4
	add a,a			;49d7   ; su pista en la tabla de 0xC880
	ld e,a			;49d8   ; DE = A
	ld d,000h		;49d9
	ld hl,0c880h		;49db
	add hl,de			;49de
	ld e,(hl)			;49df   ; DE = la palabra de (HL)
	inc hl			;49e0
	ld d,(hl)			;49e1
	di			;49e2
	ld a,004h		;49e3
	call reinicia_pista		;49e5   ; reinicia_pista: La pista A
	ld (0cf50h),de		;49e8
	ei			;49ec
	pop hl			;49ed
	pop de			;49ee
	pop bc			;49ef
	ret			;49f0
efecto_libre:		; NC si la cuarta pista calla; CF si suena un efecto
	ld a,(0cf92h)		;49f1
	cp 03fh		;49f4
	scf			;49f6
	ret nz			;49f7
	ld a,(0cf9eh)		;49f8
	or a			;49fb
	scf			;49fc
	ret nz			;49fd
	xor a			;49fe
	ld (0cfa5h),a		;49ff
	ret			;4a02
espera_efecto:		; Espera a que acabe el efecto
	ei			;4a03
	call efecto_libre		;4a04   ; efecto_libre: NC si la cuarta pista calla
	jr c,espera_efecto		;4a07
	ret			;4a09
reinicia_pistas:		; Las 4 pistas a cero
	ld a,001h		;4a0a
L_4A0C:
	call reinicia_pista		;4a0c   ; reinicia_pista: La pista A
	inc a			;4a0f
	cp 005h		;4a10
	jr c,L_4A0C		;4a12
	ret			;4a14
reinicia_pista:		; La pista A (1-4) y su canal desde las plantillas de b0:4A42 (15 bytes) y b0:4A51 (18)
	push bc			;4a15
	push de			;4a16
	push hl			;4a17
	ld hl,0cf20h		;4a18
	ld bc,0000fh		;4a1b
	call elemento_a		;4a1e   ; elemento_a: HL +
	ld hl,04a42h		;4a21
	ldir		;4a24
	ld hl,0cf5ch		;4a26
	ld bc,00012h		;4a29
	call elemento_a		;4a2c   ; elemento_a: HL +
	ld hl,04a51h		;4a2f
	ldir		;4a32
	pop hl			;4a34
	pop de			;4a35
	pop bc			;4a36
	ret			;4a37
elemento_a:		; HL + (A - 1) * BC; DE = el resultado
	push af			;4a38
L_4A39:
	dec a			;4a39
	jr z,L_4A3F		;4a3a
	add hl,bc			;4a3c
	jr L_4A39		;4a3d
L_4A3F:
	ex de,hl			;4a3f
	pop af			;4a40
	ret			;4a41

; ----------------------------------------------------------------------
; DATOS plantilla_pista: Plantilla de una pista (15 bytes)
;   0x4a42..0x4a51  (15 bytes)
DATA_plantilla_pista:
	defb 010h,010h,000h,063h,04ah,064h,04ah,066h,04ah,001h,000h,000h,000h,000h,000h	; 4a42  ...cJdJfJ......

; ----------------------------------------------------------------------
; DATOS plantilla_canal: Plantilla de un canal del PSG (18 bytes)
;   0x4a51..0x4a63  (18 bytes)
DATA_plantilla_canal:
	defb 03fh,000h,000h,064h,04ah,066h,04ah,000h,001h,000h,000h,001h,000h,000h,000h,000h	; 4a51  ?..dJfJ.........
	defb 000h,000h	; 4a61

; ----------------------------------------------------------------------
; DATOS pista_vacia: Una pista que acaba ya (0xED)
;   0x4a63..0x4a64  (1 bytes)
DATA_pista_vacia:
	defb 0edh	; 4a63

; ----------------------------------------------------------------------
; DATOS volumen_cero: Envolvente de volumen: 0 y se queda (0xFF)
;   0x4a64..0x4a66  (2 bytes)
DATA_volumen_cero:
	defb 000h,0ffh	; 4a64

; ----------------------------------------------------------------------
; DATOS tono_quieto: Envolvente de tono: 0 y se queda (0x80)
;   0x4a66..0x4a68  (2 bytes)
DATA_tono_quieto:
	defb 000h,080h	; 4a66

; ----------------------------------------------------------------------
; DATOS periodos: Los periodos del PSG de las 97 notas: 0 (silencio) y de
;   0xD5D (do1, 32,7 Hz) hacia arriba
;   0x4a68..0x4b2a  (194 bytes)
DATA_periodos:
	defw 00000h,00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h	; 4a68
	defw 008ebh,0086bh,007f2h,00780h,00714h,006afh,0064eh,005f4h	; 4a78
	defw 0059eh,0054eh,00501h,004bah,00476h,00436h,003f9h,003c0h	; 4a88
	defw 0038ah,00357h,00327h,002fah,002cfh,002a7h,00281h,0025dh	; 4a98
	defw 0023bh,0021bh,001fdh,001e0h,001c5h,001ach,00194h,0017dh	; 4aa8
	defw 00168h,00153h,00140h,0012eh,0011dh,0010dh,000fdh,000f0h	; 4ab8
	defw 000e3h,000d6h,000cah,000beh,000b4h,000aah,000a0h,00097h	; 4ac8
	defw 0008fh,00087h,0007fh,00078h,00071h,0006bh,00065h,0005fh	; 4ad8
	defw 0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch	; 4ae8
	defw 00039h,00035h,00032h,00030h,0002dh,0002ah,00028h,00026h	; 4af8
	defw 00024h,00022h,00020h,0001eh,0001ch,0001bh,00019h,00018h	; 4b08
	defw 00016h,00015h,00014h,00013h,00012h,00011h,00010h,0000fh	; 4b18
	defw 0000eh	; 4b28

; ======================================================================
; CODIGO 0x4b2a..0x4c7c  (338 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sprites: atributos en 0xCD80 (copia de la VRAM 0x7600), colores 0x7400, patrones 0x7800 =====
; ----------------------------------------------------------------------
alterna_sprites_quinto:		; Si S#0 dice quinto sprite en una linea (bit 6), un cuadro de cada dos esconde los sprites 10 y 11
	ld a,(0cc8dh)		;4b2a
	and 040h		;4b2d
	ret z			;4b2f
	ld a,(0cd7ch)		;4b30   ; 0xCD7C cambia cada vez
	cpl			;4b33
	ld (0cd7ch),a		;4b34
	or a			;4b37
	ret nz			;4b38
	ld a,0efh		;4b39   ; Y = 0xEF: fuera de la pantalla
	ld (0cda8h),a		;4b3b
	ld (0cdach),a		;4b3e
	ret			;4b41
colorea_sprite:		; El sprite A entero (16 lineas) del color C
	call dir_color_sprite		;4b42   ; dir_color_sprite: DE = 0x7400 + A * 16
	ld a,c			;4b45
	call rellena_vram		;4b46   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;4b49
	ret			;4b4a
colores_sprite:		; Los 16 colores de linea del sprite A desde HL
	push hl			;4b4b
	call dir_color_sprite		;4b4c   ; dir_color_sprite: DE = 0x7400 + A * 16
	pop hl			;4b4f
	call escribe_vram		;4b50   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;4b53
	ret			;4b54
dir_color_sprite:		; DE = 0x7400 + A * 16: los colores del sprite A en la VRAM
	ld l,a			;4b55   ; HL = A
	ld h,000h		;4b56
	add hl,hl			;4b58   ; * 16
	add hl,hl			;4b59
	add hl,hl			;4b5a
	add hl,hl			;4b5b
	ld de,07400h		;4b5c
	add hl,de			;4b5f
	ex de,hl			;4b60
	ret			;4b61
esconde_sprites:		; Los 32 sprites de 0xCD80 con Y = 0xEF (fuera)
	ld hl,0cd80h		;4b62
	ld de,00004h		;4b65
	ld b,020h		;4b68
	ld a,0efh		;4b6a
L_4B6C:
	ld (hl),a			;4b6c
	add hl,de			;4b6d
	djnz L_4B6C		;4b6e
	ret			;4b70
carga_patrones:		; B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM (0x7800); devuelve A + B
	push af			;4b71
	push bc			;4b72
	call direcciones_patron		;4b73   ; direcciones_patron: Banco 4
	call escribe_vram_bc		;4b76   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;4b79
	xor a			;4b7a
	ld (0cd1fh),a		;4b7b
	pop bc			;4b7e
	pop af			;4b7f
	add a,b			;4b80
	ret			;4b81
carga_patrones_casa:		; carga_patrones y vuelve al banco 1
	call carga_patrones		;4b82   ; carga_patrones: B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM
	call pon_casa		;4b85   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;4b88
carga_patrones_espejo:		; Como carga_patrones, volteados de izquierda a derecha (para mirar al otro lado)
	push af			;4b89
	push bc			;4b8a
	push bc			;4b8b
	call direcciones_patron		;4b8c   ; direcciones_patron: Banco 4
	pop bc			;4b8f
L_4B90:
	push bc			;4b90
	call voltea_patron		;4b91   ; voltea_patron: Los 32 bytes de HL volteados en 0xD1B0
	push hl			;4b94
	ld hl,0d1b0h		;4b95   ; 32 bytes del patron volteado
	ld b,020h		;4b98
	call escribe_vram		;4b9a   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;4b9d
	pop hl			;4b9e
	pop bc			;4b9f
	djnz L_4B90		;4ba0
	pop bc			;4ba2
	pop af			;4ba3
	add a,b			;4ba4
	ret			;4ba5
voltea_patron:		; Los 32 bytes de HL volteados en 0xD1B0: la mitad izquierda pasa a la derecha
	push bc			;4ba6
	push de			;4ba7
	ld de,0d1c0h		;4ba8   ; las 16 lineas de la izquierda (las segundas de HL) a 0xD1C0
	call voltea_16		;4bab   ; voltea_16: 16 bytes de HL con los bits al reves en DE
	ld de,0d1b0h		;4bae   ; las de la derecha a 0xD1B0
	call voltea_16		;4bb1   ; voltea_16: 16 bytes de HL con los bits al reves en DE
	pop de			;4bb4
	pop bc			;4bb5
	ret			;4bb6
voltea_16:		; 16 bytes de HL con los bits al reves en DE
	ld b,010h		;4bb7
L_4BB9:
	ld c,(hl)			;4bb9
	call voltea_byte		;4bba   ; voltea_byte: A = C con los 8 bits al reves
	ld (de),a			;4bbd
	inc hl			;4bbe
	inc de			;4bbf
	djnz L_4BB9		;4bc0
	ret			;4bc2
voltea_byte:		; A = C con los 8 bits al reves
	rr c		;4bc3
	rla			;4bc5
	rr c		;4bc6
	rla			;4bc8
	rr c		;4bc9
	rla			;4bcb
	rr c		;4bcc
	rla			;4bce
	rr c		;4bcf
	rla			;4bd1
	rr c		;4bd2
	rla			;4bd4
	rr c		;4bd5
	rla			;4bd7
	rr c		;4bd8
	rla			;4bda
	ret			;4bdb
direcciones_patron:		; Banco 4; HL = su patron C (32 bytes; desde 0x80, 0x8000/0x9000/0xA000 segun 0xCD1F), DE = VRAM 0x7800 + A * 32, BC = B * 32
	push af			;4bdc
	ld a,004h		;4bdd
	call pon_banco		;4bdf   ; banco 4 en 0x8000
	pop af			;4be2
	ld l,c			;4be3
	ld h,000h		;4be4
	add hl,hl			;4be6   ; * 32
	add hl,hl			;4be7
	add hl,hl			;4be8
	add hl,hl			;4be9
	add hl,hl			;4bea
	push af			;4beb
	ld de,08000h		;4bec
	ld a,c			;4bef   ; del 0x80 en adelante hay tres juegos (0xCD1F)
	cp 080h		;4bf0
	jr c,L_4C04		;4bf2
	ld a,(0cd1fh)		;4bf4
	or a			;4bf7
	jr z,L_4C04		;4bf8
	cp 001h		;4bfa
	ld de,09000h		;4bfc
	jr z,L_4C04		;4bff
	ld de,0a000h		;4c01
L_4C04:
	add hl,de			;4c04
	pop af			;4c05
	push hl			;4c06
	ld l,a			;4c07   ; DE = 0x7800 + A * 32
	ld h,000h		;4c08
	add hl,hl			;4c0a   ; * 32
	add hl,hl			;4c0b
	add hl,hl			;4c0c
	add hl,hl			;4c0d
	add hl,hl			;4c0e
	ld de,07800h		;4c0f
	add hl,de			;4c12
	ex de,hl			;4c13
	ld l,b			;4c14   ; BC = B * 32
	ld h,000h		;4c15
	add hl,hl			;4c17   ; * 32
	add hl,hl			;4c18
	add hl,hl			;4c19
	add hl,hl			;4c1a
	add hl,hl			;4c1b
	ld b,h			;4c1c
	ld c,l			;4c1d
	pop hl			;4c1e
	ret			;4c1f
reserva_sprites:		; Reserva C sprites: HL = sus atributos en 0xCD80; A = el primero (cuenta en 0xCCC0)
	ld a,(0ccc0h)		;4c20
	push af			;4c23
	add a,c			;4c24
	ld (0ccc0h),a		;4c25
	pop af			;4c28
	ld l,a			;4c29   ; HL = A
	ld h,000h		;4c2a
	add hl,hl			;4c2c   ; * 4
	add hl,hl			;4c2d
	ld de,0cd80h		;4c2e
	add hl,de			;4c31
	ret			;4c32
colores_sprites:		; Los colores de B sprites desde el C de 0xDB4B (16 bytes cada uno) al sprite A de la VRAM
	ld l,a			;4c33   ; HL = A
	ld h,000h		;4c34
	add hl,hl			;4c36   ; * 16
	add hl,hl			;4c37
	add hl,hl			;4c38
	add hl,hl			;4c39
	ld de,07400h		;4c3a
	add hl,de			;4c3d
	push hl			;4c3e
	ld l,b			;4c3f
	ld h,000h		;4c40
	ld a,c			;4c42
	add hl,hl			;4c43   ; * 16
	add hl,hl			;4c44
	add hl,hl			;4c45
	add hl,hl			;4c46
	ld b,h			;4c47
	ld c,l			;4c48
	ld l,a			;4c49   ; HL = A
	ld h,000h		;4c4a
	add hl,hl			;4c4c   ; * 16
	add hl,hl			;4c4d
	add hl,hl			;4c4e
	add hl,hl			;4c4f
	ld de,0db4bh		;4c50
	add hl,de			;4c53
	pop de			;4c54
	call escribe_vram_bc		;4c55   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;4c58
	ret			;4c59
sprites_a_vram:		; Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM (0x7600)
	ei			;4c5a
	call espera_cuadro		;4c5b   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd80h		;4c5e
	ld de,07600h		;4c61
	ld b,080h		;4c64
	call escribe_vram		;4c66   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;4c69
	ret			;4c6a
borra_atributos:		; Los 32 atributos con la plantilla de b0:4C7C (Y = 0xD8: aqui se acaban)
	ld de,0cd80h		;4c6b
	ld a,020h		;4c6e
L_4C70:
	ld hl,04c7ch		;4c70
	ld bc,00004h		;4c73
	ldir		;4c76
	dec a			;4c78
	jr nz,L_4C70		;4c79
	ret			;4c7b

; ----------------------------------------------------------------------
; DATOS atributo_fin: Un atributo con Y = 0xD8: ningun sprite desde este
;   0x4c7c..0x4c80  (4 bytes)
DATA_atributo_fin:
	defb 0d8h,000h,000h,000h	; 4c7c

; ======================================================================
; CODIGO 0x4c80..0x4cc1  (65 bytes)
; ======================================================================


sin_sprites:		; Borra los atributos y los copia a la VRAM
	call borra_atributos		;4c80   ; borra_atributos: Los 32 atributos con la plantilla de b0
	call sprites_a_vram		;4c83   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ret			;4c86
pinta_b7_9000:		; Pinta el dibujo de b7:9000 (96 x 80) en (0x50, 0x10)
	ld hl,09000h		;4c87
	ld de,05010h		;4c8a
	ld b,050h		;4c8d
	ld c,060h		;4c8f
	jr L_4C9D		;4c91
pinta_titulo:		; Pinta el rotulo del titulo (b7:8000, 202 x 40) en (0x18, 0x18)
	ld hl,08000h		;4c93
	ld de,01818h		;4c96
	ld b,028h		;4c99
	ld c,0cah		;4c9b
L_4C9D:
	ld a,007h		;4c9d   ; banco 7
	call pon_banco		;4c9f   ; banco 7 en 0x8000
	push hl			;4ca2
	ld h,c			;4ca3   ; una linea de C puntos cada vez
	ld l,001h		;4ca4
	ld (0cc84h),hl		;4ca6
	pop hl			;4ca9
	srl c		;4caa   ; dos puntos por byte
L_4CAC:
	push bc			;4cac
	ld b,c			;4cad
	call pinta_hmmc		;4cae   ; la linea con HMMC
	pop bc			;4cb1
	inc e			;4cb2
	djnz L_4CAC		;4cb3
	ret			;4cb5

; ----------------------------------------------------------------------
; ===== Menu con flecha =====
; ----------------------------------------------------------------------
menu_con_salida:		; Menu: C opciones en las casillas de IY (desde DE); con la tecla de salida (b0:7A05) devuelve 0xFF
	ld a,001h		;4cb6
	ld (0cce1h),a		;4cb8
	xor a			;4cbb
	ld (0ccdch),a		;4cbc
	jr $+13		;4cbf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4cc1..0x4cc3  (2 bytes)
DATA_4CC1:
	defb 018h,004h	; 4cc1

; ======================================================================
; CODIGO 0x4cc3..0x4de4  (289 bytes)
; ======================================================================


menu:		; Menu: C opciones en las casillas de IY (X, Y en cuadros de 8) desde DE; A = la elegida
	xor a			;4cc3
	ld (0ccdch),a		;4cc4
	ld a,000h		;4cc7
	ld (0cce1h),a		;4cc9
L_4CCC:
	push bc			;4ccc
	push de			;4ccd
	push hl			;4cce
	call L_422A		;4ccf   ; DE en puntos (* 8)
	ld (0ccdah),de		;4cd2
	ld a,c			;4cd6
	ld (0ccddh),a		;4cd7
	ld a,001h		;4cda   ; la flecha parpadea cada 30 cuadros
	ld (0ccdfh),a		;4cdc
	ld a,0ffh		;4cdf
	ld (0ccdeh),a		;4ce1
	call pinta_flecha		;4ce4   ; pinta_flecha: La flecha
L_4CE7:
	xor a			;4ce7
	ld (0cce0h),a		;4ce8
L_4CEB:
	call parpadeo_flecha		;4ceb   ; parpadeo_flecha: Un cuadro
	ld a,(0cce1h)		;4cee   ; se puede salir?
	or a			;4cf1
	jr z,L_4D01		;4cf2
	call L_7A05		;4cf4
	or a			;4cf7
	jr z,L_4D01		;4cf8
	ld a,0ffh		;4cfa
	ld (0ccdch),a		;4cfc
	jr L_4D4A		;4cff
L_4D01:
	call L_797C		;4d01   ; disparo: elegida
	or a			;4d04
	jr nz,L_4D4A		;4d05
	call L_7996		;4d07
	or a			;4d0a
	jr nz,L_4D4A		;4d0b
	call L_7955		;4d0d   ; arriba o abajo
	and 00ch		;4d10
	jr z,L_4CE7		;4d12
	and 008h		;4d14   ; abajo (+1) o arriba (-1)
	ld c,0ffh		;4d16
	jr nz,L_4D1C		;4d18
	ld c,001h		;4d1a
L_4D1C:
	ld a,(0cce0h)		;4d1c   ; solo un paso por pulsacion
	or a			;4d1f
	jr nz,L_4CEB		;4d20
	ld a,(0ccddh)		;4d22
	ld e,a			;4d25
	ld a,(0ccdch)		;4d26
	add a,c			;4d29
	cp e			;4d2a
	jr c,L_4D35		;4d2b   ; de la primera a la ultima y al reves
	cp 0ffh		;4d2d
	ld a,000h		;4d2f
	jr nz,L_4D35		;4d31
	ld a,e			;4d33
	dec a			;4d34
L_4D35:
	push af			;4d35
	xor a			;4d36   ; borra la flecha de la de antes
	call L_4D5D		;4d37
	pop af			;4d3a
	ld (0ccdch),a		;4d3b
	ld a,0ffh		;4d3e   ; y la pinta en la nueva
	call L_4D5D		;4d40
	ld a,0ffh		;4d43
	ld (0cce0h),a		;4d45
	jr L_4CEB		;4d48
L_4D4A:
	pop hl			;4d4a
	pop de			;4d4b
	pop bc			;4d4c
	ld a,(0ccdch)		;4d4d
	ret			;4d50
parpadeo_flecha:		; Un cuadro; cada 30 cambia la flecha (pintada / borrada)
	call espera_cuadro		;4d51   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0ccdfh		;4d54
	dec (hl)			;4d57
	ret nz			;4d58
	ld a,(0ccdeh)		;4d59
	cpl			;4d5c
L_4D5D:
	ld (0ccdeh),a		;4d5d
pinta_flecha:		; La flecha (de 0x60 o 0x68, 0xC8 de la pagina) en la opcion 0xCCDC
	ld a,(0ccdeh)		;4d60
	cpl			;4d63
	and 008h		;4d64
	add a,060h		;4d66
	ld h,a			;4d68
	ld l,0c8h		;4d69
	push iy		;4d6b
	ld a,(0ccdch)		;4d6d
	add a,a			;4d70
	ld e,a			;4d71   ; DE = A
	ld d,000h		;4d72
	add iy,de		;4d74
	call tamano_8		;4d76   ; tamano_8: Ordenes de 8 x 8
	ld de,(0ccdah)		;4d79
	ld a,(iy+000h)		;4d7d
	rlca			;4d80
	rlca			;4d81
	rlca			;4d82
	add a,d			;4d83
	ld d,a			;4d84
	ld a,(iy+001h)		;4d85
	rlca			;4d88
	rlca			;4d89
	rlca			;4d8a
	add a,e			;4d8b
	ld e,a			;4d8c
	call copia_hmmm		;4d8d   ; copia_hmmm: HMMM
	ld a,01eh		;4d90
	ld (0ccdfh),a		;4d92
	pop iy		;4d95
	ret			;4d97

; ----------------------------------------------------------------------
; ===== Numeros con la fuente de la fila 0xC0 de la pagina =====
; ----------------------------------------------------------------------
L_4D98:
	ld iy,04de8h		;4d98
	jr pinta_numero_tabla		;4d9c
pinta_numero_5:		; HL en decimal (5 cifras, ceros de delante en blanco) en DE
	ld iy,04de4h		;4d9e
pinta_numero_tabla:		; Una cifra por cada divisor de IY (0xFFFF acaba); la cifra n esta en (n * 8, 0xC0)
	call tamano_8		;4da2   ; tamano_8: Ordenes de 8 x 8
	ld c,000h		;4da5
	push hl			;4da7
	exx			;4da8
	pop hl			;4da9
L_4DAA:
	ld e,(iy+000h)		;4daa
	ld d,(iy+001h)		;4dad
	bit 7,d		;4db0
	ret nz			;4db2
	bit 0,e		;4db3
	jr z,L_4DBB		;4db5
	exx			;4db7
	ld c,001h		;4db8
	exx			;4dba
L_4DBB:
	xor a			;4dbb
L_4DBC:
	or a			;4dbc   ; cuantas veces cabe: la cifra * 8
	sbc hl,de		;4dbd   ; HL - DE
	jr c,L_4DC5		;4dbf
	add a,008h		;4dc1
	jr L_4DBC		;4dc3
L_4DC5:
	add hl,de			;4dc5
	exx			;4dc6
	ld h,a			;4dc7
	bit 0,c		;4dc8
	jr nz,L_4DD4		;4dca
	ld h,0a8h		;4dcc   ; cero de delante: el blanco de 0xA8
	or a			;4dce
	jr z,L_4DD4		;4dcf
	set 0,c		;4dd1
	ld h,a			;4dd3
L_4DD4:
	ld l,0c0h		;4dd4
	call copia_hmmm		;4dd6   ; copia_hmmm: HMMM
	ld a,d			;4dd9
	add a,008h		;4dda
	ld d,a			;4ddc
	exx			;4ddd
	inc iy		;4dde
	inc iy		;4de0
	jr L_4DAA		;4de2

; ----------------------------------------------------------------------
; DATOS divisores: Los divisores de las cifras: 10000, 1000, 100, 10, 1 y
;   0xFFFF
;   0x4de4..0x4df0  (12 bytes)
DATA_divisores:
	defw 02710h,003e8h,00064h,0000ah,00001h,0ffffh	; 4de4

; ======================================================================
; CODIGO 0x4df0..0x51e4  (1012 bytes)
; ======================================================================


pinta_numero_2:		; A (0-99) en dos cifras en DE; la de las decenas a cero sale en blanco
	call tamano_8		;4df0   ; tamano_8: Ordenes de 8 x 8
	ld b,00ah		;4df3
	call divide		;4df5   ; divide: Cuantas veces cabe B en A
	ld h,a			;4df8
	ld a,d			;4df9
	add a,008h		;4dfa
	ld d,a			;4dfc
	call pinta_cifra		;4dfd   ; pinta_cifra: La cifra H en DE
	ret			;4e00
divide:		; Cuantas veces cabe B en A (H) y lo que sobra (A); si cabe 0, H = 0x15 (el blanco)
	ld h,000h		;4e01
L_4E03:
	sub b			;4e03
	jr c,L_4E09		;4e04
	inc h			;4e06
	jr L_4E03		;4e07
L_4E09:
	add a,b			;4e09
	inc h			;4e0a
	dec h			;4e0b
	jr nz,pinta_cifra		;4e0c
	ld h,015h		;4e0e
pinta_cifra:		; La cifra H en DE (8 x 8 desde (H * 8, 0xC0))
	push af			;4e10
	sla h		;4e11
	sla h		;4e13
	sla h		;4e15
	ld l,0c0h		;4e17
	call copia_hmmm		;4e19   ; copia_hmmm: HMMM
	pop af			;4e1c
	ret			;4e1d
muestra_pagina_0:		; Ensena la pagina 0
	xor a			;4e1e
	ld (0cc86h),a		;4e1f
muestra_pagina:		; Ensena la pagina de 0xCC86 (R#2 = 0x1F + pagina * 32)
	call espera_vdp		;4e22   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,(0cc86h)		;4e25
	and 003h		;4e28
	rrca			;4e2a
	rrca			;4e2b
	rrca			;4e2c
	or 01fh		;4e2d
	ld d,a			;4e2f
	ld a,002h		;4e30
	call pon_registro		;4e32   ; pon_registro: Registro A del VDP = D
	ret			;4e35
cambia_pagina:		; 0xCC86 pasa a la otra pagina
	ld a,(0cc86h)		;4e36
	xor 001h		;4e39
	ld (0cc86h),a		;4e3b
	ret			;4e3e

; ----------------------------------------------------------------------
; ===== Biblioteca de ordenes del V9938 (R#32-R#46) =====
; ----------------------------------------------------------------------
orden_tamano:		; NX/NY de la orden desde 0xCC84 (D = ancho, E = alto; ancho 0 = 256)
	ld de,(0cc84h)		;4e3f
L_4E43:
	inc d			;4e43   ; ancho 0?
	dec d			;4e44
	ld a,001h		;4e45   ; entonces NX = 256: byte alto 1
	jr z,L_4E4A		;4e47
	xor a			;4e49
L_4E4A:
	out (c),d		;4e4a   ; R#40-41 NX
	out (c),a		;4e4c
	xor a			;4e4e
	out (c),e		;4e4f   ; R#42-43 NY
	out (c),a		;4e51
	ret			;4e53
tamano_16:		; Ordenes de 16 x 16 (0xCC84)
	push hl			;4e54
	ld hl,01010h		;4e55
	jr L_4E5E		;4e58
tamano_8:		; Ordenes de 8 x 8 (0xCC84)
	push hl			;4e5a
	ld hl,00808h		;4e5b
L_4E5E:
	ld (0cc84h),hl		;4e5e
	pop hl			;4e61
	ret			;4e62
pon_color_paleta:		; Color L de la paleta: E = rojo, D = azul, H = verde (R#16 y puerto 0x9A)
	di			;4e63
	ld a,(00007h)		;4e64   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4e67   ; en C
	inc c			;4e68
	out (c),l		;4e69   ; R#16 = L: el color
	ld a,090h		;4e6b
	out (c),a		;4e6d
	inc c			;4e6f
	ld a,e			;4e70   ; rojo * 16 + azul
	rlca			;4e71   ; los 4 bits bajos arriba (* 16)
	rlca			;4e72
	rlca			;4e73
	rlca			;4e74
	or d			;4e75
	out (c),a		;4e76
	out (c),h		;4e78   ; verde
	ei			;4e7a
	ret			;4e7b
pon_registro:		; Registro A del VDP = D (espera a que acabe la orden de antes)
	call espera_vdp		;4e7c   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	di			;4e7f
	push af			;4e80
	push bc			;4e81
	push de			;4e82
	ld e,a			;4e83
	ld a,(00007h)		;4e84   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4e87   ; en C
	inc c			;4e88
	out (c),d		;4e89   ; el valor
	ld a,e			;4e8b   ; y el registro con el bit 7
	or 080h		;4e8c
	out (c),a		;4e8e
	pop de			;4e90
	pop bc			;4e91
	pop af			;4e92
	ei			;4e93
	ret			;4e94
rellena_lmmv:		; LMMV (0x80): rellena con el color B un rectangulo de la pantalla (H = X, 0xCC87 = Y)
	ld a,080h		;4e95
	jr L_4EA2		;4e97
rellena_hmmv:		; HMMV (0xC0): rellena con el byte B; H = X, L = Y
	ld a,0c0h		;4e99
	push hl			;4e9b
	ld h,000h		;4e9c
	ld (0cc87h),hl		;4e9e
	pop hl			;4ea1
L_4EA2:
	ld (0cc8bh),a		;4ea2
	di			;4ea5
	ld a,024h		;4ea6   ; empieza en R#36 (DX)
	call empieza_orden		;4ea8   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4eab
	out (c),h		;4eac   ; DX = H
	out (c),a		;4eae
	ld hl,(0cc87h)		;4eb0   ; DY
	out (c),l		;4eb3
	out (c),h		;4eb5
	call L_4E43		;4eb7
	out (c),b		;4eba   ; R#44 color = B
	ld a,000h		;4ebc
	out (c),a		;4ebe
	ld a,(0cc8bh)		;4ec0   ; R#46 la orden
	out (c),a		;4ec3
	call estado_0		;4ec5   ; estado_0: R#15 = 0
	ei			;4ec8
	ret			;4ec9
mueve_lineas_ymmm:		; YMMM (0xE0): B lineas enteras desde la Y = HL a la Y = DE
	di			;4eca
	ld a,022h		;4ecb   ; empieza en R#34 (SY)
	call empieza_orden		;4ecd   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4ed0
	out (c),l		;4ed1   ; SY = HL
	out (c),h		;4ed3
	out (c),a		;4ed5   ; DX = 0
	out (c),a		;4ed7
	out (c),e		;4ed9   ; DY = DE
	out (c),d		;4edb
	out (c),a		;4edd   ; NX = 0
	out (c),a		;4edf
	out (c),b		;4ee1   ; NY = B
	out (c),a		;4ee3
	out (c),a		;4ee5
	ld a,000h		;4ee7
	out (c),a		;4ee9
	ld a,0e0h		;4eeb   ; R#46 = YMMM
	out (c),a		;4eed
	call estado_0		;4eef   ; estado_0: R#15 = 0
	ei			;4ef2
	ret			;4ef3
copia_hmmm_sigue:		; HMMM con las Y de antes (0xCC87/0xCC89)
	xor a			;4ef4
	ld (0cc8ch),a		;4ef5
	ld a,0d0h		;4ef8
	ld (0cc8bh),a		;4efa
	jr L_4F3C		;4efd
copia_lmmm_espejo:		; LMMM (0x90) de derecha a izquierda (ARG = 4: DIX)
	ld a,004h		;4eff
	ld (0cc8ch),a		;4f01
	ld a,090h		;4f04
	jr L_4F2A		;4f06
copia_lmmm_tras:		; LMMM con TIMP (0x98): el color 0 no se copia
	xor a			;4f08
	ld (0cc8ch),a		;4f09
	ld a,098h		;4f0c
	jr L_4F2A		;4f0e
copia_hmmm_misma_y:		; HMMM con la Y de origen de antes (0xCC87)
	xor a			;4f10
	ld (0cc8ch),a		;4f11
	ld a,0d0h		;4f14
	ld (0cc8bh),a		;4f16
	jr L_4F34		;4f19
copia_hmmm_espejo:		; HMMM (0xD0) con ARG = 4 (DIX)
	ld a,004h		;4f1b
	ld (0cc8ch),a		;4f1d
	ld a,0d0h		;4f20
	jr L_4F2A		;4f22
copia_hmmm:		; HMMM (0xD0): de (H, L) a (D, E), del tamano de 0xCC84
	xor a			;4f24
	ld (0cc8ch),a		;4f25
	ld a,0d0h		;4f28
L_4F2A:
	ld (0cc8bh),a		;4f2a   ; la orden en 0xCC8B
	push hl			;4f2d
	ld h,000h		;4f2e   ; SY = L
	ld (0cc87h),hl		;4f30
	pop hl			;4f33
L_4F34:
	push de			;4f34
	ld d,000h		;4f35   ; DY = E
	ld (0cc89h),de		;4f37
	pop de			;4f3b
L_4F3C:
	di			;4f3c
	push bc			;4f3d
	push de			;4f3e
	push hl			;4f3f
	ld a,020h		;4f40   ; desde R#32 (SX)
	call empieza_orden		;4f42   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4f45
	out (c),h		;4f46   ; SX = H
	out (c),a		;4f48
	ld hl,(0cc87h)		;4f4a   ; SY
	out (c),l		;4f4d
	out (c),h		;4f4f
	out (c),d		;4f51   ; DX = D
	out (c),a		;4f53
	ld hl,(0cc89h)		;4f55   ; DY
	out (c),l		;4f58
	out (c),h		;4f5a
	call orden_tamano		;4f5c   ; NX, NY
	out (c),a		;4f5f   ; R#44 = 0
	ld a,(0cc8ch)		;4f61   ; R#45 ARG
	out (c),a		;4f64
	ld a,(0cc8bh)		;4f66   ; R#46 la orden: arranca
	out (c),a		;4f69
	call estado_0		;4f6b   ; estado_0: R#15 = 0
	pop hl			;4f6e
	pop de			;4f6f
	pop bc			;4f70
	ei			;4f71
	ret			;4f72
L_4F73:
	di			;4f73
	push bc			;4f74
	push de			;4f75
	ld a,020h		;4f76
	call empieza_orden		;4f78   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4f7b
	out (c),h		;4f7c
	out (c),a		;4f7e
	out (c),l		;4f80
	ld a,001h		;4f82
	out (c),a		;4f84
	xor a			;4f86
	out (c),d		;4f87
	out (c),a		;4f89
	out (c),e		;4f8b
	out (c),a		;4f8d
	call orden_tamano		;4f8f   ; orden_tamano: NX/NY de la orden desde 0xCC84
	out (c),a		;4f92
	ld a,000h		;4f94
	out (c),a		;4f96
	ld a,0d0h		;4f98
	out (c),a		;4f9a
	call estado_0		;4f9c   ; estado_0: R#15 = 0
	pop de			;4f9f
	pop bc			;4fa0
	ei			;4fa1
	ret			;4fa2
L_4FA3:
	push hl			;4fa3
	ld l,e			;4fa4
	ld h,001h		;4fa5
	ld (0cc87h),hl		;4fa7
	pop hl			;4faa
	call L_4FAF		;4fab
	ret			;4fae
L_4FAF:
	di			;4faf
	push de			;4fb0
	ld a,024h		;4fb1
	call empieza_orden		;4fb3   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4fb6
	out (c),d		;4fb7
	out (c),a		;4fb9
	ld de,(0cc87h)		;4fbb
	out (c),e		;4fbf
	out (c),d		;4fc1
	call orden_tamano		;4fc3   ; orden_tamano: NX/NY de la orden desde 0xCC84
	outi		;4fc6
	ld a,000h		;4fc8
	out (c),a		;4fca
	ld a,0f0h		;4fcc
	out (c),a		;4fce
	dec c			;4fd0
	dec c			;4fd1
	ld a,0ach		;4fd2
	out (c),a		;4fd4
	ld a,091h		;4fd6
	out (c),a		;4fd8
	inc c			;4fda
	inc c			;4fdb
	otir		;4fdc
	call estado_0		;4fde   ; estado_0: R#15 = 0
	pop de			;4fe1
	ei			;4fe2
	ret			;4fe3
pinta_hmmc:		; HMMC (0xF0): pinta en (D, E) los bytes de HL, del tamano de 0xCC84
	call espera_vdp		;4fe4   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,0f0h		;4fe7
	ld (0cc8bh),a		;4fe9
	push de			;4fec
	call prepara_cmc		;4fed   ; prepara_cmc: R#36-R#43
	outi		;4ff0   ; el primero va con la orden
	call lanza_cmc		;4ff2   ; lanza_cmc: R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo
	otir		;4ff5   ; los demas, a R#44 uno a uno
	pop de			;4ff7
	ei			;4ff8
	ret			;4ff9
pinta_hmmc_mascara:		; HMMC con cada byte pasado por la mascara de 0xCC90
	call espera_vdp		;4ffa   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,0f0h		;4ffd
	ld (0cc8bh),a		;4fff
	push de			;5002
	call prepara_cmc		;5003   ; prepara_cmc: R#36-R#43
	ld a,(0cc90h)		;5006
	ld d,a			;5009
	ld a,(hl)			;500a
	inc hl			;500b
	and d			;500c
	out (c),a		;500d
	dec b			;500f
	call lanza_cmc		;5010   ; lanza_cmc: R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo
L_5013:
	ld a,(hl)			;5013
	inc hl			;5014
	and d			;5015
	out (c),a		;5016
	djnz L_5013		;5018
	pop de			;501a
	ei			;501b
	ret			;501c
pinta_lmmc_nibbles:		; LMMC con TIMP (0xB8): cada byte de HL son dos puntos (nibble alto y bajo), con la mascara de 0xCC90
	call espera_vdp		;501d   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,0b8h		;5020
	ld (0cc8bh),a		;5022
	push de			;5025
	call prepara_cmc		;5026   ; prepara_cmc: R#36-R#43
	ld a,(0cc90h)		;5029
	ld d,a			;502c
	sla b		;502d   ; B = puntos: dos por byte
	call nibble_alto		;502f   ; nibble_alto: Envia el nibble alto de
	call lanza_cmc		;5032   ; lanza_cmc: R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo
	ld e,001h		;5035
L_5037:
	call nibble_bajo		;5037   ; nibble_bajo: Envia el nibble bajo de
	jr z,L_5043		;503a
	call nibble_alto		;503c   ; nibble_alto: Envia el nibble alto de
	jr z,L_5043		;503f
	jr L_5037		;5041
L_5043:
	pop de			;5043
	ei			;5044
	ret			;5045
nibble_alto:		; Envia el nibble alto de (HL)
	ld a,(hl)			;5046
	rrca			;5047   ; los 4 bits altos abajo (/ 16)
	rrca			;5048
	rrca			;5049
	rrca			;504a
	and 00fh		;504b
	and d			;504d
	out (c),a		;504e
	dec b			;5050
	ret			;5051
nibble_bajo:		; Envia el nibble bajo de (HL) y pasa al siguiente
	ld a,(hl)			;5052
	and 00fh		;5053
	and d			;5055
	out (c),a		;5056
	inc hl			;5058
	dec b			;5059
	ret			;505a
prepara_cmc:		; R#36-R#43: destino (D, E) y tamano, para HMMC/LMMC
	di			;505b
	ld a,(00007h)		;505c   ; el puerto de escritura del VDP (0x98)
	ld c,a			;505f   ; en C
	inc c			;5060
	ld a,024h		;5061   ; R#17 = 36 con autoincremento
	out (c),a		;5063
	ld a,091h		;5065
	out (c),a		;5067
	inc c			;5069
	inc c			;506a
	xor a			;506b
	out (c),d		;506c
	out (c),a		;506e
	out (c),e		;5070
	out (c),a		;5072
	call orden_tamano		;5074   ; orden_tamano: NX/NY de la orden desde 0xCC84
	ret			;5077
lanza_cmc:		; R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo: lo que siga va a R#44
	ld a,000h		;5078
	out (c),a		;507a
	ld a,(0cc8bh)		;507c
	out (c),a		;507f
	dec c			;5081
	dec c			;5082
	ld a,0ach		;5083   ; R#17 = 0xAC: R#44 sin autoincremento
	out (c),a		;5085
	ld a,091h		;5087
	out (c),a		;5089
	inc c			;508b
	inc c			;508c
	ret			;508d
escribe_vram:		; Escribe B bytes de HL en la VRAM DE (los primeros 64 KB); DE avanza B
	di			;508e
	push bc			;508f
	push de			;5090
	call vram_escribe		;5091   ; vram_escribe: Direccion de escritura DE
	otir		;5094
	jr L_50A0		;5096
escribe_vram_alta:		; Lo mismo en los 64 KB altos de la VRAM
	di			;5098
	push bc			;5099
	push de			;509a
	call vram_escribe_alta		;509b   ; vram_escribe_alta: Direccion de escritura DE + 0x10000
	otir		;509e
L_50A0:
	pop de			;50a0
	pop bc			;50a1
	push hl			;50a2
	ld h,000h		;50a3
	ld l,b			;50a5
	add hl,de			;50a6
	ex de,hl			;50a7
	pop hl			;50a8
	ret			;50a9
escribe_vram_alta_bc:		; Escribe BC bytes de HL en la VRAM alta DE
	di			;50aa
	push bc			;50ab
	push de			;50ac
	push bc			;50ad
	call vram_escribe_alta		;50ae   ; vram_escribe_alta: Direccion de escritura DE + 0x10000
	pop de			;50b1
	jr L_50BC		;50b2
escribe_vram_bc:		; Escribe BC bytes de HL en la VRAM DE
	di			;50b4
	push bc			;50b5
	push de			;50b6
	push bc			;50b7
	call vram_escribe		;50b8   ; vram_escribe: Direccion de escritura DE
	pop de			;50bb
L_50BC:
	ld a,e			;50bc   ; primero los C sueltos
	or a			;50bd
	jr z,L_50C3		;50be
	ld b,e			;50c0
	otir		;50c1
L_50C3:
	ld a,d			;50c3   ; luego B bloques de 256
	or a			;50c4
	jr z,L_50CE		;50c5
L_50C7:
	ld b,000h		;50c7
	otir		;50c9
	dec a			;50cb
	jr nz,L_50C7		;50cc
L_50CE:
	pop de			;50ce
	pop bc			;50cf
	ex de,hl			;50d0
	add hl,bc			;50d1
	ex de,hl			;50d2
	ret			;50d3
rellena_vram:		; Escribe B veces A en la VRAM DE
	di			;50d4
	push af			;50d5
	call vram_escribe		;50d6   ; vram_escribe: Direccion de escritura DE
	pop af			;50d9
L_50DA:
	out (c),a		;50da
	djnz L_50DA		;50dc
	ret			;50de
lee_vram:		; Lee B bytes de la VRAM HL a la RAM de HL
	di			;50df
	call vram_lee		;50e0   ; vram_lee: Direccion de lectura HL
	inir		;50e3
	ret			;50e5
vram_escribe_alta:		; Direccion de escritura DE + 0x10000 (R#14 con el bit 16)
	ld a,(00007h)		;50e6   ; el puerto de escritura del VDP (0x98)
	ld c,a			;50e9   ; en C
	inc c			;50ea
	ld a,d			;50eb
	rlca			;50ec
	rlca			;50ed
	and 003h		;50ee
	or 004h		;50f0
	out (c),a		;50f2
	jr L_5102		;50f4
vram_escribe:		; Direccion de escritura DE: R#14 = bits 14-15, luego los 14 bajos con el bit 6
	ld a,(00007h)		;50f6   ; el puerto de escritura del VDP (0x98)
	ld c,a			;50f9   ; en C
	inc c			;50fa
	ld a,d			;50fb
	rlca			;50fc
	rlca			;50fd
	and 003h		;50fe
	out (c),a		;5100
L_5102:
	ld a,08eh		;5102   ; R#14
	out (c),a		;5104
	ld a,d			;5106   ; 0x40: escritura
	and 03fh		;5107
	or 040h		;5109
	out (c),e		;510b
	out (c),a		;510d
	dec c			;510f
	ret			;5110
vram_lee:		; Direccion de lectura HL
	ld a,(00007h)		;5111   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5114   ; en C
	inc c			;5115
	ld a,h			;5116
	rlca			;5117
	rlca			;5118
	and 003h		;5119
	out (c),a		;511b
	ld a,08eh		;511d
	out (c),a		;511f
	ld a,h			;5121
	and 03fh		;5122
	out (c),l		;5124
	out (c),a		;5126
	dec c			;5128
	ret			;5129
estado_0:		; R#15 = 0 (vuelve a leer S#0, el de la BIOS)
	dec c			;512a
	dec c			;512b
	ld a,000h		;512c
	out (c),a		;512e
	ld a,08fh		;5130
	out (c),a		;5132
	ret			;5134
empieza_orden:		; Espera a que acabe la orden de antes y pone R#17 = A con autoincremento; C = puerto 0x9B
	push af			;5135
	call espera_orden		;5136   ; espera_orden: Espera a que S#2 bit 0
	pop af			;5139
	out (c),a		;513a
	ld a,091h		;513c
	out (c),a		;513e
	inc c			;5140
	inc c			;5141
	ret			;5142
espera_orden:		; Espera a que S#2 bit 0 (CE) baje
	call estado_2		;5143   ; estado_2: R#15 = 2
L_5146:
	in a,(c)		;5146
	and 001h		;5148
	jr nz,L_5146		;514a
	ret			;514c
estado_2:		; R#15 = 2
	ld a,(00007h)		;514d   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5150   ; en C
	inc c			;5151
	ld a,002h		;5152
	out (c),a		;5154
	ld a,08fh		;5156
	out (c),a		;5158
	ret			;515a
orden_en_marcha:		; A = S#2 bit 0 (CE)
	call estado_2		;515b   ; estado_2: R#15 = 2
	in a,(c)		;515e
	and 001h		;5160
	ret			;5162
lee_estado_0:		; A = S#0
	ld a,(00007h)		;5163   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5166   ; en C
	inc c			;5167
	ld a,000h		;5168
	out (c),a		;516a
	ld a,08fh		;516c
	out (c),a		;516e
	in a,(c)		;5170
	ret			;5172
espera_vdp:		; Espera a que acabe la orden del VDP en marcha
	push af			;5173
	push bc			;5174
L_5175:
	di			;5175
	call orden_en_marcha		;5176   ; orden_en_marcha: A = S#2 bit 0
	inc c			;5179
	inc c			;517a
	ld b,a			;517b
	call estado_0		;517c   ; estado_0: R#15 = 0
	ei			;517f
	bit 0,b		;5180
	jr nz,L_5175		;5182
	pop bc			;5184
	pop af			;5185
	ret			;5186

; ----------------------------------------------------------------------
; ===== Mensajes: textos en b7:A880 (acabados en 0), letras 8 x 8 en b5:A000 (32 bytes) =====
; ----------------------------------------------------------------------
prepara_texto:		; Banco 5 (la fuente), banderas del texto a cero, color C en 0xCC90 y la posicion DE (en cuadros de 8)
	ld a,005h		;5187
	call pon_banco		;5189   ; banco 5 en 0x8000
	xor a			;518c
	ld (0cce2h),a		;518d
	ld (0cce4h),a		;5190
	ld (0cce5h),a		;5193
	ld (0cce8h),a		;5196
	ld (0cce9h),a		;5199
	ld a,0ffh		;519c   ; con ruido de maquina y velocidad 3
	ld (0cce3h),a		;519e
	ld (0cce7h),a		;51a1
	ld a,003h		;51a4
	ld (0cce6h),a		;51a6
	ld (0ccc2h),de		;51a9
	ld a,c			;51ad   ; el color en los dos nibbles: la mascara de cada punto
	rlca			;51ae   ; los 4 bits bajos arriba (* 16)
	rlca			;51af
	rlca			;51b0
	rlca			;51b1
	or c			;51b2
	ld (0cc90h),a		;51b3
	ld de,(0ccc2h)		;51b6   ; la linea de las letras: 2 cuadros mas abajo
	inc e			;51ba
	inc e			;51bb
	ld (0ccc6h),de		;51bc
	ld de,(0ccc2h)		;51c0
	call L_422A		;51c4
	ld (0cd6ah),hl		;51c7
	ld (0cd6ch),de		;51ca
	ret			;51ce
mensaje:		; Escribe el mensaje L en DE (cuadros de 8) con el color 15; L avanza al siguiente
	ld c,00fh		;51cf
mensaje_color:		; El mensaje L en DE con el color C
	push hl			;51d1
	push bc			;51d2
	push de			;51d3
	ld b,l			;51d4
	call busca_mensaje		;51d5   ; lo busca en el banco 7 y lo copia a 0xD4CB
	pop de			;51d8
	pop bc			;51d9
	call escribe_texto		;51da   ; escribe_texto: Escribe el texto
	pop hl			;51dd
	inc l			;51de
	ret			;51df
escribe_texto_sin_casa:		; Escribe el texto de 0xD4CB sin volver al banco 1 al acabar
	ld a,001h		;51e0
	jr $+5		;51e2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51e4..0x51e6  (2 bytes)
DATA_51E4:
	defb 00eh,00fh	; 51e4

; ======================================================================
; CODIGO 0x51e6..0x584c  (1638 bytes)
; ======================================================================


escribe_texto:		; Escribe el texto: letra a letra, con su espera; CF si se corta con una tecla
	xor a			;51e6
L_51E7:
	ld (0cceah),a		;51e7
	call prepara_texto		;51ea   ; prepara_texto: Banco 5
L_51ED:
	call corta_texto		;51ed   ; tecla y se puede cortar?
	jr c,L_5208		;51f0
	call letra		;51f2   ; una letra o una orden
	jr z,L_51FE		;51f5   ; 0: fin
	call espera_letra		;51f7   ; la espera entre letras
	jr c,L_5208		;51fa
	jr L_51ED		;51fc
L_51FE:
	inc hl			;51fe
	ld a,(0cceah)		;51ff
	or a			;5202
	call z,pon_casa		;5203   ; pon_casa: Banco 1, el de las rutinas de los objetos
	or a			;5206
	ret			;5207
L_5208:
	call pon_casa		;5208   ; pon_casa: Banco 1, el de las rutinas de los objetos
	scf			;520b   ; acarreo: si
	ret			;520c
espera_letra:		; Espera B cuadros (cortando con una tecla si 0xCCE8)
	ld a,b			;520d
	or a			;520e
	ret z			;520f
	ld a,(0cce8h)		;5210
	or a			;5213
	jr nz,L_521B		;5214
	call espera_cuadros		;5216   ; espera_cuadros: Espera B cuadros
	or a			;5219
	ret			;521a
L_521B:
	call espera_o_tecla		;521b   ; espera_o_tecla: Espera B cuadros
	ret			;521e
letra:		; Una letra o una orden del texto
	ld hl,(0cd6ah)		;521f
	ld de,(0cd6ch)		;5222
L_5226:
	ld a,(hl)			;5226
	or a			;5227   ; 0x00: fin
	ld b,000h		;5228
	jr z,L_529B		;522a
	inc hl			;522c
	cp 0ffh		;522d   ; 0xFF: cambia a las letras grandes de dibujo (0xCCE2)
	jp z,texto_letras_dibujo		;522f   ; texto_letras_dibujo: 0xFF
	cp 0fch		;5232   ; 0xFC n: repite el texto n veces
	jp z,texto_repite		;5234   ; texto_repite: 0xFC n
	dec hl			;5237
	ld a,(0cce2h)		;5238
	or a			;523b
	jr nz,L_5292		;523c
	ld a,(hl)			;523e
	inc hl			;523f
	cp 0feh		;5240   ; 0xFE: la ventana de siempre
	jp z,texto_ventana_fija		;5242   ; texto_ventana_fija: 0xFE
	cp 0fdh		;5245   ; 0xFD x y w h: una ventana
	jp z,texto_ventana		;5247   ; texto_ventana: 0xFD x y w h
	cp 0fbh		;524a   ; 0xFB: guarda la ventana
	jp z,texto_guarda_ventana		;524c   ; texto_guarda_ventana: 0xFB
	cp 0fah		;524f   ; 0xFA: borra la ventana guardada
	jp z,texto_borra_ventana		;5251   ; texto_borra_ventana: 0xFA
	cp 0f8h		;5254   ; 0xF8: con o sin espera
	jp z,texto_espera		;5256   ; texto_espera: 0xF8
	cp 0f7h		;5259   ; 0xF7: hiragana / katakana
	jp z,texto_kana		;525b   ; texto_kana: 0xF7
	cp 0f6h		;525e   ; 0xF6: guarda el cursor
	jp z,texto_guarda_cursor		;5260   ; texto_guarda_cursor: 0xF6
	cp 0f5h		;5263   ; 0xF5: vuelve al cursor guardado
	jp z,texto_vuelve_cursor		;5265   ; texto_vuelve_cursor: 0xF5
	cp 0f3h		;5268   ; 0xF3: letras de 16 x 16
	jp z,texto_grandes		;526a   ; texto_grandes: 0xF3
	cp 0f2h		;526d   ; 0xF2 n: velocidad
	jp z,texto_velocidad		;526f   ; texto_velocidad: 0xF2 n
	cp 0f1h		;5272   ; 0xF1: con o sin ruido de maquina
	jp z,texto_ruido		;5274   ; texto_ruido: 0xF1
	cp 0f0h		;5277   ; 0xF0: se puede cortar con una tecla
	jp z,texto_cortable		;5279   ; texto_cortable: 0xF0
	cp 0eeh		;527c   ; 0xEE: ruido y espera a la vez
	jp z,texto_ruido_y_espera		;527e   ; texto_ruido_y_espera: 0xEE
	cp 0edh		;5281   ; 0xED: vuelve al cursor y borra
	jp z,texto_vuelve_y_borra		;5283   ; texto_vuelve_y_borra: 0xED
	cp 00dh		;5286   ; 0x0D: linea nueva
	jp z,texto_linea		;5288   ; texto_linea: 0x0D
	cp 0f4h		;528b   ; 0xF4: pausa de 40 cuadros
	ld b,028h		;528d
	jr z,L_529B		;528f
	dec hl			;5291
L_5292:
	call pinta_letra		;5292   ; una letra: la pinta, suena y espera
	call ruido_letra		;5295   ; ruido_letra: El efecto 1 por cada letra
	call cuadros_por_letra		;5298   ; cuadros_por_letra: B = la espera de cada letra
L_529B:
	ld a,(0cce9h)		;529b   ; repitiendo: vuelve al principio
	or a			;529e
	jr z,L_52A8		;529f
	dec a			;52a1
	ld (0cce9h),a		;52a2
	ld hl,(0cd6ah)		;52a5
L_52A8:
	ld (0cd6ah),hl		;52a8
	ld (0cd6ch),de		;52ab
	ld a,(hl)			;52af
	or a			;52b0
	ret			;52b1
ruido_letra:		; El efecto 1 por cada letra (si estan las dos banderas)
	ld a,(0cce7h)		;52b2
	or a			;52b5
	ret z			;52b6
	ld a,(0cce3h)		;52b7
	or a			;52ba
	ret z			;52bb
	push de			;52bc
	ld a,001h		;52bd
	call efecto_si_otro		;52bf   ; efecto_si_otro: Efecto A salvo que sea el mismo que suena
	pop de			;52c2
	ret			;52c3
cuadros_por_letra:		; B = la espera de cada letra (0xCCE6), 0 sin espera
	ld b,000h		;52c4
	ld a,(0cce3h)		;52c6
	or a			;52c9
	ret z			;52ca
	ld a,(0cce6h)		;52cb
	ld b,a			;52ce
	ret			;52cf
corta_texto:		; CF si se puede cortar y se pulsa algo
	ld a,(0cce8h)		;52d0
	or a			;52d3
	ret z			;52d4
	call L_79E3		;52d5
	or a			;52d8
	ret z			;52d9
	scf			;52da   ; acarreo: si
	ret			;52db
texto_linea:		; 0x0D: vuelve a la X de la ventana, 16 puntos mas abajo
	ld a,(0ccc6h)		;52dc
	add a,002h		;52df
	ld (0ccc6h),a		;52e1
	ld a,(0ccc3h)		;52e4
	rlca			;52e7
	rlca			;52e8
	rlca			;52e9
	ld d,a			;52ea
	ld a,e			;52eb
	add a,010h		;52ec
	ld e,a			;52ee
	jp L_5226		;52ef
texto_repite:		; 0xFC n
	ld a,(hl)			;52f2
	inc hl			;52f3
	dec a			;52f4
	ld (0cce9h),a		;52f5
	ld (0cd6ah),hl		;52f8
	jp L_5226		;52fb
texto_letras_dibujo:		; 0xFF
	ld bc,0cce2h		;52fe
	jp texto_cambia		;5301   ; texto_cambia: Cambia la bandera de BC y sigue
texto_guarda_ventana:		; 0xFB
	push hl			;5304
	ld hl,(0ccc2h)		;5305
	ld (0ccc8h),hl		;5308
	ld hl,(0ccc4h)		;530b
	ld (0cccah),hl		;530e
	pop hl			;5311
	jp L_5226		;5312
texto_vuelve_y_borra:		; 0xED
	call vuelve_cursor		;5315   ; vuelve_cursor: Recupera el cursor y la ventana guardados con 0xF6
texto_borra_ventana:		; 0xFA: copia dos veces el fondo sobre la ventana guardada
	push de			;5318
	push hl			;5319
	call borra_ventana		;531a   ; borra_ventana: Copia
	call borra_ventana		;531d   ; borra_ventana: Copia
	pop hl			;5320
	pop de			;5321
	jp L_5226		;5322
borra_ventana:		; Copia (HMMM) el rectangulo de la ventana guardada desde 8 lineas mas arriba
	ld hl,(0cccah)		;5325
	call L_4237		;5328
	sla l		;532b
	ld (0cc84h),hl		;532d
	ld hl,(0ccc8h)		;5330
	call L_4237		;5333
	ld d,h			;5336
	ld a,l			;5337
	sub 008h		;5338
	ld e,a			;533a
	call espera_cuadro		;533b   ; espera_cuadro: Espera a la siguiente interrupcion
	call copia_hmmm		;533e   ; copia_hmmm: HMMM
	call espera_vdp		;5341   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call espera_cuadro		;5344   ; espera_cuadro: Espera a la siguiente interrupcion
	ret			;5347
texto_espera:		; 0xF8
	ld bc,0cce3h		;5348
	jr texto_cambia		;534b
texto_kana:		; 0xF7
	ld bc,0cce4h		;534d
	jr texto_cambia		;5350
texto_guarda_cursor:		; 0xF6
	push hl			;5352
	ld (0cccch),de		;5353
	ld hl,(0ccc6h)		;5357
	ld (0ccceh),hl		;535a
	ld hl,(0ccc2h)		;535d
	ld (0ccd0h),hl		;5360
	pop hl			;5363
	jp L_5226		;5364
texto_vuelve_cursor:		; 0xF5
	call vuelve_cursor		;5367   ; vuelve_cursor: Recupera el cursor y la ventana guardados con 0xF6
	jp L_5226		;536a
vuelve_cursor:		; Recupera el cursor y la ventana guardados con 0xF6
	push hl			;536d
	ld de,(0cccch)		;536e
	ld hl,(0ccceh)		;5372
	ld (0ccc6h),hl		;5375
	ld hl,(0ccd0h)		;5378
	ld (0ccc2h),hl		;537b
	pop hl			;537e
	ret			;537f
texto_grandes:		; 0xF3
	ld bc,0cce5h		;5380
	jr texto_cambia		;5383
texto_velocidad:		; 0xF2 n
	ld a,(hl)			;5385
	inc hl			;5386
	ld (0cce6h),a		;5387
	jp L_5226		;538a
texto_ruido:		; 0xF1
	ld bc,0cce7h		;538d
	jr texto_cambia		;5390
texto_cortable:		; 0xF0
	ld bc,0cce8h		;5392
	jr texto_cambia		;5395
texto_ruido_y_espera:		; 0xEE
	ld bc,0cce7h		;5397
	call cambia_bandera		;539a   ; cambia_bandera
	ld bc,0cce3h		;539d
	jr texto_cambia		;53a0
texto_cambia:		; Cambia la bandera de BC y sigue
	call cambia_bandera		;53a2   ; cambia_bandera
	jp L_5226		;53a5
cambia_bandera:		; (BC) = no (BC)
	ld a,(bc)			;53a8
	cpl			;53a9
	ld (bc),a			;53aa
	ret			;53ab
texto_ventana_fija:		; 0xFE: ventana en (2, 3) de 0x11 x 4
	ld de,01104h		;53ac
	ld (0ccc4h),de		;53af
	ld de,00203h		;53b3
	ld (0ccc2h),de		;53b6
	push de			;53ba
	inc e			;53bb
	inc e			;53bc
	ld (0ccc6h),de		;53bd
	pop de			;53c1
	call L_422A		;53c2
	jr L_53E2		;53c5
texto_ventana:		; 0xFD x y w h
	ld d,(hl)			;53c7
	inc hl			;53c8
	ld e,(hl)			;53c9
	inc hl			;53ca
	ld (0ccc2h),de		;53cb
	push de			;53cf
	inc e			;53d0
	inc e			;53d1
	ld (0ccc6h),de		;53d2
	pop de			;53d6
	ld b,(hl)			;53d7
	inc hl			;53d8
	ld c,(hl)			;53d9
	inc hl			;53da
	ld (0ccc4h),bc		;53db
	call L_422A		;53df
L_53E2:
	push de			;53e2
	push hl			;53e3
	call marco_de_ventana		;53e4   ; pinta el marco
	pop hl			;53e7
	pop de			;53e8
	jp L_5226		;53e9
byte_por_8:		; A = (HL) * 8; HL avanza (sin uso)
	ld a,(hl)			;53ec
	inc hl			;53ed
	rlca			;53ee
	rlca			;53ef
	rlca			;53f0
	ret			;53f1
pinta_letra:		; Pinta la letra de (HL) en DE y avanza 8 a la derecha
	ld a,(0cce2h)		;53f2
	or a			;53f5
	jp z,L_5416		;53f6
	ld a,(hl)			;53f9   ; las de dibujo: su numero + 0x80, con HMMC
	push hl			;53fa
	add a,080h		;53fb
	call L_54A7		;53fd
	call tamano_8		;5400   ; tamano_8: Ordenes de 8 x 8
	push de			;5403
	ld b,020h		;5404
	call pinta_hmmc_mascara		;5406   ; pinta_hmmc_mascara: HMMC con cada byte pasado por la mascara de 0xCC90
	pop de			;5409
	call x_mas_8		;540a   ; x_mas_8: D + 8
	jr nz,L_5413		;540d
	ld a,e			;540f
	add a,008h		;5410
	ld e,a			;5412
L_5413:
	pop hl			;5413
	inc hl			;5414
	ret			;5415
L_5416:
	ld a,(0cce5h)		;5416   ; grandes?
	or a			;5419
	jr nz,letra_grande		;541a
	ld a,(hl)			;541c
L_541D:
	push hl			;541d
	call dir_letra		;541e   ; las normales con LMMC (dos puntos por byte)
	call tamano_8		;5421   ; tamano_8: Ordenes de 8 x 8
	push de			;5424
	call ajusta_tenten		;5425   ; ajusta_tenten: 0x7E/0x7F
	ld b,020h		;5428
	call pinta_lmmc_nibbles		;542a   ; pinta_lmmc_nibbles: LMMC con TIMP
	ld a,d			;542d
	pop de			;542e
	ld d,a			;542f
	call x_mas_8		;5430   ; x_mas_8: D + 8
	pop hl			;5433
	inc hl			;5434
	ld a,(hl)			;5435   ; detras 0xDE/0xDF (tenten, maru): van encima de la misma
	cp 0deh		;5436
	jr c,L_543E		;5438
	cp 0e0h		;543a
	jr c,L_541D		;543c
L_543E:
	ret			;543e
letra_grande:		; La letra al doble: la pinta pequena en (0xC8, 0xE0) y la copia agrandada
	ld a,(hl)			;543f
	push de			;5440
	push de			;5441
	push af			;5442
	push hl			;5443
	ld hl,0e0c0h		;5444
	ld de,01010h		;5447
	ld b,000h		;544a
	call rellena_hmmv		;544c   ; rellena_hmmv: HMMV
	ld a,(0cc90h)		;544f
	ld (0ccebh),a		;5452
	ld a,011h		;5455
	ld (0cc90h),a		;5457
	pop hl			;545a
	pop af			;545b
	push af			;545c
	push hl			;545d
	ld de,0e1c9h		;545e
	call L_541D		;5461
	ld a,(0ccebh)		;5464
	ld (0cc90h),a		;5467
	pop hl			;546a
	pop af			;546b
	ld de,0e0c8h		;546c
	call L_541D		;546f
	ld (0ccech),hl		;5472
	pop de			;5475
	ld hl,00a10h		;5476
	ld (0cc84h),hl		;5479
	ld a,e			;547c
	sub 008h		;547d
	ld e,a			;547f
	ld hl,0e0c0h		;5480
	call copia_lmmm_tras		;5483   ; copia_lmmm_tras: LMMM con TIMP
	pop de			;5486
	ld hl,(0ccech)		;5487
	ld a,(hl)			;548a
	call x_mas_8		;548b   ; x_mas_8: D + 8
	ret			;548e
x_mas_8:		; D + 8
	ld a,d			;548f
	add a,008h		;5490
	ld d,a			;5492
	ret			;5493
ajusta_tenten:		; 0x7E/0x7F (tenten, maru) suben un poco y vuelven 8 atras
	cp 07eh		;5494
	ret c			;5496
	cp 080h		;5497
	ret nc			;5499
	ld a,e			;549a
	sub 007h		;549b
	ld e,a			;549d
	ld a,d			;549e
	sub 008h		;549f
	ld d,a			;54a1
	ret			;54a2
dir_letra:		; HL = la letra A en b5:A000 (32 bytes cada una)
	call numero_de_letra		;54a3   ; numero_de_letra: El codigo del texto -> la letra de la fuente
	ret c			;54a6
L_54A7:
	ld l,a			;54a7   ; HL = A
	ld h,000h		;54a8
	add hl,hl			;54aa   ; * 32
	add hl,hl			;54ab
	add hl,hl			;54ac
	add hl,hl			;54ad
	add hl,hl			;54ae
	ld bc,0a000h		;54af
	add hl,bc			;54b2
	or a			;54b3
	ret			;54b4
numero_de_letra:		; El codigo del texto -> la letra de la fuente: 0x20-0x5F -> 0-0x3F, 0xA0-0xDF -> 0x40-0x7F (+0x60 en hiragana)
	cp 020h		;54b5
	ret c			;54b7
	cp 060h		;54b8
	jr c,L_54C6		;54ba
	cp 0a0h		;54bc
	jr c,L_54C4		;54be
	cp 0e0h		;54c0
	jr c,L_54CA		;54c2
L_54C4:
	xor a			;54c4
	ret			;54c5
L_54C6:
	sub 020h		;54c6
	or a			;54c8
	ret			;54c9
L_54CA:
	sub 060h		;54ca
	cp 07eh		;54cc
	jr nc,L_54DC		;54ce
	push bc			;54d0
	ld c,a			;54d1
	ld a,(0cce4h)		;54d2
	or a			;54d5
	jr z,L_54DA		;54d6
	ld a,060h		;54d8
L_54DA:
	add a,c			;54da
	pop bc			;54db
L_54DC:
	or a			;54dc
	ret			;54dd
marco_de_ventana:		; Pinta el marco de la ventana 0xCCC2/0xCCC4
	ld de,(0ccc2h)		;54de
	dec d			;54e2
	dec e			;54e3
	dec e			;54e4
	ld bc,(0ccc4h)		;54e5
	sla c		;54e9
	inc c			;54eb
	call pinta_marco		;54ec   ; pinta_marco: El marco
	ld a,001h		;54ef
	ld (0ccc1h),a		;54f1
	ret			;54f4
quita_ventana:		; Si hay ventana pintada (0xCCC1), repone lo de debajo (b0:56CF)
	push af			;54f5
	ld a,(0ccc1h)		;54f6
	or a			;54f9
	call nz,repinta_fondo		;54fa   ; repinta_fondo: Repinta las casillas que no son de delante
	xor a			;54fd
	ld (0ccc1h),a		;54fe
	call pon_casa		;5501   ; pon_casa: Banco 1, el de las rutinas de los objetos
	pop af			;5504
	ret			;5505
limpia_ventana:		; Rellena la ventana con 0x11 (sin uso)
	call rectangulo_ventana		;5506   ; rectangulo_ventana: HL = esquina, DE = tamano de la ventana en puntos
	ld b,011h		;5509
	call rellena_hmmv		;550b   ; rellena_hmmv: HMMV
	ret			;550e
rectangulo_ventana:		; HL = esquina, DE = tamano de la ventana en puntos
	ld hl,(0ccc2h)		;550f
	dec l			;5512
	call L_4237		;5513
	ld de,(0ccc4h)		;5516
	sla e		;551a
	inc e			;551c
	call L_422A		;551d
	ret			;5520
esconde_sprites_ventana:		; Esconde los sprites que caen dentro de la ventana (Y = 0xEE)
	push iy		;5521
	push bc			;5523
	push de			;5524
	push hl			;5525
	call rectangulo_ventana		;5526   ; rectangulo_ventana: HL = esquina, DE = tamano de la ventana en puntos
	ld a,h			;5529
	add a,d			;552a
	ld d,a			;552b
	ld a,l			;552c
	add a,e			;552d
	ld e,a			;552e
	ld a,h			;552f
	sub 010h		;5530
	ld h,a			;5532
	ld a,l			;5533
	sub 010h		;5534
	ld l,a			;5536
	ld iy,0cd80h		;5537
	ld b,020h		;553b
L_553D:
	ld a,(iy+000h)		;553d
	cp l			;5540
	jr c,L_5553		;5541
	cp e			;5543
	jr nc,L_5553		;5544
	ld a,(iy+001h)		;5546
	cp h			;5549
	jr c,L_5553		;554a
	cp d			;554c
	jr nc,L_5553		;554d
	ld (iy+000h),0eeh		;554f
L_5553:
	inc iy		;5553
	inc iy		;5555
	inc iy		;5557
	inc iy		;5559
	djnz L_553D		;555b
	call sprites_a_vram		;555d   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	pop hl			;5560
	pop de			;5561
	pop bc			;5562
	pop iy		;5563
	ret			;5565
pinta_marco:		; El marco: esquinas, lados y centro copiados de la fila 0xC8 de la pagina
	push bc			;5566
	push de			;5567
	push hl			;5568
	call esconde_sprites_ventana		;5569   ; esconde_sprites_ventana: Esconde los sprites que caen dentro de la ventana
	call tamano_8		;556c   ; tamano_8: Ordenes de 8 x 8
	call L_422A		;556f
	ld h,000h		;5572
	call linea_de_marco		;5574   ; linea_de_marco: Una fila del marco
L_5577:
	ld h,018h		;5577
	call linea_de_marco		;5579   ; linea_de_marco: Una fila del marco
	dec c			;557c
	jr nz,L_5577		;557d
	ld h,030h		;557f
	call linea_de_marco		;5581   ; linea_de_marco: Una fila del marco
	call espera_vdp		;5584   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	pop hl			;5587
	pop de			;5588
	pop bc			;5589
	ret			;558a
linea_de_marco:		; Una fila del marco: el trozo de la izquierda, B del centro y el de la derecha
	push bc			;558b
	push de			;558c
	ld l,0c8h		;558d
	call trozo_de_marco		;558f   ; trozo_de_marco: Copia 8 x 8 con TIMP y avanza 8
	ld a,h			;5592
	add a,008h		;5593
	ld h,a			;5595
L_5596:
	call trozo_de_marco		;5596   ; trozo_de_marco: Copia 8 x 8 con TIMP y avanza 8
	djnz L_5596		;5599
	ld a,h			;559b
	add a,008h		;559c
	ld h,a			;559e
	call trozo_de_marco		;559f   ; trozo_de_marco: Copia 8 x 8 con TIMP y avanza 8
	pop de			;55a2
	pop bc			;55a3
	ld a,e			;55a4
	add a,008h		;55a5
	ld e,a			;55a7
	ret			;55a8
trozo_de_marco:		; Copia 8 x 8 con TIMP y avanza 8
	push bc			;55a9
	push de			;55aa
	call copia_lmmm_tras		;55ab   ; copia_lmmm_tras: LMMM con TIMP
	pop de			;55ae
	pop bc			;55af
	ld a,d			;55b0
	add a,008h		;55b1
	ld d,a			;55b3
	ret			;55b4

; ----------------------------------------------------------------------
; ===== Cambio de pantalla: 16 x 9 casillas de 16 x 16 en 0xCE00, su choque en 0xCE90 =====
; ----------------------------------------------------------------------
sale_de_la_pantalla:		; El protagonista toca un borde: la pantalla de al lado en el mapa y la monta
	call pon_casa		;55b5   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0ab21h		;55b8
	call pantalla_de_al_lado		;55bb   ; la de al lado (0xCC8E)
	ld hl,(0cc8eh)		;55be
	ld (0ccefh),hl		;55c1
entra_en_pantalla:		; Monta la pantalla de 0xCC8E: casillas, paleta si cambia la zona, objetos y sprites
	call pon_casa		;55c4   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call descomprime_pantalla		;55c7   ; descomprime la pantalla
	xor a			;55ca
	ld (0cd07h),a		;55cb
	ld (0cd03h),a		;55ce
	ld a,(0cc9fh)		;55d1   ; la zona de la pantalla de antes (0xCC9F) contra la nueva (0xCD06)
	ld c,a			;55d4
	ld a,(0cd09h)		;55d5
	or a			;55d8
	jr nz,L_55E1		;55d9
	ld a,(0cd06h)		;55db
	cp c			;55de
	jr z,L_55EC		;55df
L_55E1:
	ld a,c			;55e1
	cp 0ffh		;55e2
	call nz,aparece_desde		;55e4   ; zona nueva: funde y pone su paleta
	call empieza_fundido		;55e7   ; empieza_fundido: Fundido de entrada
	jr L_55EF		;55ea
L_55EC:
	call paleta_negra		;55ec   ; la misma zona: la paleta tal cual
L_55EF:
	jr L_55F4		;55ef
L_55F1:
	call descomprime_pantalla		;55f1   ; descomprime_pantalla: La entrada del mapa
L_55F4:
	call pon_casa		;55f4   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_7351		;55f7
	call L_7554		;55fa
	call 0832ch		;55fd
	call sin_sprites		;5600   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call pinta_pantalla		;5603   ; pinta las casillas
	call objetos_de_pantalla		;5606   ; objetos_de_pantalla: Vacia la lista de patrones
	call paleta_de_zona		;5609   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call colores_de_d258		;560c   ; colores_de_d258: Los 6 colores de 0xD258
	call pon_casa		;560f   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_6C57		;5612   ; los objetos de la pantalla
	call paleta_sin_fundido		;5615   ; paleta_sin_fundido: Pone la paleta sin oscurecer
	call sprites_a_vram		;5618   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	xor a			;561b
	ld (0cceeh),a		;561c
	xor a			;561f
	ld (0cd09h),a		;5620
	call pon_casa		;5623   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;5626
pantalla_de_al_lado:		; Si el protagonista esta en un borde (X 0 / 0xF0, Y 0 / 0x70) mueve 0xCC8E a la de al lado y le pone en el borde de enfrente
	call pon_casa		;5627   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld hl,(0cc8eh)		;562a
	ld de,(0cca1h)		;562d
	ld a,(0cca2h)		;5631
	or a			;5634
	jr z,L_5646		;5635
	cp 0f0h		;5637   ; borde derecho
	jr z,L_564F		;5639
	ld a,(0cca1h)		;563b   ; borde de arriba
	or a			;563e
	jr z,L_5658		;563f
	cp 070h		;5641   ; borde de abajo
	jr z,L_5661		;5643
	ret			;5645
L_5646:
	ld b,001h		;5646   ; izquierda: una entrada atras y X = 0xF0
	call entrada_anterior		;5648   ; entrada_anterior: B entradas atras en el mapa
	ld d,0f0h		;564b
	jr L_5668		;564d
L_564F:
	ld b,001h		;564f   ; derecha: una adelante y X = 0
	call entrada_siguiente		;5651   ; entrada_siguiente: B entradas adelante en el mapa
	ld d,000h		;5654
	jr L_5668		;5656
L_5658:
	ld b,00ah		;5658   ; arriba: 10 atras (el mapa tiene 10 de ancho) e Y = 0x70
	call entrada_anterior		;565a   ; entrada_anterior: B entradas atras en el mapa
	ld e,070h		;565d
	jr L_5668		;565f
L_5661:
	ld b,00ah		;5661   ; abajo: 10 adelante e Y = 0
	call entrada_siguiente		;5663   ; entrada_siguiente: B entradas adelante en el mapa
	ld e,000h		;5666
L_5668:
	ld (0cc8eh),hl		;5668
	ld (0cca1h),de		;566b
	ret			;566f
entrada_siguiente:		; B entradas adelante en el mapa (saltando los separadores 0xF0-0xFE)
	inc hl			;5670
	ld a,(hl)			;5671
	cp 0f0h		;5672
	jr c,entrada_siguiente		;5674
	inc a			;5676
	jr z,entrada_siguiente		;5677
	djnz entrada_siguiente		;5679
	ret			;567b
entrada_anterior:		; B entradas atras en el mapa
	dec hl			;567c
	ld a,(hl)			;567d
	cp 0f0h		;567e
	jr c,entrada_anterior		;5680
	inc a			;5682
	jr z,entrada_anterior		;5683
	djnz entrada_anterior		;5685
	ret			;5687
pinta_pantalla:		; Toma el juego de casillas (0xCD05) y la zona (0xCD06) nuevos y pinta las 144 casillas
	ld a,(0cc9eh)		;5688
	ld c,a			;568b
	ld a,(0cc9fh)		;568c
	ld b,a			;568f
	push bc			;5690
	ld a,(0cd05h)		;5691
	ld (0cc9eh),a		;5694
	ld a,(0cd06h)		;5697
	ld (0cc9fh),a		;569a
	call banco_de_casillas		;569d   ; banco_de_casillas: Banco 2 o 3 segun el bit 1 del juego de casillas
	pop bc			;56a0
	call sin_sprites		;56a1   ; sin_sprites: Borra los atributos y los copia a la VRAM
	ld a,(0cc9fh)		;56a4   ; si cambia la zona, borra la zona de juego
	cp b			;56a7
	call nz,borra_zona_juego		;56a8   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	call pinta_casillas		;56ab   ; pinta_casillas: Pinta las 9 filas de 16 casillas de 0xCE00
	ret			;56ae
banco_de_casillas:		; Banco 2 o 3 segun el bit 1 del juego de casillas
	ld a,(0cc9eh)		;56af
	and 002h		;56b2
	ld a,002h		;56b4
	jr z,L_56BA		;56b6
	ld a,003h		;56b8
L_56BA:
	call pon_banco		;56ba   ; banco 3 en 0x8000
	ret			;56bd
borra_zona_juego:		; Rellena con 0 las 0x90 lineas de arriba (la zona de juego)
	ld e,090h		;56be
	jr L_56C4		;56c0
borra_pantalla:		; Rellena con 0 las 0xBF lineas
	ld e,0bfh		;56c2
L_56C4:
	ld hl,00000h		;56c4
	ld d,000h		;56c7
	ld b,011h		;56c9
	call rellena_hmmv		;56cb   ; rellena_hmmv: HMMV
	ret			;56ce
repinta_fondo:		; Repinta las casillas que no son de delante (bit 1 del choque): quita la ventana
	ld a,001h		;56cf
	jr L_56D4		;56d1
pinta_casillas:		; Pinta las 9 filas de 16 casillas de 0xCE00
	xor a			;56d3
L_56D4:
	ld (0cd3bh),a		;56d4
	call tamano_16		;56d7   ; tamano_16: Ordenes de 16 x 16
	call banco_de_casillas		;56da   ; banco_de_casillas: Banco 2 o 3 segun el bit 1 del juego de casillas
	ld hl,0ce00h		;56dd
	ld e,000h		;56e0
L_56E2:
	ld d,000h		;56e2
L_56E4:
	ld a,(0cd3bh)		;56e4
	or a			;56e7
	jr z,L_56F5		;56e8
	push hl			;56ea
	ld bc,00090h		;56eb   ; repintando: salta las que tienen el bit 1 en el choque (0xCE90)
	add hl,bc			;56ee
	ld a,(hl)			;56ef
	pop hl			;56f0
	and 002h		;56f1
	jr nz,L_56F9		;56f3
L_56F5:
	ld a,(hl)			;56f5
	call pinta_casilla		;56f6   ; pinta_casilla: La casilla A en DE
L_56F9:
	inc hl			;56f9
	ld a,d			;56fa
	add a,010h		;56fb
	ld d,a			;56fd
	jr nz,L_56E4		;56fe
	ld a,e			;5700
	add a,010h		;5701
	ld e,a			;5703
	cp 090h		;5704
	jr c,L_56E2		;5706
	ret			;5708
pinta_casilla:		; La casilla A en DE: 128 bytes (16 x 16 a 4 bits) del banco 2/3, 0x8000 o 0xA000 segun el bit 0 del juego
	push de			;5709
	push hl			;570a
	push de			;570b
	call tamano_16		;570c   ; tamano_16: Ordenes de 16 x 16
	ld l,a			;570f   ; HL = A
	ld h,000h		;5710
	add hl,hl			;5712   ; * 32
	add hl,hl			;5713
	add hl,hl			;5714
	add hl,hl			;5715
	add hl,hl			;5716
	add hl,hl			;5717   ; * 4
	add hl,hl			;5718
	ld de,08000h		;5719   ; mitad baja o alta del banco
	ld a,(0cc9eh)		;571c
	and 001h		;571f
	jr z,L_5726		;5721
	ld de,0a000h		;5723
L_5726:
	add hl,de			;5726
	pop de			;5727
	ld b,080h		;5728
	call pinta_hmmc		;572a   ; pinta_hmmc: HMMC
	pop hl			;572d
	pop de			;572e
	ret			;572f
descomprime_pantalla:		; La entrada del mapa (0xCC8E: mapa en los 4 bits bajos, pantalla en el byte de detras) a 0xCE00 y su choque a 0xCE90
	call pon_casa		;5730   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld hl,(0cc8eh)		;5733
	ld a,(hl)			;5736
	and 00fh		;5737
	ld d,a			;5739
	inc hl			;573a
	ld e,(hl)			;573b
	ld (0cd51h),de		;573c
	ld hl,08004h		;5740   ; mapas 0 y 1: banco 6 desde 0x8004
	ld c,006h		;5743
	cp 002h		;5745
	jr c,L_5750		;5747
	dec d			;5749   ; mapas 2 en adelante: banco 7 desde 0xB604
	dec d			;574a
	ld hl,0b604h		;574b
	ld c,007h		;574e
L_5750:
	ld a,c			;5750
	call pon_banco		;5751   ; pon_banco: A = banco de 16 KB en 0x8000-0xBFFF
	call salta_pantallas		;5754   ; salta E pantallas
	call descomprime		;5757   ; descomprime: Pantalla comprimida de HL a 0xCE00. Primer byte
	call choque_de_casillas		;575a   ; choque_de_casillas: El byte de choque de cada una de las 144 casillas, desde la tabla del
	call pon_casa		;575d   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;5760
choque_de_casillas:		; El byte de choque de cada una de las 144 casillas, desde la tabla del juego (b7:A300 + juego * 64)
	ld a,007h		;5761
	call pon_banco		;5763   ; banco 7 en 0x8000
	ld ix,0ce00h		;5766
	ld iy,0ce90h		;576a
	ld a,(0cd05h)		;576e
	ld l,a			;5771   ; HL = A
	ld h,000h		;5772
	add hl,hl			;5774   ; * 32
	add hl,hl			;5775
	add hl,hl			;5776
	add hl,hl			;5777
	add hl,hl			;5778
	add hl,hl			;5779
	ld de,0a300h		;577a
	add hl,de			;577d
	ex de,hl			;577e
	ld b,090h		;577f
L_5781:
	ld l,(ix+000h)		;5781
	ld h,000h		;5784
	add hl,de			;5786
	ld a,(hl)			;5787
	ld (iy+000h),a		;5788
	inc ix		;578b
	inc iy		;578d
	djnz L_5781		;578f
	ret			;5791
salta_pantallas:		; Salta DE pantallas comprimidas (cada una acaba en 0xFF)
	ld bc,04000h		;5792
L_5795:
	ld a,d			;5795   ; DE = 0?
	or e			;5796
	ret z			;5797
	ld a,0ffh		;5798
	cpir		;579a
	dec de			;579c
	jr L_5795		;579d
descomprime:		; Pantalla comprimida de HL a 0xCE00. Primer byte: juego de casillas (bits 0-2) y zona (3-7: paleta y musica); 0xFE = vacia
	ld de,0ce00h		;579f
	ld a,(hl)			;57a2
	cp 0feh		;57a3
	jp z,pantalla_vacia		;57a5   ; pantalla_vacia: 0xFE
	ld a,(hl)			;57a8
	and 007h		;57a9
	ld (0cd05h),a		;57ab
	ld a,(hl)			;57ae
	rrca			;57af
	rrca			;57b0
	rrca			;57b1
	and 01fh		;57b2
	ld (0cd06h),a		;57b4
	inc hl			;57b7
L_57B8:
	ld a,(hl)			;57b8   ; 0xFF: fin
	cp 0ffh		;57b9
	ret z			;57bb
	and 0c0h		;57bc   ; 0x00-0x3F: la casilla tal cual
	jr nz,L_57C4		;57be
	ldi		;57c0
	jr L_57B8		;57c2
L_57C4:
	cp 040h		;57c4   ; 0x40 + c, n: la casilla c n veces
	jr z,L_57D3		;57c6
	cp 080h		;57c8   ; 0x80 + c: la casilla c dos veces
	jr z,L_57FD		;57ca
	cp 0c0h		;57cc   ; 0xC0 + c, n: n casillas c + (2 bits) de los bytes de detras
	jr z,L_5807		;57ce
L_57D0:
	inc hl			;57d0
L_57D1:
	jr L_57B8		;57d1
L_57D3:
	ld a,(hl)			;57d3
	and 03fh		;57d4
	ld c,a			;57d6
	inc hl			;57d7
	ld a,(hl)			;57d8
	and 07fh		;57d9
	ld b,a			;57db
	jr z,L_57D0		;57dc
	bit 7,(hl)		;57de   ; n con el bit 7: alternando c y el byte de detras
	inc hl			;57e0
	jr nz,L_57EA		;57e1
	ld a,c			;57e3
L_57E4:
	ld (de),a			;57e4
	inc de			;57e5
	djnz L_57E4		;57e6
	jr L_57B8		;57e8
L_57EA:
	ld a,c			;57ea
	ex af,af'			;57eb
	ld a,(hl)			;57ec
	and 03fh		;57ed
	inc hl			;57ef
L_57F0:
	ex af,af'			;57f0
	ld (de),a			;57f1
	inc de			;57f2
	dec b			;57f3
	jr z,L_57FB		;57f4
	ex af,af'			;57f6
	ld (de),a			;57f7
	inc de			;57f8
	djnz L_57F0		;57f9
L_57FB:
	jr L_57B8		;57fb
L_57FD:
	ld a,(hl)			;57fd
	and 03fh		;57fe
	inc hl			;5800
	ld (de),a			;5801
	inc de			;5802
	ld (de),a			;5803
	inc de			;5804
	jr L_57B8		;5805
L_5807:
	ld a,(hl)			;5807
	inc hl			;5808
	and 03fh		;5809
	ld c,a			;580b
	ld b,(hl)			;580c
	inc hl			;580d
L_580E:
	ld a,(hl)			;580e
	inc hl			;580f
	call dos_bits		;5810   ; dos_bits: La casilla c + los 2 bits altos de A
	jr z,L_57D1		;5813
	call dos_bits		;5815   ; dos_bits: La casilla c + los 2 bits altos de A
	jr z,L_57D1		;5818
	call dos_bits		;581a   ; dos_bits: La casilla c + los 2 bits altos de A
	jr z,L_57D1		;581d
	call dos_bits		;581f   ; dos_bits: La casilla c + los 2 bits altos de A
	jr z,L_57D1		;5822
	jr L_580E		;5824
dos_bits:		; La casilla c + los 2 bits altos de A
	rlca			;5826
	rlca			;5827
	push af			;5828
	and 003h		;5829
	add a,c			;582b
	ld (de),a			;582c
	inc de			;582d
	pop af			;582e
	dec b			;582f
	ret			;5830
pantalla_vacia:		; 0xFE: las 144 casillas a 0
	ld b,090h		;5831
	xor a			;5833
L_5834:
	ld (de),a			;5834
	inc de			;5835
	djnz L_5834		;5836
	xor a			;5838
	ld (0cd05h),a		;5839
	ld (0cd06h),a		;583c
	ret			;583f
copia_paletas_de_zona:		; Copia la paleta de cada zona (b0:584C) a 0xD032
	ld hl,0584ch		;5840
	ld de,0d032h		;5843
	ld bc,0001eh		;5846
	ldir		;5849
	ret			;584b

; ----------------------------------------------------------------------
; DATOS paleta_de_zona (tramo): La paleta (1-15) de cada una de las 30 zonas;
;   va a 0xD032
;   0x584c..0x5861  (21 bytes)  de 0x584c..0x586a (30 bytes)
DATA_paleta_de_zona:
	defb 006h,001h,002h,003h,005h,004h,007h,008h,009h,00fh,00ah,00bh,00ch,00dh,010h,011h	; 584c  ................
	defb 016h,017h,000h,023h,022h	; 585c

; ======================================================================
; CODIGO 0x5861..0x5a09  (424 bytes)
; ======================================================================


borra_d258:		; Los 3 bytes de 0xD258 a 0
	ld hl,0d258h		;5861
	ld b,003h		;5864
	xor a			;5866
	call L_4462		;5867
	ret			;586a
copia_a_d258:		; Copia 3 bytes de HL a 0xD258
	ld de,0d258h		;586b
	ld bc,00003h		;586e
	ldir		;5871
	ret			;5873
colores_de_d258:		; Los 6 colores de 0xD258 (nibbles) a 0xD020
	ld hl,0d258h		;5874
nibbles_a_colores:		; 6 nibbles de HL a 0xD020
	ld de,0d020h		;5877
	ld b,006h		;587a
	ld c,000h		;587c
L_587E:
	call siguiente_nibble		;587e   ; siguiente_nibble: El siguiente nibble de HL
	ld (de),a			;5881
	inc de			;5882
	djnz L_587E		;5883
	ret			;5885
paleta_de_zona_ya:		; La paleta de la zona sin fundido
	call paleta_de_zona		;5886   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	xor a			;5889
	ld (0cd04h),a		;588a
	call paleta_16		;588d   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ret			;5890
paleta_de_zona:		; La paleta de la zona 0xCC9F en 0xD002 (16 colores x R, B, V): los 6 primeros de b0:5A09 (o 5A1B en la zona 0x14) y 8 de b7:A400
	ld a,007h		;5891
	call pon_banco		;5893   ; banco 7 en 0x8000
	ld hl,0d002h		;5896
	xor a			;5899
	ld b,006h		;589a
	call L_4462		;589c
	ld hl,05a09h		;589f
	ld a,(0cc9fh)		;58a2   ; zona 0x14: otros 6 primeros
	cp 014h		;58a5
	jr nz,L_58AC		;58a7
	ld hl,05a1bh		;58a9
L_58AC:
	ld de,0d020h		;58ac
	ld bc,00012h		;58af
	ldir		;58b2
	ld a,(0cc9fh)		;58b4   ; la paleta de la zona (0xD032) - 1
	ld l,a			;58b7   ; HL = A
	ld h,000h		;58b8
	ld de,0d032h		;58ba
	add hl,de			;58bd
	ld l,(hl)			;58be
	ld h,000h		;58bf
	dec l			;58c1   ; * 12: 8 colores a 4 bits
	add hl,hl			;58c2   ; * 4
	add hl,hl			;58c3
	ld d,h			;58c4
	ld e,l			;58c5
	add hl,hl			;58c6
	add hl,de			;58c7
	ld de,0a400h		;58c8
	add hl,de			;58cb
	ld b,003h		;58cc   ; tres componentes
	ld c,000h		;58ce
	ld de,0d008h		;58d0
L_58D3:
	push bc			;58d3
	push de			;58d4
	ld b,008h		;58d5   ; 8 colores, cada uno 3 bytes mas alla
L_58D7:
	call siguiente_nibble		;58d7   ; siguiente_nibble: El siguiente nibble de HL
	ld (de),a			;58da
	inc de			;58db
	inc de			;58dc
	inc de			;58dd
	djnz L_58D7		;58de
	pop de			;58e0
	pop bc			;58e1
	inc de			;58e2
	djnz L_58D3		;58e3
	ret			;58e5
siguiente_nibble:		; El siguiente nibble de HL (alto, luego bajo; C bit 0 dice cual)
	ld a,(hl)			;58e6
	bit 0,c		;58e7
	jr nz,L_58F4		;58e9
	rrca			;58eb   ; los 4 bits altos abajo (/ 16)
	rrca			;58ec
	rrca			;58ed
	rrca			;58ee
	and 00fh		;58ef
	set 0,c		;58f1
	ret			;58f3
L_58F4:
	and 00fh		;58f4
	res 0,c		;58f6
	inc hl			;58f8
	ret			;58f9
paleta_sin_fundido:		; Pone la paleta sin oscurecer (si no esta fundiendo)
	ld a,(0cd03h)		;58fa
	or a			;58fd
	ret nz			;58fe
	ld a,000h		;58ff
	ld (0cd04h),a		;5901
	call paleta_16		;5904   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ret			;5907
empieza_fundido:		; Fundido de entrada: oscuridad 7 y cuenta 0xFF
	ld a,001h		;5908
	ld (0cd07h),a		;590a
	ld (0cd03h),a		;590d
	ld a,007h		;5910
	ld (0cd04h),a		;5912
	ld a,0ffh		;5915
	ld (0cd08h),a		;5917
	ret			;591a
paleta_negra:		; Los 16 colores a negro
	ld hl,00000h		;591b
	ld de,00000h		;591e
L_5921:
	call pon_color_paleta		;5921   ; pon_color_paleta: Color L de la paleta
	inc l			;5924
	ld a,l			;5925
	cp 010h		;5926
	jr c,L_5921		;5928
	ld a,007h		;592a
	ld (0cd04h),a		;592c
	ret			;592f
aparece:		; Fundido de negro a la paleta (8 pasos, uno cada 2 cuadros)
	xor a			;5930
	ld (0cd04h),a		;5931
aparece_desde:		; Fundido desde la oscuridad de 0xCD04
	ld a,(0cd04h)		;5934
	and 007h		;5937
	ld (0cd04h),a		;5939
L_593C:
	call espera_cuadro		;593c   ; espera_cuadro: Espera a la siguiente interrupcion
	call paleta_16		;593f   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	call espera_cuadro		;5942   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;5945
	inc (hl)			;5948
	ld a,(hl)			;5949
	cp 008h		;594a
	jr c,L_593C		;594c
	ret			;594e
desaparece:		; Fundido a negro (8 pasos)
	ld a,007h		;594f
	ld (0cd04h),a		;5951
L_5954:
	call espera_cuadro		;5954   ; espera_cuadro: Espera a la siguiente interrupcion
	call paleta_16		;5957   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	call espera_cuadro		;595a   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;595d
	dec (hl)			;5960
	jp p,L_5954		;5961
	ret			;5964
sigue_fundido:		; Un paso del fundido de entrada (cada 4 cuadros)
	ld a,(0cd07h)		;5965
	or a			;5968
	ret z			;5969
	ld a,(0cd04h)		;596a
	or a			;596d
	jr z,L_5982		;596e
	ld hl,0cd08h		;5970
	dec (hl)			;5973
	ld a,(hl)			;5974
	rrca			;5975
	rrca			;5976
	and 007h		;5977
	ld (0cd04h),a		;5979
	ld a,0ffh		;597c
	ld (0cd12h),a		;597e
	ret			;5981
L_5982:
	xor a			;5982
	ld (0cd07h),a		;5983
	ld (0cd03h),a		;5986
	ret			;5989
paleta_12:		; Los 12 primeros colores con la oscuridad de 0xCD04
	ld b,00ch		;598a
	jr L_5990		;598c
paleta_16:		; Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ld b,010h		;598e
L_5990:
	ld a,(0cd04h)		;5990
	ld c,a			;5993
	ld iy,0d002h		;5994
	ld l,000h		;5998
L_599A:
	call pon_color		;599a   ; pon_color: El color L desde IY
	djnz L_599A		;599d
	ret			;599f
paleta_menos_10_11:		; Los 16 colores oscurecidos menos el 10 y el 11
	ld iy,0d002h		;59a0
	ld l,000h		;59a4
	ld b,010h		;59a6
L_59A8:
	ld a,(0cd04h)		;59a8
	ld c,a			;59ab
	ld a,l			;59ac
	cp 00ah		;59ad
	jr c,L_59B7		;59af
	cp 00ch		;59b1
	jr nc,L_59B7		;59b3
	ld c,000h		;59b5
L_59B7:
	call pon_color		;59b7   ; pon_color: El color L desde IY
	djnz L_59A8		;59ba
	ret			;59bc
pon_color:		; El color L desde IY (3 componentes) menos la oscuridad C
	call componente		;59bd   ; componente: Un componente menos C, sin bajar de 0
	ld d,a			;59c0
	call componente		;59c1   ; componente: Un componente menos C, sin bajar de 0
	ld e,a			;59c4
	call componente		;59c5   ; componente: Un componente menos C, sin bajar de 0
	ld h,a			;59c8
	push bc			;59c9
	call pon_color_paleta		;59ca   ; pon_color_paleta: Color L de la paleta
	pop bc			;59cd
	inc l			;59ce
	ret			;59cf
componente:		; Un componente menos C, sin bajar de 0
	ld a,(iy+000h)		;59d0
	inc iy		;59d3
	sub c			;59d5
	ret nc			;59d6
	xor a			;59d7
	ret			;59d8
color_9:		; El color 9 desde 0xD01D sin oscurecer
	ld iy,0d01dh		;59d9
	ld l,009h		;59dd
	ld c,000h		;59df
	call pon_color		;59e1   ; pon_color: El color L desde IY
	ret			;59e4
color_14_oscuro:		; El color 14 con oscuridad 7
	ld a,007h		;59e5
	ld (0cd04h),a		;59e7
color_14:		; El color 14 desde 0xD02C con la oscuridad de 0xCD04
	ld iy,0d02ch		;59ea
	ld l,00eh		;59ee
	ld a,(0cd04h)		;59f0
	ld c,a			;59f3
	call pon_color		;59f4   ; pon_color: El color L desde IY
	ret			;59f7
apaga_color_14:		; Fundido del color 14 a negro
	call espera_cuadro		;59f8   ; espera_cuadro: Espera a la siguiente interrupcion
	call color_14		;59fb   ; color_14: El color 14 desde 0xD02C con la oscuridad de 0xCD04
	call espera_cuadro		;59fe   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;5a01
	dec (hl)			;5a04
	jp p,apaga_color_14		;5a05   ; apaga_color_14: Fundido del color 14 a negro
	ret			;5a08

; ----------------------------------------------------------------------
; DATOS colores_fijos: Los 6 primeros colores (R, B, V): normales (5A09) y los
;   de la zona 0x14 (5A1B)
;   0x5a09..0x5a2d  (36 bytes)
DATA_colores_fijos:
	defb 000h,000h,000h,000h,000h,000h,001h,004h,004h,003h,007h,004h,001h,005h,001h,007h	; 5a09  ................
	defb 007h,007h,003h,000h,001h,005h,001h,003h,000h,003h,000h,000h,006h,000h,001h,006h	; 5a19  ................
	defb 006h,007h,007h,007h	; 5a29

; ======================================================================
; CODIGO 0x5a2d..0x5e18  (1003 bytes)
; ======================================================================


objetos_de_pantalla:		; Vacia la lista de patrones (0xCFAE) y crea los objetos de la pantalla
	xor a			;5a2d
	ld (0cfaeh),a		;5a2e
	ld (0ccd8h),a		;5a31
	ld (0ccd9h),a		;5a34
	ld (0cd0eh),a		;5a37
	ld (0cd20h),a		;5a3a
	ld (0cd22h),a		;5a3d
	ld (0cd33h),a		;5a40
	ld (0cd65h),a		;5a43
	ld (0cd66h),a		;5a46
	ld (0ccb5h),a		;5a49
	ld a,020h		;5a4c   ; 32 patrones libres
	ld (0ccbfh),a		;5a4e
	ld a,009h		;5a51   ; 9 sprites ya usados (protagonista y marcador)
	ld (0ccc0h),a		;5a53
	call lee_objetos		;5a56   ; lee_objetos: Crea hasta 12 objetos con la lista que sigue a la entrada del mapa
	call pon_casa		;5a59   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call L_7861		;5a5c
	call quita_vencidos		;5a5f   ; quita los que ya se han llevado (b1:AB4A)
	call mueve_objetos		;5a62   ; mueve_objetos: Cada cuadro
	ret			;5a65
quita_vencidos:		; Libera los objetos con su bit a 0 en la palabra de b1:AB4A
	call 0ab4ah		;5a66
	ex de,hl			;5a69
	ld ix,0d25bh		;5a6a
	ld de,00034h		;5a6e
	ld b,00ch		;5a71
L_5A73:
	rl l		;5a73
	rl h		;5a75
	jr c,L_5A7D		;5a77
	res 7,(ix+000h)		;5a79
L_5A7D:
	add ix,de		;5a7d
	djnz L_5A73		;5a7f
	ret			;5a81
patrones_del_objeto:		; A = el primer patron en la VRAM del juego de dibujos C (lo carga si no esta: 0xCFAE)
	ld hl,0cfaeh		;5a82
L_5A85:
	ld a,(hl)			;5a85   ; ya cargado?
	or a			;5a86
	jr z,L_5A94		;5a87
	cp c			;5a89
	jr z,L_5A90		;5a8a
	inc hl			;5a8c
	inc hl			;5a8d
	jr L_5A85		;5a8e
L_5A90:
	inc hl			;5a90
	ld a,(hl)			;5a91
	or a			;5a92
	ret			;5a93
L_5A94:
	push bc			;5a94   ; nuevo: cabe en los 0x40 patrones?
	ld a,(0ccf6h)		;5a95
	or a			;5a98
	jr z,L_5AA5		;5a99
	cp 001h		;5a9b
	ld a,b			;5a9d
	jr z,L_5AA3		;5a9e
	ld a,(0cd67h)		;5aa0
L_5AA3:
	add a,b			;5aa3
	ld b,a			;5aa4
L_5AA5:
	ld a,(0ccbfh)		;5aa5
	add a,b			;5aa8
	pop bc			;5aa9
	cp 041h		;5aaa
	ccf			;5aac
	ret c			;5aad
	ld (hl),c			;5aae   ; se apunta: juego de dibujos y primer patron
	inc hl			;5aaf
	ld a,(0cd1fh)		;5ab0
	push af			;5ab3
	ld a,(0ccbfh)		;5ab4
	push bc			;5ab7
	push hl			;5ab8
	call carga_patrones		;5ab9   ; los patrones del banco 4
	pop hl			;5abc
	pop bc			;5abd
	pop af			;5abe
	ld (0cd1fh),a		;5abf
	ld a,(0ccbfh)		;5ac2
	ld (hl),a			;5ac5
	inc hl			;5ac6
	ld (hl),000h		;5ac7
	push af			;5ac9
	call patrones_usados		;5aca   ; patrones_usados: 0xCCBF + B
	ld a,(0ccf6h)		;5acd   ; y los volteados si el objeto mira a los dos lados (modo 1 o 2)
	or a			;5ad0
	jr z,L_5AE8		;5ad1
	cp 001h		;5ad3
	jr z,L_5ADB		;5ad5
	ld a,(0cd67h)		;5ad7
	ld b,a			;5ada
L_5ADB:
	ld a,(0ccbfh)		;5adb
	push bc			;5ade
	push hl			;5adf
	call carga_patrones_espejo		;5ae0   ; carga_patrones_espejo: Como carga_patrones, volteados de izquierda a derecha
	pop hl			;5ae3
	pop bc			;5ae4
	call patrones_usados		;5ae5   ; patrones_usados: 0xCCBF + B
L_5AE8:
	pop af			;5ae8
	or a			;5ae9
	ret			;5aea
patrones_usados:		; 0xCCBF + B: el siguiente patron libre
	ld a,(0ccbfh)		;5aeb
	add a,b			;5aee
	ld (0ccbfh),a		;5aef
	ret			;5af2

; ----------------------------------------------------------------------
; ===== Los objetos de cada pantalla: detras de su entrada en el mapa =====
; ----------------------------------------------------------------------
lee_objetos:		; Crea hasta 12 objetos con la lista que sigue a la entrada del mapa (hasta un byte >= 0xF0)
	call pon_casa		;5af3   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call borra_objetos		;5af6   ; borra_objetos: Las 12 fichas a 0
	ld hl,(0cc8eh)		;5af9   ; detras de mapa y pantalla
	inc hl			;5afc
	inc hl			;5afd
	ld ix,0d25bh		;5afe
	ld b,00ch		;5b02
	xor a			;5b04
	ld (0cd01h),a		;5b05
	ld (0cd16h),a		;5b08
L_5B0B:
	ld a,(hl)			;5b0b
	cp 0f0h		;5b0c
	ret nc			;5b0e
	push bc			;5b0f
	call lee_objeto		;5b10   ; lee_objeto: Un objeto de la lista
	pop bc			;5b13
	ld de,00034h		;5b14
	add ix,de		;5b17
	djnz L_5B0B		;5b19
	ret			;5b1b
lee_objeto:		; Un objeto de la lista: tipo, posicion (Y en los 4 bits bajos, X en los altos) y lo que pida su tipo
	ld (ix+000h),000h		;5b1c
	ld (ix+001h),000h		;5b20
	ld a,(hl)			;5b24
	cp 0f0h		;5b25
	ret nc			;5b27
	ld a,(0cd01h)		;5b28   ; repetido: el mismo tipo en otra posicion
	or a			;5b2b
	jp nz,posicion_objeto		;5b2c   ; posicion_objeto: El resto
	ld a,(hl)			;5b2f   ; tipo 0: hueco de dos bytes
	or a			;5b30
	jr nz,L_5B38		;5b31
	inc hl			;5b33
	inc hl			;5b34
	jp lee_objeto		;5b35   ; lee_objeto: Un objeto de la lista
L_5B38:
	ld (ix+000h),081h		;5b38   ; activo (bit 7) y nuevo (bit 0)
	ld (ix+001h),a		;5b3c
	inc hl			;5b3f
	cp 001h		;5b40   ; tipo 1 e n: la zona e usa la paleta n (no es un objeto)
	jr nz,L_5B54		;5b42
	ld e,(hl)			;5b44
	inc hl			;5b45
	ld c,(hl)			;5b46
	inc hl			;5b47
	push hl			;5b48
	ld d,000h		;5b49
	ld hl,0d032h		;5b4b
	add hl,de			;5b4e
	ld (hl),c			;5b4f
	pop hl			;5b50
	jp lee_objeto		;5b51   ; lee_objeto: Un objeto de la lista
L_5B54:
	cp 06dh		;5b54   ; tipos 0x6D, 0x6E y 0x1F-0x23: posicion y un dato (+10)
	jr z,L_5B64		;5b56
	cp 06eh		;5b58
	jr z,L_5B64		;5b5a
	cp 01fh		;5b5c
	jr c,L_5B6D		;5b5e
	cp 024h		;5b60
	jr nc,L_5B6D		;5b62
L_5B64:
	call posicion_8		;5b64   ; posicion_8: Y con 3 bits
	ld a,(hl)			;5b67
	inc hl			;5b68
	ld (ix+010h),a		;5b69
	ret			;5b6c
L_5B6D:
	cp 00eh		;5b6d   ; tipo 0x0E: marca 0xCD0E (no es un objeto)
	jr nz,L_5B79		;5b6f
	ld a,0ffh		;5b71
	ld (0cd0eh),a		;5b73
	jp lee_objeto		;5b76   ; lee_objeto: Un objeto de la lista
L_5B79:
	cp 002h		;5b79   ; tipos 2-5: posicion, +15, +12/+13 (dos nibbles) y en el 2 y el 5 un dato mas
	jr c,L_5BAE		;5b7b
	cp 006h		;5b7d
	jr nc,L_5BAE		;5b7f
	call posicion_8		;5b81   ; posicion_8: Y con 3 bits
	ld a,(hl)			;5b84
	ld (ix+015h),a		;5b85
	inc hl			;5b88
	ld a,(hl)			;5b89
	and 00fh		;5b8a
	ld (ix+012h),a		;5b8c
	ld a,(hl)			;5b8f
	rrca			;5b90   ; los 4 bits altos abajo (/ 16)
	rrca			;5b91
	rrca			;5b92
	rrca			;5b93
	and 00fh		;5b94
	ld (ix+013h),a		;5b96
	inc hl			;5b99
	ld (ix+010h),000h		;5b9a
	ld a,(ix+001h)		;5b9e
	cp 005h		;5ba1
	jr z,L_5BA8		;5ba3
	cp 002h		;5ba5
	ret nz			;5ba7
L_5BA8:
	ld a,(hl)			;5ba8
	ld (ix+010h),a		;5ba9
	inc hl			;5bac
	ret			;5bad
L_5BAE:
	cp 018h		;5bae   ; tipos 0x15 y 0x18: hasta 12 piezas de 3 bytes en 0xCFC2 (b1:A189)
	jr z,L_5BB6		;5bb0
	cp 015h		;5bb2
	jr nz,L_5BFA		;5bb4
L_5BB6:
	call 0a189h		;5bb6
	ld a,0ffh		;5bb9
	ld (0cd16h),a		;5bbb
	ld iy,0cfc2h		;5bbe
	ld b,00ch		;5bc2
L_5BC4:
	ld d,(hl)			;5bc4
	inc hl			;5bc5
	ld a,d			;5bc6
	and 00fh		;5bc7
	cp 00fh		;5bc9
	jr nz,L_5BD5		;5bcb
	rlc d		;5bcd
	rlc d		;5bcf
	rlc d		;5bd1
	rlc d		;5bd3
L_5BD5:
	ld a,d			;5bd5
	rlca			;5bd6   ; los 4 bits bajos arriba (* 16)
	rlca			;5bd7
	rlca			;5bd8
	rlca			;5bd9
	and 0f0h		;5bda
	ld (iy+000h),a		;5bdc
	ld a,d			;5bdf
	and 0f0h		;5be0
	ld (iy+001h),a		;5be2
	ld a,(hl)			;5be5
	and 03fh		;5be6
	ld (iy+002h),a		;5be8
	bit 7,(hl)		;5beb
	inc hl			;5bed
	ret nz			;5bee
	inc iy		;5bef
	inc iy		;5bf1
	inc iy		;5bf3
	inc iy		;5bf5
	djnz L_5BC4		;5bf7
	ret			;5bf9
L_5BFA:
	cp 00bh		;5bfa   ; tipo 0x0B: guarda la vuelta (0xCD38 en 0xCD19, 0xCD18 = FF)
	jr nz,L_5C0C		;5bfc
	ld a,(0cd38h)		;5bfe
	ld (0cd19h),a		;5c01
	ld a,0ffh		;5c04
	ld (0cd18h),a		;5c06
	jp lee_objeto		;5c09   ; lee_objeto: Un objeto de la lista
L_5C0C:
	cp 006h		;5c0c   ; tipo 6 n: musica n si no suena ya
	jr nz,L_5C24		;5c0e
	ld c,(hl)			;5c10
	inc hl			;5c11
	ld a,(0cd10h)		;5c12
	cp c			;5c15
	jr z,L_5C21		;5c16
	ld a,c			;5c18
	ld (0cd0fh),a		;5c19
	push hl			;5c1c
	call pon_cancion		;5c1d   ; pon_cancion: Cancion A
	pop hl			;5c20
L_5C21:
	jp lee_objeto		;5c21   ; lee_objeto: Un objeto de la lista
L_5C24:
	cp 040h		;5c24   ; tipo 0x40: posicion de 4 bits y un dato
	jr nz,L_5C31		;5c26
L_5C28:
	call posicion_16		;5c28   ; posicion_16: Y con 4 bits
	ld a,(hl)			;5c2b
	inc hl			;5c2c
	ld (ix+010h),a		;5c2d
	ret			;5c30
L_5C31:
	cp 041h		;5c31   ; tipo 0x41: va y viene en X
	jr nz,L_5C57		;5c33
	call lee_va_y_viene		;5c35   ; lee_va_y_viene: Posicion, sentido
	ld (ix+008h),d		;5c38
	ret			;5c3b
lee_va_y_viene:		; Posicion, sentido (1 o -1), +27/+13 y +12
	call posicion_16		;5c3c   ; posicion_16: Y con 4 bits
	ld a,(hl)			;5c3f
	inc hl			;5c40
	cp 001h		;5c41
	ld d,001h		;5c43
	jr z,L_5C49		;5c45
	ld d,0ffh		;5c47
L_5C49:
	ld a,(hl)			;5c49
	inc hl			;5c4a
	ld (ix+027h),a		;5c4b
	ld (ix+013h),a		;5c4e
	ld a,(hl)			;5c51
	inc hl			;5c52
	ld (ix+012h),a		;5c53
	ret			;5c56
L_5C57:
	cp 033h		;5c57   ; tipo 0x33: va y viene en Y
	jr nz,L_5C62		;5c59
	call lee_va_y_viene		;5c5b   ; lee_va_y_viene: Posicion, sentido
	ld (ix+009h),d		;5c5e
	ret			;5c61
L_5C62:
	cp 00ch		;5c62   ; tipo 0x0C: marca 0xCD33
	jr nz,L_5C6E		;5c64
	ld a,001h		;5c66
	ld (0cd33h),a		;5c68
	jp lee_objeto		;5c6b   ; lee_objeto: Un objeto de la lista
L_5C6E:
	cp 06bh		;5c6e   ; tipos 0x6B y 0x42: como el 0x40
	jr z,L_5C28		;5c70
	cp 042h		;5c72
	jr nz,L_5C78		;5c74
	jr L_5C28		;5c76
L_5C78:
	cp 00dh		;5c78   ; tipo 0x0D: punto de vuelta (la entrada del mapa en 0xCD1B y 0xCD38 en 0xCD1D)
	jr nz,L_5C8D		;5c7a
	push hl			;5c7c
	ld hl,(0cc8eh)		;5c7d
	ld (0cd1bh),hl		;5c80
	ld a,(0cd38h)		;5c83
	ld (0cd1dh),a		;5c86
	pop hl			;5c89
	jp lee_objeto		;5c8a   ; lee_objeto: Un objeto de la lista
L_5C8D:
	cp 04eh		;5c8d   ; tipos 0x4E, 0x52, 0x16 y 0x43: posicion, +2E y una cuenta (+2C/+2D)
	jr z,L_5C9D		;5c8f
	cp 052h		;5c91
	jr z,L_5C9D		;5c93
	cp 016h		;5c95
	jr z,L_5C9D		;5c97
	cp 043h		;5c99
	jr nz,L_5CAE		;5c9b
L_5C9D:
	call posicion_16		;5c9d   ; posicion_16: Y con 4 bits
	ld a,(hl)			;5ca0
	inc hl			;5ca1
	ld (ix+02eh),a		;5ca2
	ld a,(hl)			;5ca5
	inc hl			;5ca6
	ld (ix+02ch),a		;5ca7
	ld (ix+02dh),a		;5caa
	ret			;5cad
L_5CAE:
	cp 014h		;5cae   ; tipo 0x14: solo la posicion
	jr nz,L_5CB6		;5cb0
	call posicion_16		;5cb2   ; posicion_16: Y con 4 bits
	ret			;5cb5
L_5CB6:
	cp 007h		;5cb6   ; tipo 7: marca 0xCD66
	jr nz,L_5CC2		;5cb8
	ld a,0ffh		;5cba
	ld (0cd66h),a		;5cbc
	jp lee_objeto		;5cbf   ; lee_objeto: Un objeto de la lista
L_5CC2:
	cp 02fh		;5cc2   ; tipo 0x2F: posicion, sentido y un dato
	jr nz,L_5CDA		;5cc4
	call posicion_8		;5cc6   ; posicion_8: Y con 3 bits
	ld a,(hl)			;5cc9
	inc hl			;5cca
	cp 001h		;5ccb
	jr z,L_5CD1		;5ccd
	ld a,0ffh		;5ccf
L_5CD1:
	ld (ix+008h),a		;5cd1
	ld a,(hl)			;5cd4
	inc hl			;5cd5
	ld (ix+010h),a		;5cd6
	ret			;5cd9
L_5CDA:
	cp 009h		;5cda   ; tipo 9: b1:A324
	jr nz,L_5CE4		;5cdc
	call 0a324h		;5cde
	jp lee_objeto		;5ce1   ; lee_objeto: Un objeto de la lista
L_5CE4:
	cp 050h		;5ce4   ; tipo 0x50: un dato
	jr nz,posicion_objeto		;5ce6
	ld a,(hl)			;5ce8
	inc hl			;5ce9
	ld (ix+010h),a		;5cea
	ret			;5ced
posicion_objeto:		; El resto: la posicion; el bit 3 del byte dice que el siguiente es otra posicion del mismo tipo
	call posicion_8		;5cee   ; posicion_8: Y con 3 bits
	ld a,(0cd01h)		;5cf1
	or a			;5cf4
	jr z,L_5D01		;5cf5
	ld (ix+000h),081h		;5cf7
	ld a,(0cd02h)		;5cfb
	ld (ix+001h),a		;5cfe
L_5D01:
	ld a,d			;5d01
	and 008h		;5d02
	ld (0cd01h),a		;5d04
	ld a,(ix+001h)		;5d07
	ld (0cd02h),a		;5d0a
	ld (ix+008h),001h		;5d0d
	ret			;5d11
posicion_16:		; Y con 4 bits
	ld e,00fh		;5d12
	jr L_5D18		;5d14
posicion_8:		; Y con 3 bits (el 3 es una bandera)
	ld e,007h		;5d16
L_5D18:
	ld d,(hl)			;5d18
	inc hl			;5d19
	ld a,d			;5d1a
	and e			;5d1b
	rlca			;5d1c   ; los 4 bits bajos arriba (* 16)
	rlca			;5d1d
	rlca			;5d1e
	rlca			;5d1f
	ld (ix+002h),a		;5d20   ; Y = nibble bajo * 16
	ld a,d			;5d23
	and 0f0h		;5d24
	ld (ix+003h),a		;5d26   ; X = nibble alto * 16
	ret			;5d29
borra_objetos:		; Las 12 fichas a 0 (12 x 0x34 bytes)
	ld hl,0d25bh		;5d2a
	ld c,00ch		;5d2d
	xor a			;5d2f
L_5D30:
	ld b,034h		;5d30
	call L_4462		;5d32
	dec c			;5d35
	jr nz,L_5D30		;5d36
	ret			;5d38
mueve_objetos:		; Cada cuadro: las rutinas de los 12 objetos
	xor a			;5d39
	ld (0cd22h),a		;5d3a
	ld hl,0cd20h		;5d3d
	ld a,(hl)			;5d40
	or a			;5d41
	jr z,L_5D45		;5d42
	dec (hl)			;5d44
L_5D45:
	ld ix,0d25bh		;5d45   ; los 12 objetos
	ld b,00ch		;5d49
L_5D4B:
	call pon_casa		;5d4b   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld a,(ix+000h)		;5d4e   ; +0 bit 7: activo
	bit 7,a		;5d51
	jr z,L_5D9F		;5d53
	push bc			;5d55
	ld c,(ix+001h)		;5d56   ; su rutina en la tabla de b0:5E18 por el tipo (+1)
	ld b,000h		;5d59
	ld hl,05e18h		;5d5b
	add hl,bc			;5d5e
	add hl,bc			;5d5f
	ld e,(hl)			;5d60   ; DE = la palabra de (HL)
	inc hl			;5d61
	ld d,(hl)			;5d62
	ld hl,siguiente_objeto		;5d63   ; vuelve a b0:5D9E al acabar
	push hl			;5d66
	push de			;5d67   ; y salta a la rutina con `ret`
	bit 0,a		;5d68   ; ya creado: la rutina con Z (sigue a lo suyo)
	ret z			;5d6a
	push af			;5d6b
	res 0,(ix+000h)		;5d6c   ; nuevo: lo prepara y entra en la rutina con NZ (crea)
	xor a			;5d70
	ld (ix+00eh),001h		;5d71
	ld (ix+00fh),a		;5d75
	ld (ix+00ah),a		;5d78
	ld (ix+00bh),001h		;5d7b
	ld (ix+01ah),a		;5d7f
	ld (ix+01bh),a		;5d82
	ld (ix+028h),a		;5d85
	ld a,(ix+002h)		;5d88
	ld (ix+02ah),a		;5d8b
	ld a,(ix+003h)		;5d8e
	ld (ix+02bh),a		;5d91
	call L_790F		;5d94
	and 003h		;5d97
	ld (ix+01fh),a		;5d99
	pop af			;5d9c
	ret			;5d9d
siguiente_objeto:		; El siguiente de los 12
	pop bc			;5d9e
L_5D9F:
	ld de,00034h		;5d9f
	add ix,de		;5da2
	djnz L_5D4B		;5da4
	ret			;5da6
reserva_objeto_espejo:		; reserva_objeto en modo 1 (con dibujos volteados)
	ld a,001h		;5da7
	jr L_5DAC		;5da9
reserva_objeto_0:		; reserva_objeto en modo 0
	xor a			;5dab
L_5DAC:
	ld (0ccf6h),a		;5dac
reserva_objeto:		; B sprites, los patrones del juego D y E colores: los apunta en la ficha (+4 sprite, +5 patron, +6/+7 atributos, +16-+19 colores); CF si no caben
	ld a,(0ccc0h)		;5daf
	add a,b			;5db2
	cp 01eh		;5db3   ; 30 sprites como mucho
	ccf			;5db5
	ret c			;5db6
	push bc			;5db7
	push de			;5db8
	ld c,b			;5db9
	call reserva_sprites		;5dba   ; reserva_sprites: Reserva C sprites
	ld (ix+004h),a		;5dbd
	ld (ix+006h),l		;5dc0
	ld (ix+007h),h		;5dc3
	pop de			;5dc6
	pop bc			;5dc7
	push bc			;5dc8
	push de			;5dc9
	ld c,d			;5dca
	ld b,e			;5dcb
	call patrones_del_objeto		;5dcc   ; el primer patron
	ld (ix+005h),a		;5dcf
	pop de			;5dd2
	pop bc			;5dd3
	ret c			;5dd4
	push de			;5dd5
	ld a,d			;5dd6   ; los colores 0x80 en adelante son el 0x80
	cp 080h		;5dd7
	jr c,L_5DDD		;5dd9
	ld d,080h		;5ddb
L_5DDD:
	ld a,(ix+004h)		;5ddd
	ld b,c			;5de0
	ld c,d			;5de1
	call colores_sprites		;5de2   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	pop de			;5de5
	ld l,(ix+004h)		;5de6   ; +16/+17: sus colores en la VRAM
	ld h,000h		;5de9
	inc hl			;5deb
	add hl,hl			;5dec   ; * 16
	add hl,hl			;5ded
	add hl,hl			;5dee
	add hl,hl			;5def
	ld bc,07400h		;5df0
	add hl,bc			;5df3
	ld (ix+016h),l		;5df4
	ld (ix+017h),h		;5df7
	ld a,d			;5dfa   ; +18/+19: sus colores en la RAM (0xDB4B)
	cp 080h		;5dfb
	jr c,L_5E01		;5dfd
	ld a,080h		;5dff
L_5E01:
	ld l,a			;5e01   ; HL = A
	ld h,000h		;5e02
	inc hl			;5e04
	add hl,hl			;5e05   ; * 16
	add hl,hl			;5e06
	add hl,hl			;5e07
	add hl,hl			;5e08
	ld bc,0db4bh		;5e09
	add hl,bc			;5e0c
	ld (ix+018h),l		;5e0d
	ld (ix+019h),h		;5e10
	call pon_casa		;5e13   ; pon_casa: Banco 1, el de las rutinas de los objetos
	or a			;5e16
	ret			;5e17

; ----------------------------------------------------------------------
; DATOS rutinas_de_objeto: La rutina de cada tipo de objeto (111 palabras);
;   b0:5D45 salta con `push de / ret`
;   0x5e18..0x5ef6  (222 bytes)
DATA_rutinas_de_objeto:
	defw 05ef6h,05ef6h,06453h,06453h,06453h,06373h,05ef6h,05ef6h	; 5e18
	defw 09dd8h,05ef6h,09ecah,05ef6h,05ef6h,05ef6h,05ef6h,0a353h	; 5e28
	defw 0a6a9h,0a701h,09feeh,0a7ebh,0a27ah,0a0ech,0a02bh,06453h	; 5e38
	defw 0a0ech,06109h,0a1cch,0a263h,0a333h,05ef6h,05ff2h,06070h	; 5e48
	defw 05ef6h,0622ch,06243h,06264h,0629bh,061d1h,06197h,06153h	; 5e58
	defw 09021h,091ech,09303h,093c0h,0941eh,09512h,095a7h,08c59h	; 5e68
	defw 0965eh,09876h,0974bh,08f64h,0979ch,098b7h,09904h,0995dh	; 5e78
	defw 09a8eh,09af4h,0a922h,09b4dh,09bd9h,09c4eh,09d69h,062d4h	; 5e88
	defw 09db3h,08f80h,08f38h,08e43h,08d40h,08c7dh,08c7dh,08c2ah	; 5e98
	defw 08c43h,0941eh,091ech,08c1dh,0600fh,09021h,08a98h,05ef6h	; 5ea8
	defw 08be3h,09021h,08b4ah,0913fh,08c10h,093c0h,09512h,0965eh	; 5eb8
	defw 098b7h,0979ch,09a46h,0995dh,09a8eh,09af4h,09b4dh,09904h	; 5ec8
	defw 09c4eh,09303h,060d8h,060abh,06087h,08a3ch,089bch,089f6h	; 5ed8
	defw 05ef6h,05f17h,05ef7h,08f38h,0a9f4h,08a6ah,08a81h	; 5ee8

; ======================================================================
; CODIGO 0x5ef6..0x5f51  (91 bytes)
; ======================================================================


objeto_nada:		; Tipos sin rutina (0, 1, 6, 7, 9...)
	ret			;5ef6
objeto_5EF7:		; Si el protagonista llega a su X (par) sin otra cosa en marcha, mensaje 0x5A
	call 089b4h		;5ef7
	ret c			;5efa
	call L_676F		;5efb
	ret nc			;5efe
	ld a,(0cca2h)		;5eff
	and 0feh		;5f02
	cp (ix+003h)		;5f04
	ret nz			;5f07
	ld a,(0ccb0h)		;5f08
	or a			;5f0b
	ret nz			;5f0c
	ld (ix+010h),05ah		;5f0d
	call su_mensaje		;5f11   ; su_mensaje: El mensaje del objeto
	jp 089afh		;5f14   ; b1 marca_bit6: Pone el bit 6 de +0
objeto_5F17:		; Espera 4 cuadros y, si el protagonista esta encima, el mensaje 0x59
	jr z,L_5F22		;5f17
	ld (ix+010h),059h		;5f19
	ld (ix+015h),004h		;5f1d
	ret			;5f21
L_5F22:
	call 089b4h		;5f22
	ret c			;5f25
	dec (ix+015h)		;5f26
	ret nz			;5f29
	call L_676F		;5f2a
	jp nc,089afh		;5f2d   ; b1 marca_bit6: Pone el bit 6 de +0
	call su_mensaje		;5f30   ; su_mensaje: El mensaje del objeto
	jp 089afh		;5f33   ; b1 marca_bit6: Pone el bit 6 de +0
pinta_marcador:		; Pinta las casillas del marcador (lista de b0:5F51: X, Y, casilla; acaba con X impar) del banco 2
	ld a,002h		;5f36
	call pon_banco		;5f38   ; banco 2 en 0x8000
	ld a,001h		;5f3b
	ld (0cc9eh),a		;5f3d
	ld hl,05f51h		;5f40
L_5F43:
	ld d,(hl)			;5f43
	inc hl			;5f44
	bit 0,d		;5f45
	ret nz			;5f47
	ld e,(hl)			;5f48
	inc hl			;5f49
	ld a,(hl)			;5f4a
	inc hl			;5f4b
	call pinta_casilla		;5f4c   ; pinta_casilla: La casilla A en DE
	jr L_5F43		;5f4f

; ----------------------------------------------------------------------
; DATOS casillas_marcador: Las casillas del marcador: X, Y y casilla; 0xFF
;   acaba
;   0x5f51..0x5f70  (31 bytes)
DATA_casillas_marcador:
	defb 0b0h,0c0h,00ch	; 5f51
	defb 0c0h,0c0h,00dh	; 5f54
	defb 0d0h,0c0h,00eh	; 5f57
	defb 0c0h,0d0h,021h	; 5f5a
	defb 0d0h,0d0h,022h	; 5f5d
	defb 0e0h,0d0h,023h	; 5f60
	defb 0f0h,0c0h,00fh	; 5f63
	defb 0f0h,0d0h,00fh	; 5f66
	defb 080h,0c0h,01fh	; 5f69
	defb 070h,0c0h,002h	; 5f6c
	defb 001h	; 5f6f

; ======================================================================
; CODIGO 0x5f70..0x5fee  (126 bytes)
; ======================================================================


piezas_cambiadas:		; Las piezas de 0xCFC2 (X, Y, casilla, la de antes): copia el fondo, guarda la de antes y pinta la nueva
	call banco_de_casillas		;5f70   ; banco_de_casillas: Banco 2 o 3 segun el bit 1 del juego de casillas
	call tamano_16		;5f73   ; tamano_16: Ordenes de 16 x 16
	ld iy,0cfc2h		;5f76
	ld de,000d0h		;5f7a
	ld b,010h		;5f7d
L_5F7F:
	ld a,(iy+000h)		;5f7f
	cp 0ffh		;5f82
	call nz,cambia_pieza		;5f84   ; cambia_pieza: Una pieza
	ld a,d			;5f87
	add a,010h		;5f88
	ld d,a			;5f8a
	inc iy		;5f8b
	inc iy		;5f8d
	inc iy		;5f8f
	inc iy		;5f91
	djnz L_5F7F		;5f93
	call pon_casa		;5f95   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;5f98
cambia_pieza:		; Una pieza: la casilla de la ficha (+28) en el choque y la casilla nueva en pantalla
	push bc			;5f99
	push de			;5f9a
	ld l,(iy+000h)		;5f9b
	ld h,(iy+001h)		;5f9e
	call copia_hmmm		;5fa1   ; copia_hmmm: HMMM
	call espera_vdp		;5fa4   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call choque_de_pieza		;5fa7   ; choque_de_pieza: HL = el byte de choque
	ld a,(hl)			;5faa
	ld (iy+003h),a		;5fab
	ld a,(ix+028h)		;5fae
	ld (hl),a			;5fb1
	ld a,(iy+002h)		;5fb2
	ld e,(iy+000h)		;5fb5
	ld d,(iy+001h)		;5fb8
	call pinta_casilla		;5fbb   ; pinta_casilla: La casilla A en DE
	pop de			;5fbe
	pop bc			;5fbf
	ret			;5fc0
choque_de_pieza:		; HL = el byte de choque (0xCE90) de la casilla (X, Y) de IY
	ld l,(iy+000h)		;5fc1
	ld h,(iy+001h)		;5fc4
	ld a,h			;5fc7
	rrca			;5fc8   ; los 4 bits altos abajo (/ 16)
	rrca			;5fc9
	rrca			;5fca
	rrca			;5fcb
	and 00fh		;5fcc
	add a,l			;5fce
	ld e,a			;5fcf   ; DE = A
	ld d,000h		;5fd0
	ld hl,0ce90h		;5fd2
	add hl,de			;5fd5
	ret			;5fd6
pregunta_si_no:		; El mensaje 0x39 (la pregunta) y un menu de dos opciones; A = la elegida
	ld de,(0ccc6h)		;5fd7
	inc d			;5fdb
	ld l,039h		;5fdc
	call mensaje		;5fde   ; mensaje: Escribe el mensaje L en DE
	ld de,01603h		;5fe1
	ld c,002h		;5fe4
	ld iy,05feeh		;5fe6
	call menu		;5fea   ; menu: Menu
	ret			;5fed

; ----------------------------------------------------------------------
; DATOS opciones_si_no: Las casillas de las dos opciones
;   0x5fee..0x5ff2  (4 bytes)
DATA_opciones_si_no:
	defb 000h,000h,000h,002h	; 5fee

; ======================================================================
; CODIGO 0x5ff2..0x6018  (38 bytes)
; ======================================================================


objeto_5FF2:		; Vecino: cuando se le habla, el efecto 5 (b0:76A9 antes)
	jr z,L_5FFF		;5ff2
	ld hl,06270h		;5ff4
	call 087bfh		;5ff7   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ld (ix+010h),009h		;5ffa
	ret			;5ffe
L_5FFF:
	call vecino		;5fff   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;6002
	call L_76A9		;6003
	ld a,005h		;6006
	call efecto		;6008   ; efecto: Efecto A en la cuarta pista si esta libre
	call espera_efecto		;600b   ; espera_efecto: Espera a que acabe el efecto
	ret			;600e
objeto_600F:		; Crea el objeto del descriptor de b0:6018
	jr z,$+19		;600f
	ld hl,06018h		;6011
	call 087bfh		;6014   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;6017

; ----------------------------------------------------------------------
; DATOS desc_6018: Descriptor de objeto (b1:87BF)
;   0x6018..0x6022  (10 bytes)
DATA_desc_6018:
	defb 004h,090h,001h,004h,004h,062h,040h,063h,010h,020h	; 6018  .....b@c.

; ======================================================================
; CODIGO 0x6022..0x606a  (72 bytes)
; ======================================================================


objeto_6022:		; Ofrece algo (mensajes 0x1E-0x21): si acepta, destello y b0:66D4 con 0x1E
	ld l,01eh		;6022
	call habla_y_pregunta		;6024   ; habla_y_pregunta: Si se le habla
	ret nc			;6027
	ld l,01fh		;6028
	jp nz,dice_y_espera		;602a   ; dice_y_espera: Mensaje L y espera una tecla
	ld l,020h		;602d
	call mensaje		;602f   ; mensaje: Escribe el mensaje L en DE
	call destello		;6032   ; destello: Efecto 0x15 y 30 cuadros alternando el color 1 entre dos
	ld a,01eh		;6035
	call L_66D4		;6037
	ld l,021h		;603a
	jp dice_y_espera		;603c   ; dice_y_espera: Mensaje L y espera una tecla
destello_12:		; El efecto 0x12 con destello
	ld a,012h		;603f
	jr L_6045		;6041
destello:		; Efecto 0x15 y 30 cuadros alternando el color 1 entre dos (b0:606A / 606D)
	ld a,015h		;6043
L_6045:
	call efecto		;6045   ; efecto: Efecto A en la cuarta pista si esta libre
	ld b,01eh		;6048
L_604A:
	push bc			;604a
	ld hl,0606ah		;604b
	rrc b		;604e
	jr c,L_6055		;6050
	ld hl,0606dh		;6052
L_6055:
	ld de,0d005h		;6055
	ld bc,00003h		;6058
	ldir		;605b
	call espera_cuadro		;605d   ; espera_cuadro: Espera a la siguiente interrupcion
	call paleta_16		;6060   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	pop bc			;6063
	djnz L_604A		;6064
	call espera_efecto		;6066   ; espera_efecto: Espera a que acabe el efecto
	ret			;6069

; ----------------------------------------------------------------------
; DATOS colores_destello: Los dos colores del destello
;   0x606a..0x6070  (6 bytes)
DATA_colores_destello:
	defb 000h,000h,000h,005h,005h,005h	; 606a

; ======================================================================
; CODIGO 0x6070..0x6079  (9 bytes)
; ======================================================================


objeto_6070:		; Vecino con el descriptor de b0:6079
	jr z,$+19		;6070
	ld hl,06079h		;6072
	call 087bfh		;6075   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;6078

; ----------------------------------------------------------------------
; DATOS desc_6079: Descriptor de objeto
;   0x6079..0x6083  (10 bytes)
DATA_desc_6079:
	defb 004h,090h,001h,004h,004h,044h,002h,043h,010h,020h	; 6079  .....D.C.

; ======================================================================
; CODIGO 0x6083..0x6090  (13 bytes)
; ======================================================================


objeto_6083:		; Vecino: cara al protagonista y su mensaje si le habla
	call vecino		;6083   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret			;6086
objeto_6087:		; Vecino con el descriptor de b0:6090
	jr z,$+18		;6087
	ld hl,06090h		;6089
	call 087bfh		;608c   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;608f

; ----------------------------------------------------------------------
; DATOS desc_6090: Descriptor de objeto
;   0x6090..0x6099  (9 bytes)
DATA_desc_6090:
	defb 004h,052h,004h,004h,021h,015h,033h,010h,020h	; 6090  .R..!.3.

; ======================================================================
; CODIGO 0x6099..0x60b4  (27 bytes)
; ======================================================================


objeto_6099:		; Vecino con mensaje 0x1B o 0x1D segun b0:66B6 (0x37)
	ld a,037h		;6099
	call L_66B6		;609b
	ld a,01bh		;609e
	jr nz,L_60A4		;60a0
	ld a,01dh		;60a2
L_60A4:
	ld (ix+010h),a		;60a4
	call vecino		;60a7   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret			;60aa
objeto_60AB:		; Crea el objeto de b0:60B4
	jr z,$+19		;60ab
	ld hl,060b4h		;60ad
	call 087bfh		;60b0   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;60b3

; ----------------------------------------------------------------------
; DATOS desc_60B4: Descriptor de objeto
;   0x60b4..0x60be  (10 bytes)
DATA_desc_60B4:
	defb 004h,090h,001h,004h,004h,000h,033h,074h,010h,020h	; 60b4  ......3t.

; ======================================================================
; CODIGO 0x60be..0x60e1  (35 bytes)
; ======================================================================


objeto_curandero:		; Habla (0x22), rellena la vida (0xCCD3 = 0xCCD2) y destello
	call vecino_quieto		;60be   ; vecino_quieto: Cara al protagonista, dibujo, sprites y CF si se le habla
	ret nc			;60c1
	ld l,022h		;60c2
	call mensaje		;60c4   ; mensaje: Escribe el mensaje L en DE
	ld a,(0ccd2h)		;60c7
	ld (0ccd3h),a		;60ca
	call 080bch		;60cd
	call destello_12		;60d0   ; destello_12: El efecto 0x12 con destello
	ld l,023h		;60d3
	jp dice_y_espera		;60d5   ; dice_y_espera: Mensaje L y espera una tecla
objeto_60D8:		; Crea el objeto de b0:60E1
	jr z,$+19		;60d8
	ld hl,060e1h		;60da
	call 087bfh		;60dd   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;60e0

; ----------------------------------------------------------------------
; DATOS desc_60E1: Descriptor de objeto
;   0x60e1..0x60eb  (10 bytes)
DATA_desc_60E1:
	defb 004h,080h,001h,004h,004h,001h,051h,052h,010h,020h	; 60e1  ......QR.

; ======================================================================
; CODIGO 0x60eb..0x6112  (39 bytes)
; ======================================================================


tienda_10:		; Vende algo por 10 de oro (mensajes 0x24-0x27)
	ld l,024h		;60eb
	call habla_y_pregunta		;60ed   ; habla_y_pregunta: Si se le habla
	ret nc			;60f0
	ld l,025h		;60f1
	jp nz,dice_y_espera		;60f3   ; dice_y_espera: Mensaje L y espera una tecla
	ld de,0000ah		;60f6
	call 0811fh		;60f9   ; hay oro? (b1:811F)
	ld l,026h		;60fc
	jp c,dice_y_espera		;60fe   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;6101   ; lo paga (b1:8126)
	ld l,027h		;6104
	jp dice_y_espera		;6106   ; dice_y_espera: Mensaje L y espera una tecla
objeto_6109:		; Crea el objeto de b0:6112
	jr z,$+19		;6109
	ld hl,06112h		;610b
	call 087bfh		;610e   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;6111

; ----------------------------------------------------------------------
; DATOS desc_6112: Descriptor de objeto
;   0x6112..0x611c  (10 bytes)
DATA_desc_6112:
	defb 004h,090h,001h,004h,004h,011h,050h,063h,010h,020h	; 6112  ......Pc.

; ======================================================================
; CODIGO 0x611c..0x615c  (64 bytes)
; ======================================================================


tienda_20_suerte:		; Por 20 de oro, una vez de cada 32 (azar) da lo de b0:66D4 0x1E (mensajes 0x28-0x2D)
	ld l,028h		;611c
	call habla_y_pregunta		;611e   ; habla_y_pregunta: Si se le habla
	ret nc			;6121
	ld l,02ah		;6122
	jp nz,dice_y_espera		;6124   ; dice_y_espera: Mensaje L y espera una tecla
	ld de,00014h		;6127
	call 0811fh		;612a
	ld l,036h		;612d
	jp c,dice_y_espera		;612f   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;6132
	ld l,02dh		;6135
	call mensaje		;6137   ; mensaje: Escribe el mensaje L en DE
	call L_790F		;613a
	push af			;613d
	call destello		;613e   ; destello: Efecto 0x15 y 30 cuadros alternando el color 1 entre dos
	pop af			;6141
	and 01fh		;6142
	ld l,02bh		;6144
	jp nz,dice_y_espera		;6146   ; dice_y_espera: Mensaje L y espera una tecla
	ld a,01eh		;6149
	call L_66D4		;614b
	ld l,02ch		;614e
	jp dice_y_espera		;6150   ; dice_y_espera: Mensaje L y espera una tecla
objeto_6153:		; Crea el objeto de b0:615C
	jr z,$+19		;6153
	ld hl,0615ch		;6155
	call 087bfh		;6158   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;615b

; ----------------------------------------------------------------------
; DATOS desc_615C: Descriptor de objeto
;   0x615c..0x6166  (10 bytes)
DATA_desc_615C:
	defb 004h,0fch,001h,004h,004h,007h,032h,075h,010h,020h	; 615c  ......2u.

; ======================================================================
; CODIGO 0x6166..0x61a0  (58 bytes)
; ======================================================================


tienda_20:		; Por 20 de oro, si 0xCD76 < 0x59 (mensajes 0x2E-0x31)
	ld l,02eh		;6166
	call habla_y_pregunta		;6168   ; habla_y_pregunta: Si se le habla
	ret nc			;616b
	jp nz,espera_y_quita		;616c   ; espera_y_quita: Espera una tecla y quita la ventana
	ld de,00014h		;616f
	call 0811fh		;6172
	ld l,02fh		;6175
	jp c,dice_y_espera		;6177   ; dice_y_espera: Mensaje L y espera una tecla
	ld a,(0cd76h)		;617a
	cp 059h		;617d
	ld l,031h		;617f
	jp nc,dice_y_espera		;6181   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;6184
	call L_76A9		;6187
	ld a,005h		;618a
	call efecto		;618c   ; efecto: Efecto A en la cuarta pista si esta libre
	call espera_efecto		;618f   ; espera_efecto: Espera a que acabe el efecto
	ld l,030h		;6192
	jp dice_y_espera		;6194   ; dice_y_espera: Mensaje L y espera una tecla
objeto_6197:		; Crea el objeto de b0:61A0
	jr z,$+19		;6197
	ld hl,061a0h		;6199
	call 087bfh		;619c   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;619f

; ----------------------------------------------------------------------
; DATOS desc_61A0: Descriptor de objeto
;   0x61a0..0x61aa  (10 bytes)
DATA_desc_61A0:
	defb 004h,0fch,001h,004h,004h,022h,052h,075h,010h,020h	; 61a0  ....."Ru.

; ======================================================================
; CODIGO 0x61aa..0x61da  (48 bytes)
; ======================================================================


tienda_30:		; Por 30 de oro, b0:76BB (mensajes 0x32-0x34)
	ld l,032h		;61aa
	call habla_y_pregunta		;61ac   ; habla_y_pregunta: Si se le habla
	ret nc			;61af
	jp nz,espera_y_quita		;61b0   ; espera_y_quita: Espera una tecla y quita la ventana
	ld de,0001eh		;61b3
	call 0811fh		;61b6
	ld l,033h		;61b9
	jp c,dice_y_espera		;61bb   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;61be
	call L_76BB		;61c1
	ld a,005h		;61c4
	call efecto		;61c6   ; efecto: Efecto A en la cuarta pista si esta libre
	call espera_efecto		;61c9   ; espera_efecto: Espera a que acabe el efecto
	ld l,034h		;61cc
	jp dice_y_espera		;61ce   ; dice_y_espera: Mensaje L y espera una tecla
objeto_61D1:		; Crea el objeto de b0:61DA
	jr z,$+19		;61d1
	ld hl,061dah		;61d3
	call 087bfh		;61d6   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;61d9

; ----------------------------------------------------------------------
; DATOS desc_61DA: Descriptor de objeto
;   0x61da..0x61e4  (10 bytes)
DATA_desc_61DA:
	defb 004h,090h,001h,004h,004h,062h,022h,064h,010h,020h	; 61da  .....b"d.

; ======================================================================
; CODIGO 0x61e4..0x6235  (81 bytes)
; ======================================================================


curandero_40:		; Por 40 de oro rellena la vida (mensajes 0x35-0x38)
	ld l,035h		;61e4
	call habla_y_pregunta		;61e6   ; habla_y_pregunta: Si se le habla
	ret nc			;61e9
	ld l,037h		;61ea
	jr nz,dice_y_espera		;61ec
	ld de,00028h		;61ee
	call 0811fh		;61f1
	ld l,036h		;61f4
	jr c,dice_y_espera		;61f6
	call 08126h		;61f8
	ld a,(0ccd2h)		;61fb
	ld (0ccd3h),a		;61fe
	call 080bch		;6201
	call destello_12		;6204   ; destello_12: El efecto 0x12 con destello
	ld l,038h		;6207
dice_y_espera:		; Mensaje L y espera una tecla
	call mensaje		;6209   ; mensaje: Escribe el mensaje L en DE
espera_y_quita:		; Espera una tecla y quita la ventana
	call L_6318		;620c
	ret			;620f
habla_y_pregunta:		; Si se le habla: mensaje L y si/no; NZ = no
	call vecino_quieto		;6210   ; vecino_quieto: Cara al protagonista, dibujo, sprites y CF si se le habla
	ret nc			;6213
	call mensaje		;6214   ; mensaje: Escribe el mensaje L en DE
	call pregunta_si_no		;6217   ; pregunta_si_no: El mensaje 0x39
	or a			;621a
	scf			;621b   ; acarreo: si
	ret			;621c
vecino_quieto:		; Cara al protagonista, dibujo, sprites y CF si se le habla
	push hl			;621d
	call 0890fh		;621e   ; b1 encara_x: Sentido en X hacia el protagonista
	call 0870fh		;6221   ; b1 dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call 08746h		;6224   ; b1 pon_sprites: Escribe el objeto en la tabla de atributos
	call se_le_habla		;6227   ; se_le_habla: CF si se ha pulsado hablar
	pop hl			;622a
	ret			;622b
objeto_622C:		; Crea el objeto de b0:6235
	jr z,$+19		;622c
	ld hl,06235h		;622e
	call 087bfh		;6231   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;6234

; ----------------------------------------------------------------------
; DATOS desc_6235: Descriptor de objeto
;   0x6235..0x623f  (10 bytes)
DATA_desc_6235:
	defb 004h,0fch,001h,004h,004h,016h,012h,075h,010h,020h	; 6235  .......u.

; ======================================================================
; CODIGO 0x623f..0x624c  (13 bytes)
; ======================================================================


objeto_623F:		; Vecino que habla
	call vecino		;623f   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret			;6242
objeto_6243:		; Crea el objeto de b0:624C
	jr z,$+18		;6243
	ld hl,0624ch		;6245
	call 087bfh		;6248   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;624b

; ----------------------------------------------------------------------
; DATOS desc_624C: Descriptor de objeto
;   0x624c..0x6255  (9 bytes)
DATA_desc_624C:
	defb 004h,052h,004h,004h,003h,023h,053h,010h,020h	; 624c  .R...#S.

; ======================================================================
; CODIGO 0x6255..0x6270  (27 bytes)
; ======================================================================


objeto_6255:		; Vecino: 0xCD65 = 1, y 2 despues de hablar
	ld a,001h		;6255
	ld (0cd65h),a		;6257
	call vecino		;625a   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;625d
	ld a,002h		;625e
	ld (0cd65h),a		;6260
	ret			;6263
objeto_6264:		; Crea el objeto de b0:6270 cara al protagonista
	jr z,$+29		;6264
	ld hl,06270h		;6266
	call 087bfh		;6269   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	call 0890fh		;626c   ; b1 encara_x: Sentido en X hacia el protagonista
	ret			;626f

; ----------------------------------------------------------------------
; DATOS desc_6270: Descriptor de objeto
;   0x6270..0x6281  (17 bytes)
DATA_desc_6270:
	defb 004h,088h,001h,008h,004h,064h,064h,075h,010h,020h,000h,000h,000h,001h,001h,00ch	; 6270  .....ddu. ......
	defb 002h	; 6280

; ======================================================================
; CODIGO 0x6281..0x62a4  (35 bytes)
; ======================================================================


objeto_paseante:		; Anda en X, se borra al salir; habla si se le habla
	call paseante_anda		;6281   ; paseante_anda: Paso en X, se borra fuera, anima y sprites
	call habla_si_toca		;6284   ; habla_si_toca: Si se le habla, su mensaje
	ret			;6287
paseante_anda:		; Paso en X, se borra fuera, anima y sprites
	call 086d7h		;6288   ; b1 cuenta_paso_x: Cuenta los cuadros del paso
	call 085f4h		;628b   ; b1 fuera_de_la_zona: CF si el objeto se sale
	jp c,089aah		;628e   ; b1 borra_objeto: Libera la ficha
	call 086f7h		;6291   ; b1 anima: Cuenta los cuadros del dibujo
	call 0870fh		;6294   ; b1 dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call 08746h		;6297   ; b1 pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;629a
objeto_629B:		; Crea el objeto de b0:62A4
	jr z,$+18		;629b
	ld hl,062a4h		;629d
	call 087bfh		;62a0   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;62a3

; ----------------------------------------------------------------------
; DATOS desc_62A4: Descriptor de objeto
;   0x62a4..0x62ad  (9 bytes)
DATA_desc_62A4:
	defb 004h,052h,004h,004h,003h,020h,054h,010h,020h	; 62a4  .R... T.

; ======================================================================
; CODIGO 0x62ad..0x6389  (220 bytes)
; ======================================================================


objeto_62AD:		; Vecino con mensaje 5 o 7 (0xCCF8); tras el 7, 0xCD65 = 2
	ld a,001h		;62ad
	ld (0cd65h),a		;62af
	ld a,(0ccf8h)		;62b2
	or a			;62b5
	ld a,005h		;62b6
	jr z,L_62BC		;62b8
	ld a,007h		;62ba
L_62BC:
	ld (ix+010h),a		;62bc
	call vecino		;62bf   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;62c2
	ld a,0ffh		;62c3
	ld (0ccf8h),a		;62c5
	ld a,(ix+010h)		;62c8
	cp 007h		;62cb
	ret nz			;62cd
	ld a,002h		;62ce
	ld (0cd65h),a		;62d0
	ret			;62d3
objeto_62D4:		; Vecino con mensaje 0x15 o 0x1A (segun 0xCD04)
	jr z,L_62DD		;62d4
	ld hl,06079h		;62d6
	call 087bfh		;62d9   ; b1 crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;62dc
L_62DD:
	ld a,001h		;62dd
	ld (0cd65h),a		;62df
	ld a,(0cd04h)		;62e2
	cp 002h		;62e5
	ld a,015h		;62e7
	jr nz,L_62ED		;62e9
	ld a,01ah		;62eb
L_62ED:
	ld (ix+010h),a		;62ed
	call vecino		;62f0   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;62f3
	ld a,(ix+010h)		;62f4
	cp 015h		;62f7
	ret z			;62f9
	ld a,002h		;62fa
	ld (0cd65h),a		;62fc
	ret			;62ff
vecino:		; Cara al protagonista, dibujo, sprites y su mensaje (+10) si se le habla; CF si hablo
	call 0890fh		;6300   ; b1 encara_x: Sentido en X hacia el protagonista
	call 0870fh		;6303   ; b1 dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call 08746h		;6306   ; b1 pon_sprites: Escribe el objeto en la tabla de atributos
habla_si_toca:		; Si se le habla, su mensaje (+10) y CF
	call se_le_habla		;6309   ; se_le_habla: CF si se ha pulsado hablar
	ret nc			;630c
su_mensaje:		; El mensaje del objeto (+10) y espera una tecla
	ld l,(ix+010h)		;630d
	call dice		;6310   ; dice: Mensaje L, espera una tecla y quita la ventana
	scf			;6313   ; acarreo: si
	ret			;6314
dice:		; Mensaje L, espera una tecla y quita la ventana
	call mensaje		;6315   ; mensaje: Escribe el mensaje L en DE
L_6318:
	call L_79C3		;6318   ; espera el disparo o la otra tecla
	or a			;631b
	jr nz,L_6324		;631c
	call L_79D4		;631e
	or a			;6321
	jr z,L_6318		;6322
L_6324:
	call quita_ventana		;6324   ; quita_ventana: Si hay ventana pintada
	ret			;6327
se_le_habla:		; CF si se ha pulsado hablar (0xCCAB) cerca del objeto y de frente
	ld a,(0ccabh)		;6328
	or a			;632b
	ret z			;632c
	call 08460h		;632d   ; tocandolo (b1:8460)?
	jr nc,L_6356		;6330
	ld a,(0ccb0h)		;6332
	or a			;6335
	jr nz,L_6356		;6336
	ld a,(ix+003h)		;6338   ; 0xCCA4 entre X - 0x18 y X + 0x10
	sub 018h		;633b
	ld c,a			;633d
	ld a,(0cca4h)		;633e
	cp c			;6341
	jr c,L_6356		;6342
	ld a,(ix+003h)		;6344
	add a,010h		;6347
	ld c,a			;6349
	ld a,(0cca4h)		;634a
	cp c			;634d
	jr nc,L_6356		;634e
	xor a			;6350
	ld (0ccabh),a		;6351
	scf			;6354   ; acarreo: si
	ret			;6355
L_6356:
	or a			;6356
	ret			;6357
busca_mensaje:		; Banco 7: busca el mensaje B en b7:A880 y lo copia (0x180 bytes) a 0xD4CB
	ld a,007h		;6358
	call pon_banco		;635a   ; banco 7 en 0x8000
	ld hl,0a880h		;635d
L_6360:
	ld a,(hl)			;6360
	inc hl			;6361
	or a			;6362
	jr nz,L_6360		;6363
	djnz L_6360		;6365
	ld de,0d4cbh		;6367
	ld bc,00180h		;636a
	ldir		;636d
	ld hl,0d4cbh		;636f
	ret			;6372
L_6373:
	jr z,$+25		;6373
	ld hl,06389h		;6375
	call copia_a_d258		;6378   ; copia_a_d258: Copia 3 bytes de HL a 0xD258
	ld (ix+00ah),010h		;637b
	ld a,(ix+010h)		;637f
	call L_66B6		;6382
	call z,L_6419		;6385
	ret			;6388

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6389..0x638c  (3 bytes)
DATA_6389:
	defb 021h,023h,023h	; 6389

; ======================================================================
; CODIGO 0x638c..0x6476  (234 bytes)
; ======================================================================


L_638C:
	call L_6512		;638c
	call L_658F		;638f
	ret nc			;6392
	ld a,(ix+010h)		;6393
	call L_66B6		;6396
	jr z,L_63B9		;6399
	ld a,(0cd21h)		;639b
	or a			;639e
	ret z			;639f
	xor a			;63a0
	ld (0cd21h),a		;63a1
	ld a,(ix+010h)		;63a4
	call L_66D4		;63a7
	push ix		;63aa
	xor a			;63ac
	call pon_cancion		;63ad   ; pon_cancion: Cancion A
	pop ix		;63b0
	call 0a2fch		;63b2
	call L_63CC		;63b5
	ret			;63b8
L_63B9:
	call pon_casa		;63b9   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0ab21h		;63bc
	call L_64EC		;63bf
	ld (0cc8eh),hl		;63c2
	ld sp,(0cc82h)		;63c5
	jp L_42FD		;63c9
L_63CC:
	ld a,00eh		;63cc
	call efecto		;63ce   ; efecto: Efecto A en la cuarta pista si esta libre
	ld b,016h		;63d1
L_63D3:
	push bc			;63d3
	call L_63E5		;63d4
	ld b,003h		;63d7
	call espera_cuadros		;63d9   ; espera_cuadros: Espera B cuadros
	pop bc			;63dc
	djnz L_63D3		;63dd
	ld a,000h		;63df
	call efecto		;63e1   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;63e4
L_63E5:
	ld hl,03640h		;63e5
	ld (0cc84h),hl		;63e8
	ld a,(ix+002h)		;63eb
	sub 020h		;63ee
	ld l,a			;63f0
	ld e,a			;63f1
	ld a,(ix+003h)		;63f2
	sub 030h		;63f5
	ld d,a			;63f7
	add a,002h		;63f8
	ld h,a			;63fa
	call copia_hmmm		;63fb   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;63fe
	add a,03eh		;6401
	ld d,a			;6403
	sub 002h		;6404
	ld h,a			;6406
	call copia_hmmm_espejo		;6407   ; copia_hmmm_espejo: HMMM
	ld a,(ix+003h)		;640a
	add a,006h		;640d
	ld h,a			;640f
	ld de,00440h		;6410
	ld b,011h		;6413
	call rellena_hmmv		;6415   ; rellena_hmmv: HMMV
	ret			;6418
L_6419:
	ld hl,00c40h		;6419
	ld (0cc84h),hl		;641c
	ld a,(ix+002h)		;641f
	sub 020h		;6422
	ld l,a			;6424
	ld e,a			;6425
	ld a,(ix+003h)		;6426
	sub 004h		;6429
	ld h,a			;642b
	ld a,(ix+003h)		;642c
	sub 030h		;642f
	ld d,a			;6431
	call copia_hmmm		;6432   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;6435
	add a,008h		;6438
	ld h,a			;643a
	ld a,(ix+003h)		;643b
	add a,034h		;643e
	ld d,a			;6440
	call copia_hmmm		;6441   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;6444
	sub 024h		;6447
	ld h,a			;6449
	ld de,05840h		;644a
	ld b,011h		;644d
	call rellena_hmmv		;644f   ; rellena_hmmv: HMMV
	ret			;6452
L_6453:
	jr z,$+42		;6453
	ld a,(ix+001h)		;6455
	cp 002h		;6458
	ld hl,06476h		;645a
	call z,087c3h		;645d   ; b1 crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ld hl,0647ah		;6460
	call copia_a_d258		;6463   ; copia_a_d258: Copia 3 bytes de HL a 0xD258
	ld (ix+00ah),020h		;6466
	ld a,(ix+001h)		;646a
	cp 003h		;646d
	jr z,L_6475		;646f
	ld (ix+00ah),010h		;6471
L_6475:
	ret			;6475

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6476..0x647d  (7 bytes)
DATA_6476:
	defb 006h,00ah,006h,006h,001h,020h,034h	; 6476

; ======================================================================
; CODIGO 0x647d..0x66f2  (629 bytes)
; ======================================================================


L_647D:
	call L_6512		;647d
	ld a,(ix+001h)		;6480
	cp 002h		;6483
	jr nz,L_6492		;6485
	ld a,(ix+010h)		;6487
	call L_66B6		;648a
	jr z,L_6492		;648d
	call L_6520		;648f
L_6492:
	call L_658F		;6492
	ret nc			;6495
	ld a,(ix+001h)		;6496
	cp 002h		;6499
	jr nz,L_64AD		;649b
	ld a,(ix+010h)		;649d
	call L_66B6		;64a0
	jr z,L_64AD		;64a3
	push ix		;64a5
	call L_6546		;64a7
	pop ix		;64aa
	ret			;64ac
L_64AD:
	ld a,(ix+001h)		;64ad
	cp 017h		;64b0
	jr z,L_64C0		;64b2
	ld hl,(0cc8eh)		;64b4
	ld (0cd0ah),hl		;64b7
	ld hl,(0cca1h)		;64ba
	ld (0cd0ch),hl		;64bd
L_64C0:
	call pon_casa		;64c0   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0ab21h		;64c3
	call L_64EC		;64c6
	ld (0cc8eh),hl		;64c9
	ld (0cca1h),de		;64cc
	ld a,001h		;64d0
	ld (0ccadh),a		;64d2
	ld sp,(0cc82h)		;64d5
	ld a,001h		;64d9
	ld (0cd09h),a		;64db
	ld (0cd1eh),a		;64de
	ld a,00bh		;64e1
	call efecto		;64e3   ; efecto: Efecto A en la cuarta pista si esta libre
	call entra_en_pantalla		;64e6   ; entra_en_pantalla: Monta la pantalla de 0xCC8E
	jp L_41BA		;64e9
L_64EC:
	ld a,(ix+001h)		;64ec
	cp 017h		;64ef
	jr z,L_650A		;64f1
	ld c,(ix+015h)		;64f3
	call L_6572		;64f6
	ld a,(ix+012h)		;64f9
	rlca			;64fc   ; los 4 bits bajos arriba (* 16)
	rlca			;64fd
	rlca			;64fe
	rlca			;64ff
	ld e,a			;6500
	ld a,(ix+013h)		;6501
	rlca			;6504   ; los 4 bits bajos arriba (* 16)
	rlca			;6505
	rlca			;6506
	rlca			;6507
	ld d,a			;6508
	ret			;6509
L_650A:
	ld hl,(0cd0ah)		;650a
	ld de,(0cd0ch)		;650d
	ret			;6511
L_6512:
	ld a,(0cd1eh)		;6512
	or a			;6515
	ret z			;6516
	ld a,(0cca6h)		;6517
	and 008h		;651a
	ld (0cd1eh),a		;651c
	ret			;651f
L_6520:
	ld a,(ix+005h)		;6520
	call 0877bh		;6523   ; b1 prepara_sprites: C = dibujo * 4
	ld a,(ix+002h)		;6526
	sub 010h		;6529
	ld e,a			;652b
	dec e			;652c
	ld a,(ix+003h)		;652d
	sub 008h		;6530
	ld d,a			;6532
	ld b,003h		;6533
L_6535:
	call 08798h		;6535
	call 08798h		;6538
	ld a,d			;653b
	sub 020h		;653c
	ld d,a			;653e
	ld a,e			;653f
	add a,010h		;6540
	ld e,a			;6542
	djnz L_6535		;6543
	ret			;6545
L_6546:
	ld a,(0cd75h)		;6546
	or a			;6549
	jr nz,L_6552		;654a
	ld l,03ah		;654c
	call dice		;654e   ; dice: Mensaje L, espera una tecla y quita la ventana
	ret			;6551
L_6552:
	ld l,03bh		;6552
	call mensaje		;6554   ; mensaje: Escribe el mensaje L en DE
	call pregunta_si_no		;6557   ; pregunta_si_no: El mensaje 0x39
	call quita_ventana		;655a   ; quita_ventana: Si hay ventana pintada
	or a			;655d
	ret nz			;655e
	ld a,(ix+010h)		;655f
	call L_66D4		;6562
	ld hl,0cd75h		;6565
	dec (hl)			;6568
	call L_77AC		;6569
	ld a,007h		;656c
	call efecto		;656e   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;6571
L_6572:
	push bc			;6572
	call pon_casa		;6573   ; pon_casa: Banco 1, el de las rutinas de los objetos
	pop bc			;6576
	ld hl,0ac3fh		;6577
L_657A:
	ld a,(hl)			;657a
	inc hl			;657b
	or a			;657c
	jr nz,L_657A		;657d
	ld a,(hl)			;657f
	inc hl			;6580
	cp 0ffh		;6581
	jr z,L_658A		;6583
	cp c			;6585
	jr nz,L_657A		;6586
	or a			;6588
	ret			;6589
L_658A:
	ld hl,(0cc8eh)		;658a
	scf			;658d   ; acarreo: si
	ret			;658e
L_658F:
	ld a,(ix+003h)		;658f
	or a			;6592
	jr z,L_65CF		;6593
	cp 0f0h		;6595
	jr nc,L_65D8		;6597
	ld a,(0cca1h)		;6599
	cp (ix+002h)		;659c
	jr nz,L_65CD		;659f
	ld a,(0cca2h)		;65a1
	add a,008h		;65a4
	cp (ix+003h)		;65a6
	jr c,L_65CD		;65a9
	push af			;65ab
	ld a,(ix+003h)		;65ac
	add a,(ix+00ah)		;65af
	ld c,a			;65b2
	pop af			;65b3
	cp c			;65b4
	jr nc,L_65CD		;65b5
	ld a,(0cca6h)		;65b7
	and 003h		;65ba
	jr nz,L_65CD		;65bc
	ld a,(0cca6h)		;65be
	and 008h		;65c1
	jr z,L_65CD		;65c3
	ld a,(0cd1eh)		;65c5
	or a			;65c8
	jr nz,L_65CD		;65c9
L_65CB:
	scf			;65cb   ; acarreo: si
	ret			;65cc
L_65CD:
	or a			;65cd
	ret			;65ce
L_65CF:
	ld a,(0cca2h)		;65cf
	cp 004h		;65d2
	jr c,L_65CB		;65d4
	or a			;65d6
	ret			;65d7
L_65D8:
	ld a,(0cca2h)		;65d8
	cp 0ech		;65db
	jr c,L_65CD		;65dd
	scf			;65df   ; acarreo: si
	ret			;65e0
L_65E1:
	ld a,(ix+014h)		;65e1
	cp (ix+015h)		;65e4
	ret z			;65e7
	or a			;65e8
	jr z,L_6606		;65e9
	ld a,(ix+015h)		;65eb
	sub (ix+014h)		;65ee
	add a,a			;65f1
	ld c,a			;65f2
	add a,a			;65f3
	add a,c			;65f4
	ld h,a			;65f5
	ld l,010h		;65f6
	ld (0cc84h),hl		;65f8
	ld a,(ix+014h)		;65fb
	call L_664F		;65fe
	ld h,a			;6601
	ld l,070h		;6602
	jr L_6612		;6604
L_6606:
	ld hl,02a10h		;6606
	ld (0cc84h),hl		;6609
	ld hl,01070h		;660c
	ld de,01080h		;660f
L_6612:
	call copia_hmmm		;6612   ; copia_hmmm: HMMM
	ld a,(ix+014h)		;6615
	ld (ix+015h),a		;6618
	ret			;661b
L_661C:
	ld a,(ix+014h)		;661c
	ld (ix+015h),a		;661f
	call L_6659		;6622
	ld hl,02010h		;6625
	ld (0cc84h),hl		;6628
	ld hl,0a0d0h		;662b
	ld de,01080h		;662e
	call copia_lmmm_tras		;6631   ; copia_lmmm_tras: LMMM con TIMP
	ld b,(ix+014h)		;6634
	ld c,000h		;6637
L_6639:
	push bc			;6639
	ld a,c			;663a
	call L_664F		;663b
	ld hl,00610h		;663e
	ld (0cc84h),hl		;6641
	ld hl,0a0c0h		;6644
	call copia_lmmm_tras		;6647   ; copia_lmmm_tras: LMMM con TIMP
	pop bc			;664a
	inc c			;664b
	djnz L_6639		;664c
	ret			;664e
L_664F:
	add a,a			;664f
	ld c,a			;6650
	add a,a			;6651
	add a,c			;6652
	add a,032h		;6653
	ld d,a			;6655
	ld e,080h		;6656
	ret			;6658
L_6659:
	ld de,0141ah		;6659
	ld l,057h		;665c
	call mensaje		;665e   ; mensaje: Escribe el mensaje L en DE
	ld de,0141bh		;6661
	ld l,058h		;6664
	call mensaje		;6666   ; mensaje: Escribe el mensaje L en DE
	ret			;6669
L_666A:
	ld a,004h		;666a
	call pon_banco		;666c   ; banco 4 en 0x8000
	add hl,hl			;666f   ; * 32
	add hl,hl			;6670
	add hl,hl			;6671
	add hl,hl			;6672
	add hl,hl			;6673
	ld de,08000h		;6674
	add hl,de			;6677
	ld de,07a00h		;6678
L_667B:
	push bc			;667b
L_667C:
	push bc			;667c
	push de			;667d
	push hl			;667e
	ld hl,00040h		;667f
	add hl,de			;6682
	ex de,hl			;6683
	pop hl			;6684
	call L_66A6		;6685
	call L_66A6		;6688
	pop de			;668b
	push de			;668c
	call L_66A6		;668d
	call L_66A6		;6690
	pop de			;6693
	push hl			;6694
	ld hl,00080h		;6695
	add hl,de			;6698
	ex de,hl			;6699
	pop hl			;669a
	pop bc			;669b
	dec c			;669c
	jr nz,L_667C		;669d
	pop bc			;669f
	djnz L_667B		;66a0
	call pon_casa		;66a2   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;66a5
L_66A6:
	call voltea_patron		;66a6   ; voltea_patron: Los 32 bytes de HL volteados en 0xD1B0
	push hl			;66a9
	ld hl,0d1b0h		;66aa
	ld bc,00020h		;66ad
	call escribe_vram_alta_bc		;66b0   ; escribe_vram_alta_bc: Escribe BC bytes de HL en la VRAM alta DE
	ei			;66b3
	pop hl			;66b4
	ret			;66b5
L_66B6:
	ld c,a			;66b6
	srl c		;66b7
	srl c		;66b9
	srl c		;66bb
	ld b,000h		;66bd
	and 007h		;66bf
	ld hl,0cfa6h		;66c1
	add hl,bc			;66c4
	ld d,(hl)			;66c5
	or a			;66c6
	jr z,L_66CE		;66c7
L_66C9:
	rlc d		;66c9
	dec a			;66cb
	jr nz,L_66C9		;66cc
L_66CE:
	rlc d		;66ce
	ld a,d			;66d0
	and 001h		;66d1
	ret			;66d3
L_66D4:
	push af			;66d4
	and 007h		;66d5
	ld c,a			;66d7
	ld b,000h		;66d8
	ld hl,066f2h		;66da
	add hl,bc			;66dd
	ld d,(hl)			;66de
	pop af			;66df
	ld c,a			;66e0
	srl c		;66e1
	srl c		;66e3
	srl c		;66e5
	ld b,000h		;66e7
	ld hl,0cfa6h		;66e9
	add hl,bc			;66ec
	ld a,(hl)			;66ed
	or d			;66ee
	sub d			;66ef
	ld (hl),a			;66f0
	ret			;66f1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x66f2..0x66fa  (8 bytes)
DATA_66F2:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; 66f2  .@ .....

; ======================================================================
; CODIGO 0x66fa..0x6747  (77 bytes)
; ======================================================================


L_66FA:
	call L_67FC		;66fa
	jr L_6707		;66fd
L_66FF:
	call L_6841		;66ff
	jr L_6707		;6702
L_6704:
	call L_680B		;6704
L_6707:
	ld a,(ix+002h)		;6707
	add a,004h		;670a
	ld l,a			;670c
	call L_684F		;670d
	call L_6A05		;6710
	ld de,00010h		;6713
L_6716:
	ld a,(hl)			;6716
	and 042h		;6717
	scf			;6719
	ret nz			;671a
	add hl,de			;671b
	djnz L_6716		;671c
	or a			;671e
	ret			;671f
L_6720:
	call L_67FC		;6720
	jr L_672D		;6723
L_6725:
	call L_680B		;6725
	jr L_6734		;6728
L_672A:
	call L_680B		;672a
L_672D:
	ld a,(ix+002h)		;672d
	add a,(ix+01dh)		;6730
	ld l,a			;6733
L_6734:
	call L_6A05		;6734
	ld a,(hl)			;6737
	and 06ah		;6738
	scf			;673a
	ret nz			;673b
	or a			;673c
	ret			;673d
L_673E:
	call L_6704		;673e
	ret c			;6741
	call L_672A		;6742
	ccf			;6745
	ret			;6746

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6747..0x674b  (4 bytes)
DATA_6747:
	defb 02eh,008h,018h,002h	; 6747

; ======================================================================
; CODIGO 0x674b..0x6b32  (999 bytes)
; ======================================================================


L_674B:
	ld l,010h		;674b
	ld a,(ix+002h)		;674d
	add a,(ix+01dh)		;6750
	add a,l			;6753
	ld l,a			;6754
	cp 090h		;6755
	jr c,$-50		;6757
	or a			;6759
	ret			;675a
L_675B:
	ld a,(ix+002h)		;675b
	sub 00eh		;675e
	ld l,a			;6760
	ret c			;6761
	call L_680B		;6762
	call L_6A05		;6765
	ld a,(hl)			;6768
	and 042h		;6769
	scf			;676b
	ret nz			;676c
	or a			;676d
	ret			;676e
L_676F:
	ld l,(ix+002h)		;676f
	ld h,(ix+003h)		;6772
	call L_6A05		;6775
	ld a,(hl)			;6778
	and 002h		;6779
	scf			;677b
	ret nz			;677c
	or a			;677d
	ret			;677e
L_677F:
	ld a,(ix+002h)		;677f
	add a,00eh		;6782
	ld l,a			;6784
	jr L_6799		;6785
L_6787:
	ld a,(ix+002h)		;6787
	add a,(ix+01dh)		;678a
	sub 008h		;678d
	ld l,a			;678f
	jr L_6799		;6790
L_6792:
	ld a,(ix+002h)		;6792
	add a,(ix+01dh)		;6795
	ld l,a			;6798
L_6799:
	ld a,004h		;6799
	add a,(ix+003h)		;679b
	ld h,a			;679e
	call L_6862		;679f
	call L_6A05		;67a2
L_67A5:
	ld a,(hl)			;67a5
	and 06ah		;67a6
	scf			;67a8
	ret nz			;67a9
	inc hl			;67aa
	djnz L_67A5		;67ab
	or a			;67ad
	ret			;67ae
L_67AF:
	call L_680B		;67af
	ld a,(ix+002h)		;67b2
	add a,008h		;67b5
	ld l,a			;67b7
	call L_6A05		;67b8
	ld a,(hl)			;67bb
	and 06ah		;67bc
	scf			;67be
	ret nz			;67bf
	or a			;67c0
	ret			;67c1
L_67C2:
	call L_682F		;67c2
	ld a,(ix+002h)		;67c5
	add a,(ix+01dh)		;67c8
	ld l,a			;67cb
	call L_6A05		;67cc
	ld a,(hl)			;67cf
	and 06ah		;67d0
	scf			;67d2
	ret nz			;67d3
	or a			;67d4
	ret			;67d5
L_67D6:
	ld a,(ix+002h)		;67d6
	add a,006h		;67d9
	ld l,a			;67db
	ld a,(ix+003h)		;67dc
	add a,008h		;67df
	ld h,a			;67e1
	call L_6A05		;67e2
	ld a,(hl)			;67e5
	and 042h		;67e6
	scf			;67e8
	ret nz			;67e9
	or a			;67ea
	ret			;67eb
L_67EC:
	call L_680B		;67ec
	call L_681D		;67ef
	call L_6A05		;67f2
	ld a,(hl)			;67f5
	and 042h		;67f6
	scf			;67f8
	ret nz			;67f9
	or a			;67fa
	ret			;67fb
L_67FC:
	ld a,003h		;67fc
	bit 3,(ix+033h)		;67fe
	jr nz,L_6818		;6802
	ld a,(ix+01ch)		;6804
	sub 003h		;6807
	jr L_6818		;6809
L_680B:
	ld a,004h		;680b
	bit 7,(ix+008h)		;680d
	jr nz,L_6818		;6811
	ld a,(ix+01ch)		;6813
	sub 004h		;6816
L_6818:
	add a,(ix+003h)		;6818
	ld h,a			;681b
	ret			;681c
L_681D:
	ld a,004h		;681d
	bit 7,(ix+009h)		;681f
	jr nz,L_682A		;6823
	ld a,(ix+01dh)		;6825
	sub 004h		;6828
L_682A:
	add a,(ix+002h)		;682a
	ld l,a			;682d
	ret			;682e
L_682F:
	bit 7,(ix+008h)		;682f
	ld a,002h		;6833
	jr z,L_683C		;6835
	ld a,(ix+01ch)		;6837
	sub 002h		;683a
L_683C:
	add a,(ix+003h)		;683c
	ld h,a			;683f
	ret			;6840
L_6841:
	ld h,(ix+003h)		;6841
	bit 7,(ix+008h)		;6844
	ret nz			;6848
	ld a,h			;6849
	add a,(ix+01ch)		;684a
	ld h,a			;684d
	ret			;684e
L_684F:
	ld b,(ix+01dh)		;684f
	srl b		;6852
	srl b		;6854
	srl b		;6856
	srl b		;6858
	ld a,l			;685a
	and 00fh		;685b
	cp 008h		;685d
	ret c			;685f
	inc b			;6860
	ret			;6861
L_6862:
	ld b,(ix+01ch)		;6862
	srl b		;6865
	srl b		;6867
	srl b		;6869
	srl b		;686b
	ld a,h			;686d
	and 00fh		;686e
	cp 008h		;6870
	ret c			;6872
	inc b			;6873
	ret			;6874
L_6875:
	ld hl,(0cca3h)		;6875
	ld a,l			;6878
	add a,004h		;6879
	ld l,a			;687b
	ld a,(0ccadh)		;687c
	cp 002h		;687f
	ld a,003h		;6881
	jr z,L_6887		;6883
	ld a,00ch		;6885
L_6887:
	add a,h			;6887
	ld h,a			;6888
	call L_6A05		;6889
	call L_69F7		;688c
	ld de,00010h		;688f
L_6892:
	bit 6,(hl)		;6892
	jr nz,L_689B		;6894
	add hl,de			;6896
	djnz L_6892		;6897
	or a			;6899
	ret			;689a
L_689B:
	scf			;689b   ; acarreo: si
	ret			;689c
L_689D:
	ld hl,(0cca3h)		;689d
	ld a,h			;68a0
	add a,003h		;68a1
	ld h,a			;68a3
	ld a,l			;68a4
	add a,004h		;68a5
	ld l,a			;68a7
	call L_6A05		;68a8
	call L_69E9		;68ab
L_68AE:
	bit 6,(hl)		;68ae
	jr nz,L_68B7		;68b0
	inc hl			;68b2
	djnz L_68AE		;68b3
	or a			;68b5
	ret			;68b6
L_68B7:
	scf			;68b7   ; acarreo: si
	ret			;68b8
L_68B9:
	ld hl,(0cca3h)		;68b9
	ld a,l			;68bc
	cp 070h		;68bd
	jr nc,L_68E1		;68bf
	add a,020h		;68c1
	ld l,a			;68c3
	ld a,h			;68c4
	add a,003h		;68c5
	ld h,a			;68c7
	call L_6A05		;68c8
	call L_69E9		;68cb
	ld d,000h		;68ce
L_68D0:
	ld a,(hl)			;68d0
	bit 5,a		;68d1
	jr z,L_68D7		;68d3
	ld d,001h		;68d5
L_68D7:
	and 048h		;68d7
	jr nz,L_68F7		;68d9
	inc hl			;68db
	djnz L_68D0		;68dc
	dec d			;68de
	jr z,L_68E3		;68df
L_68E1:
	or a			;68e1
	ret			;68e2
L_68E3:
	ld a,(0ccb0h)		;68e3
	or a			;68e6
	jr z,L_68F7		;68e7
	ld a,(0cca3h)		;68e9
	and 0f0h		;68ec
	ld c,a			;68ee
	ld a,(0cca1h)		;68ef
	and 0f0h		;68f2
	cp c			;68f4
	jr z,L_68E1		;68f5
L_68F7:
	scf			;68f7   ; acarreo: si
	ret			;68f8
L_68F9:
	ld hl,(0cca3h)		;68f9
	ld a,l			;68fc
	cp 070h		;68fd
	jr nc,L_6916		;68ff
	add a,020h		;6901
	ld l,a			;6903
	jr L_690D		;6904
L_6906:
	ld hl,(0cca3h)		;6906
	ld a,l			;6909
	add a,004h		;690a
	ld l,a			;690c
L_690D:
	call L_6A05		;690d
	bit 4,(hl)		;6910
	jr z,L_6916		;6912
	scf			;6914   ; acarreo: si
	ret			;6915
L_6916:
	or a			;6916
	ret			;6917
L_6918:
	ld hl,(0cca3h)		;6918
	ld a,l			;691b
	add a,004h		;691c
	ld l,a			;691e
	call L_6A05		;691f
	call L_69F7		;6922
	ld de,00010h		;6925
L_6928:
	bit 4,(hl)		;6928
	jr nz,L_6931		;692a
	add hl,de			;692c
	djnz L_6928		;692d
	or a			;692f
	ret			;6930
L_6931:
	scf			;6931   ; acarreo: si
	ret			;6932
L_6933:
	ld hl,(0cca3h)		;6933
	ld a,l			;6936
	cp 070h		;6937
	jr nc,L_6946		;6939
	add a,020h		;693b
	ld l,a			;693d
	call L_6A05		;693e
	ld a,(hl)			;6941
	and 060h		;6942
	jr nz,L_6948		;6944
L_6946:
	or a			;6946
	ret			;6947
L_6948:
	scf			;6948   ; acarreo: si
	ret			;6949
L_694A:
	ld hl,(0cca3h)		;694a
	call L_6968		;694d
	ret c			;6950
	ld a,l			;6951
	add a,004h		;6952
	ld l,a			;6954
	call L_6A05		;6955
	call L_69F7		;6958
	ld de,00010h		;695b
L_695E:
	ld a,(hl)			;695e
	and 042h		;695f
	scf			;6961
	ret nz			;6962
	add hl,de			;6963
	djnz L_695E		;6964
	or a			;6966
	ret			;6967
L_6968:
	cp 001h		;6968
	jr z,L_6976		;696a
	ld a,h			;696c
	sub 010h		;696d
	jr c,L_6980		;696f
	and 0f0h		;6971
	ld h,a			;6973
	or a			;6974
	ret			;6975
L_6976:
	ld a,h			;6976
	add a,010h		;6977
	jr c,L_6980		;6979
	and 0f0h		;697b
	ld h,a			;697d
	or a			;697e
	ret			;697f
L_6980:
	scf			;6980   ; acarreo: si
	ret			;6981
L_6982:
	ld hl,(0cca3h)		;6982
	ld a,l			;6985
	add a,020h		;6986
	ld l,a			;6988
	ld a,(0ccadh)		;6989
	cp 002h		;698c
	jr z,L_6994		;698e
	ld a,h			;6990
	add a,010h		;6991
	ld h,a			;6993
L_6994:
	call L_6A05		;6994
	ld a,(hl)			;6997
	and 018h		;6998
	ret z			;699a
	scf			;699b   ; acarreo: si
	ret			;699c
L_699D:
	ld hl,(0cca3h)		;699d
	ld a,(0ccadh)		;69a0
	cp 002h		;69a3
	jr z,L_69AB		;69a5
	ld a,h			;69a7
	add a,010h		;69a8
	ld h,a			;69aa
L_69AB:
	call L_6A05		;69ab
	ld a,(hl)			;69ae
	and 018h		;69af
	jr nz,L_69BB		;69b1
	ld de,00010h		;69b3
	add hl,de			;69b6
	ld a,(hl)			;69b7
	and 018h		;69b8
	ret z			;69ba
L_69BB:
	scf			;69bb   ; acarreo: si
	ret			;69bc
L_69BD:
	ld hl,(0cca3h)		;69bd
	ld a,l			;69c0
	add a,018h		;69c1
	ld l,a			;69c3
	ld a,h			;69c4
	add a,003h		;69c5
	ld h,a			;69c7
	call L_69E9		;69c8
	call L_6A05		;69cb
L_69CE:
	ld a,(hl)			;69ce
	and 084h		;69cf
	scf			;69d1
	ret nz			;69d2
	inc hl			;69d3
	djnz L_69CE		;69d4
	or a			;69d6
	ret			;69d7
L_69D8:
	ld hl,(0cca1h)		;69d8
	ld a,l			;69db
	add a,020h		;69dc
	ld l,a			;69de
	call L_6A05		;69df
	ld a,(hl)			;69e2
	and 06ah		;69e3
	scf			;69e5
	ret nz			;69e6
	or a			;69e7
	ret			;69e8
L_69E9:
	ld a,(0cca4h)		;69e9
	add a,003h		;69ec
	and 00fh		;69ee
	ld b,001h		;69f0
	cp 007h		;69f2
	ret c			;69f4
	inc b			;69f5
	ret			;69f6
L_69F7:
	ld a,(0cca3h)		;69f7
	add a,004h		;69fa
	and 00fh		;69fc
	ld b,002h		;69fe
	cp 005h		;6a00
	ret c			;6a02
	inc b			;6a03
	ret			;6a04
L_6A05:
	ld a,l			;6a05
	and 0f0h		;6a06
	cp 081h		;6a08
	jr c,L_6A0D		;6a0a
	xor a			;6a0c
L_6A0D:
	ld l,a			;6a0d
	ld a,h			;6a0e
	rrca			;6a0f   ; los 4 bits altos abajo (/ 16)
	rrca			;6a10
	rrca			;6a11
	rrca			;6a12
	and 00fh		;6a13
	add a,l			;6a15
	ld l,a			;6a16   ; HL = A
	ld h,000h		;6a17
	ld de,0ce90h		;6a19
	add hl,de			;6a1c
	ret			;6a1d
L_6A1E:
	ld d,(ix+023h)		;6a1e
	ld e,(ix+024h)		;6a21
	ld a,(ix+01ch)		;6a24
	rrca			;6a27
	add a,(ix+003h)		;6a28
	sub d			;6a2b
	ld h,a			;6a2c
	add a,d			;6a2d
	add a,d			;6a2e
	ld d,a			;6a2f
	ld a,(ix+01dh)		;6a30
	rrca			;6a33
	add a,(ix+002h)		;6a34
	sub e			;6a37
	ld l,a			;6a38
	add a,e			;6a39
	add a,e			;6a3a
	ld e,a			;6a3b
L_6A3C:
	ld a,(0cd35h)		;6a3c
	cp d			;6a3f
	ret nc			;6a40
	ld a,(0cd34h)		;6a41
	cp e			;6a44
	ret nc			;6a45
	ld de,(0cd36h)		;6a46
	ld a,h			;6a4a
	cp d			;6a4b
	ret nc			;6a4c
	ld a,l			;6a4d
	cp e			;6a4e
	ret			;6a4f
L_6A50:
	ld a,(ix+004h)		;6a50
	add a,008h		;6a53
	ld l,a			;6a55
	ld a,(ix+005h)		;6a56
	add a,008h		;6a59
	ld h,a			;6a5b
	call L_6A05		;6a5c
	bit 6,(hl)		;6a5f
	jr nz,L_6A65		;6a61
	xor a			;6a63
	ret			;6a64
L_6A65:
	scf			;6a65   ; acarreo: si
	ret			;6a66
L_6A67:
	ld a,h			;6a67
	add a,008h		;6a68
	ld h,a			;6a6a
	ld a,l			;6a6b
	add a,008h		;6a6c
	ld l,a			;6a6e
	call L_6A05		;6a6f
	ld a,(hl)			;6a72
	and 040h		;6a73
	ret z			;6a75
	scf			;6a76   ; acarreo: si
	ret			;6a77
L_6A78:
	call L_6A99		;6a78
	ld a,(0cca2h)		;6a7b
	add a,006h		;6a7e
	ld h,a			;6a80
	ld a,(0cca2h)		;6a81
	add a,00ah		;6a84
	ld d,a			;6a86
	ld a,(0cca1h)		;6a87
	add a,l			;6a8a
	ld l,a			;6a8b
	ld a,(0cca1h)		;6a8c
	add a,e			;6a8f
	ld e,a			;6a90
	ld (0cd34h),hl		;6a91
	ld (0cd36h),de		;6a94
	ret			;6a98
L_6A99:
	ld a,(0ccb8h)		;6a99
	ld l,00eh		;6a9c
	ld e,020h		;6a9e
	cp 001h		;6aa0
	ret z			;6aa2
	cp 00bh		;6aa3
	ret z			;6aa5
	cp 00ch		;6aa6
	ret z			;6aa8
	ld l,006h		;6aa9
	ld e,018h		;6aab
	cp 002h		;6aad
	ret z			;6aaf
	ld l,006h		;6ab0
	ld e,020h		;6ab2
	ret			;6ab4
L_6AB5:
	ld a,(0cca1h)		;6ab5
	and 0f0h		;6ab8
	ld (0cca1h),a		;6aba
	ld b,00ch		;6abd
L_6ABF:
	push bc			;6abf
	call L_69D8		;6ac0
	pop bc			;6ac3
	ret c			;6ac4
	ld a,(0cca1h)		;6ac5
	add a,010h		;6ac8
	ld (0cca1h),a		;6aca
	djnz L_6ABF		;6acd
	ld a,050h		;6acf
	ld (0cca1h),a		;6ad1
	ret			;6ad4
L_6AD5:
	ld hl,0cd14h		;6ad5
	ld a,(hl)			;6ad8
	or a			;6ad9
	jr z,L_6ADD		;6ada
	dec (hl)			;6adc
L_6ADD:
	call L_69BD		;6add
	ret nc			;6ae0
	bit 7,a		;6ae1
	jr nz,L_6AFA		;6ae3
	ld a,0ffh		;6ae5
	ld (0cd15h),a		;6ae7
	ld a,(0cd14h)		;6aea
	or a			;6aed
	ret nz			;6aee
	ld a,03ch		;6aef
	ld (0cd14h),a		;6af1
	ld a,0ffh		;6af4
	ld (0ccbbh),a		;6af6
	ret			;6af9
L_6AFA:
	ld a,(0ccb0h)		;6afa
	cp 0ffh		;6afd
	ret z			;6aff
	ld a,0feh		;6b00
	ld (0ccbbh),a		;6b02
	ld (0ccb5h),a		;6b05
	call L_6E85		;6b08
	ret			;6b0b
L_6B0C:
	ld a,(0ccb0h)		;6b0c
	cp 0ffh		;6b0f
	ret z			;6b11
	ld a,0ffh		;6b12
	ld (0ccb0h),a		;6b14
	ld a,00dh		;6b17
	ld (0ccb8h),a		;6b19
	xor a			;6b1c
	ld (0ccbdh),a		;6b1d
	ld (0ccf2h),a		;6b20
	ld (0ccf5h),a		;6b23
	ld hl,06b32h		;6b26
	ld (0ccf3h),hl		;6b29
	ld a,00ah		;6b2c
	call pon_cancion		;6b2e   ; pon_cancion: Cancion A
	ret			;6b31

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6b32..0x6b5b  (41 bytes)
DATA_6B32:
	defb 0fch,0fch,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6b32  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,000h,001h,000h,001h,000h,001h,001h,001h,001h	; 6b42  ................
	defb 001h,001h,001h,002h,001h,002h,001h,002h,080h	; 6b52  .........

; ======================================================================
; CODIGO 0x6b5b..0x6d1a  (447 bytes)
; ======================================================================


L_6B5B:
	ld a,(0ccf2h)		;6b5b
	or a			;6b5e
	jr z,L_6B69		;6b5f
	ld hl,0ccf1h		;6b61
	dec (hl)			;6b64
	ret nz			;6b65
	jp L_436C		;6b66
L_6B69:
	ld hl,(0ccf3h)		;6b69
	ld a,(hl)			;6b6c
	cp 080h		;6b6d
	jr nz,L_6B72		;6b6f
	dec hl			;6b71
L_6B72:
	ld c,(hl)			;6b72
	inc hl			;6b73
	ld (0ccf3h),hl		;6b74
	ld a,(0cca3h)		;6b77
	add a,c			;6b7a
	ld (0cca3h),a		;6b7b
	bit 7,c		;6b7e
	jr nz,L_6B92		;6b80
	call L_68B9		;6b82
	jr c,L_6B9A		;6b85
	ld a,(0cca3h)		;6b87
	cp 090h		;6b8a
	jr nc,L_6B92		;6b8c
	cp 071h		;6b8e
	jr nc,L_6B93		;6b90
L_6B92:
	ret			;6b92
L_6B93:
	ld a,0ffh		;6b93
	ld (0ccb8h),a		;6b95
	jr L_6BAD		;6b98
L_6B9A:
	ld hl,(0cca3h)		;6b9a
	ld a,h			;6b9d
	sub 008h		;6b9e
	ld h,a			;6ba0
	ld a,l			;6ba1
	add a,010h		;6ba2
	ld l,a			;6ba4
	ld (0cca3h),hl		;6ba5
	ld a,007h		;6ba8
	ld (0ccb8h),a		;6baa
L_6BAD:
	ld a,001h		;6bad
	ld (0ccf2h),a		;6baf
	ld a,096h		;6bb2
	ld (0ccf1h),a		;6bb4
	ret			;6bb7
L_6BB8:
	ld hl,(0cca1h)		;6bb8
	ld (0cca3h),hl		;6bbb
	call L_7924		;6bbe
	call L_6C30		;6bc1
	ld hl,L_6BE7		;6bc4
	push hl			;6bc7
	ld a,(0ccb0h)		;6bc8
	cp 0ffh		;6bcb
	jp z,L_6B5B		;6bcd
	ld a,(0cd22h)		;6bd0
	or a			;6bd3
	jp nz,L_6D6E		;6bd4
	ld a,(0ccb0h)		;6bd7
	or a			;6bda
	jp z,L_6D6E		;6bdb
	dec a			;6bde
	jp z,L_6EE0		;6bdf
	dec a			;6be2
	jp z,L_7001		;6be3
	ret			;6be6
L_6BE7:
	ld hl,(0cca3h)		;6be7
	ld (0cca1h),hl		;6bea
	ld a,(0ccf9h)		;6bed
	or a			;6bf0
	jr z,L_6BFF		;6bf1
	cp 003h		;6bf3
	jr nz,L_6BF8		;6bf5
	dec a			;6bf7
L_6BF8:
	sub 001h		;6bf8
	add a,003h		;6bfa
	ld (0ccb8h),a		;6bfc
L_6BFF:
	call L_6C06		;6bff
	call L_6C57		;6c02
	ret			;6c05
L_6C06:
	xor a			;6c06
	ld (0cca5h),a		;6c07
	ld a,(0ccb8h)		;6c0a
	cp 000h		;6c0d
	ld c,001h		;6c0f
	jr z,L_6C20		;6c11
	cp 003h		;6c13
	ld c,00bh		;6c15
	jr z,L_6C20		;6c17
	cp 004h		;6c19
	ld c,00ch		;6c1b
	jr z,L_6C20		;6c1d
	ret			;6c1f
L_6C20:
	ld a,(0cca6h)		;6c20
	and 004h		;6c23
	ret z			;6c25
	ld a,0ffh		;6c26
	ld (0cca5h),a		;6c28
	ld a,c			;6c2b
	ld (0ccb8h),a		;6c2c
	ret			;6c2f
L_6C30:
	ld a,(0ccb0h)		;6c30
	cp 000h		;6c33
	ret nz			;6c35
	ld a,(0cca6h)		;6c36
	ld c,a			;6c39
	and 003h		;6c3a
	ret nz			;6c3c
	ld a,c			;6c3d
	or a			;6c3e
	ret z			;6c3f
	and 008h		;6c40
	jr nz,L_6C4A		;6c42
	call L_6982		;6c44
	ret nc			;6c47
	jr L_6C4E		;6c48
L_6C4A:
	call L_699D		;6c4a
	ret nc			;6c4d
L_6C4E:
	ld hl,0cca6h		;6c4e
	ld a,(0ccadh)		;6c51
	or (hl)			;6c54
	ld (hl),a			;6c55
	ret			;6c56
L_6C57:
	ld a,(0cd17h)		;6c57
	or a			;6c5a
	jr nz,L_6C63		;6c5b
	ld a,(0ccbdh)		;6c5d
	and 001h		;6c60
	ret nz			;6c62
L_6C63:
	ld hl,00001h		;6c63
	ld (0cc84h),hl		;6c66
	ld a,(0ccb8h)		;6c69
	ld l,a			;6c6c
	cp 0ffh		;6c6d
	ret z			;6c6f
	ld a,(0ccadh)		;6c70
	cp 001h		;6c73
	jr z,L_6C7B		;6c75
	ld a,l			;6c77
	add a,020h		;6c78
	ld l,a			;6c7a
L_6C7B:
	ld h,000h		;6c7b
	ld de,00280h		;6c7d
	add hl,de			;6c80
	ld de,000f0h		;6c81
	ld b,001h		;6c84
	call mueve_lineas_ymmm		;6c86   ; mueve_lineas_ymmm: YMMM
	call L_6CCA		;6c89
	ld de,(0cca1h)		;6c8c
	ld hl,0cd88h		;6c90
	ld a,(0ccb8h)		;6c93
	cp 007h		;6c96
	jr z,L_6CA7		;6c98
	ld c,000h		;6c9a
	call L_6D12		;6c9c
	ld a,e			;6c9f
	add a,010h		;6ca0
	ld e,a			;6ca2
	call L_6D12		;6ca3
	ret			;6ca6
L_6CA7:
	ld a,(0ccadh)		;6ca7
	cp 001h		;6caa
	jr nz,L_6CBB		;6cac
	ld c,000h		;6cae
	call L_6D12		;6cb0
	ld a,d			;6cb3
	add a,010h		;6cb4
	ld d,a			;6cb6
	call L_6D12		;6cb7
	ret			;6cba
L_6CBB:
	ld c,008h		;6cbb
	call L_6D12		;6cbd
	ld a,d			;6cc0
	add a,010h		;6cc1
	ld d,a			;6cc3
	ld c,000h		;6cc4
	call L_6D12		;6cc6
	ret			;6cc9
L_6CCA:
	ld a,(0ccf8h)		;6cca
	or a			;6ccd
	ret z			;6cce
	call L_6CF9		;6ccf
	push hl			;6cd2   ; IX = HL
	pop ix		;6cd3
	ld a,(ix+000h)		;6cd5
	cp 0ffh		;6cd8
	ret z			;6cda
	ld hl,0cd80h		;6cdb
	ld de,(0cca1h)		;6cde
	call L_6CEE		;6ce2
	ld c,(ix+000h)		;6ce5
	ld b,001h		;6ce8
	call L_6D14		;6cea
	ret			;6ced
L_6CEE:
	ld a,(ix+001h)		;6cee
	add a,d			;6cf1
	ld d,a			;6cf2
	ld a,(ix+002h)		;6cf3
	add a,e			;6cf6
	ld e,a			;6cf7
	ret			;6cf8
L_6CF9:
	ld a,(0ccb8h)		;6cf9
	ld l,a			;6cfc   ; HL = A
	ld h,000h		;6cfd
	ld d,h			;6cff
	ld e,l			;6d00
	add hl,hl			;6d01
	add hl,de			;6d02
	ld de,06d1ah		;6d03
	ld a,(0ccadh)		;6d06
	cp 001h		;6d09
	jr z,L_6D10		;6d0b
	ld de,06d44h		;6d0d
L_6D10:
	add hl,de			;6d10
	ret			;6d11
L_6D12:
	ld b,002h		;6d12
L_6D14:
	call 087b0h		;6d14   ; b1 sprite_uno_mas: Un atributo y el patron siguiente
	djnz L_6D14		;6d17
	ret			;6d19

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6d1a..0x6d6e  (84 bytes)
DATA_6D1A:
	defb 010h,00ch,002h,010h,00ch,006h,010h,00dh,000h,020h,0fah,0fah,018h,010h,001h,0ffh	; 6d1a  ......... ......
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h,010h,00ch,002h,010h,008h,005h,010h,004h	; 6d2a  ................
	defb 006h,020h,0fah,0ffh,018h,010h,006h,0ffh,000h,000h,028h,0f4h,002h,028h,0f4h,006h	; 6d3a  . ........(..(..
	defb 028h,0f3h,000h,038h,006h,0fah,030h,0f0h,001h,0ffh,000h,000h,0ffh,000h,000h,0ffh	; 6d4a  (..8..0.........
	defb 000h,000h,028h,0f4h,002h,028h,0f8h,005h,028h,0fch,006h,038h,006h,0ffh,030h,0f0h	; 6d5a  ..(..(..(..8..0.
	defb 006h,0ffh,000h,000h	; 6d6a

; ======================================================================
; CODIGO 0x6d6e..0x6df3  (133 bytes)
; ======================================================================


L_6D6E:
	xor a			;6d6e
	ld (0ccb0h),a		;6d6f
	ld a,(0cca9h)		;6d72
	or a			;6d75
	jp nz,L_6E85		;6d76
	call L_6FD3		;6d79
	jp c,L_6FEF		;6d7c
	ld a,(0ccf9h)		;6d7f
	or a			;6d82
	ret nz			;6d83
	call L_6E36		;6d84
	ld a,(0cca6h)		;6d87
	and 003h		;6d8a
	ld d,000h		;6d8c
	jr z,L_6D93		;6d8e
	call L_6DCF		;6d90
L_6D93:
	call L_6DFE		;6d93
	ld a,(0cd22h)		;6d96
	or a			;6d99
	jr nz,L_6DA2		;6d9a
	call L_68B9		;6d9c
	jp nc,L_6EAA		;6d9f
L_6DA2:
	call L_6DA6		;6da2
	ret			;6da5
L_6DA6:
	ld a,(0cca6h)		;6da6
	and 003h		;6da9
	ld a,000h		;6dab
	jr z,L_6DC5		;6dad
	ld hl,0ccbah		;6daf
	inc (hl)			;6db2
	ld a,(hl)			;6db3
	cp 00ah		;6db4
	jr c,L_6DBD		;6db6
	ld (hl),000h		;6db8
	call L_6DC9		;6dba
L_6DBD:
	ld a,(0ccb9h)		;6dbd
	call L_7907		;6dc0
	add a,008h		;6dc3
L_6DC5:
	ld (0ccb8h),a		;6dc5
	ret			;6dc8
L_6DC9:
	ld hl,0ccb9h		;6dc9
	inc (hl)			;6dcc
	ld a,(hl)			;6dcd
	ret			;6dce
L_6DCF:
	ld hl,(0ccb6h)		;6dcf
	ld d,(hl)			;6dd2
	inc hl			;6dd3
	ld a,(hl)			;6dd4
	cp 0ffh		;6dd5
	call z,L_6DDE		;6dd7
	ld (0ccb6h),hl		;6dda
	ret			;6ddd
L_6DDE:
	ld hl,06df3h		;6dde
	ld a,(0ccb0h)		;6de1
	cp 001h		;6de4
	ret z			;6de6
	ld hl,06dfah		;6de7
	ld a,(0cd15h)		;6dea
	or a			;6ded
	ret nz			;6dee
	ld hl,06df6h		;6def
	ret			;6df2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6df3..0x6dfe  (11 bytes)
DATA_6DF3:
	defb 001h,002h,0ffh,001h,001h,002h,0ffh,000h,000h,001h,0ffh	; 6df3  ...........

; ======================================================================
; CODIGO 0x6dfe..0x6ebf  (193 bytes)
; ======================================================================


L_6DFE:
	ld hl,(0cca3h)		;6dfe
	ld a,(0ccadh)		;6e01
	and 003h		;6e04
	jr z,L_6E27		;6e06
	cp 002h		;6e08
	jr nz,L_6E17		;6e0a
	ld a,h			;6e0c
	ld h,000h		;6e0d
	cp 002h		;6e0f
	jr c,L_6E22		;6e11
	sub d			;6e13
	ld h,a			;6e14
	jr L_6E27		;6e15
L_6E17:
	ld a,h			;6e17
	ld h,0f0h		;6e18
	cp 0eeh		;6e1a
	jr nc,L_6E22		;6e1c
	add a,d			;6e1e
	ld h,a			;6e1f
	jr L_6E27		;6e20
L_6E22:
	ld a,001h		;6e22
	ld (0cceeh),a		;6e24
L_6E27:
	ld (0cca3h),hl		;6e27
	call L_6875		;6e2a
	jr nc,L_6E35		;6e2d
	ld a,(0cca2h)		;6e2f
	ld (0cca4h),a		;6e32
L_6E35:
	ret			;6e35
L_6E36:
	ld a,(0ccadh)		;6e36
	ld c,a			;6e39
	ld a,(0cca6h)		;6e3a
	and 003h		;6e3d
	jr z,L_6E4B		;6e3f
	cp c			;6e41
	jr nz,L_6E48		;6e42
	ld a,00dh		;6e44
	jr L_6E4C		;6e46
L_6E48:
	ld (0ccadh),a		;6e48
L_6E4B:
	xor a			;6e4b
L_6E4C:
	ld (0ccafh),a		;6e4c
	ret			;6e4f
L_6E50:
	ld a,(0ccadh)		;6e50
	ld c,a			;6e53
	ld hl,0ccafh		;6e54
	ld a,(0cca6h)		;6e57
	and 003h		;6e5a
	jr z,L_6E7D		;6e5c
	cp c			;6e5e
	jr nz,L_6E69		;6e5f
	inc (hl)			;6e61
	ld a,(hl)			;6e62
	cp 00dh		;6e63
	ret c			;6e65
	ld (hl),00dh		;6e66
	ret			;6e68
L_6E69:
	ld c,a			;6e69
	xor a			;6e6a
	ld (0cd68h),a		;6e6b
	ld a,(hl)			;6e6e
	cp 002h		;6e6f
	jr c,L_6E76		;6e71
	dec (hl)			;6e73
	dec (hl)			;6e74
	ret			;6e75
L_6E76:
	ld (hl),000h		;6e76
	ld a,c			;6e78
	ld (0ccadh),a		;6e79
	ret			;6e7c
L_6E7D:
	ld hl,0ccafh		;6e7d
	dec (hl)			;6e80
	ret p			;6e81
	ld (hl),000h		;6e82
	ret			;6e84
L_6E85:
	call L_6E8B		;6e85
	jp L_6EE6		;6e88
L_6E8B:
	ld a,(0ccb5h)		;6e8b
	or a			;6e8e
	ld a,00ch		;6e8f
	jr nz,L_6E9D		;6e91
	ld a,(0cd78h)		;6e93
	or a			;6e96
	ld a,005h		;6e97
	jr z,L_6E9D		;6e99
	ld a,009h		;6e9b
L_6E9D:
	ld (0ccb4h),a		;6e9d
	xor a			;6ea0
	ld (0ccb1h),a		;6ea1
	ld a,001h		;6ea4
	ld (0ccb0h),a		;6ea6
	ret			;6ea9
L_6EAA:
	ld hl,06ec6h		;6eaa
	ld (0ccb2h),hl		;6ead
	ld a,001h		;6eb0
	ld (0ccb1h),a		;6eb2
	ld (0ccb0h),a		;6eb5
	xor a			;6eb8
	ld (0ccb4h),a		;6eb9
	jp L_6EE6		;6ebc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6ebf..0x6ee0  (33 bytes)
DATA_6EBF:
	defb 0ffh,004h,003h,003h,002h,002h,001h,001h,001h,001h,000h,001h,000h,000h,001h,000h	; 6ebf  ................
	defb 000h,0ffh,000h,001h,000h,001h,001h,001h,001h,001h,001h,002h,001h,001h,002h,001h	; 6ecf  ................
	defb 001h	; 6edf

; ======================================================================
; CODIGO 0x6ee0..0x718c  (684 bytes)
; ======================================================================


L_6EE0:
	call L_6FD3		;6ee0
	jp c,L_6FEF		;6ee3
L_6EE6:
	call L_6E50		;6ee6
	ld a,002h		;6ee9
	ld (0ccb8h),a		;6eeb
	call L_6F8A		;6eee
	call L_6DFE		;6ef1
	ld a,(0ccb1h)		;6ef4
	or a			;6ef7
	jr nz,L_6F28		;6ef8
	call L_6F9E		;6efa
	jr c,L_6F17		;6efd
	ld hl,(0cca3h)		;6eff
	ld a,l			;6f02
	sub d			;6f03
	ld l,a			;6f04
	jr nc,L_6F0F		;6f05
	ld a,(0cd66h)		;6f07
	or a			;6f0a
	jr z,L_6F0F		;6f0b
	ld l,000h		;6f0d
L_6F0F:
	ld (0cca3h),hl		;6f0f
	call L_689D		;6f12
	jr nc,L_6F27		;6f15
L_6F17:
	ld hl,(0ccb2h)		;6f17
	dec hl			;6f1a
	ld (0ccb2h),hl		;6f1b
	ld a,001h		;6f1e
	ld (0ccb1h),a		;6f20
	xor a			;6f23
	ld (0ccb4h),a		;6f24
L_6F27:
	ret			;6f27
L_6F28:
	ld hl,(0ccb2h)		;6f28
	ld a,(hl)			;6f2b
	cp 0ffh		;6f2c
	jr nz,L_6F32		;6f2e
	inc hl			;6f30
	ld a,(hl)			;6f31
L_6F32:
	dec hl			;6f32
	ld (0ccb2h),hl		;6f33
	ld hl,(0cca3h)		;6f36
	add a,l			;6f39
	cp 090h		;6f3a
	jr nc,L_6F44		;6f3c
	ld l,070h		;6f3e
	cp 070h		;6f40
	jr nc,L_6F47		;6f42
L_6F44:
	ld l,a			;6f44
	jr L_6F5B		;6f45
L_6F47:
	ld a,(0cd0eh)		;6f47
	or a			;6f4a
	jr z,L_6F56		;6f4b
	ld (0cca3h),hl		;6f4d
	ld a,0e2h		;6f50
	ld (0ccbbh),a		;6f52
	ret			;6f55
L_6F56:
	ld a,001h		;6f56
	ld (0cceeh),a		;6f58
L_6F5B:
	ld (0cca3h),hl		;6f5b
	call L_68B9		;6f5e
	jr nc,L_6F89		;6f61
	ld a,(0cca3h)		;6f63
	and 0f0h		;6f66
	ld (0cca3h),a		;6f68
	xor a			;6f6b
	ld (0ccb0h),a		;6f6c
	ld (0ccb5h),a		;6f6f
	ld a,00ah		;6f72
	call efecto_si_otro		;6f74   ; efecto_si_otro: Efecto A salvo que sea el mismo que suena
	ld a,(0cca6h)		;6f77
	and 004h		;6f7a
	jr z,L_6F86		;6f7c
	ld a,(0ccach)		;6f7e
	or a			;6f81
	jr z,L_6F86		;6f82
	jr L_6F89		;6f84
L_6F86:
	call 0832ch		;6f86
L_6F89:
	ret			;6f89
L_6F8A:
	ld a,(0ccafh)		;6f8a
	cp 00dh		;6f8d
	jr nc,L_6F9A		;6f8f
	ld l,a			;6f91   ; HL = A
	ld h,000h		;6f92
	ld de,06ed1h		;6f94
	add hl,de			;6f97
	ld d,(hl)			;6f98
	ret			;6f99
L_6F9A:
	call L_6DCF		;6f9a
	ret			;6f9d
L_6F9E:
	ld a,(0ccb4h)		;6f9e
	or a			;6fa1
	jr z,L_6FC4		;6fa2
	ld hl,06ec1h		;6fa4
	ld (0ccb2h),hl		;6fa7
	ld a,(0ccb5h)		;6faa
	or a			;6fad
	jr nz,L_6FBC		;6fae
	ld a,(0ccaah)		;6fb0
	or a			;6fb3
	jr nz,L_6FBC		;6fb4
	xor a			;6fb6
	ld (0ccb4h),a		;6fb7
	jr L_6FC4		;6fba
L_6FBC:
	ld hl,0ccb4h		;6fbc
	dec (hl)			;6fbf
	ld d,004h		;6fc0
	or a			;6fc2
	ret			;6fc3
L_6FC4:
	ld hl,(0ccb2h)		;6fc4
	ld a,(hl)			;6fc7
	cp 0ffh		;6fc8
	scf			;6fca
	ret z			;6fcb
	ld d,a			;6fcc
	inc hl			;6fcd
	ld (0ccb2h),hl		;6fce
	or a			;6fd1
	ret			;6fd2
L_6FD3:
	ld a,(0cca4h)		;6fd3
	and 00eh		;6fd6
	jr nz,L_6FED		;6fd8
	ld a,(0cca6h)		;6fda
	and 00ch		;6fdd
	jr z,L_6FED		;6fdf
	cp 008h		;6fe1
	jr z,L_6FE9		;6fe3
	call L_68F9		;6fe5
	ret			;6fe8
L_6FE9:
	call L_6906		;6fe9
	ret			;6fec
L_6FED:
	or a			;6fed
	ret			;6fee
L_6FEF:
	ld a,002h		;6fef
	ld (0ccb0h),a		;6ff1
	xor a			;6ff4
	ld (0ccafh),a		;6ff5
	ld a,(0ccadh)		;6ff8
	ld (0ccaeh),a		;6ffb
	jp L_7001		;6ffe
L_7001:
	ld a,(0cca6h)		;7001
	and 003h		;7004
	jr z,L_700D		;7006
	call L_7055		;7008
	jr nc,L_7045		;700b
L_700D:
	ld a,(0cca6h)		;700d
	and 00ch		;7010
	ld d,000h		;7012
	jr z,L_7018		;7014
	ld d,001h		;7016
L_7018:
	call L_7065		;7018
	call L_7092		;701b
	call L_6918		;701e
	jr nc,L_7037		;7021
	ld a,(0ccb9h)		;7023
	and 008h		;7026
	ld a,001h		;7028
	jr z,L_702E		;702a
	ld a,002h		;702c
L_702E:
	ld (0ccadh),a		;702e
	ld a,005h		;7031
	ld (0ccb8h),a		;7033
	ret			;7036
L_7037:
	xor a			;7037
	ld (0ccb0h),a		;7038
	ld (0ccb8h),a		;703b
	ld a,(0ccaeh)		;703e
	ld (0ccadh),a		;7041
	ret			;7044
L_7045:
	ld a,(0cca6h)		;7045
	and 003h		;7048
	ld (0ccadh),a		;704a
	ld a,00dh		;704d
	ld (0ccafh),a		;704f
	jp L_6EAA		;7052
L_7055:
	ld a,(0cca6h)		;7055
	and 00ch		;7058
	scf			;705a
	ret nz			;705b
	ld a,(0cca6h)		;705c
	and 003h		;705f
	call L_694A		;7061
	ret			;7064
L_7065:
	ld hl,(0cca3h)		;7065
	ld a,(0cca6h)		;7068
	and 00ch		;706b
	jr z,L_7091		;706d
	cp 004h		;706f
	jr z,L_707E		;7071
	ld a,l			;7073
	ld l,000h		;7074
	cp 002h		;7076
	jr c,L_7089		;7078
	sub d			;707a
	ld l,a			;707b
	jr L_708E		;707c
L_707E:
	ld a,l			;707e
	ld l,070h		;707f
	cp 06eh		;7081
	jr nc,L_7089		;7083
	add a,d			;7085
	ld l,a			;7086
	jr L_708E		;7087
L_7089:
	ld a,001h		;7089
	ld (0cceeh),a		;708b
L_708E:
	ld (0cca3h),hl		;708e
L_7091:
	ret			;7091
L_7092:
	ld a,(0cca6h)		;7092
	and 00ch		;7095
	jr z,L_70AC		;7097
	cp 004h		;7099
	jr z,L_70A4		;709b
	call L_689D		;709d
	jr c,L_70AD		;70a0
	jr L_70A9		;70a2
L_70A4:
	call L_6933		;70a4
	jr c,L_70AD		;70a7
L_70A9:
	call L_6DC9		;70a9
L_70AC:
	ret			;70ac
L_70AD:
	ld a,(0cca1h)		;70ad
	ld (0cca3h),a		;70b0
	ret			;70b3
L_70B4:
	ld a,(0d1e8h)		;70b4
	bit 6,a		;70b7
	ret nz			;70b9
	ld a,(0cca6h)		;70ba
	and 00bh		;70bd
	cp 008h		;70bf
	ret nz			;70c1
	ld a,(0ccabh)		;70c2
	or a			;70c5
	ret z			;70c6
	ld a,(0cd76h)		;70c7
	or a			;70ca
	ret z			;70cb
	ld a,(0ccb8h)		;70cc
	cp 005h		;70cf
	ret z			;70d1
	cp 006h		;70d2
	ret z			;70d4
	cp 007h		;70d5
	ret z			;70d7
	ld a,041h		;70d8
	ld (0d1e8h),a		;70da
	ld a,004h		;70dd
	ld (0d1ebh),a		;70df
	ld hl,(0cca1h)		;70e2
	ld a,l			;70e5
	add a,00ch		;70e6
	ld l,a			;70e8
	ld (0d1ech),hl		;70e9
	ld a,(0ccadh)		;70ec
	and 002h		;70ef
	ld a,0ffh		;70f1
	jr nz,L_70F7		;70f3
	ld a,001h		;70f5
L_70F7:
	ld (0d1eeh),a		;70f7
	ld hl,0718ch		;70fa
	ld (0d1f4h),hl		;70fd
	ld hl,0cd76h		;7100
	dec (hl)			;7103
	call L_77B3		;7104
	ld hl,0de6bh		;7107
	ld de,075e0h		;710a
	ld b,020h		;710d
	call escribe_vram		;710f   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;7112
	ld a,009h		;7113
	call efecto		;7115   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;7118
L_7119:
	ld a,(0d1e8h)		;7119
	bit 6,a		;711c
	ret z			;711e
	ld hl,(0d1f4h)		;711f
	ld a,(hl)			;7122
	cp 080h		;7123
	jr nz,L_7128		;7125
	dec hl			;7127
L_7128:
	ld c,(hl)			;7128
	inc hl			;7129
	ld (0d1f4h),hl		;712a
	ld hl,(0d1ech)		;712d
	ld a,l			;7130
	add a,c			;7131
	ld l,a			;7132
	cp 080h		;7133
	jr nc,L_7184		;7135
	ld a,(0d1eeh)		;7137
	add a,h			;713a
	ld h,a			;713b
	cp 0f1h		;713c
	jr nc,L_7184		;713e
	ld (0d1ech),hl		;7140
	ld hl,0d1e8h		;7143
	ld a,(hl)			;7146
	res 0,(hl)		;7147
	bit 0,a		;7149
	jr nz,L_7155		;714b
	ld hl,(0d1ech)		;714d
	call L_6A67		;7150
	jr c,L_7184		;7153
L_7155:
	ld de,(0d1ech)		;7155
	ld a,d			;7159
	add a,002h		;715a
	ld h,a			;715c
	ld a,e			;715d
	add a,002h		;715e
	ld l,a			;7160
	ld (0d1e9h),hl		;7161
	ld a,d			;7164
	add a,00eh		;7165
	ld h,a			;7167
	ld a,e			;7168
	add a,00eh		;7169
	ld l,a			;716b
	ld (0d1f6h),hl		;716c
	ld hl,(0d1ech)		;716f
	dec l			;7172
	ld (0cdf8h),hl		;7173
	ld (0cdfch),hl		;7176
	ld a,078h		;7179
	ld (0cdfah),a		;717b
	ld a,07ch		;717e
	ld (0cdfeh),a		;7180
	ret			;7183
L_7184:
	xor a			;7184
	ld (0d1e8h),a		;7185
	call L_735B		;7188
	ret			;718b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x718c..0x71ab  (31 bytes)
DATA_718C:
	defb 0fdh,0fdh,0fdh,0feh,0feh,0feh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,001h	; 718c  ................
	defb 000h,001h,000h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,005h,080h	; 719c  ...............

; ======================================================================
; CODIGO 0x71ab..0x729c  (241 bytes)
; ======================================================================


L_71AB:
	ld hl,0cd25h		;71ab
	ld a,(hl)			;71ae
	cp 009h		;71af
	ret nc			;71b1
	inc (hl)			;71b2
	jr L_71BC		;71b3
L_71B5:
	ld hl,0cd25h		;71b5
	ld a,(hl)			;71b8
	or a			;71b9
	ret z			;71ba
	dec (hl)			;71bb
L_71BC:
	call L_7525		;71bc
	call L_71C3		;71bf
	ret			;71c2
L_71C3:
	ld a,(0cd25h)		;71c3
	cp 005h		;71c6
	ld a,001h		;71c8
	jr c,L_71CE		;71ca
	ld a,002h		;71cc
L_71CE:
	ld (0cd2ah),a		;71ce
	ld hl,0d64bh		;71d1
	cp 001h		;71d4
	jr z,L_71DB		;71d6
	ld hl,0d6cbh		;71d8
L_71DB:
	ld de,07a80h		;71db
	ld bc,00080h		;71de
	call escribe_vram_bc		;71e1   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;71e4
	ret			;71e5
L_71E6:
	call L_71ED		;71e6
	call L_722B		;71e9
	ret			;71ec
L_71ED:
	ld a,(0cd23h)		;71ed
	cp c			;71f0
	jr z,L_71FB		;71f1
	ld a,c			;71f3
	ld (0cd23h),a		;71f4
	xor a			;71f7
	ld (0cd24h),a		;71f8
L_71FB:
	ld a,(0cd24h)		;71fb
	cp 004h		;71fe
	ret nc			;7200
	inc a			;7201
	ld (0cd24h),a		;7202
	ret			;7205
L_7206:
	ld a,000h		;7206
	ld (0cd23h),a		;7208
	ld a,000h		;720b
	ld (0cd24h),a		;720d
	ld a,000h		;7210
	ld (0cd25h),a		;7212
	ld a,000h		;7215
	ld (0cd28h),a		;7217
	ld a,002h		;721a
	ld (0cd29h),a		;721c
	ld a,001h		;721f
	ld (0cd2ah),a		;7221
	call L_722B		;7224
	call L_71C3		;7227
	ret			;722a
L_722B:
	call L_7253		;722b
	call L_7270		;722e
	ld (0cd26h),a		;7231
	call L_7244		;7234
	cp 007h		;7237
	jr c,L_723D		;7239
	ld a,006h		;723b
L_723D:
	ld (0cd27h),a		;723d
	call L_7554		;7240
	ret			;7243
L_7244:
	ld a,(0cd29h)		;7244
	ld b,a			;7247
	inc b			;7248
	ld a,(0cd26h)		;7249
	ld c,a			;724c
	xor a			;724d
L_724E:
	dec b			;724e
	ret z			;724f
	add a,c			;7250
	jr L_724E		;7251
L_7253:
	ld hl,0729ch		;7253
	ld a,(0cd23h)		;7256
	or a			;7259
	ret z			;725a
	dec a			;725b
	add a,a			;725c   ; * 4
	add a,a			;725d
	ld e,a			;725e
	ld a,(0cd24h)		;725f
	or a			;7262
	ret z			;7263
	dec a			;7264
	add a,e			;7265
	ld l,a			;7266   ; HL = A
	ld h,000h		;7267
	add hl,hl			;7269   ; * 4
	add hl,hl			;726a
	ld de,072a0h		;726b
	add hl,de			;726e
	ret			;726f
L_7270:
	ld iy,0cd2bh		;7270
	ld b,004h		;7274
	ld c,000h		;7276
L_7278:
	push hl			;7278
	ld de,00000h		;7279
	ld a,(hl)			;727c
	or a			;727d
	jr z,L_728C		;727e
	ld l,a			;7280   ; HL = A
	ld h,000h		;7281
	add hl,hl			;7283
	ld de,072d0h		;7284
	add hl,de			;7287
	ld e,(hl)			;7288   ; DE = la palabra de (HL)
	inc hl			;7289
	ld d,(hl)			;728a
	inc c			;728b
L_728C:
	ld (iy+000h),e		;728c
	ld (iy+001h),d		;728f
	pop hl			;7292
	inc iy		;7293
	inc iy		;7295
	inc hl			;7297
	djnz L_7278		;7298
	ld a,c			;729a
	ret			;729b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x729c..0x7351  (181 bytes)
DATA_729C:
	defb 001h,000h,000h,000h,006h,007h,000h,000h,008h,001h,009h,000h,00ah,001h,00bh,000h	; 729c  ................
	defb 00ah,001h,00bh,000h,003h,000h,000h,000h,004h,000h,000h,000h,005h,000h,000h,000h	; 72ac  ................
	defb 005h,000h,000h,000h,00ch,00dh,000h,000h,00eh,001h,00fh,000h,002h,000h,000h,000h	; 72bc  ................
	defb 002h,000h,000h,000h,0f0h,072h,0f2h,072h,0f4h,072h,0f6h,072h,003h,073h,014h,073h	; 72cc  .....r.r.r.r.s.s
	defb 029h,073h,02dh,073h,031h,073h,036h,073h,03bh,073h,040h,073h,045h,073h,048h,073h	; 72dc  )s-s1s6s.s@sEsHs
	defb 04bh,073h,04eh,073h,000h,080h,000h,080h,000h,080h,002h,001h,000h,0ffh,0feh,0feh	; 72ec  KsNs............
	defb 0ffh,000h,001h,002h,081h,0f6h,072h,004h,002h,001h,000h,0ffh,0feh,0fch,0fch,0feh	; 72fc  ......r.........
	defb 0ffh,000h,001h,002h,004h,081h,003h,073h,009h,006h,004h,002h,000h,0feh,0fch,0fah	; 730c  .......s........
	defb 0f7h,0f7h,0fah,0fch,0feh,000h,002h,004h,006h,009h,081h,014h,073h,0ffh,081h,029h	; 731c  ............s..)
	defb 073h,001h,081h,02dh,073h,0ffh,0feh,081h,031h,073h,001h,002h,081h,036h,073h,0feh	; 732c  s..-s...1s...6s.
	defb 0fdh,081h,03bh,073h,002h,003h,081h,040h,073h,0f8h,000h,080h,008h,000h,080h,0f4h	; 733c  ...s...@s.......
	defb 000h,080h,00ch,000h,080h	; 734c

; ======================================================================
; CODIGO 0x7351..0x765f  (782 bytes)
; ======================================================================


L_7351:
	ld de,07460h		;7351
	ld b,030h		;7354
	ld a,00eh		;7356
	call rellena_vram		;7358   ; rellena_vram: Escribe B veces A en la VRAM DE
L_735B:
	ld de,L_75D0		;735b
	ld b,030h		;735e
	ld a,00eh		;7360
	call rellena_vram		;7362   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;7365
	ret			;7366
L_7367:
	ld a,(0ccf8h)		;7367
	or a			;736a
	ret z			;736b
	ld a,(0cd74h)		;736c
	or a			;736f
	ret z			;7370
	ld a,(0ccf9h)		;7371
	cp 002h		;7374
	ret nz			;7376
	ld a,(0ccfeh)		;7377
	or a			;737a
	ret nz			;737b
	ld a,(0cd25h)		;737c
	or a			;737f
	ret z			;7380
	ld a,(0cd26h)		;7381
	or a			;7384
	ret z			;7385
	ld a,(0cd27h)		;7386
	or a			;7389
	ret z			;738a
	call L_741C		;738b
	ld a,(0cd26h)		;738e
	inc c			;7391
	cp c			;7392
	ret nc			;7393
	ld a,(0cd26h)		;7394
	ld b,a			;7397
	ld iy,0cd2bh		;7398
	call L_7403		;739c
L_739F:
	push bc			;739f
	push bc			;73a0
	push hl			;73a1
	call L_742B		;73a2
	pop hl			;73a5
	pop bc			;73a6
	ld a,(ix+000h)		;73a7
	and 002h		;73aa
	or 0c0h		;73ac
	ld (ix+000h),a		;73ae
	ld (ix+003h),001h		;73b1
	ld (ix+004h),l		;73b5
	ld (ix+005h),h		;73b8
	ld (ix+006h),c		;73bb
	ld a,050h		;73be
	bit 7,c		;73c0
	jr z,L_73C6		;73c2
	add a,008h		;73c4
L_73C6:
	ld (ix+009h),a		;73c6
	call L_790F		;73c9
	ld (ix+00ah),a		;73cc
	ld a,(iy+000h)		;73cf
	ld (ix+00ch),a		;73d2
	ld a,(iy+001h)		;73d5
	ld (ix+00dh),a		;73d8
	inc iy		;73db
	inc iy		;73dd
	call L_73F2		;73df
	pop bc			;73e2
	djnz L_739F		;73e3
	ld a,001h		;73e5
	ld (0ccfeh),a		;73e7
	ld hl,0cd74h		;73ea
	dec (hl)			;73ed
	call L_77A5		;73ee
	ret			;73f1
L_73F2:
	ld a,(0cd23h)		;73f2
	cp 003h		;73f5
	ret nz			;73f7
	ld a,(0cd24h)		;73f8
	cp 003h		;73fb
	ret nz			;73fd
	set 2,(ix+000h)		;73fe
	ret			;7402
L_7403:
	ld hl,(0ccfch)		;7403
	ld a,l			;7406
	add a,007h		;7407
	ld l,a			;7409
	ld a,(0ccfbh)		;740a
	cp 002h		;740d
	ld c,0ffh		;740f
	ld a,0e8h		;7411
	jr z,L_741B		;7413
	ld c,001h		;7415
	ld a,008h		;7417
	add a,h			;7419
	ld h,a			;741a
L_741B:
	ret			;741b
L_741C:
	call L_743A		;741c
	ret z			;741f
	ld c,000h		;7420
L_7422:
	bit 7,(hl)		;7422
	jr nz,L_7427		;7424
	inc c			;7426
L_7427:
	add hl,de			;7427
	djnz L_7422		;7428
	ret			;742a
L_742B:
	call L_743A		;742b
	ret z			;742e
L_742F:
	bit 7,(hl)		;742f
	jr z,L_7436		;7431
	add hl,de			;7433
	djnz L_742F		;7434
L_7436:
	push hl			;7436   ; IX = HL
	pop ix		;7437
	ret			;7439
L_743A:
	ld hl,0d1f8h		;743a
	ld de,00010h		;743d
	ld a,(0cd27h)		;7440
	or a			;7443
	ld b,a			;7444
	ret			;7445
L_7446:
	ld ix,0d1f8h		;7446
	ld a,(0cd27h)		;744a
	or a			;744d
	ret z			;744e
	ld b,a			;744f
L_7450:
	push bc			;7450
	ld a,(ix+000h)		;7451
	xor 002h		;7454
	ld (ix+000h),a		;7456
	bit 7,a		;7459
	call nz,L_7467		;745b
	pop bc			;745e
	ld de,00010h		;745f
	add ix,de		;7462
	djnz L_7450		;7464
	ret			;7466
L_7467:
	inc (ix+00ah)		;7467
	call L_74E1		;746a
	add a,(ix+004h)		;746d
	ld (ix+004h),a		;7470
	ld a,(ix+006h)		;7473
	add a,a			;7476   ; * 4
	add a,a			;7477
	add a,(ix+006h)		;7478
	add a,(ix+005h)		;747b
	ld (ix+005h),a		;747e
	cp 0f8h		;7481
	jr nc,L_7491		;7483
	call L_6A50		;7485
	jr c,L_7491		;7488
	call L_749A		;748a
	call L_7500		;748d
	ret			;7490
L_7491:
	res 7,(ix+000h)		;7491
	res 6,(ix+000h)		;7495
	ret			;7499
L_749A:
	call L_74BA		;749a
	ld a,(ix+004h)		;749d
	add a,l			;74a0
	ld (ix+001h),a		;74a1
	ld a,(ix+005h)		;74a4
	add a,h			;74a7
	ld (ix+002h),a		;74a8
	ld a,(ix+004h)		;74ab
	add a,e			;74ae
	ld (ix+00eh),a		;74af
	ld a,(ix+005h)		;74b2
	add a,d			;74b5
	ld (ix+00fh),a		;74b6
	ret			;74b9
L_74BA:
	ld a,(0cd2ah)		;74ba
	cp 001h		;74bd
	jr nz,L_74D1		;74bf
	ld hl,00606h		;74c1
	ld de,00b09h		;74c4
	bit 7,(ix+005h)		;74c7
	ret z			;74cb
	ld h,004h		;74cc
	ld d,009h		;74ce
	ret			;74d0
L_74D1:
	ld hl,00302h		;74d1
	ld de,00e0eh		;74d4
	bit 7,(ix+005h)		;74d7
	ret z			;74db
	ld h,001h		;74dc
	ld d,00ch		;74de
	ret			;74e0
L_74E1:
	ld l,(ix+00ch)		;74e1
	ld h,(ix+00dh)		;74e4
	ld a,(hl)			;74e7
	cp 080h		;74e8
	jr nz,L_74EE		;74ea
	dec hl			;74ec
	ld a,(hl)			;74ed
L_74EE:
	cp 081h		;74ee
	jr nz,L_74F8		;74f0
	inc hl			;74f2
	ld e,(hl)			;74f3   ; DE = la palabra de (HL)
	inc hl			;74f4
	ld d,(hl)			;74f5
	ex de,hl			;74f6
	ld a,(hl)			;74f7
L_74F8:
	inc hl			;74f8
	ld (ix+00ch),l		;74f9
	ld (ix+00dh),h		;74fc
	ret			;74ff
L_7500:
	ld l,(ix+007h)		;7500
	ld h,(ix+008h)		;7503
	bit 1,(ix+000h)		;7506
	jr z,L_7510		;750a
	ld de,0005ch		;750c
	add hl,de			;750f
L_7510:
	ld a,(ix+004h)		;7510
	dec a			;7513
	ld (hl),a			;7514
	inc hl			;7515
	ld a,(ix+005h)		;7516
	ld (hl),a			;7519
	inc hl			;751a
	ld a,(ix+00ah)		;751b
	and 004h		;751e
	add a,(ix+009h)		;7520
	ld (hl),a			;7523
	ret			;7524
L_7525:
	ld hl,00810h		;7525
	ld (0cc84h),hl		;7528
	ld hl,090c0h		;752b
	ld de,058a9h		;752e
	ld a,(0cd25h)		;7531
	cp 005h		;7534
	jr c,L_753C		;7536
	ld h,098h		;7538
	sub 004h		;753a
L_753C:
	or a			;753c
	jr nz,L_7541		;753d
	ld h,0a8h		;753f
L_7541:
	ld c,a			;7541
	ld b,005h		;7542
L_7544:
	ld a,b			;7544
	call copia_hmmm		;7545   ; copia_hmmm: HMMM
	dec c			;7548
	jr nz,L_754D		;7549
	ld h,0a8h		;754b
L_754D:
	ld a,d			;754d
	add a,008h		;754e
	ld d,a			;7550
	djnz L_7544		;7551
	ret			;7553
L_7554:
	push ix		;7554
	xor a			;7556
	ld (0d1d8h),a		;7557
	ld (0d1e8h),a		;755a
	ld ix,0d1f8h		;755d
	ld de,00010h		;7561
	ld a,000h		;7564
	call L_7571		;7566
	ld a,002h		;7569
	call L_7571		;756b
	pop ix		;756e
	ret			;7570
L_7571:
	ld hl,0cd98h		;7571
	ld b,003h		;7574
L_7576:
	ld (ix+000h),a		;7576
	ld (ix+007h),l		;7579
	ld (ix+008h),h		;757c
	add ix,de		;757f
	inc hl			;7581
	inc hl			;7582
	inc hl			;7583
	inc hl			;7584
	djnz L_7576		;7585
	ret			;7587
L_7588:
	ld a,(ix+01ch)		;7588
	rrca			;758b
	add a,(ix+003h)		;758c
	sub d			;758f
	ld h,a			;7590
	ld a,(ix+01dh)		;7591
	rrca			;7594
	add a,(ix+002h)		;7595
	sub e			;7598
	ld l,a			;7599
	sla d		;759a
	sla e		;759c
	xor a			;759e
	ld (0cd13h),a		;759f
	ld iy,0d1d8h		;75a2
	ld a,(0cd27h)		;75a6
	add a,002h		;75a9
	ld b,a			;75ab
L_75AC:
	push bc			;75ac
	bit 6,(iy+000h)		;75ad
	jr z,L_75D0		;75b1
	ld a,h			;75b3
	cp (iy+00fh)		;75b4
	jr nc,L_75D0		;75b7
	add a,d			;75b9
	dec a			;75ba
	cp (iy+002h)		;75bb
	jr c,L_75D0		;75be
	ld a,l			;75c0
	cp (iy+00eh)		;75c1
	jr nc,L_75D0		;75c4
	add a,e			;75c6
	dec a			;75c7
	cp (iy+001h)		;75c8
	jr c,L_75D0		;75cb
	call L_75DF		;75cd
L_75D0:
	ld bc,00010h		;75d0
	add iy,bc		;75d3
	pop bc			;75d5
	djnz L_75AC		;75d6
	ld a,(0cd13h)		;75d8
	or a			;75db
	ret z			;75dc
	scf			;75dd   ; acarreo: si
	ret			;75de
L_75DF:
	bit 0,(iy+003h)		;75df
	jr z,L_7602		;75e3
	bit 0,c		;75e5
	jr z,L_7602		;75e7
	ld a,(0cd2ah)		;75e9
	ld b,a			;75ec
	ld a,(0cd13h)		;75ed
	add a,b			;75f0
	ld (0cd13h),a		;75f1
	bit 2,(iy+000h)		;75f4
	ret nz			;75f8
	res 7,(iy+000h)		;75f9
	res 6,(iy+000h)		;75fd
	ret			;7601
L_7602:
	bit 1,(iy+003h)		;7602
	jr z,L_7626		;7606
	bit 1,c		;7608
	jr z,L_7626		;760a
	bit 7,(ix+01ah)		;760c
	ret nz			;7610
	set 7,(ix+01ah)		;7611
	ld a,(iy+006h)		;7615
	ld (ix+033h),a		;7618
	call L_762E		;761b
	ld a,(0ccffh)		;761e
	or a			;7621
	call nz,L_762E		;7622
	ret			;7625
L_7626:
	bit 2,(iy+003h)		;7626
	ret z			;762a
	bit 2,c		;762b
	ret z			;762d
L_762E:
	ld a,(0cd13h)		;762e
	inc a			;7631
	ld (0cd13h),a		;7632
	ret			;7635
L_7636:
	ld a,(ix+011h)		;7636
	cp 080h		;7639
	jr c,L_763F		;763b
	ld a,013h		;763d
L_763F:
	cp 013h		;763f
	jr nc,L_7645		;7641
	ld a,013h		;7643
L_7645:
	cp 025h		;7645
	jr c,L_764B		;7647
	ld a,013h		;7649
L_764B:
	sub 013h		;764b
	ld l,a			;764d   ; HL = A
	ld h,000h		;764e
	ld d,h			;7650
	ld e,l			;7651
	add hl,hl			;7652
	add hl,de			;7653
	ld de,0765fh		;7654
	add hl,de			;7657
	ld c,(hl)			;7658
	inc hl			;7659
	ld e,(hl)			;765a   ; DE = la palabra de (HL)
	inc hl			;765b
	ld d,(hl)			;765c
	ex de,hl			;765d
	ret			;765e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x765f..0x7695  (54 bytes)
DATA_765F:
	defb 02ch,099h,076h,02eh,0a5h,076h,032h,0a9h,076h,034h,0bbh,076h,036h,0c7h,076h,038h	; 765f  ,.v..v2.v4.v6.v8
	defb 0d3h,076h,03ah,0eeh,076h,03ch,000h,077h,030h,00ch,077h,03eh,01fh,077h,05ah,027h	; 766f  .v:.v<.w0.w>.wZ'
	defb 077h,05ah,02bh,077h,05ah,02fh,077h,05ch,039h,077h,05eh,04ah,077h,062h,053h,077h	; 767f  wZ+wZ/w\9w^JwbSw
	defb 040h,054h,077h,042h,05dh,077h	; 768f

; ======================================================================
; CODIGO 0x7695..0x7965  (720 bytes)
; ======================================================================


L_7695:
	call L_7636		;7695
	jp (hl)			;7698
L_7699:
	ld a,(ix+011h)		;7699
	and 07fh		;769c
	ld l,a			;769e   ; HL = A
	ld h,000h		;769f
	call 0810ch		;76a1
	ret			;76a4
L_76A5:
	call L_71AB		;76a5
	ret			;76a8
L_76A9:
	ld a,(0cd76h)		;76a9
	add a,00ah		;76ac
	cp 063h		;76ae
	jr c,L_76B4		;76b0
	ld a,063h		;76b2
L_76B4:
	ld (0cd76h),a		;76b4
	call L_77B3		;76b7
	ret			;76ba
L_76BB:
	ld hl,0cd75h		;76bb
	ld c,00fh		;76be
	call L_76E8		;76c0
	call L_77AC		;76c3
	ret			;76c6
L_76C7:
	ld hl,0cd77h		;76c7
	ld c,007h		;76ca
	call L_76E8		;76cc
	call L_77BA		;76cf
	ret			;76d2
L_76D3:
	ld hl,0ccd2h		;76d3
	ld c,00fh		;76d6
	call L_76E8		;76d8
	jp L_7739		;76db
L_76DE:
	ld a,(0ccd2h)		;76de
L_76E1:
	ld (0ccd3h),a		;76e1
	call 080bch		;76e4
	ret			;76e7
L_76E8:
	inc (hl)			;76e8
	ld a,(hl)			;76e9
	cp c			;76ea
	ret c			;76eb
	ld (hl),c			;76ec
	ret			;76ed
L_76EE:
	ld a,006h		;76ee
	call efecto		;76f0   ; efecto: Efecto A en la cuarta pista si esta libre
	ld a,0ffh		;76f3
	ld (0ccbbh),a		;76f5
	xor a			;76f8
	ld (0ccbdh),a		;76f9
	call 08000h		;76fc
	ret			;76ff
L_7700:
	ld hl,0ccbch		;7700
	ld c,00fh		;7703
	call L_76E8		;7705
	call 08133h		;7708
	ret			;770b
L_770C:
	ld c,00ah		;770c
L_770E:
	ld a,(0cd74h)		;770e
	add a,c			;7711
	cp 063h		;7712
	jr c,L_7718		;7714
	ld a,063h		;7716
L_7718:
	ld (0cd74h),a		;7718
	call L_77A5		;771b
	ret			;771e
L_771F:
	push ix		;771f
	call 0843fh		;7721
	pop ix		;7724
	ret			;7726
L_7727:
	ld c,001h		;7727
	jr L_7731		;7729
L_772B:
	ld c,002h		;772b
	jr L_7731		;772d
L_772F:
	ld c,003h		;772f
L_7731:
	push ix		;7731
	call L_71E6		;7733
	pop ix		;7736
	ret			;7738
L_7739:
	ld a,(0ccd2h)		;7739
	ld c,a			;773c
	ld a,(0ccd3h)		;773d
	add a,003h		;7740
	cp c			;7742
	jr c,L_7746		;7743
	ld a,c			;7745
L_7746:
	call L_76E1		;7746
	ret			;7749
L_774A:
	ld a,0ffh		;774a
	ld (0cd78h),a		;774c
	call 0a307h		;774f
	ret			;7752
L_7753:
	ret			;7753
L_7754:
	ld a,001h		;7754
	ld (0cd21h),a		;7756
	call 0a2fch		;7759
	ret			;775c
L_775D:
	ld c,003h		;775d
	call L_770E		;775f
	ret			;7762
L_7763:
	ld a,002h		;7763
	call pon_banco		;7765   ; banco 2 en 0x8000
	ld a,001h		;7768
	ld (0cc9eh),a		;776a
	ld de,08a9ch		;776d
	ld a,017h		;7770
	call L_778E		;7772
	ld a,005h		;7775
	call L_778E		;7777
	ld a,006h		;777a
	call L_778E		;777c
	ld a,007h		;777f
	call L_778E		;7781
	call L_7798		;7784
	ld a,0ffh		;7787
	ld (0cc9eh),a		;7789
	ei			;778c
	ret			;778d
L_778E:
	push de			;778e
	call pinta_casilla		;778f   ; pinta_casilla: La casilla A en DE
	pop de			;7792
	ld a,d			;7793
	add a,016h		;7794
	ld d,a			;7796
	ret			;7797
L_7798:
	call L_77A5		;7798
	call L_77AC		;779b
	call L_77B3		;779e
	call L_77BA		;77a1
	ret			;77a4
L_77A5:
	ld d,08ah		;77a5
	ld a,(0cd74h)		;77a7
	jr L_77BF		;77aa
L_77AC:
	ld d,0a0h		;77ac
	ld a,(0cd75h)		;77ae
	jr L_77BF		;77b1
L_77B3:
	ld d,0b6h		;77b3
	ld a,(0cd76h)		;77b5
	jr L_77BF		;77b8
L_77BA:
	ld d,0cch		;77ba
	ld a,(0cd77h)		;77bc
L_77BF:
	ld e,0afh		;77bf
	call pinta_numero_2		;77c1   ; pinta_numero_2: A
	ret			;77c4
L_77C5:
	call L_77D5		;77c5
	ret c			;77c8
L_77C9:
	push af			;77c9
	push bc			;77ca
	ld b,040h		;77cb
	call escribe_vram		;77cd   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;77d0
	pop bc			;77d1
	pop af			;77d2
	or a			;77d3
	ret			;77d4
L_77D5:
	call L_7824		;77d5
	ret c			;77d8
L_77D9:
	ld (hl),c			;77d9
	set 7,(hl)		;77da
	inc hl			;77dc
	inc (hl)			;77dd
	push af			;77de
	push bc			;77df
	ld l,a			;77e0   ; HL = A
	ld h,000h		;77e1
	add hl,hl			;77e3   ; * 32
	add hl,hl			;77e4
	add hl,hl			;77e5
	add hl,hl			;77e6
	add hl,hl			;77e7
	add hl,hl			;77e8
	ld de,07b00h		;77e9
	add hl,de			;77ec
	ex de,hl			;77ed
	call L_7808		;77ee
	ld l,a			;77f1   ; HL = A
	ld h,000h		;77f2
	add hl,hl			;77f4   ; * 32
	add hl,hl			;77f5
	add hl,hl			;77f6
	add hl,hl			;77f7
	add hl,hl			;77f8
	add hl,hl			;77f9
	ld bc,0d74bh		;77fa
	add hl,bc			;77fd
	pop bc			;77fe
	pop af			;77ff
	push af			;7800
	add a,a			;7801
	add a,018h		;7802
	ld c,a			;7804
	pop af			;7805
	or a			;7806
	ret			;7807
L_7808:
	ld a,c			;7808
	cp 043h		;7809
	jr nc,L_7812		;780b
	sub 02ch		;780d
	srl a		;780f
	ret			;7811
L_7812:
	cp 05fh		;7812
	jr nc,L_781D		;7814
	sub 05ah		;7816
	srl a		;7818
	add a,00ch		;781a
	ret			;781c
L_781D:
	sub 060h		;781d
	srl a		;781f
	add a,00fh		;7821
	ret			;7823
L_7824:
	ld hl,0d1d0h		;7824
	ld b,004h		;7827
	ld d,000h		;7829
L_782B:
	bit 7,(hl)		;782b
	jr z,L_7835		;782d
	ld a,(hl)			;782f
	and 07fh		;7830
	cp c			;7832
	jr z,L_784C		;7833
L_7835:
	inc hl			;7835
	inc hl			;7836
	inc d			;7837
	djnz L_782B		;7838
	ld hl,0d1d0h		;783a
	ld b,004h		;783d
	ld d,000h		;783f
L_7841:
	bit 7,(hl)		;7841
	jr z,L_784C		;7843
	inc hl			;7845
	inc hl			;7846
	inc d			;7847
	djnz L_7841		;7848
	scf			;784a   ; acarreo: si
	ret			;784b
L_784C:
	ld a,d			;784c
	or a			;784d
	ret			;784e
L_784F:
	cp 003h		;784f
	ret z			;7851
	add a,a			;7852
	ld l,a			;7853   ; HL = A
	ld h,000h		;7854
	ld de,0d1d0h		;7856
	add hl,de			;7859
	inc hl			;785a
	dec (hl)			;785b
	ret nz			;785c
	dec hl			;785d
	res 7,(hl)		;785e
	ret			;7860
L_7861:
	ld hl,0d1d0h		;7861
	ld b,008h		;7864
	xor a			;7866
	call L_4462		;7867
	ld hl,0d1d6h		;786a
	ld c,032h		;786d
	ld a,003h		;786f
	call L_77D9		;7871
	call L_77C9		;7874
	ret			;7877
L_7878:
	ld a,004h		;7878
	call pon_banco		;787a   ; banco 4 en 0x8000
	ld de,0d4cbh		;787d
L_7880:
	ld hl,08200h		;7880
	ld a,(0ccffh)		;7883
	or a			;7886
	jr z,L_788C		;7887
	ld hl,08480h		;7889
L_788C:
	call L_78C1		;788c
	ld hl,0d4cbh		;788f
	call L_78A6		;7892
	ld hl,0d4cbh		;7895
	ld de,l7880h		;7898
	ld bc,00180h		;789b
	call escribe_vram_bc		;789e   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;78a1
	call pon_casa		;78a2   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;78a5
L_78A6:
	push hl			;78a6
	ld de,000c0h		;78a7
	add hl,de			;78aa
	ex de,hl			;78ab
	pop hl			;78ac
	ld b,006h		;78ad
L_78AF:
	push bc			;78af
	call voltea_patron		;78b0   ; voltea_patron: Los 32 bytes de HL volteados en 0xD1B0
	push hl			;78b3
	ld hl,0d1b0h		;78b4
	ld bc,00020h		;78b7
	ldir		;78ba
	pop hl			;78bc
	pop bc			;78bd
	djnz L_78AF		;78be
	ret			;78c0
L_78C1:
	ld b,003h		;78c1
L_78C3:
	push bc			;78c3
	ld bc,00020h		;78c4
	ldir		;78c7
	push hl			;78c9
	ld hl,00020h		;78ca
	add hl,de			;78cd
	ex de,hl			;78ce
	pop hl			;78cf
	pop bc			;78d0
	djnz L_78C3		;78d1
	ret			;78d3
L_78D4:
	ld de,0d64bh		;78d4
	ld hl,08500h		;78d7
	ld b,002h		;78da
	call L_78E8		;78dc
	ld hl,08540h		;78df
	ld b,002h		;78e2
	call L_78E8		;78e4
	ret			;78e7
L_78E8:
	push bc			;78e8
	push hl			;78e9
L_78EA:
	push bc			;78ea
	ld bc,00020h		;78eb
	ldir		;78ee
	pop bc			;78f0
	djnz L_78EA		;78f1
	pop hl			;78f3
	pop bc			;78f4
L_78F5:
	push bc			;78f5
	call voltea_patron		;78f6   ; voltea_patron: Los 32 bytes de HL volteados en 0xD1B0
	push hl			;78f9
	ld hl,0d1b0h		;78fa
	ld bc,00020h		;78fd
	ldir		;7900
	pop hl			;7902
	pop bc			;7903
	djnz L_78F5		;7904
	ret			;7906
L_7907:
	and 003h		;7907
	cp 003h		;7909
	ret nz			;790b
	ld a,001h		;790c
	ret			;790e
L_790F:
	push hl			;790f
	ld hl,(0cd39h)		;7910
	ld a,r		;7913
	add a,h			;7915
	add a,l			;7916
	ld h,a			;7917
	ld a,r		;7918
	add a,l			;791a
	ld l,a			;791b
	adc a,000h		;791c
	ld (0cd39h),hl		;791e
	xor h			;7921
	pop hl			;7922
	ret			;7923
L_7924:
	ld a,(0cd44h)		;7924
	or a			;7927
	jr nz,L_7945		;7928
	call L_797C		;792a
	ld (0cca9h),a		;792d
	ld a,c			;7930
	ld (0ccaah),a		;7931
	call L_7996		;7934
	ld (0ccabh),a		;7937
	ld a,c			;793a
	ld (0ccach),a		;793b
	call L_7955		;793e
	ld (0cca6h),a		;7941
	ret			;7944
L_7945:
	ld hl,0cca9h		;7945
	xor a			;7948
	ld b,004h		;7949
	call L_4462		;794b
	ld a,(0cd45h)		;794e
	ld (0cca6h),a		;7951
	ret			;7954
L_7955:
	push de			;7955
	push hl			;7956
	call L_79B0		;7957
	ld e,a			;795a   ; DE = A
	ld d,000h		;795b
	ld hl,07965h		;795d
	add hl,de			;7960
	ld a,(hl)			;7961
	pop hl			;7962
	pop de			;7963
	ret			;7964

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7965..0x796e  (9 bytes)
DATA_7965:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; 7965  .........

; ======================================================================
; CODIGO 0x796e..0x7a0b  (157 bytes)
; ======================================================================


L_796E:
	call L_797C		;796e
	or a			;7971
	jr z,L_796E		;7972
	ret			;7974
L_7975:
	call L_7996		;7975
	or a			;7978
	jr z,L_7975		;7979
	ret			;797b
L_797C:
	ld a,(0cca7h)		;797c
	or a			;797f
	jr nz,L_798A		;7980
	call L_79C3		;7982
	ld c,a			;7985
	ld (0cca7h),a		;7986
	ret			;7989
L_798A:
	call L_79C3		;798a
	ld c,a			;798d
	or a			;798e
	jr nz,L_7994		;798f
	ld (0cca7h),a		;7991
L_7994:
	xor a			;7994
	ret			;7995
L_7996:
	ld a,(0cca8h)		;7996
	or a			;7999
	jr nz,L_79A4		;799a
	call L_79D4		;799c
	ld c,a			;799f
	ld (0cca8h),a		;79a0
	ret			;79a3
L_79A4:
	call L_79D4		;79a4
	ld c,a			;79a7
	or a			;79a8
	jr nz,L_79AE		;79a9
	ld (0cca8h),a		;79ab
L_79AE:
	xor a			;79ae
	ret			;79af
L_79B0:
	push bc			;79b0
	push de			;79b1
	push hl			;79b2
	xor a			;79b3
	call 000d5h		;79b4   ; BIOS GTSTCK - Returns the joystick status
	or a			;79b7
	jr nz,L_79BF		;79b8
	ld a,001h		;79ba
	call 000d5h		;79bc   ; BIOS GTSTCK - Returns the joystick status
L_79BF:
	pop hl			;79bf
	pop de			;79c0
	pop bc			;79c1
	ret			;79c2
L_79C3:
	ld a,001h		;79c3
	call 000d8h		;79c5   ; BIOS GTTRIG - Returns current trigger status
	or a			;79c8
	ret nz			;79c9
	call L_79F3		;79ca
	ret c			;79cd
	ld a,000h		;79ce
	call 000d8h		;79d0   ; BIOS GTTRIG - Returns current trigger status
	ret			;79d3
L_79D4:
	ld a,003h		;79d4
	call 000d8h		;79d6   ; BIOS GTTRIG - Returns current trigger status
	or a			;79d9
	ret nz			;79da
	call L_79F9		;79db
	ret c			;79de
	call L_79FF		;79df
	ret			;79e2
L_79E3:
	call L_79C3		;79e3
	or a			;79e6
	ret nz			;79e7
	call L_79D4		;79e8
	or a			;79eb
	ret			;79ec
L_79ED:
	ld a,007h		;79ed
	ld c,004h		;79ef
	jr $+38		;79f1
L_79F3:
	ld a,006h		;79f3
	ld c,001h		;79f5
	jr $+32		;79f7
L_79F9:
	ld a,005h		;79f9
	ld c,080h		;79fb
	jr $+26		;79fd
L_79FF:
	ld a,006h		;79ff
	ld c,004h		;7a01
	jr $+20		;7a03
L_7A05:
	ld a,007h		;7a05
	ld c,040h		;7a07
	jr $+14		;7a09

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7a0b..0x7a17  (12 bytes)
DATA_7A0B:
	defb 03eh,008h,00eh,008h,018h,006h,03eh,008h,00eh,004h,018h,000h	; 7a0b  >.....>.....

; ======================================================================
; CODIGO 0x7a17..0x7c50  (569 bytes)
; ======================================================================


L_7A17:
	push bc			;7a17
	call 00141h		;7a18   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;7a1b
	and c			;7a1c
	jr z,L_7A21		;7a1d
	xor a			;7a1f
	ret			;7a20
L_7A21:
	ld a,0ffh		;7a21
	scf			;7a23   ; acarreo: si
	ret			;7a24
L_7A25:
	ld hl,07ca5h		;7a25
	ld (0cd3dh),hl		;7a28
	ld a,005h		;7a2b
	ld (0cd3fh),a		;7a2d
	call aparece		;7a30   ; aparece: Fundido de negro a la paleta
	ld a,007h		;7a33
	call pon_banco		;7a35   ; banco 7 en 0x8000
	ld hl,0a600h		;7a38
	ld de,0db4bh		;7a3b
	ld bc,00400h		;7a3e
	ldir		;7a41
	call sin_sprites		;7a43   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_pantalla		;7a46   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	ld a,014h		;7a49
	ld (0cc9fh),a		;7a4b
	call paleta_de_zona		;7a4e   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call pinta_b7_9000		;7a51   ; pinta_b7_9000: Pinta el dibujo de b7
	call L_7FD5		;7a54
	ld hl,000c0h		;7a57
	ld (0cc84h),hl		;7a5a
	ld hl,00000h		;7a5d
	ld (0cc87h),hl		;7a60
	ld hl,00100h		;7a63
	ld (0cc89h),hl		;7a66
	ld h,000h		;7a69
	ld d,000h		;7a6b
	call copia_hmmm_sigue		;7a6d   ; copia_hmmm_sigue: HMMM con las Y de antes
	call desaparece		;7a70   ; desaparece: Fundido a negro
	ld a,0ffh		;7a73
	ld (0cd3ch),a		;7a75
	ld a,009h		;7a78
	call pon_cancion		;7a7a   ; pon_cancion: Cancion A
	ld hl,0db4bh		;7a7d
	ld (0cd6eh),hl		;7a80
	xor a			;7a83
	ld (0cd70h),a		;7a84
	ld (0cd71h),a		;7a87
	call L_7C44		;7a8a
	call espera_cuadro		;7a8d   ; espera_cuadro: Espera a la siguiente interrupcion
L_7A90:
	call pon_reloj_a_0		;7a90   ; pon_reloj_a_0: 0xCC9D
	ld hl,0cd70h		;7a93
	inc (hl)			;7a96
	call espera_vdp		;7a97   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call L_7BFC		;7a9a
	call espera_vdp		;7a9d   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call L_7C18		;7aa0
	call L_7BCF		;7aa3
	ld c,006h		;7aa6
	call espera_reloj		;7aa8   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7aab   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7aae   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld a,(0cd71h)		;7ab1
	or a			;7ab4
	jr z,L_7A90		;7ab5
	ld b,03ch		;7ab7
	call espera_cuadros		;7ab9   ; espera_cuadros: Espera B cuadros
L_7ABC:
	call color_14_oscuro		;7abc   ; color_14_oscuro: El color 14 con oscuridad 7
	ld c,00eh		;7abf
	ld de,0040fh		;7ac1
	call L_7B6D		;7ac4
	ld hl,0d008h		;7ac7
	ld (0cc84h),hl		;7aca
	ld h,001h		;7acd
	ld l,078h		;7acf
	ld (0cc89h),hl		;7ad1
	ld h,000h		;7ad4
	ld (0cc87h),hl		;7ad6
	ld h,020h		;7ad9
	ld d,020h		;7adb
	call copia_hmmm_sigue		;7add   ; copia_hmmm_sigue: HMMM con las Y de antes
	call L_7C44		;7ae0
	ld c,00fh		;7ae3
	ld de,00619h		;7ae5
	call L_7B6D		;7ae8
	ld c,00fh		;7aeb
	ld de,0061bh		;7aed
	call L_7B6D		;7af0
	call apaga_color_14		;7af3   ; apaga_color_14: Fundido del color 14 a negro
	ld b,03ch		;7af6
	call espera_cuadros		;7af8   ; espera_cuadros: Espera B cuadros
	xor a			;7afb
	ld (0cd72h),a		;7afc
L_7AFF:
	call pon_reloj_a_0		;7aff   ; pon_reloj_a_0: 0xCC9D
	call L_7B77		;7b02
	ld c,005h		;7b05
	call espera_reloj		;7b07   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7b0a   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7b0d   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld hl,0cd72h		;7b10
	inc (hl)			;7b13
	ld a,(hl)			;7b14
	cp 00ah		;7b15
	jr c,L_7AFF		;7b17
	ld b,0b4h		;7b19
	call espera_cuadros		;7b1b   ; espera_cuadros: Espera B cuadros
	xor a			;7b1e
	ld (0cd73h),a		;7b1f
L_7B22:
	call pon_reloj_a_0		;7b22   ; pon_reloj_a_0: 0xCC9D
	call L_7BAB		;7b25
	ld c,003h		;7b28
	call espera_reloj		;7b2a   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7b2d   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7b30   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld hl,0cd73h		;7b33
	inc (hl)			;7b36
	ld a,(hl)			;7b37
	cp 008h		;7b38
	jr c,L_7B22		;7b3a
	ld b,03ch		;7b3c
	call espera_cuadros		;7b3e   ; espera_cuadros: Espera B cuadros
	ld hl,(0cd6eh)		;7b41
	ld a,(hl)			;7b44
	cp 0efh		;7b45
	jp nz,L_7ABC		;7b47
	call color_14_oscuro		;7b4a   ; color_14_oscuro: El color 14 con oscuridad 7
	call muestra_pagina_0		;7b4d   ; muestra_pagina_0: Ensena la pagina 0
	ld hl,07c50h		;7b50
	ld c,00eh		;7b53
	ld de,00911h		;7b55
	call escribe_texto		;7b58   ; escribe_texto: Escribe el texto
	ld c,00eh		;7b5b
	ld de,00912h		;7b5d
	call escribe_texto		;7b60   ; escribe_texto: Escribe el texto
	ld b,01eh		;7b63
	call espera_cuadros		;7b65   ; espera_cuadros: Espera B cuadros
	call apaga_color_14		;7b68   ; apaga_color_14: Fundido del color 14 a negro
L_7B6B:
	jr L_7B6B		;7b6b
L_7B6D:
	ld hl,(0cd6eh)		;7b6d
	call escribe_texto_sin_casa		;7b70   ; escribe_texto_sin_casa: Escribe el texto de 0xD4CB sin volver al banco 1 al acabar
	ld (0cd6eh),hl		;7b73
	ret			;7b76
L_7B77:
	ld l,0c0h		;7b77
	ld e,088h		;7b79
	call L_7B86		;7b7b
	ld l,0d0h		;7b7e
	ld e,098h		;7b80
	call L_7B86		;7b82
	ret			;7b85
L_7B86:
	call L_7C3C		;7b86
	ld a,(0cd72h)		;7b89
	cp 009h		;7b8c
	jr c,L_7B92		;7b8e
	ld a,008h		;7b90
L_7B92:
	add a,l			;7b92
	ld l,a			;7b93   ; HL = A
	ld h,000h		;7b94
	ld (0cc87h),hl		;7b96
	ld (0cc89h),de		;7b99
	ld hl,0d008h		;7b9d
	ld (0cc84h),hl		;7ba0
	ld h,018h		;7ba3
	ld d,018h		;7ba5
	call copia_hmmm_sigue		;7ba7   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7baa
L_7BAB:
	call L_7C3C		;7bab
	ld e,070h		;7bae
	ld (0cc87h),de		;7bb0
	ld h,018h		;7bb4
	ld b,01ah		;7bb6
L_7BB8:
	push bc			;7bb8
	push hl			;7bb9
	ld a,(0cd73h)		;7bba
	inc a			;7bbd
	ld d,a			;7bbe
	ld e,040h		;7bbf
	ld b,011h		;7bc1
	call rellena_lmmv		;7bc3   ; rellena_lmmv: LMMV
	pop hl			;7bc6
	pop bc			;7bc7
	ld a,h			;7bc8
	add a,008h		;7bc9
	ld h,a			;7bcb
	djnz L_7BB8		;7bcc
	ret			;7bce
L_7BCF:
	ld a,(0cd70h)		;7bcf
	and 00fh		;7bd2
	cp 00fh		;7bd4
	ret nz			;7bd6
	call L_7C44		;7bd7
	ld a,(0cd71h)		;7bda
	or a			;7bdd
	ret nz			;7bde
	ld hl,(0cd6eh)		;7bdf
	ld c,00fh		;7be2
	ld de,00319h		;7be4
	call escribe_texto_sin_casa		;7be7   ; escribe_texto_sin_casa: Escribe el texto de 0xD4CB sin volver al banco 1 al acabar
	ld (0cd6eh),hl		;7bea
	inc hl			;7bed
	ld a,(hl)			;7bee
	cp 0efh		;7bef
	ret nz			;7bf1
	inc hl			;7bf2
	ld (0cd6eh),hl		;7bf3
	ld a,0ffh		;7bf6
	ld (0cd71h),a		;7bf8
	ret			;7bfb
L_7BFC:
	ld hl,0d03fh		;7bfc
	ld (0cc84h),hl		;7bff
	call L_7C3C		;7c02
	ld l,071h		;7c05
	ld (0cc87h),hl		;7c07
	ld e,070h		;7c0a
	ld (0cc89h),de		;7c0c
	ld h,018h		;7c10
	ld d,018h		;7c12
	call copia_hmmm_sigue		;7c14   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7c17
L_7C18:
	ld hl,0c001h		;7c18
	ld (0cc84h),hl		;7c1b
	call L_7C3C		;7c1e
	ld a,(0cd70h)		;7c21
	and 00fh		;7c24
	add a,0c0h		;7c26
	ld l,a			;7c28   ; HL = A
	ld h,000h		;7c29
	ld (0cc87h),hl		;7c2b
	ld e,0afh		;7c2e
	ld (0cc89h),de		;7c30
	ld h,018h		;7c34
	ld d,020h		;7c36
	call copia_hmmm_sigue		;7c38   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7c3b
L_7C3C:
	ld a,(0cc86h)		;7c3c
	ld h,a			;7c3f
	xor 001h		;7c40
	ld d,a			;7c42
	ret			;7c43
L_7C44:
	ld hl,000c0h		;7c44
	ld de,00020h		;7c47
	ld b,011h		;7c4a
	call rellena_hmmv		;7c4c   ; rellena_hmmv: HMMV
	ret			;7c4f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7c50..0x7c72  (34 bytes)
DATA_7C50:
	defb 0eeh,0ffh,020h,021h,024h,025h,028h,029h,012h,012h,028h,029h,048h,049h,04ch,04dh	; 7c50  .. !$%()..()HILM
	defb 000h,0eeh,0ffh,022h,023h,026h,027h,02ah,02bh,012h,012h,02ah,02bh,04ah,04bh,04eh	; 7c60  ..."#&'*+..*+JKN
	defb 04fh,000h	; 7c70

; ======================================================================
; CODIGO 0x7c72..0x7c93  (33 bytes)
; ======================================================================


L_7C72:
	ld hl,0cd3fh		;7c72
	dec (hl)			;7c75
	ret nz			;7c76
	ld (hl),005h		;7c77
	ld hl,(0cd3dh)		;7c79
	ld a,(hl)			;7c7c
	cp 0ffh		;7c7d
	jr nz,L_7C84		;7c7f
	ld hl,07c93h		;7c81
L_7C84:
	ld de,0d01dh		;7c84
	ld bc,00003h		;7c87
	ldir		;7c8a
	ld (0cd3dh),hl		;7c8c
	call color_9		;7c8f   ; color_9: El color 9 desde 0xD01D sin oscurecer
	ret			;7c92

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7c93..0x7cc1  (46 bytes)
DATA_7C93:
	defb 000h,003h,003h,000h,004h,004h,000h,005h,005h,000h,005h,005h,000h,006h,006h,000h	; 7c93  ................
	defb 006h,006h,000h,007h,007h,002h,007h,007h,000h,007h,007h,000h,006h,006h,000h,006h	; 7ca3  ................
	defb 006h,000h,005h,005h,000h,005h,005h,000h,004h,004h,000h,003h,003h,0ffh	; 7cb3  ..............

; ======================================================================
; CODIGO 0x7cc1..0x7cdf  (30 bytes)
; ======================================================================


L_7CC1:
	ld hl,0cd53h		;7cc1
	ld c,000h		;7cc4
L_7CC6:
	push bc			;7cc6
	push hl			;7cc7
	ld a,(hl)			;7cc8
	add a,c			;7cc9
	and 01fh		;7cca
	ld e,a			;7ccc   ; DE = A
	ld d,000h		;7ccd
	ld hl,07cdfh		;7ccf
	add hl,de			;7cd2
	ld a,(hl)			;7cd3
	pop hl			;7cd4
	pop bc			;7cd5
	ld (hl),a			;7cd6
	inc hl			;7cd7
	inc c			;7cd8
	ld a,c			;7cd9
	cp 00dh		;7cda
	jr c,L_7CC6		;7cdc
	ret			;7cde

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7cdf..0x7cff  (32 bytes)
DATA_7CDF:
	defb 01dh,00fh,000h,004h,012h,01fh,002h,001h,011h,019h,01ah,014h,00eh,01eh,003h,008h	; 7cdf  ................
	defb 007h,00dh,00ah,016h,005h,017h,01bh,01ch,00bh,010h,006h,009h,00ch,013h,015h,018h	; 7cef  ................

; ======================================================================
; CODIGO 0x7cff..0x7dcf  (208 bytes)
; ======================================================================


L_7CFF:
	ld hl,0cd53h		;7cff
	ld c,000h		;7d02
L_7D04:
	push bc			;7d04
	push hl			;7d05
	ld a,(hl)			;7d06
	call L_7D15		;7d07
	pop hl			;7d0a
	pop bc			;7d0b
	ld (hl),a			;7d0c
	inc hl			;7d0d
	inc c			;7d0e
	ld a,c			;7d0f
	cp 00dh		;7d10
	jr c,L_7D04		;7d12
	ret			;7d14
L_7D15:
	ld hl,07cdfh		;7d15
	ld d,000h		;7d18
L_7D1A:
	cp (hl)			;7d1a
	jr z,L_7D21		;7d1b
	inc hl			;7d1d
	inc d			;7d1e
	jr L_7D1A		;7d1f
L_7D21:
	ld a,d			;7d21
	sub c			;7d22
	and 01fh		;7d23
	ret			;7d25
L_7D26:
	call L_7CFF		;7d26
	call L_7D8F		;7d29
	ld c,a			;7d2c
	ld a,(0cd5fh)		;7d2d
	cp c			;7d30
	scf			;7d31
	ret nz			;7d32
	call L_7D88		;7d33
	ld c,a			;7d36
	ld a,(0cd53h)		;7d37
	cp c			;7d3a
	scf			;7d3b
	ret nz			;7d3c
	xor a			;7d3d
	ret			;7d3e
L_7D3F:
	ld ix,07dcfh		;7d3f
L_7D43:
	call L_7DB3		;7d43
	jr z,L_7D4D		;7d46
	call L_7D4F		;7d48
	jr L_7D43		;7d4b
L_7D4D:
	xor a			;7d4d
	ret			;7d4e
L_7D4F:
	push de			;7d4f
	ld d,000h		;7d50
L_7D52:
	rlc d		;7d52
	ld a,(hl)			;7d54
	and c			;7d55
	jr z,L_7D5A		;7d56
	set 0,d		;7d58
L_7D5A:
	inc hl			;7d5a
	djnz L_7D52		;7d5b
	ld a,d			;7d5d
	pop de			;7d5e
	ld (de),a			;7d5f
	ret			;7d60
L_7D61:
	ld hl,0cd53h		;7d61
	xor a			;7d64
	ld b,00dh		;7d65
	call L_4462		;7d67
	ld ix,07dcfh		;7d6a
L_7D6E:
	call L_7DB3		;7d6e
	jr z,L_7D78		;7d71
	call L_7D9C		;7d73
	jr L_7D6E		;7d76
L_7D78:
	call L_7D88		;7d78
	ld (0cd53h),a		;7d7b
	call L_7D8F		;7d7e
	ld (0cd5fh),a		;7d81
	call L_7CC1		;7d84
	ret			;7d87
L_7D88:
	ld hl,0cd54h		;7d88
	ld b,00bh		;7d8b
	jr L_7D94		;7d8d
L_7D8F:
	ld hl,0cd53h		;7d8f
	ld b,00ch		;7d92
L_7D94:
	xor a			;7d94
L_7D95:
	add a,(hl)			;7d95
	inc hl			;7d96
	djnz L_7D95		;7d97
	and 01fh		;7d99
	ret			;7d9b
L_7D9C:
	ld a,(de)			;7d9c
	ld d,a			;7d9d
	ld a,008h		;7d9e
	sub b			;7da0
	jr z,L_7DA8		;7da1
L_7DA3:
	rlc d		;7da3
	dec a			;7da5
	jr nz,L_7DA3		;7da6
L_7DA8:
	rlc d		;7da8
	jr nc,L_7DAF		;7daa
	ld a,(hl)			;7dac
	or c			;7dad
	ld (hl),a			;7dae
L_7DAF:
	inc hl			;7daf
	djnz L_7DA8		;7db0
	ret			;7db2
L_7DB3:
	ld e,(ix+000h)		;7db3
	ld d,(ix+001h)		;7db6
	ld l,(ix+002h)		;7db9
	ld h,(ix+003h)		;7dbc
	ld b,(ix+004h)		;7dbf
	ld c,(ix+005h)		;7dc2
	push de			;7dc5
	ld de,00006h		;7dc6
	add ix,de		;7dc9
	pop de			;7dcb
	ld a,d			;7dcc   ; DE = 0?
	or e			;7dcd
	ret			;7dce

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7dcf..0x7e25  (86 bytes)
DATA_7DCF:
	defb 074h,0cdh,056h,0cdh,007h,004h,076h,0cdh,058h,0cdh,007h,008h,075h,0cdh,059h,0cdh	; 7dcf  t.V...v.X...u.Y.
	defb 004h,002h,077h,0cdh,05ch,0cdh,003h,010h,0bch,0cch,054h,0cdh,004h,008h,038h,0cdh	; 7ddf  ..w.\.....T...8.
	defb 054h,0cdh,003h,001h,023h,0cdh,05dh,0cdh,002h,004h,024h,0cdh,054h,0cdh,002h,004h	; 7def  T...#.]...$.T...
	defb 025h,0cdh,057h,0cdh,004h,001h,0f8h,0cch,05dh,0cdh,001h,002h,028h,0cdh,05eh,0cdh	; 7dff  %.W.....]...(.^.
	defb 001h,002h,0d2h,0cch,05bh,0cdh,004h,001h,0d4h,0cch,054h,0cdh,008h,010h,0d5h,0cch	; 7e0f  ....[.....T.....
	defb 054h,0cdh,005h,002h,000h,000h	; 7e1f

; ======================================================================
; CODIGO 0x7e25..0x7e95  (112 bytes)
; ======================================================================


L_7E25:
	call borra_pantalla		;7e25   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	ld hl,0cd53h		;7e28
	xor a			;7e2b
	ld b,00dh		;7e2c
	call L_4462		;7e2e
	ld a,003h		;7e31
	ld (0cd64h),a		;7e33
	call L_7F96		;7e36
	ld l,04bh		;7e39
L_7E3B:
	call mensaje		;7e3b   ; mensaje: Escribe el mensaje L en DE
	xor a			;7e3e
	ld (0cd61h),a		;7e3f
	ld (0cd62h),a		;7e42
	inc a			;7e45
	ld (0cd63h),a		;7e46
L_7E49:
	xor a			;7e49
	ld (0cd60h),a		;7e4a
	call L_7EA7		;7e4d
	ld hl,07e95h		;7e50
	ld b,006h		;7e53
	call L_7E9B		;7e55
	jr z,L_7E7F		;7e58
	call L_7D26		;7e5a
	ret nc			;7e5d
L_7E5E:
	call calla_todo		;7e5e   ; calla_todo: Cancion 0 y efecto 0
	ld de,0070dh		;7e61
	ld l,04dh		;7e64
	call mensaje		;7e66   ; mensaje: Escribe el mensaje L en DE
	ld de,0b868h		;7e69
	call L_434E		;7e6c
	call L_7CC1		;7e6f
	ld hl,0cd64h		;7e72
	dec (hl)			;7e75
	ld l,04ch		;7e76
	jr nz,L_7E3B		;7e78
	call aparece		;7e7a   ; aparece: Fundido de negro a la paleta
	scf			;7e7d   ; acarreo: si
	ret			;7e7e
L_7E7F:
	ld a,001h		;7e7f
	ld (0cd46h),a		;7e81
	ld (0cd64h),a		;7e84
	ld a,(0cd59h)		;7e87
	dec a			;7e8a
	cp 00ah		;7e8b
	jr nc,L_7E5E		;7e8d
	inc a			;7e8f
	call pon_cancion		;7e90   ; pon_cancion: Cancion A
	jr L_7E49		;7e93

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7e95..0x7e9b  (6 bytes)
DATA_7E95:
	defb 00eh,00fh,00ch,01fh,011h,000h	; 7e95

; ======================================================================
; CODIGO 0x7e9b..0x7ffb  (352 bytes)
; ======================================================================


L_7E9B:
	ld de,0cd53h		;7e9b
L_7E9E:
	ld a,(de)			;7e9e
	cp (hl)			;7e9f
	ret nz			;7ea0
	inc hl			;7ea1
	inc de			;7ea2
	djnz L_7E9E		;7ea3
	xor a			;7ea5
	ret			;7ea6
L_7EA7:
	call espera_cuadro		;7ea7   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd61h		;7eaa
	inc (hl)			;7ead
	call L_7F3A		;7eae
	call L_7924		;7eb1
	call L_7EBF		;7eb4
	ret c			;7eb7
	ld e,00ah		;7eb8
	call L_7F55		;7eba
	jr L_7EA7		;7ebd
L_7EBF:
	ld a,(0ccabh)		;7ebf
	or a			;7ec2
	jr z,L_7ED6		;7ec3
	call L_7F36		;7ec5
	ld a,014h		;7ec8
	call efecto		;7eca   ; efecto: Efecto A en la cuarta pista si esta libre
	ld hl,0cd60h		;7ecd
	inc (hl)			;7ed0
	ld a,(hl)			;7ed1
	cp 00dh		;7ed2
	ccf			;7ed4
	ret			;7ed5
L_7ED6:
	ld a,(0cca9h)		;7ed6
	or a			;7ed9
	jr z,L_7EE8		;7eda
	call L_7F36		;7edc
	ld hl,0cd60h		;7edf
	ld a,(hl)			;7ee2
	or a			;7ee3
	ret z			;7ee4
	dec (hl)			;7ee5
	jr L_7EF7		;7ee6
L_7EE8:
	ld a,(0cca6h)		;7ee8
	and 003h		;7eeb
	jr nz,L_7EF9		;7eed
	xor a			;7eef
	ld (0cd62h),a		;7ef0
	inc a			;7ef3
	ld (0cd63h),a		;7ef4
L_7EF7:
	xor a			;7ef7
	ret			;7ef8
L_7EF9:
	ld hl,0cd63h		;7ef9
	dec (hl)			;7efc
	jr nz,L_7EF7		;7efd
	ld hl,0cd62h		;7eff
	inc (hl)			;7f02
	ld a,(hl)			;7f03
	cp 001h		;7f04
	ld a,014h		;7f06
	jr z,L_7F0D		;7f08
	dec (hl)			;7f0a
	ld a,006h		;7f0b
L_7F0D:
	ld (0cd63h),a		;7f0d
	ld a,(0cd60h)		;7f10
	ld e,a			;7f13   ; DE = A
	ld d,000h		;7f14
	ld hl,0cd53h		;7f16
	add hl,de			;7f19
	ld a,(0cca6h)		;7f1a
	and 001h		;7f1d
	ld a,0ffh		;7f1f
	jr z,L_7F25		;7f21
	ld a,001h		;7f23
L_7F25:
	add a,(hl)			;7f25
	ld (hl),a			;7f26
	jp m,L_7F32		;7f27
	cp 020h		;7f2a
	jr c,L_7EF7		;7f2c
	ld (hl),000h		;7f2e
	jr L_7EF7		;7f30
L_7F32:
	ld (hl),01fh		;7f32
	jr L_7EF7		;7f34
L_7F36:
	xor a			;7f36
	ld (0cd61h),a		;7f37
L_7F3A:
	ld a,(0cd60h)		;7f3a
	call L_7F89		;7f3d
	ld h,d			;7f40
	ld l,05bh		;7f41
	ld de,00802h		;7f43
	ld a,(0cd61h)		;7f46
	ld b,0eeh		;7f49
	bit 3,a		;7f4b
	jr nz,L_7F51		;7f4d
	ld b,011h		;7f4f
L_7F51:
	call rellena_hmmv		;7f51   ; rellena_hmmv: HMMV
	ret			;7f54
L_7F55:
	ld hl,0cd53h		;7f55
	ld d,000h		;7f58
	call L_4230		;7f5a
L_7F5D:
	push de			;7f5d
	push hl			;7f5e
	ld a,d			;7f5f
	call L_7F89		;7f60
	call tamano_8		;7f63   ; tamano_8: Ordenes de 8 x 8
	ld a,(hl)			;7f66
	rlca			;7f67
	rlca			;7f68
	rlca			;7f69
	ld h,a			;7f6a
	ld l,0d0h		;7f6b
	call copia_hmmm		;7f6d   ; copia_hmmm: HMMM
	ld a,002h		;7f70
	ld (0cc84h),a		;7f72
	ld a,e			;7f75
	add a,008h		;7f76
	ld e,a			;7f78
	ld hl,000d8h		;7f79
	call copia_hmmm		;7f7c   ; copia_hmmm: HMMM
	pop hl			;7f7f
	pop de			;7f80
	inc hl			;7f81
	inc d			;7f82
	ld a,d			;7f83
	cp 00dh		;7f84
	jr c,L_7F5D		;7f86
	ret			;7f88
L_7F89:
	ld c,a			;7f89
	rlca			;7f8a
	rlca			;7f8b
	rlca			;7f8c
	ld d,a			;7f8d
	ld a,c			;7f8e
	and 0fch		;7f8f
	add a,d			;7f91
	add a,046h		;7f92
	ld d,a			;7f94
	ret			;7f95
L_7F96:
	ld hl,000d0h		;7f96
	ld de,00010h		;7f99
	ld b,011h		;7f9c
	call rellena_hmmv		;7f9e   ; rellena_hmmv: HMMV
	ld l,049h		;7fa1
	ld de,0001ah		;7fa3
	call mensaje		;7fa6   ; mensaje: Escribe el mensaje L en DE
	ld de,0001bh		;7fa9
	call mensaje		;7fac   ; mensaje: Escribe el mensaje L en DE
	ret			;7faf
L_7FB0:
	ld de,00012h		;7fb0
	ld l,04eh		;7fb3
	call mensaje		;7fb5   ; mensaje: Escribe el mensaje L en DE
	ld l,04fh		;7fb8
	ld de,00212h		;7fba
	call L_7FCF		;7fbd
	ld de,00115h		;7fc0
	call L_7FCF		;7fc3
	ld de,01512h		;7fc6
	call L_7FCF		;7fc9
	ld de,00b14h		;7fcc
L_7FCF:
	ld c,00eh		;7fcf
	call mensaje_color		;7fd1   ; mensaje_color: El mensaje L en DE con el color C
	ret			;7fd4
L_7FD5:
	ld e,00dh		;7fd5
	ld l,053h		;7fd7
	call L_7FF2		;7fd9
	ld b,004h		;7fdc
L_7FDE:
	push bc			;7fde
	ld l,054h		;7fdf
	call L_7FF2		;7fe1
	ld l,055h		;7fe4
	call L_7FF2		;7fe6
	pop bc			;7fe9
	djnz L_7FDE		;7fea
	ld l,056h		;7fec
	call L_7FF2		;7fee
	ret			;7ff1
L_7FF2:
	push de			;7ff2
	ld d,002h		;7ff3
	call mensaje		;7ff5   ; mensaje: Escribe el mensaje L en DE
	pop de			;7ff8
	inc e			;7ff9
	ret			;7ffa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7ffb..0x8000  (5 bytes)
DATA_7FFB:
	defb 000h,000h,000h,000h,0ffh	; 7ffb
