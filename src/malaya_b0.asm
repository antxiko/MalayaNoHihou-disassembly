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
	call L_45D4		;4004
	call L_4E1E		;4007
	ld a,009h		;400a
	ld d,080h		;400c
	call L_4E7C		;400e
	call L_4A0A		;4011
	call L_4C6B		;4014
	call L_4C5A		;4017
	call L_44F0		;401a
	call L_452B		;401d
	call 00156h		;4020   ; BIOS KILBUF - Clears keyboard buffer
	jp 0c003h		;4023
L_4026:
	ld sp,0e470h		;4026
	call L_45AB		;4029
	call L_451A		;402c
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
	call L_4E7C		;4049
	ld a,009h		;404c
	ld d,000h		;404e
	call L_4E7C		;4050
	call L_4C6B		;4053
	call L_4A0A		;4056
	ld hl,0cd4eh		;4059
	ld b,003h		;405c
	xor a			;405e
	call L_4462		;405f
	xor a			;4062
	ld (0cd3ch),a		;4063
	ld (0cd44h),a		;4066
	ld (0cd46h),a		;4069
	call L_44D7		;406c
	call L_45D4		;406f
	call L_4E1E		;4072
	call 0815ch		;4075
	call L_5840		;4078
L_407B:
	ld sp,0e470h		;407b
	call L_425F		;407e
L_4081:
	call L_4472		;4081
	call L_4498		;4084
	ld a,002h		;4087
	ld c,000h		;4089
	ld b,004h		;408b
	call L_4C33		;408d
	call L_5861		;4090
	call L_591B		;4093
	call L_56C2		;4096
	call L_4244		;4099
	call L_45D4		;409c
	call 08443h		;409f
	call L_4C80		;40a2
	call 081dch		;40a5
	call L_4C93		;40a8
	ld de,00c0ah		;40ab
	ld l,044h		;40ae
	call L_51CF		;40b0
	ld de,00312h		;40b3
	ld l,045h		;40b6
	call L_51CF		;40b8
	xor a			;40bb
	ld (0cc9fh),a		;40bc
	call L_5891		;40bf
	call L_594F		;40c2
	xor a			;40c5
	ld (0cd1ah),a		;40c6
	ld c,003h		;40c9
	ld de,00b0ah		;40cb
	ld iy,044a1h		;40ce
	call L_4CB6		;40d2
	call L_45D4		;40d5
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
	call L_5840		;40f2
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
	call L_5930		;411c
	call L_4244		;411f
	call L_5F36		;4122
	call L_7FB0		;4125
	call L_7763		;4128
	call L_45D4		;412b
	call L_76DE		;412e
	ld a,(0cd1ah)		;4131
	or a			;4134
	call z,081e4h		;4135
	call L_4498		;4138
	ld a,001h		;413b
	ld (0cc9fh),a		;413d
L_4140:
	ld sp,0e470h		;4140
	ld hl,(0cd1bh)		;4143
	ld (0cc8eh),hl		;4146
	ld a,(0cd1dh)		;4149
	ld (0cd38h),a		;414c
	call L_4498		;414f
	call L_591B		;4152
	call L_45D4		;4155
	call 0aafch		;4158
	call 08443h		;415b
	call L_7878		;415e
	call L_4C80		;4161
	call L_56BE		;4164
	call L_45D4		;4167
	call L_7351		;416a
	call 081aeh		;416d
	call 080bch		;4170
	call 08115h		;4173
	call L_7525		;4176
	call 08133h		;4179
	call 0a2fch		;417c
	call 0a307h		;417f
	call L_440B		;4182
	call L_5886		;4185
	ld b,064h		;4188
	call L_44C2		;418a
	ld hl,0ffdfh		;418d
	ld (0cca1h),hl		;4190
	call L_591B		;4193
	ld a,001h		;4196
	or a			;4198
	ld b,03ch		;4199
	call nz,L_44C2		;419b
	call L_55C4		;419e
	call L_45D4		;41a1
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
	call L_45D4		;41c7
	call L_5965		;41ca
	call L_4B62		;41cd
	call 08424h		;41d0
	call 08307h		;41d3
	call L_6BB8		;41d6
	call L_6A78		;41d9
	call L_7367		;41dc
	call L_7446		;41df
	call 08386h		;41e2
	call L_70B4		;41e5
	call L_7119		;41e8
	call L_5D39		;41eb
	call L_45D4		;41ee
	call L_6AD5		;41f1
	call 080eeh		;41f4
	call 08000h		;41f7
	ld a,(0ccd3h)		;41fa
	or a			;41fd
	call z,L_6B0C		;41fe
	call L_4B2A		;4201
	call L_4C5A		;4204
	ld a,(0cd12h)		;4207
	or a			;420a
	call nz,L_598E		;420b
	ld a,(0cceeh)		;420e
	or a			;4211
	call nz,L_55B5		;4212
	ld a,001h		;4215
	or a			;4217
	call z,L_79ED		;4218
	jp c,L_4004		;421b
	call 0bee3h		;421e
	jp L_41BA		;4221
L_4224:
	push hl			;4224
	or a			;4225
	sbc hl,de		;4226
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
	call L_51CF		;4249
	ld de,00019h		;424c
	call L_51CF		;424f
	ld de,01218h		;4252
	call L_51CF		;4255
	ld de,01219h		;4258
	call L_51CF		;425b
	ret			;425e
L_425F:
	ld a,001h		;425f
	or a			;4261
	call nz,L_4619		;4262
	ld a,005h		;4265
	call L_453C		;4267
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
	call L_453C		;4292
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
	call L_45D4		;42b3
	ld a,000h		;42b6
	ld c,010h		;42b8
	ld b,002h		;42ba
	call L_4C33		;42bc
	ld a,010h		;42bf
	ld c,014h		;42c1
	ld b,003h		;42c3
	call L_4B71		;42c5
	ld a,014h		;42c8
	ld c,028h		;42ca
	ld b,002h		;42cc
	call L_4B71		;42ce
	call L_4B89		;42d1
	call L_5F36		;42d4
	ret			;42d7
L_42D8:
	cp 006h		;42d8
	jr c,L_42DE		;42da
	ld a,001h		;42dc
L_42DE:
	ld (0cd1dh),a		;42de
	add a,a			;42e1
	ld e,a			;42e2
	ld d,000h		;42e3
	ld hl,042f1h		;42e5
	add hl,de			;42e8
	ld e,(hl)			;42e9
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
	call L_5930		;42fd
	call L_4C80		;4300
	call L_56BE		;4303
	ld de,00904h		;4306
	call L_4444		;4309
	ld l,03dh		;430c
	call L_51CF		;430e
	ld hl,0cd38h		;4311
	inc (hl)			;4314
	ld a,(0cd38h)		;4315
	call L_42D8		;4318
	call L_7F96		;431b
	ld de,00a09h		;431e
	ld l,03ch		;4321
	call L_51CF		;4323
	call L_7D61		;4326
	ld e,00bh		;4329
	call L_7F55		;432b
	call L_594F		;432e
	ld de,08068h		;4331
	call L_434E		;4334
	call L_5930		;4337
	call L_4244		;433a
	call L_5F36		;433d
	ld b,078h		;4340
	call L_44C2		;4342
	call L_45D4		;4345
	call 0aaf1h		;4348
	jp L_4140		;434b
L_434E:
	call L_44B4		;434e
	call L_4E5A		;4351
	ld hl,0cd61h		;4354
	inc (hl)			;4357
	bit 3,(hl)		;4358
	ld h,008h		;435a
	jr z,L_4360		;435c
	ld h,010h		;435e
L_4360:
	ld l,0d8h		;4360
	call L_4F24		;4362
	call L_79E3		;4365
	or a			;4368
	ret nz			;4369
	jr L_434E		;436a
L_436C:
	call L_45D4		;436c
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
	call L_497E		;439d
	call L_4B62		;43a0
	call L_6C57		;43a3
	call L_4C5A		;43a6
	ld hl,04408h		;43a9
	call L_5877		;43ac
	ld de,07420h		;43af
	ld b,010h		;43b2
	ld a,00ah		;43b4
	call L_50D4		;43b6
	ld de,07440h		;43b9
	ld b,010h		;43bc
	ld a,00ah		;43be
	call L_50D4		;43c0
	ei			;43c3
	xor a			;43c4
	ld (0cd04h),a		;43c5
	ld b,003h		;43c8
L_43CA:
	push bc			;43ca
	ld hl,0cd04h		;43cb
	inc (hl)			;43ce
	call L_59A0		;43cf
	ld b,005h		;43d2
	call L_44C8		;43d4
	pop bc			;43d7
	djnz L_43CA		;43d8
	ld c,00bh		;43da
	ld de,00705h		;43dc
	ld l,047h		;43df
	call L_51D1		;43e1
	jr c,L_43FA		;43e4
	ld b,0f0h		;43e6
	call L_44C8		;43e8
	jr c,L_43FA		;43eb
	ld b,0b4h		;43ed
	call L_44C8		;43ef
	jr c,L_43FA		;43f2
	call 082a0h		;43f4
	call L_5934		;43f7
L_43FA:
	ld a,000h		;43fa
	call L_497E		;43fc
	call L_4B62		;43ff
	call L_4C5A		;4402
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
	call L_45D4		;4411
	call 08133h		;4414
	ld hl,06034h		;4417
	ld (0cca1h),hl		;441a
	ld a,001h		;441d
	ld (0ccadh),a		;441f
	xor a			;4422
	ld (0ccbdh),a		;4423
	ld (0ccb8h),a		;4426
	call L_4B62		;4429
	call L_6C57		;442c
	call L_4C5A		;442f
	ld de,00f08h		;4432
	ld l,03fh		;4435
	call L_51CF		;4437
	ld a,(0ccbch)		;443a
	ld de,08040h		;443d
	call L_4DF0		;4440
	ret			;4443
L_4444:
	push de			;4444
	ld l,03eh		;4445
	call L_51CF		;4447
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
	call L_4DF0		;4459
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
	ld a,b			;446c
	or c			;446d
	jr nz,L_4469		;446e
	pop de			;4470
	ret			;4471
L_4472:
	ld a,005h		;4472
	call L_453C		;4474
	di			;4477
	ld hl,08780h		;4478
	ld de,0c000h		;447b
	ld bc,00880h		;447e
	ldir		;4481
	ld a,007h		;4483
	call L_453C		;4485
	di			;4488
	ld hl,09f00h		;4489
	ld de,0c880h		;448c
	ld bc,00400h		;448f
	ldir		;4492
	call L_4498		;4494
	ret			;4497
L_4498:
	xor a			;4498
	call L_497E		;4499
	xor a			;449c
	call L_49C7		;449d
	ret			;44a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x44a1..0x44a7  (6 bytes)
DATA_44A1:
	defb 000h,000h,000h,002h,000h,004h	; 44a1

; ======================================================================
; CODIGO 0x44a7..0x453e  (151 bytes)
; ======================================================================


L_44A7:
	xor a			;44a7
	ld (0cc9dh),a		;44a8
	ret			;44ab
L_44AC:
	ei			;44ac
	ld a,(0cc9dh)		;44ad
	cp c			;44b0
	jr c,L_44AC		;44b1
	ret			;44b3
L_44B4:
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
L_44C2:
	call L_44B4		;44c2
	djnz L_44C2		;44c5
	ret			;44c7
L_44C8:
	ei			;44c8
L_44C9:
	push bc			;44c9
	call L_79E3		;44ca
	pop bc			;44cd
	scf			;44ce
	ret nz			;44cf
	call L_44B4		;44d0
	djnz L_44C9		;44d3
	or a			;44d5
	ret			;44d6
L_44D7:
	di			;44d7
	ld hl,0fd9ah		;44d8
	ld de,0cc91h		;44db
	ld bc,00005h		;44de
	ldir		;44e1
	ld a,0c3h		;44e3
	ld (0fd9ah),a		;44e5
	ld hl,L_44FE		;44e8
	ld (0fd9bh),hl		;44eb
	ei			;44ee
	ret			;44ef
L_44F0:
	di			;44f0
	ld hl,0cc91h		;44f1
	ld de,0fd9ah		;44f4
	ld bc,00005h		;44f7
	ldir		;44fa
	ei			;44fc
	ret			;44fd
L_44FE:
	di			;44fe
	ld a,001h		;44ff
	ld (0cc9ch),a		;4501
	ld hl,0cc9dh		;4504
	inc (hl)			;4507
	call L_4634		;4508
	call L_5163		;450b
	ld (0cc8dh),a		;450e
	ld a,(0cd3ch)		;4511
	or a			;4514
	ret z			;4515
	call L_7C72		;4516
	ret			;4519
L_451A:
	ld a,001h		;451a
	or a			;451c
	ret nz			;451d
	ld hl,0c000h		;451e
	ld de,00000h		;4521
	ld bc,01900h		;4524
	call L_45DC		;4527
	ret			;452a
L_452B:
	ld a,001h		;452b
	or a			;452d
	ret nz			;452e
	ld hl,00000h		;452f
	ld de,0c000h		;4532
	ld bc,01900h		;4535
	call L_45DC		;4538
	ret			;453b
L_453C:
	jr $+106		;453c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x453e..0x45a6  (104 bytes)
DATA_453E:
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


L_45A6:
	ld (07000h),a		;45a6
	ei			;45a9
	ret			;45aa
L_45AB:
	ld a,001h		;45ab
	or a			;45ad
	ret z			;45ae
	di			;45af
	call 00138h		;45b0   ; BIOS RSLREG - Reads the primary slot register
	and 00ch		;45b3
	rrca			;45b5
	rrca			;45b6
	ld c,a			;45b7
	ld b,000h		;45b8
	ld hl,0fcc1h		;45ba
	add hl,bc			;45bd
	bit 7,(hl)		;45be
	jr z,L_45CD		;45c0
	ld c,a			;45c2
	inc hl			;45c3
	inc hl			;45c4
	inc hl			;45c5
	inc hl			;45c6
	ld a,(hl)			;45c7
	and 00ch		;45c8
	or c			;45ca
	or 080h		;45cb
L_45CD:
	ld hl,08000h		;45cd
	call 00024h		;45d0   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;45d3
L_45D4:
	push af			;45d4
	ld a,001h		;45d5
	call L_453C		;45d7
	pop af			;45da
	ret			;45db
L_45DC:
	call L_45E5		;45dc
	ldir		;45df
	call L_4611		;45e1
	ret			;45e4
L_45E5:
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
L_4611:
	di			;4611
	in a,(0a8h)		;4612
	and 0fch		;4614
	out (0a8h),a		;4616
	ret			;4618
L_4619:
	ld de,00000h		;4619
	ld a,004h		;461c
	call L_4626		;461e
	ld de,04000h		;4621
	ld a,005h		;4624
L_4626:
	call L_453C		;4626
	ld hl,08000h		;4629
	ld bc,04000h		;462c
	call L_50AA		;462f
	ei			;4632
	ret			;4633
L_4634:
	ld ix,0cf20h		;4634
	ld iy,0cf5ch		;4638
	call L_4701		;463c
	ld ix,0cf2fh		;463f
	ld iy,0cf6eh		;4643
	call L_4701		;4647
	ld ix,0cf3eh		;464a
	ld iy,0cf80h		;464e
	call L_4701		;4652
	ld ix,0cf4dh		;4655
	ld iy,0cf92h		;4659
	call L_4701		;465d
	ld iy,0cf5ch		;4660
	call L_48B5		;4664
	ld iy,0cf6eh		;4667
	call L_48B5		;466b
	call L_4678		;466e
	call L_48B5		;4671
	call L_4690		;4674
	ret			;4677
L_4678:
	ld a,(0cf9eh)		;4678
	bit 7,a		;467b
	jr nz,L_468B		;467d
	ld a,(0cf92h)		;467f
	and 03fh		;4682
	ld iy,0cf80h		;4684
	cp 03fh		;4688
	ret z			;468a
L_468B:
	ld iy,0cf92h		;468b
	ret			;468f
L_4690:
	ld iy,0cf5ch		;4690
	ld b,003h		;4694
	ld c,000h		;4696
L_4698:
	ld a,c			;4698
	cp 002h		;4699
	jr nz,L_46A0		;469b
	call L_4678		;469d
L_46A0:
	ld a,c			;46a0
	rlca			;46a1
	ld l,(iy+001h)		;46a2
	ld h,(iy+002h)		;46a5
	call L_46ED		;46a8
	ld d,(iy+007h)		;46ab
	ld a,(iy+000h)		;46ae
	cp 03fh		;46b1
	jr nz,L_46B7		;46b3
	ld d,000h		;46b5
L_46B7:
	ld a,c			;46b7
	add a,008h		;46b8
	call L_46FB		;46ba
	inc c			;46bd
	ld de,00012h		;46be
	add iy,de		;46c1
	djnz L_4698		;46c3
	ld a,(0cfa4h)		;46c5
	ld d,a			;46c8
	ld a,006h		;46c9
	call L_46FB		;46cb
	ld a,(0cf5ch)		;46ce
	and 009h		;46d1
	ld c,a			;46d3
	ld a,(0cf6eh)		;46d4
	and 012h		;46d7
	or c			;46d9
	ld c,a			;46da
	call L_4678		;46db
	ld a,(iy+000h)		;46de
	and 024h		;46e1
	or c			;46e3
	or 080h		;46e4
	ld d,a			;46e6
	ld a,007h		;46e7
	call L_46FB		;46e9
	ret			;46ec
L_46ED:
	push bc			;46ed
	ld c,0a1h		;46ee
	out (0a0h),a		;46f0
	out (c),l		;46f2
	inc a			;46f4
	out (0a0h),a		;46f5
	out (c),h		;46f7
	pop bc			;46f9
	ret			;46fa
L_46FB:
	out (0a0h),a		;46fb
	ld a,d			;46fd
	out (0a1h),a		;46fe
	ret			;4700
L_4701:
	ld l,(ix+001h)		;4701
	ld h,(ix+002h)		;4704
	ld de,00010h		;4707
	or a			;470a
	sbc hl,de		;470b
	ld (ix+001h),l		;470d
	ld (ix+002h),h		;4710
	or a			;4713
	sbc hl,de		;4714
	jr z,L_471B		;4716
	jr c,L_471B		;4718
	ret			;471a
L_471B:
	ld l,(ix+003h)		;471b
	ld h,(ix+004h)		;471e
L_4721:
	ld a,(hl)			;4721
	inc hl			;4722
	cp 0ech		;4723
	jr nc,L_4781		;4725
	push af			;4727
	call L_487C		;4728
	ld (ix+001h),e		;472b
	ld (ix+002h),d		;472e
	ld (ix+003h),l		;4731
	ld (ix+004h),h		;4734
	pop af			;4737
	and 07fh		;4738
	sub 017h		;473a
	jr nc,L_473F		;473c
	xor a			;473e
L_473F:
	add a,a			;473f
	ld e,a			;4740
	ld d,000h		;4741
	ld hl,04a68h		;4743
	add hl,de			;4746
	ld e,(hl)			;4747
	inc hl			;4748
	ld d,(hl)			;4749
	ld (iy+001h),e		;474a
	ld (iy+002h),d		;474d
	ld (iy+009h),e		;4750
	ld (iy+00ah),d		;4753
	ld l,(ix+005h)		;4756
	ld h,(ix+006h)		;4759
	ld (iy+003h),l		;475c
	ld (iy+004h),h		;475f
	ld l,(ix+007h)		;4762
	ld h,(ix+008h)		;4765
	ld (iy+005h),l		;4768
	ld (iy+006h),h		;476b
	or a			;476e
	ld a,038h		;476f
	jr nz,L_4775		;4771
	ld a,03fh		;4773
L_4775:
	ld (iy+000h),a		;4775
	ld (iy+00bh),001h		;4778
	ld (iy+008h),001h		;477c
	ret			;4780
L_4781:
	neg		;4781
	cp 014h		;4783
	jp z,L_47DE		;4785
	dec a			;4788
	jp z,L_47C1		;4789
	dec a			;478c
	jp z,L_47F1		;478d
	dec a			;4790
	jp z,L_481A		;4791
	dec a			;4794
	jp z,L_4827		;4795
	dec a			;4798
	jp z,L_480E		;4799
	dec a			;479c
	jp z,L_4834		;479d
	dec a			;47a0
	jp z,L_483C		;47a1
	dec a			;47a4
	jp z,L_4848		;47a5
	dec a			;47a8
	jp z,L_485B		;47a9
	dec a			;47ac
	jp z,L_4865		;47ad
	dec a			;47b0
	jp z,L_486F		;47b1
	ld (iy+000h),03fh		;47b4
	ld (ix+001h),010h		;47b8
	ld (ix+002h),000h		;47bc
	ret			;47c0
L_47C1:
	bit 7,(ix+00bh)		;47c1
	jr nz,L_47D9		;47c5
	ld e,(hl)			;47c7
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
L_47DE:
	bit 7,(ix+00bh)		;47de
	jr z,L_47EE		;47e2
	ld l,(ix+00ch)		;47e4
	ld h,(ix+00dh)		;47e7
	res 7,(ix+00bh)		;47ea
L_47EE:
	jp L_4721		;47ee
L_47F1:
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
	ld e,(hl)			;4807
	inc hl			;4808
	ld d,(hl)			;4809
	ex de,hl			;480a
	jp L_4721		;480b
L_480E:
	ld a,(hl)			;480e
	inc hl			;480f
	ld (ix+009h),a		;4810
	ld (ix+00ah),000h		;4813
	jp L_4721		;4817
L_481A:
	ld e,(hl)			;481a
	inc hl			;481b
	ld d,(hl)			;481c
	inc hl			;481d
	ld (ix+005h),e		;481e
	ld (ix+006h),d		;4821
	jp L_4721		;4824
L_4827:
	ld e,(hl)			;4827
	inc hl			;4828
	ld d,(hl)			;4829
	inc hl			;482a
	ld (ix+007h),e		;482b
	ld (ix+008h),d		;482e
	jp L_4721		;4831
L_4834:
	ld a,(hl)			;4834
	inc hl			;4835
	ld (ix+000h),a		;4836
	jp L_4721		;4839
L_483C:
	ld e,(hl)			;483c
	inc hl			;483d
	ld d,(hl)			;483e
	inc hl			;483f
	ld (iy+00fh),e		;4840
	ld (iy+010h),d		;4843
	jr L_4848		;4846
L_4848:
	ld e,(iy+00fh)		;4848
	ld d,(iy+010h)		;484b
	ld (iy+00dh),e		;484e
	ld (iy+00eh),d		;4851
	set 7,(iy+00ch)		;4854
	jp L_4721		;4858
L_485B:
	ld a,00fh		;485b
	sub (hl)			;485d
	ld (iy+011h),a		;485e
	inc hl			;4861
	jp L_4721		;4862
L_4865:
	ld a,(iy+011h)		;4865
	cp 00fh		;4868
	jr nc,L_486D		;486a
	inc a			;486c
L_486D:
	jr L_4876		;486d
L_486F:
	ld a,(iy+011h)		;486f
	or a			;4872
	jr z,L_4876		;4873
	dec a			;4875
L_4876:
	ld (iy+011h),a		;4876
	jp L_4721		;4879
L_487C:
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
	ld e,a			;488e
	ld d,000h		;488f
	jr L_4898		;4891
L_4893:
	and 07fh		;4893
	ld d,a			;4895
	ld e,(hl)			;4896
	inc hl			;4897
L_4898:
	push hl			;4898
	ld a,(ix+000h)		;4899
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
	ld e,(ix+001h)		;48ac
	ld d,000h		;48af
	add hl,de			;48b1
	ex de,hl			;48b2
	pop hl			;48b3
	ret			;48b4
L_48B5:
	call L_48F8		;48b5
	call L_4942		;48b8
	call L_48BF		;48bb
	ret			;48be
L_48BF:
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
	cp 020h		;48db
	jr nz,L_48E1		;48dd
	ld d,038h		;48df
L_48E1:
	ld a,(iy+000h)		;48e1
	and 007h		;48e4
	or d			;48e6
	ld (iy+000h),a		;48e7
	ret			;48ea
L_48EB:
	res 7,(iy+00ch)		;48eb
	ld a,(iy+000h)		;48ef
	or 038h		;48f2
	ld (iy+000h),a		;48f4
	ret			;48f7
L_48F8:
	dec (iy+00bh)		;48f8
	ret nz			;48fb
	ld l,(iy+005h)		;48fc
	ld h,(iy+006h)		;48ff
L_4902:
	ld a,(hl)			;4902
	inc hl			;4903
	cp 080h		;4904
	ret z			;4906
	cp 081h		;4907
	jr z,L_493C		;4909
	cp 082h		;490b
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
	ld e,a			;4925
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
	ld e,(hl)			;493c
	inc hl			;493d
	ld d,(hl)			;493e
	ex de,hl			;493f
	jr L_4902		;4940
L_4942:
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
	cp 010h		;4954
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
	cp 0ffh		;496f
	jr z,L_4979		;4971
	ld e,(hl)			;4973
	inc hl			;4974
	ld d,(hl)			;4975
	ex de,hl			;4976
	jr L_494C		;4977
L_4979:
	ld (iy+008h),0ffh		;4979
	ret			;497d
L_497E:
	push ix		;497e
	ld (0cd10h),a		;4980
	di			;4983
	ld l,a			;4984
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
	call L_4A15		;499c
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
L_49B2:
	ld e,a			;49b2
	ld a,0ffh		;49b3
	ld (0cfa5h),a		;49b5
	jr L_49D0		;49b8
L_49BA:
	ld e,a			;49ba
	ld a,(0cd11h)		;49bb
	cp e			;49be
	jr z,L_49C8		;49bf
	call L_49F1		;49c1
	ret c			;49c4
	jr L_49C8		;49c5
L_49C7:
	ld e,a			;49c7
L_49C8:
	call L_49F1		;49c8
	ld a,(0cfa5h)		;49cb
	or a			;49ce
	ret nz			;49cf
L_49D0:
	push bc			;49d0
	push de			;49d1
	push hl			;49d2
	ld a,e			;49d3
	ld (0cd11h),a		;49d4
	add a,a			;49d7
	ld e,a			;49d8
	ld d,000h		;49d9
	ld hl,0c880h		;49db
	add hl,de			;49de
	ld e,(hl)			;49df
	inc hl			;49e0
	ld d,(hl)			;49e1
	di			;49e2
	ld a,004h		;49e3
	call L_4A15		;49e5
	ld (0cf50h),de		;49e8
	ei			;49ec
	pop hl			;49ed
	pop de			;49ee
	pop bc			;49ef
	ret			;49f0
L_49F1:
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
L_4A03:
	ei			;4a03
	call L_49F1		;4a04
	jr c,L_4A03		;4a07
	ret			;4a09
L_4A0A:
	ld a,001h		;4a0a
L_4A0C:
	call L_4A15		;4a0c
	inc a			;4a0f
	cp 005h		;4a10
	jr c,L_4A0C		;4a12
	ret			;4a14
L_4A15:
	push bc			;4a15
	push de			;4a16
	push hl			;4a17
	ld hl,0cf20h		;4a18
	ld bc,0000fh		;4a1b
	call L_4A38		;4a1e
	ld hl,04a42h		;4a21
	ldir		;4a24
	ld hl,0cf5ch		;4a26
	ld bc,00012h		;4a29
	call L_4A38		;4a2c
	ld hl,04a51h		;4a2f
	ldir		;4a32
	pop hl			;4a34
	pop de			;4a35
	pop bc			;4a36
	ret			;4a37
L_4A38:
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
; DATOS sin identificar  0x4a42..0x4b2a  (232 bytes)
DATA_4A42:
	defb 010h,010h,000h,063h,04ah,064h,04ah,066h,04ah,001h,000h,000h,000h,000h,000h,03fh	; 4a42  ...cJdJfJ......?
	defb 000h,000h,064h,04ah,066h,04ah,000h,001h,000h,000h,001h,000h,000h,000h,000h,000h	; 4a52  ..dJfJ..........
	defb 000h,0edh,000h,0ffh,000h,080h,000h,000h,05dh,00dh,09ch,00ch,0e7h,00bh,03ch,00bh	; 4a62  ........].....<.
	defb 09bh,00ah,002h,00ah,073h,009h,0ebh,008h,06bh,008h,0f2h,007h,080h,007h,014h,007h	; 4a72  ....s...k.......
	defb 0afh,006h,04eh,006h,0f4h,005h,09eh,005h,04eh,005h,001h,005h,0bah,004h,076h,004h	; 4a82  ..N.....N.....v.
	defb 036h,004h,0f9h,003h,0c0h,003h,08ah,003h,057h,003h,027h,003h,0fah,002h,0cfh,002h	; 4a92  6.......W.'.....
	defb 0a7h,002h,081h,002h,05dh,002h,03bh,002h,01bh,002h,0fdh,001h,0e0h,001h,0c5h,001h	; 4aa2  ....]...........
	defb 0ach,001h,094h,001h,07dh,001h,068h,001h,053h,001h,040h,001h,02eh,001h,01dh,001h	; 4ab2  ....}.h.S.@.....
	defb 00dh,001h,0fdh,000h,0f0h,000h,0e3h,000h,0d6h,000h,0cah,000h,0beh,000h,0b4h,000h	; 4ac2  ................
	defb 0aah,000h,0a0h,000h,097h,000h,08fh,000h,087h,000h,07fh,000h,078h,000h,071h,000h	; 4ad2  ............x.q.
	defb 06bh,000h,065h,000h,05fh,000h,05ah,000h,055h,000h,050h,000h,04ch,000h,047h,000h	; 4ae2  k.e._.Z.U.P.L.G.
	defb 043h,000h,040h,000h,03ch,000h,039h,000h,035h,000h,032h,000h,030h,000h,02dh,000h	; 4af2  C.@.<.9.5.2.0.-.
	defb 02ah,000h,028h,000h,026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h	; 4b02  *.(.&.$.". .....
	defb 01bh,000h,019h,000h,018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h	; 4b12  ................
	defb 011h,000h,010h,000h,00fh,000h,00eh,000h	; 4b22  ........

; ======================================================================
; CODIGO 0x4b2a..0x4c7c  (338 bytes)
; ======================================================================


L_4B2A:
	ld a,(0cc8dh)		;4b2a
	and 040h		;4b2d
	ret z			;4b2f
	ld a,(0cd7ch)		;4b30
	cpl			;4b33
	ld (0cd7ch),a		;4b34
	or a			;4b37
	ret nz			;4b38
	ld a,0efh		;4b39
	ld (0cda8h),a		;4b3b
	ld (0cdach),a		;4b3e
	ret			;4b41
L_4B42:
	call L_4B55		;4b42
	ld a,c			;4b45
	call L_50D4		;4b46
	ei			;4b49
	ret			;4b4a
L_4B4B:
	push hl			;4b4b
	call L_4B55		;4b4c
	pop hl			;4b4f
	call L_508E		;4b50
	ei			;4b53
	ret			;4b54
L_4B55:
	ld l,a			;4b55
	ld h,000h		;4b56
	add hl,hl			;4b58
	add hl,hl			;4b59
	add hl,hl			;4b5a
	add hl,hl			;4b5b
	ld de,07400h		;4b5c
	add hl,de			;4b5f
	ex de,hl			;4b60
	ret			;4b61
L_4B62:
	ld hl,0cd80h		;4b62
	ld de,00004h		;4b65
	ld b,020h		;4b68
	ld a,0efh		;4b6a
L_4B6C:
	ld (hl),a			;4b6c
	add hl,de			;4b6d
	djnz L_4B6C		;4b6e
	ret			;4b70
L_4B71:
	push af			;4b71
	push bc			;4b72
	call L_4BDC		;4b73
	call L_50B4		;4b76
	ei			;4b79
	xor a			;4b7a
	ld (0cd1fh),a		;4b7b
	pop bc			;4b7e
	pop af			;4b7f
	add a,b			;4b80
	ret			;4b81
L_4B82:
	call L_4B71		;4b82
	call L_45D4		;4b85
	ret			;4b88
L_4B89:
	push af			;4b89
	push bc			;4b8a
	push bc			;4b8b
	call L_4BDC		;4b8c
	pop bc			;4b8f
L_4B90:
	push bc			;4b90
	call L_4BA6		;4b91
	push hl			;4b94
	ld hl,0d1b0h		;4b95
	ld b,020h		;4b98
	call L_508E		;4b9a
	ei			;4b9d
	pop hl			;4b9e
	pop bc			;4b9f
	djnz L_4B90		;4ba0
	pop bc			;4ba2
	pop af			;4ba3
	add a,b			;4ba4
	ret			;4ba5
L_4BA6:
	push bc			;4ba6
	push de			;4ba7
	ld de,0d1c0h		;4ba8
	call L_4BB7		;4bab
	ld de,0d1b0h		;4bae
	call L_4BB7		;4bb1
	pop de			;4bb4
	pop bc			;4bb5
	ret			;4bb6
L_4BB7:
	ld b,010h		;4bb7
L_4BB9:
	ld c,(hl)			;4bb9
	call L_4BC3		;4bba
	ld (de),a			;4bbd
	inc hl			;4bbe
	inc de			;4bbf
	djnz L_4BB9		;4bc0
	ret			;4bc2
L_4BC3:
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
L_4BDC:
	push af			;4bdc
	ld a,004h		;4bdd
	call L_453C		;4bdf
	pop af			;4be2
	ld l,c			;4be3
	ld h,000h		;4be4
	add hl,hl			;4be6
	add hl,hl			;4be7
	add hl,hl			;4be8
	add hl,hl			;4be9
	add hl,hl			;4bea
	push af			;4beb
	ld de,08000h		;4bec
	ld a,c			;4bef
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
	ld l,a			;4c07
	ld h,000h		;4c08
	add hl,hl			;4c0a
	add hl,hl			;4c0b
	add hl,hl			;4c0c
	add hl,hl			;4c0d
	add hl,hl			;4c0e
	ld de,07800h		;4c0f
	add hl,de			;4c12
	ex de,hl			;4c13
	ld l,b			;4c14
	ld h,000h		;4c15
	add hl,hl			;4c17
	add hl,hl			;4c18
	add hl,hl			;4c19
	add hl,hl			;4c1a
	add hl,hl			;4c1b
	ld b,h			;4c1c
	ld c,l			;4c1d
	pop hl			;4c1e
	ret			;4c1f
L_4C20:
	ld a,(0ccc0h)		;4c20
	push af			;4c23
	add a,c			;4c24
	ld (0ccc0h),a		;4c25
	pop af			;4c28
	ld l,a			;4c29
	ld h,000h		;4c2a
	add hl,hl			;4c2c
	add hl,hl			;4c2d
	ld de,0cd80h		;4c2e
	add hl,de			;4c31
	ret			;4c32
L_4C33:
	ld l,a			;4c33
	ld h,000h		;4c34
	add hl,hl			;4c36
	add hl,hl			;4c37
	add hl,hl			;4c38
	add hl,hl			;4c39
	ld de,07400h		;4c3a
	add hl,de			;4c3d
	push hl			;4c3e
	ld l,b			;4c3f
	ld h,000h		;4c40
	ld a,c			;4c42
	add hl,hl			;4c43
	add hl,hl			;4c44
	add hl,hl			;4c45
	add hl,hl			;4c46
	ld b,h			;4c47
	ld c,l			;4c48
	ld l,a			;4c49
	ld h,000h		;4c4a
	add hl,hl			;4c4c
	add hl,hl			;4c4d
	add hl,hl			;4c4e
	add hl,hl			;4c4f
	ld de,0db4bh		;4c50
	add hl,de			;4c53
	pop de			;4c54
	call L_50B4		;4c55
	ei			;4c58
	ret			;4c59
L_4C5A:
	ei			;4c5a
	call L_44B4		;4c5b
	ld hl,0cd80h		;4c5e
	ld de,07600h		;4c61
	ld b,080h		;4c64
	call L_508E		;4c66
	ei			;4c69
	ret			;4c6a
L_4C6B:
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
; DATOS sin identificar  0x4c7c..0x4c80  (4 bytes)
DATA_4C7C:
	defb 0d8h,000h,000h,000h	; 4c7c

; ======================================================================
; CODIGO 0x4c80..0x4cc1  (65 bytes)
; ======================================================================


L_4C80:
	call L_4C6B		;4c80
	call L_4C5A		;4c83
	ret			;4c86
L_4C87:
	ld hl,09000h		;4c87
	ld de,05010h		;4c8a
	ld b,050h		;4c8d
	ld c,060h		;4c8f
	jr L_4C9D		;4c91
L_4C93:
	ld hl,08000h		;4c93
	ld de,01818h		;4c96
	ld b,028h		;4c99
	ld c,0cah		;4c9b
L_4C9D:
	ld a,007h		;4c9d
	call L_453C		;4c9f
	push hl			;4ca2
	ld h,c			;4ca3
	ld l,001h		;4ca4
	ld (0cc84h),hl		;4ca6
	pop hl			;4ca9
	srl c		;4caa
L_4CAC:
	push bc			;4cac
	ld b,c			;4cad
	call L_4FE4		;4cae
	pop bc			;4cb1
	inc e			;4cb2
	djnz L_4CAC		;4cb3
	ret			;4cb5
L_4CB6:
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


L_4CC3:
	xor a			;4cc3
	ld (0ccdch),a		;4cc4
	ld a,000h		;4cc7
	ld (0cce1h),a		;4cc9
L_4CCC:
	push bc			;4ccc
	push de			;4ccd
	push hl			;4cce
	call L_422A		;4ccf
	ld (0ccdah),de		;4cd2
	ld a,c			;4cd6
	ld (0ccddh),a		;4cd7
	ld a,001h		;4cda
	ld (0ccdfh),a		;4cdc
	ld a,0ffh		;4cdf
	ld (0ccdeh),a		;4ce1
	call L_4D60		;4ce4
L_4CE7:
	xor a			;4ce7
	ld (0cce0h),a		;4ce8
L_4CEB:
	call L_4D51		;4ceb
	ld a,(0cce1h)		;4cee
	or a			;4cf1
	jr z,L_4D01		;4cf2
	call L_7A05		;4cf4
	or a			;4cf7
	jr z,L_4D01		;4cf8
	ld a,0ffh		;4cfa
	ld (0ccdch),a		;4cfc
	jr L_4D4A		;4cff
L_4D01:
	call L_797C		;4d01
	or a			;4d04
	jr nz,L_4D4A		;4d05
	call L_7996		;4d07
	or a			;4d0a
	jr nz,L_4D4A		;4d0b
	call L_7955		;4d0d
	and 00ch		;4d10
	jr z,L_4CE7		;4d12
	and 008h		;4d14
	ld c,0ffh		;4d16
	jr nz,L_4D1C		;4d18
	ld c,001h		;4d1a
L_4D1C:
	ld a,(0cce0h)		;4d1c
	or a			;4d1f
	jr nz,L_4CEB		;4d20
	ld a,(0ccddh)		;4d22
	ld e,a			;4d25
	ld a,(0ccdch)		;4d26
	add a,c			;4d29
	cp e			;4d2a
	jr c,L_4D35		;4d2b
	cp 0ffh		;4d2d
	ld a,000h		;4d2f
	jr nz,L_4D35		;4d31
	ld a,e			;4d33
	dec a			;4d34
L_4D35:
	push af			;4d35
	xor a			;4d36
	call L_4D5D		;4d37
	pop af			;4d3a
	ld (0ccdch),a		;4d3b
	ld a,0ffh		;4d3e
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
L_4D51:
	call L_44B4		;4d51
	ld hl,0ccdfh		;4d54
	dec (hl)			;4d57
	ret nz			;4d58
	ld a,(0ccdeh)		;4d59
	cpl			;4d5c
L_4D5D:
	ld (0ccdeh),a		;4d5d
L_4D60:
	ld a,(0ccdeh)		;4d60
	cpl			;4d63
	and 008h		;4d64
	add a,060h		;4d66
	ld h,a			;4d68
	ld l,0c8h		;4d69
	push iy		;4d6b
	ld a,(0ccdch)		;4d6d
	add a,a			;4d70
	ld e,a			;4d71
	ld d,000h		;4d72
	add iy,de		;4d74
	call L_4E5A		;4d76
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
	call L_4F24		;4d8d
	ld a,01eh		;4d90
	ld (0ccdfh),a		;4d92
	pop iy		;4d95
	ret			;4d97
L_4D98:
	ld iy,04de8h		;4d98
	jr L_4DA2		;4d9c
L_4D9E:
	ld iy,04de4h		;4d9e
L_4DA2:
	call L_4E5A		;4da2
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
	or a			;4dbc
	sbc hl,de		;4dbd
	jr c,L_4DC5		;4dbf
	add a,008h		;4dc1
	jr L_4DBC		;4dc3
L_4DC5:
	add hl,de			;4dc5
	exx			;4dc6
	ld h,a			;4dc7
	bit 0,c		;4dc8
	jr nz,L_4DD4		;4dca
	ld h,0a8h		;4dcc
	or a			;4dce
	jr z,L_4DD4		;4dcf
	set 0,c		;4dd1
	ld h,a			;4dd3
L_4DD4:
	ld l,0c0h		;4dd4
	call L_4F24		;4dd6
	ld a,d			;4dd9
	add a,008h		;4dda
	ld d,a			;4ddc
	exx			;4ddd
	inc iy		;4dde
	inc iy		;4de0
	jr L_4DAA		;4de2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4de4..0x4df0  (12 bytes)
DATA_4DE4:
	defb 010h,027h,0e8h,003h,064h,000h,00ah,000h,001h,000h,0ffh,0ffh	; 4de4  .'..d.......

; ======================================================================
; CODIGO 0x4df0..0x51e4  (1012 bytes)
; ======================================================================


L_4DF0:
	call L_4E5A		;4df0
	ld b,00ah		;4df3
	call L_4E01		;4df5
	ld h,a			;4df8
	ld a,d			;4df9
	add a,008h		;4dfa
	ld d,a			;4dfc
	call L_4E10		;4dfd
	ret			;4e00
L_4E01:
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
	jr nz,L_4E10		;4e0c
	ld h,015h		;4e0e
L_4E10:
	push af			;4e10
	sla h		;4e11
	sla h		;4e13
	sla h		;4e15
	ld l,0c0h		;4e17
	call L_4F24		;4e19
	pop af			;4e1c
	ret			;4e1d
L_4E1E:
	xor a			;4e1e
	ld (0cc86h),a		;4e1f
L_4E22:
	call L_5173		;4e22
	ld a,(0cc86h)		;4e25
	and 003h		;4e28
	rrca			;4e2a
	rrca			;4e2b
	rrca			;4e2c
	or 01fh		;4e2d
	ld d,a			;4e2f
	ld a,002h		;4e30
	call L_4E7C		;4e32
	ret			;4e35
L_4E36:
	ld a,(0cc86h)		;4e36
	xor 001h		;4e39
	ld (0cc86h),a		;4e3b
	ret			;4e3e
L_4E3F:
	ld de,(0cc84h)		;4e3f
L_4E43:
	inc d			;4e43
	dec d			;4e44
	ld a,001h		;4e45
	jr z,L_4E4A		;4e47
	xor a			;4e49
L_4E4A:
	out (c),d		;4e4a
	out (c),a		;4e4c
	xor a			;4e4e
	out (c),e		;4e4f
	out (c),a		;4e51
	ret			;4e53
L_4E54:
	push hl			;4e54
	ld hl,01010h		;4e55
	jr L_4E5E		;4e58
L_4E5A:
	push hl			;4e5a
	ld hl,00808h		;4e5b
L_4E5E:
	ld (0cc84h),hl		;4e5e
	pop hl			;4e61
	ret			;4e62
L_4E63:
	di			;4e63
	ld a,(00007h)		;4e64
	ld c,a			;4e67
	inc c			;4e68
	out (c),l		;4e69
	ld a,090h		;4e6b
	out (c),a		;4e6d
	inc c			;4e6f
	ld a,e			;4e70
	rlca			;4e71
	rlca			;4e72
	rlca			;4e73
	rlca			;4e74
	or d			;4e75
	out (c),a		;4e76
	out (c),h		;4e78
	ei			;4e7a
	ret			;4e7b
L_4E7C:
	call L_5173		;4e7c
	di			;4e7f
	push af			;4e80
	push bc			;4e81
	push de			;4e82
	ld e,a			;4e83
	ld a,(00007h)		;4e84
	ld c,a			;4e87
	inc c			;4e88
	out (c),d		;4e89
	ld a,e			;4e8b
	or 080h		;4e8c
	out (c),a		;4e8e
	pop de			;4e90
	pop bc			;4e91
	pop af			;4e92
	ei			;4e93
	ret			;4e94
L_4E95:
	ld a,080h		;4e95
	jr L_4EA2		;4e97
L_4E99:
	ld a,0c0h		;4e99
	push hl			;4e9b
	ld h,000h		;4e9c
	ld (0cc87h),hl		;4e9e
	pop hl			;4ea1
L_4EA2:
	ld (0cc8bh),a		;4ea2
	di			;4ea5
	ld a,024h		;4ea6
	call L_5135		;4ea8
	xor a			;4eab
	out (c),h		;4eac
	out (c),a		;4eae
	ld hl,(0cc87h)		;4eb0
	out (c),l		;4eb3
	out (c),h		;4eb5
	call L_4E43		;4eb7
	out (c),b		;4eba
	ld a,000h		;4ebc
	out (c),a		;4ebe
	ld a,(0cc8bh)		;4ec0
	out (c),a		;4ec3
	call L_512A		;4ec5
	ei			;4ec8
	ret			;4ec9
L_4ECA:
	di			;4eca
	ld a,022h		;4ecb
	call L_5135		;4ecd
	xor a			;4ed0
	out (c),l		;4ed1
	out (c),h		;4ed3
	out (c),a		;4ed5
	out (c),a		;4ed7
	out (c),e		;4ed9
	out (c),d		;4edb
	out (c),a		;4edd
	out (c),a		;4edf
	out (c),b		;4ee1
	out (c),a		;4ee3
	out (c),a		;4ee5
	ld a,000h		;4ee7
	out (c),a		;4ee9
	ld a,0e0h		;4eeb
	out (c),a		;4eed
	call L_512A		;4eef
	ei			;4ef2
	ret			;4ef3
L_4EF4:
	xor a			;4ef4
	ld (0cc8ch),a		;4ef5
	ld a,0d0h		;4ef8
	ld (0cc8bh),a		;4efa
	jr L_4F3C		;4efd
L_4EFF:
	ld a,004h		;4eff
	ld (0cc8ch),a		;4f01
	ld a,090h		;4f04
	jr L_4F2A		;4f06
L_4F08:
	xor a			;4f08
	ld (0cc8ch),a		;4f09
	ld a,098h		;4f0c
	jr L_4F2A		;4f0e
L_4F10:
	xor a			;4f10
	ld (0cc8ch),a		;4f11
	ld a,0d0h		;4f14
	ld (0cc8bh),a		;4f16
	jr L_4F34		;4f19
L_4F1B:
	ld a,004h		;4f1b
	ld (0cc8ch),a		;4f1d
	ld a,0d0h		;4f20
	jr L_4F2A		;4f22
L_4F24:
	xor a			;4f24
	ld (0cc8ch),a		;4f25
	ld a,0d0h		;4f28
L_4F2A:
	ld (0cc8bh),a		;4f2a
	push hl			;4f2d
	ld h,000h		;4f2e
	ld (0cc87h),hl		;4f30
	pop hl			;4f33
L_4F34:
	push de			;4f34
	ld d,000h		;4f35
	ld (0cc89h),de		;4f37
	pop de			;4f3b
L_4F3C:
	di			;4f3c
	push bc			;4f3d
	push de			;4f3e
	push hl			;4f3f
	ld a,020h		;4f40
	call L_5135		;4f42
	xor a			;4f45
	out (c),h		;4f46
	out (c),a		;4f48
	ld hl,(0cc87h)		;4f4a
	out (c),l		;4f4d
	out (c),h		;4f4f
	out (c),d		;4f51
	out (c),a		;4f53
	ld hl,(0cc89h)		;4f55
	out (c),l		;4f58
	out (c),h		;4f5a
	call L_4E3F		;4f5c
	out (c),a		;4f5f
	ld a,(0cc8ch)		;4f61
	out (c),a		;4f64
	ld a,(0cc8bh)		;4f66
	out (c),a		;4f69
	call L_512A		;4f6b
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
	call L_5135		;4f78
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
	call L_4E3F		;4f8f
	out (c),a		;4f92
	ld a,000h		;4f94
	out (c),a		;4f96
	ld a,0d0h		;4f98
	out (c),a		;4f9a
	call L_512A		;4f9c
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
	call L_5135		;4fb3
	xor a			;4fb6
	out (c),d		;4fb7
	out (c),a		;4fb9
	ld de,(0cc87h)		;4fbb
	out (c),e		;4fbf
	out (c),d		;4fc1
	call L_4E3F		;4fc3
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
	call L_512A		;4fde
	pop de			;4fe1
	ei			;4fe2
	ret			;4fe3
L_4FE4:
	call L_5173		;4fe4
	ld a,0f0h		;4fe7
	ld (0cc8bh),a		;4fe9
	push de			;4fec
	call L_505B		;4fed
	outi		;4ff0
	call L_5078		;4ff2
	otir		;4ff5
	pop de			;4ff7
	ei			;4ff8
	ret			;4ff9
L_4FFA:
	call L_5173		;4ffa
	ld a,0f0h		;4ffd
	ld (0cc8bh),a		;4fff
	push de			;5002
	call L_505B		;5003
	ld a,(0cc90h)		;5006
	ld d,a			;5009
	ld a,(hl)			;500a
	inc hl			;500b
	and d			;500c
	out (c),a		;500d
	dec b			;500f
	call L_5078		;5010
L_5013:
	ld a,(hl)			;5013
	inc hl			;5014
	and d			;5015
	out (c),a		;5016
	djnz L_5013		;5018
	pop de			;501a
	ei			;501b
	ret			;501c
L_501D:
	call L_5173		;501d
	ld a,0b8h		;5020
	ld (0cc8bh),a		;5022
	push de			;5025
	call L_505B		;5026
	ld a,(0cc90h)		;5029
	ld d,a			;502c
	sla b		;502d
	call L_5046		;502f
	call L_5078		;5032
	ld e,001h		;5035
L_5037:
	call L_5052		;5037
	jr z,L_5043		;503a
	call L_5046		;503c
	jr z,L_5043		;503f
	jr L_5037		;5041
L_5043:
	pop de			;5043
	ei			;5044
	ret			;5045
L_5046:
	ld a,(hl)			;5046
	rrca			;5047
	rrca			;5048
	rrca			;5049
	rrca			;504a
	and 00fh		;504b
	and d			;504d
	out (c),a		;504e
	dec b			;5050
	ret			;5051
L_5052:
	ld a,(hl)			;5052
	and 00fh		;5053
	and d			;5055
	out (c),a		;5056
	inc hl			;5058
	dec b			;5059
	ret			;505a
L_505B:
	di			;505b
	ld a,(00007h)		;505c
	ld c,a			;505f
	inc c			;5060
	ld a,024h		;5061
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
	call L_4E3F		;5074
	ret			;5077
L_5078:
	ld a,000h		;5078
	out (c),a		;507a
	ld a,(0cc8bh)		;507c
	out (c),a		;507f
	dec c			;5081
	dec c			;5082
	ld a,0ach		;5083
	out (c),a		;5085
	ld a,091h		;5087
	out (c),a		;5089
	inc c			;508b
	inc c			;508c
	ret			;508d
L_508E:
	di			;508e
	push bc			;508f
	push de			;5090
	call L_50F6		;5091
	otir		;5094
	jr L_50A0		;5096
L_5098:
	di			;5098
	push bc			;5099
	push de			;509a
	call L_50E6		;509b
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
L_50AA:
	di			;50aa
	push bc			;50ab
	push de			;50ac
	push bc			;50ad
	call L_50E6		;50ae
	pop de			;50b1
	jr L_50BC		;50b2
L_50B4:
	di			;50b4
	push bc			;50b5
	push de			;50b6
	push bc			;50b7
	call L_50F6		;50b8
	pop de			;50bb
L_50BC:
	ld a,e			;50bc
	or a			;50bd
	jr z,L_50C3		;50be
	ld b,e			;50c0
	otir		;50c1
L_50C3:
	ld a,d			;50c3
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
L_50D4:
	di			;50d4
	push af			;50d5
	call L_50F6		;50d6
	pop af			;50d9
L_50DA:
	out (c),a		;50da
	djnz L_50DA		;50dc
	ret			;50de
L_50DF:
	di			;50df
	call L_5111		;50e0
	inir		;50e3
	ret			;50e5
L_50E6:
	ld a,(00007h)		;50e6
	ld c,a			;50e9
	inc c			;50ea
	ld a,d			;50eb
	rlca			;50ec
	rlca			;50ed
	and 003h		;50ee
	or 004h		;50f0
	out (c),a		;50f2
	jr L_5102		;50f4
L_50F6:
	ld a,(00007h)		;50f6
	ld c,a			;50f9
	inc c			;50fa
	ld a,d			;50fb
	rlca			;50fc
	rlca			;50fd
	and 003h		;50fe
	out (c),a		;5100
L_5102:
	ld a,08eh		;5102
	out (c),a		;5104
	ld a,d			;5106
	and 03fh		;5107
	or 040h		;5109
	out (c),e		;510b
	out (c),a		;510d
	dec c			;510f
	ret			;5110
L_5111:
	ld a,(00007h)		;5111
	ld c,a			;5114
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
L_512A:
	dec c			;512a
	dec c			;512b
	ld a,000h		;512c
	out (c),a		;512e
	ld a,08fh		;5130
	out (c),a		;5132
	ret			;5134
L_5135:
	push af			;5135
	call L_5143		;5136
	pop af			;5139
	out (c),a		;513a
	ld a,091h		;513c
	out (c),a		;513e
	inc c			;5140
	inc c			;5141
	ret			;5142
L_5143:
	call L_514D		;5143
L_5146:
	in a,(c)		;5146
	and 001h		;5148
	jr nz,L_5146		;514a
	ret			;514c
L_514D:
	ld a,(00007h)		;514d
	ld c,a			;5150
	inc c			;5151
	ld a,002h		;5152
	out (c),a		;5154
	ld a,08fh		;5156
	out (c),a		;5158
	ret			;515a
L_515B:
	call L_514D		;515b
	in a,(c)		;515e
	and 001h		;5160
	ret			;5162
L_5163:
	ld a,(00007h)		;5163
	ld c,a			;5166
	inc c			;5167
	ld a,000h		;5168
	out (c),a		;516a
	ld a,08fh		;516c
	out (c),a		;516e
	in a,(c)		;5170
	ret			;5172
L_5173:
	push af			;5173
	push bc			;5174
L_5175:
	di			;5175
	call L_515B		;5176
	inc c			;5179
	inc c			;517a
	ld b,a			;517b
	call L_512A		;517c
	ei			;517f
	bit 0,b		;5180
	jr nz,L_5175		;5182
	pop bc			;5184
	pop af			;5185
	ret			;5186
L_5187:
	ld a,005h		;5187
	call L_453C		;5189
	xor a			;518c
	ld (0cce2h),a		;518d
	ld (0cce4h),a		;5190
	ld (0cce5h),a		;5193
	ld (0cce8h),a		;5196
	ld (0cce9h),a		;5199
	ld a,0ffh		;519c
	ld (0cce3h),a		;519e
	ld (0cce7h),a		;51a1
	ld a,003h		;51a4
	ld (0cce6h),a		;51a6
	ld (0ccc2h),de		;51a9
	ld a,c			;51ad
	rlca			;51ae
	rlca			;51af
	rlca			;51b0
	rlca			;51b1
	or c			;51b2
	ld (0cc90h),a		;51b3
	ld de,(0ccc2h)		;51b6
	inc e			;51ba
	inc e			;51bb
	ld (0ccc6h),de		;51bc
	ld de,(0ccc2h)		;51c0
	call L_422A		;51c4
	ld (0cd6ah),hl		;51c7
	ld (0cd6ch),de		;51ca
	ret			;51ce
L_51CF:
	ld c,00fh		;51cf
L_51D1:
	push hl			;51d1
	push bc			;51d2
	push de			;51d3
	ld b,l			;51d4
	call L_6358		;51d5
	pop de			;51d8
	pop bc			;51d9
	call L_51E6		;51da
	pop hl			;51dd
	inc l			;51de
	ret			;51df
L_51E0:
	ld a,001h		;51e0
	jr $+5		;51e2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51e4..0x51e6  (2 bytes)
DATA_51E4:
	defb 00eh,00fh	; 51e4

; ======================================================================
; CODIGO 0x51e6..0x584c  (1638 bytes)
; ======================================================================


L_51E6:
	xor a			;51e6
L_51E7:
	ld (0cceah),a		;51e7
	call L_5187		;51ea
L_51ED:
	call L_52D0		;51ed
	jr c,L_5208		;51f0
	call L_521F		;51f2
	jr z,L_51FE		;51f5
	call L_520D		;51f7
	jr c,L_5208		;51fa
	jr L_51ED		;51fc
L_51FE:
	inc hl			;51fe
	ld a,(0cceah)		;51ff
	or a			;5202
	call z,L_45D4		;5203
	or a			;5206
	ret			;5207
L_5208:
	call L_45D4		;5208
	scf			;520b
	ret			;520c
L_520D:
	ld a,b			;520d
	or a			;520e
	ret z			;520f
	ld a,(0cce8h)		;5210
	or a			;5213
	jr nz,L_521B		;5214
	call L_44C2		;5216
	or a			;5219
	ret			;521a
L_521B:
	call L_44C8		;521b
	ret			;521e
L_521F:
	ld hl,(0cd6ah)		;521f
	ld de,(0cd6ch)		;5222
L_5226:
	ld a,(hl)			;5226
	or a			;5227
	ld b,000h		;5228
	jr z,L_529B		;522a
	inc hl			;522c
	cp 0ffh		;522d
	jp z,L_52FE		;522f
	cp 0fch		;5232
	jp z,L_52F2		;5234
	dec hl			;5237
	ld a,(0cce2h)		;5238
	or a			;523b
	jr nz,L_5292		;523c
	ld a,(hl)			;523e
	inc hl			;523f
	cp 0feh		;5240
	jp z,L_53AC		;5242
	cp 0fdh		;5245
	jp z,L_53C7		;5247
	cp 0fbh		;524a
	jp z,L_5304		;524c
	cp 0fah		;524f
	jp z,L_5318		;5251
	cp 0f8h		;5254
	jp z,L_5348		;5256
	cp 0f7h		;5259
	jp z,L_534D		;525b
	cp 0f6h		;525e
	jp z,L_5352		;5260
	cp 0f5h		;5263
	jp z,L_5367		;5265
	cp 0f3h		;5268
	jp z,L_5380		;526a
	cp 0f2h		;526d
	jp z,L_5385		;526f
	cp 0f1h		;5272
	jp z,L_538D		;5274
	cp 0f0h		;5277
	jp z,L_5392		;5279
	cp 0eeh		;527c
	jp z,L_5397		;527e
	cp 0edh		;5281
	jp z,L_5315		;5283
	cp 00dh		;5286
	jp z,L_52DC		;5288
	cp 0f4h		;528b
	ld b,028h		;528d
	jr z,L_529B		;528f
	dec hl			;5291
L_5292:
	call L_53F2		;5292
	call L_52B2		;5295
	call L_52C4		;5298
L_529B:
	ld a,(0cce9h)		;529b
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
L_52B2:
	ld a,(0cce7h)		;52b2
	or a			;52b5
	ret z			;52b6
	ld a,(0cce3h)		;52b7
	or a			;52ba
	ret z			;52bb
	push de			;52bc
	ld a,001h		;52bd
	call L_49BA		;52bf
	pop de			;52c2
	ret			;52c3
L_52C4:
	ld b,000h		;52c4
	ld a,(0cce3h)		;52c6
	or a			;52c9
	ret z			;52ca
	ld a,(0cce6h)		;52cb
	ld b,a			;52ce
	ret			;52cf
L_52D0:
	ld a,(0cce8h)		;52d0
	or a			;52d3
	ret z			;52d4
	call L_79E3		;52d5
	or a			;52d8
	ret z			;52d9
	scf			;52da
	ret			;52db
L_52DC:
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
L_52F2:
	ld a,(hl)			;52f2
	inc hl			;52f3
	dec a			;52f4
	ld (0cce9h),a		;52f5
	ld (0cd6ah),hl		;52f8
	jp L_5226		;52fb
L_52FE:
	ld bc,0cce2h		;52fe
	jp L_53A2		;5301
L_5304:
	push hl			;5304
	ld hl,(0ccc2h)		;5305
	ld (0ccc8h),hl		;5308
	ld hl,(0ccc4h)		;530b
	ld (0cccah),hl		;530e
	pop hl			;5311
	jp L_5226		;5312
L_5315:
	call L_536D		;5315
L_5318:
	push de			;5318
	push hl			;5319
	call L_5325		;531a
	call L_5325		;531d
	pop hl			;5320
	pop de			;5321
	jp L_5226		;5322
L_5325:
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
	call L_44B4		;533b
	call L_4F24		;533e
	call L_5173		;5341
	call L_44B4		;5344
	ret			;5347
L_5348:
	ld bc,0cce3h		;5348
	jr L_53A2		;534b
L_534D:
	ld bc,0cce4h		;534d
	jr L_53A2		;5350
L_5352:
	push hl			;5352
	ld (0cccch),de		;5353
	ld hl,(0ccc6h)		;5357
	ld (0ccceh),hl		;535a
	ld hl,(0ccc2h)		;535d
	ld (0ccd0h),hl		;5360
	pop hl			;5363
	jp L_5226		;5364
L_5367:
	call L_536D		;5367
	jp L_5226		;536a
L_536D:
	push hl			;536d
	ld de,(0cccch)		;536e
	ld hl,(0ccceh)		;5372
	ld (0ccc6h),hl		;5375
	ld hl,(0ccd0h)		;5378
	ld (0ccc2h),hl		;537b
	pop hl			;537e
	ret			;537f
L_5380:
	ld bc,0cce5h		;5380
	jr L_53A2		;5383
L_5385:
	ld a,(hl)			;5385
	inc hl			;5386
	ld (0cce6h),a		;5387
	jp L_5226		;538a
L_538D:
	ld bc,0cce7h		;538d
	jr L_53A2		;5390
L_5392:
	ld bc,0cce8h		;5392
	jr L_53A2		;5395
L_5397:
	ld bc,0cce7h		;5397
	call L_53A8		;539a
	ld bc,0cce3h		;539d
	jr L_53A2		;53a0
L_53A2:
	call L_53A8		;53a2
	jp L_5226		;53a5
L_53A8:
	ld a,(bc)			;53a8
	cpl			;53a9
	ld (bc),a			;53aa
	ret			;53ab
L_53AC:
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
L_53C7:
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
	call L_54DE		;53e4
	pop hl			;53e7
	pop de			;53e8
	jp L_5226		;53e9
L_53EC:
	ld a,(hl)			;53ec
	inc hl			;53ed
	rlca			;53ee
	rlca			;53ef
	rlca			;53f0
	ret			;53f1
L_53F2:
	ld a,(0cce2h)		;53f2
	or a			;53f5
	jp z,L_5416		;53f6
	ld a,(hl)			;53f9
	push hl			;53fa
	add a,080h		;53fb
	call L_54A7		;53fd
	call L_4E5A		;5400
	push de			;5403
	ld b,020h		;5404
	call L_4FFA		;5406
	pop de			;5409
	call L_548F		;540a
	jr nz,L_5413		;540d
	ld a,e			;540f
	add a,008h		;5410
	ld e,a			;5412
L_5413:
	pop hl			;5413
	inc hl			;5414
	ret			;5415
L_5416:
	ld a,(0cce5h)		;5416
	or a			;5419
	jr nz,L_543F		;541a
	ld a,(hl)			;541c
L_541D:
	push hl			;541d
	call L_54A3		;541e
	call L_4E5A		;5421
	push de			;5424
	call L_5494		;5425
	ld b,020h		;5428
	call L_501D		;542a
	ld a,d			;542d
	pop de			;542e
	ld d,a			;542f
	call L_548F		;5430
	pop hl			;5433
	inc hl			;5434
	ld a,(hl)			;5435
	cp 0deh		;5436
	jr c,L_543E		;5438
	cp 0e0h		;543a
	jr c,L_541D		;543c
L_543E:
	ret			;543e
L_543F:
	ld a,(hl)			;543f
	push de			;5440
	push de			;5441
	push af			;5442
	push hl			;5443
	ld hl,0e0c0h		;5444
	ld de,01010h		;5447
	ld b,000h		;544a
	call L_4E99		;544c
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
	call L_4F08		;5483
	pop de			;5486
	ld hl,(0ccech)		;5487
	ld a,(hl)			;548a
	call L_548F		;548b
	ret			;548e
L_548F:
	ld a,d			;548f
	add a,008h		;5490
	ld d,a			;5492
	ret			;5493
L_5494:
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
L_54A3:
	call L_54B5		;54a3
	ret c			;54a6
L_54A7:
	ld l,a			;54a7
	ld h,000h		;54a8
	add hl,hl			;54aa
	add hl,hl			;54ab
	add hl,hl			;54ac
	add hl,hl			;54ad
	add hl,hl			;54ae
	ld bc,0a000h		;54af
	add hl,bc			;54b2
	or a			;54b3
	ret			;54b4
L_54B5:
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
L_54DE:
	ld de,(0ccc2h)		;54de
	dec d			;54e2
	dec e			;54e3
	dec e			;54e4
	ld bc,(0ccc4h)		;54e5
	sla c		;54e9
	inc c			;54eb
	call L_5566		;54ec
	ld a,001h		;54ef
	ld (0ccc1h),a		;54f1
	ret			;54f4
L_54F5:
	push af			;54f5
	ld a,(0ccc1h)		;54f6
	or a			;54f9
	call nz,L_56CF		;54fa
	xor a			;54fd
	ld (0ccc1h),a		;54fe
	call L_45D4		;5501
	pop af			;5504
	ret			;5505
L_5506:
	call L_550F		;5506
	ld b,011h		;5509
	call L_4E99		;550b
	ret			;550e
L_550F:
	ld hl,(0ccc2h)		;550f
	dec l			;5512
	call L_4237		;5513
	ld de,(0ccc4h)		;5516
	sla e		;551a
	inc e			;551c
	call L_422A		;551d
	ret			;5520
L_5521:
	push iy		;5521
	push bc			;5523
	push de			;5524
	push hl			;5525
	call L_550F		;5526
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
	call L_4C5A		;555d
	pop hl			;5560
	pop de			;5561
	pop bc			;5562
	pop iy		;5563
	ret			;5565
L_5566:
	push bc			;5566
	push de			;5567
	push hl			;5568
	call L_5521		;5569
	call L_4E5A		;556c
	call L_422A		;556f
	ld h,000h		;5572
	call L_558B		;5574
L_5577:
	ld h,018h		;5577
	call L_558B		;5579
	dec c			;557c
	jr nz,L_5577		;557d
	ld h,030h		;557f
	call L_558B		;5581
	call L_5173		;5584
	pop hl			;5587
	pop de			;5588
	pop bc			;5589
	ret			;558a
L_558B:
	push bc			;558b
	push de			;558c
	ld l,0c8h		;558d
	call L_55A9		;558f
	ld a,h			;5592
	add a,008h		;5593
	ld h,a			;5595
L_5596:
	call L_55A9		;5596
	djnz L_5596		;5599
	ld a,h			;559b
	add a,008h		;559c
	ld h,a			;559e
	call L_55A9		;559f
	pop de			;55a2
	pop bc			;55a3
	ld a,e			;55a4
	add a,008h		;55a5
	ld e,a			;55a7
	ret			;55a8
L_55A9:
	push bc			;55a9
	push de			;55aa
	call L_4F08		;55ab
	pop de			;55ae
	pop bc			;55af
	ld a,d			;55b0
	add a,008h		;55b1
	ld d,a			;55b3
	ret			;55b4
L_55B5:
	call L_45D4		;55b5
	call 0ab21h		;55b8
	call L_5627		;55bb
	ld hl,(0cc8eh)		;55be
	ld (0ccefh),hl		;55c1
L_55C4:
	call L_45D4		;55c4
	call L_5730		;55c7
	xor a			;55ca
	ld (0cd07h),a		;55cb
	ld (0cd03h),a		;55ce
	ld a,(0cc9fh)		;55d1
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
	call nz,L_5934		;55e4
	call L_5908		;55e7
	jr L_55EF		;55ea
L_55EC:
	call L_591B		;55ec
L_55EF:
	jr L_55F4		;55ef
L_55F1:
	call L_5730		;55f1
L_55F4:
	call L_45D4		;55f4
	call L_7351		;55f7
	call L_7554		;55fa
	call 0832ch		;55fd
	call L_4C80		;5600
	call L_5688		;5603
	call L_5A2D		;5606
	call L_5891		;5609
	call L_5874		;560c
	call L_45D4		;560f
	call L_6C57		;5612
	call L_58FA		;5615
	call L_4C5A		;5618
	xor a			;561b
	ld (0cceeh),a		;561c
	xor a			;561f
	ld (0cd09h),a		;5620
	call L_45D4		;5623
	ret			;5626
L_5627:
	call L_45D4		;5627
	ld hl,(0cc8eh)		;562a
	ld de,(0cca1h)		;562d
	ld a,(0cca2h)		;5631
	or a			;5634
	jr z,L_5646		;5635
	cp 0f0h		;5637
	jr z,L_564F		;5639
	ld a,(0cca1h)		;563b
	or a			;563e
	jr z,L_5658		;563f
	cp 070h		;5641
	jr z,L_5661		;5643
	ret			;5645
L_5646:
	ld b,001h		;5646
	call L_567C		;5648
	ld d,0f0h		;564b
	jr L_5668		;564d
L_564F:
	ld b,001h		;564f
	call L_5670		;5651
	ld d,000h		;5654
	jr L_5668		;5656
L_5658:
	ld b,00ah		;5658
	call L_567C		;565a
	ld e,070h		;565d
	jr L_5668		;565f
L_5661:
	ld b,00ah		;5661
	call L_5670		;5663
	ld e,000h		;5666
L_5668:
	ld (0cc8eh),hl		;5668
	ld (0cca1h),de		;566b
	ret			;566f
L_5670:
	inc hl			;5670
	ld a,(hl)			;5671
	cp 0f0h		;5672
	jr c,L_5670		;5674
	inc a			;5676
	jr z,L_5670		;5677
	djnz L_5670		;5679
	ret			;567b
L_567C:
	dec hl			;567c
	ld a,(hl)			;567d
	cp 0f0h		;567e
	jr c,L_567C		;5680
	inc a			;5682
	jr z,L_567C		;5683
	djnz L_567C		;5685
	ret			;5687
L_5688:
	ld a,(0cc9eh)		;5688
	ld c,a			;568b
	ld a,(0cc9fh)		;568c
	ld b,a			;568f
	push bc			;5690
	ld a,(0cd05h)		;5691
	ld (0cc9eh),a		;5694
	ld a,(0cd06h)		;5697
	ld (0cc9fh),a		;569a
	call L_56AF		;569d
	pop bc			;56a0
	call L_4C80		;56a1
	ld a,(0cc9fh)		;56a4
	cp b			;56a7
	call nz,L_56BE		;56a8
	call L_56D3		;56ab
	ret			;56ae
L_56AF:
	ld a,(0cc9eh)		;56af
	and 002h		;56b2
	ld a,002h		;56b4
	jr z,L_56BA		;56b6
	ld a,003h		;56b8
L_56BA:
	call L_453C		;56ba
	ret			;56bd
L_56BE:
	ld e,090h		;56be
	jr L_56C4		;56c0
L_56C2:
	ld e,0bfh		;56c2
L_56C4:
	ld hl,00000h		;56c4
	ld d,000h		;56c7
	ld b,011h		;56c9
	call L_4E99		;56cb
	ret			;56ce
L_56CF:
	ld a,001h		;56cf
	jr L_56D4		;56d1
L_56D3:
	xor a			;56d3
L_56D4:
	ld (0cd3bh),a		;56d4
	call L_4E54		;56d7
	call L_56AF		;56da
	ld hl,0ce00h		;56dd
	ld e,000h		;56e0
L_56E2:
	ld d,000h		;56e2
L_56E4:
	ld a,(0cd3bh)		;56e4
	or a			;56e7
	jr z,L_56F5		;56e8
	push hl			;56ea
	ld bc,00090h		;56eb
	add hl,bc			;56ee
	ld a,(hl)			;56ef
	pop hl			;56f0
	and 002h		;56f1
	jr nz,L_56F9		;56f3
L_56F5:
	ld a,(hl)			;56f5
	call L_5709		;56f6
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
L_5709:
	push de			;5709
	push hl			;570a
	push de			;570b
	call L_4E54		;570c
	ld l,a			;570f
	ld h,000h		;5710
	add hl,hl			;5712
	add hl,hl			;5713
	add hl,hl			;5714
	add hl,hl			;5715
	add hl,hl			;5716
	add hl,hl			;5717
	add hl,hl			;5718
	ld de,08000h		;5719
	ld a,(0cc9eh)		;571c
	and 001h		;571f
	jr z,L_5726		;5721
	ld de,0a000h		;5723
L_5726:
	add hl,de			;5726
	pop de			;5727
	ld b,080h		;5728
	call L_4FE4		;572a
	pop hl			;572d
	pop de			;572e
	ret			;572f
L_5730:
	call L_45D4		;5730
	ld hl,(0cc8eh)		;5733
	ld a,(hl)			;5736
	and 00fh		;5737
	ld d,a			;5739
	inc hl			;573a
	ld e,(hl)			;573b
	ld (0cd51h),de		;573c
	ld hl,08004h		;5740
	ld c,006h		;5743
	cp 002h		;5745
	jr c,L_5750		;5747
	dec d			;5749
	dec d			;574a
	ld hl,0b604h		;574b
	ld c,007h		;574e
L_5750:
	ld a,c			;5750
	call L_453C		;5751
	call L_5792		;5754
	call L_579F		;5757
	call L_5761		;575a
	call L_45D4		;575d
	ret			;5760
L_5761:
	ld a,007h		;5761
	call L_453C		;5763
	ld ix,0ce00h		;5766
	ld iy,0ce90h		;576a
	ld a,(0cd05h)		;576e
	ld l,a			;5771
	ld h,000h		;5772
	add hl,hl			;5774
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
L_5792:
	ld bc,04000h		;5792
L_5795:
	ld a,d			;5795
	or e			;5796
	ret z			;5797
	ld a,0ffh		;5798
	cpir		;579a
	dec de			;579c
	jr L_5795		;579d
L_579F:
	ld de,0ce00h		;579f
	ld a,(hl)			;57a2
	cp 0feh		;57a3
	jp z,L_5831		;57a5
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
	ld a,(hl)			;57b8
	cp 0ffh		;57b9
	ret z			;57bb
	and 0c0h		;57bc
	jr nz,L_57C4		;57be
	ldi		;57c0
	jr L_57B8		;57c2
L_57C4:
	cp 040h		;57c4
	jr z,L_57D3		;57c6
	cp 080h		;57c8
	jr z,L_57FD		;57ca
	cp 0c0h		;57cc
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
	bit 7,(hl)		;57de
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
	call L_5826		;5810
	jr z,L_57D1		;5813
	call L_5826		;5815
	jr z,L_57D1		;5818
	call L_5826		;581a
	jr z,L_57D1		;581d
	call L_5826		;581f
	jr z,L_57D1		;5822
	jr L_580E		;5824
L_5826:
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
L_5831:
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
L_5840:
	ld hl,0584ch		;5840
	ld de,0d032h		;5843
	ld bc,0001eh		;5846
	ldir		;5849
	ret			;584b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x584c..0x5861  (21 bytes)
DATA_584C:
	defb 006h,001h,002h,003h,005h,004h,007h,008h,009h,00fh,00ah,00bh,00ch,00dh,010h,011h	; 584c  ................
	defb 016h,017h,000h,023h,022h	; 585c

; ======================================================================
; CODIGO 0x5861..0x5a09  (424 bytes)
; ======================================================================


L_5861:
	ld hl,0d258h		;5861
	ld b,003h		;5864
	xor a			;5866
	call L_4462		;5867
	ret			;586a
L_586B:
	ld de,0d258h		;586b
	ld bc,00003h		;586e
	ldir		;5871
	ret			;5873
L_5874:
	ld hl,0d258h		;5874
L_5877:
	ld de,0d020h		;5877
	ld b,006h		;587a
	ld c,000h		;587c
L_587E:
	call L_58E6		;587e
	ld (de),a			;5881
	inc de			;5882
	djnz L_587E		;5883
	ret			;5885
L_5886:
	call L_5891		;5886
	xor a			;5889
	ld (0cd04h),a		;588a
	call L_598E		;588d
	ret			;5890
L_5891:
	ld a,007h		;5891
	call L_453C		;5893
	ld hl,0d002h		;5896
	xor a			;5899
	ld b,006h		;589a
	call L_4462		;589c
	ld hl,05a09h		;589f
	ld a,(0cc9fh)		;58a2
	cp 014h		;58a5
	jr nz,L_58AC		;58a7
	ld hl,05a1bh		;58a9
L_58AC:
	ld de,0d020h		;58ac
	ld bc,00012h		;58af
	ldir		;58b2
	ld a,(0cc9fh)		;58b4
	ld l,a			;58b7
	ld h,000h		;58b8
	ld de,0d032h		;58ba
	add hl,de			;58bd
	ld l,(hl)			;58be
	ld h,000h		;58bf
	dec l			;58c1
	add hl,hl			;58c2
	add hl,hl			;58c3
	ld d,h			;58c4
	ld e,l			;58c5
	add hl,hl			;58c6
	add hl,de			;58c7
	ld de,0a400h		;58c8
	add hl,de			;58cb
	ld b,003h		;58cc
	ld c,000h		;58ce
	ld de,0d008h		;58d0
L_58D3:
	push bc			;58d3
	push de			;58d4
	ld b,008h		;58d5
L_58D7:
	call L_58E6		;58d7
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
L_58E6:
	ld a,(hl)			;58e6
	bit 0,c		;58e7
	jr nz,L_58F4		;58e9
	rrca			;58eb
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
L_58FA:
	ld a,(0cd03h)		;58fa
	or a			;58fd
	ret nz			;58fe
	ld a,000h		;58ff
	ld (0cd04h),a		;5901
	call L_598E		;5904
	ret			;5907
L_5908:
	ld a,001h		;5908
	ld (0cd07h),a		;590a
	ld (0cd03h),a		;590d
	ld a,007h		;5910
	ld (0cd04h),a		;5912
	ld a,0ffh		;5915
	ld (0cd08h),a		;5917
	ret			;591a
L_591B:
	ld hl,00000h		;591b
	ld de,00000h		;591e
L_5921:
	call L_4E63		;5921
	inc l			;5924
	ld a,l			;5925
	cp 010h		;5926
	jr c,L_5921		;5928
	ld a,007h		;592a
	ld (0cd04h),a		;592c
	ret			;592f
L_5930:
	xor a			;5930
	ld (0cd04h),a		;5931
L_5934:
	ld a,(0cd04h)		;5934
	and 007h		;5937
	ld (0cd04h),a		;5939
L_593C:
	call L_44B4		;593c
	call L_598E		;593f
	call L_44B4		;5942
	ld hl,0cd04h		;5945
	inc (hl)			;5948
	ld a,(hl)			;5949
	cp 008h		;594a
	jr c,L_593C		;594c
	ret			;594e
L_594F:
	ld a,007h		;594f
	ld (0cd04h),a		;5951
L_5954:
	call L_44B4		;5954
	call L_598E		;5957
	call L_44B4		;595a
	ld hl,0cd04h		;595d
	dec (hl)			;5960
	jp p,L_5954		;5961
	ret			;5964
L_5965:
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
L_598A:
	ld b,00ch		;598a
	jr L_5990		;598c
L_598E:
	ld b,010h		;598e
L_5990:
	ld a,(0cd04h)		;5990
	ld c,a			;5993
	ld iy,0d002h		;5994
	ld l,000h		;5998
L_599A:
	call L_59BD		;599a
	djnz L_599A		;599d
	ret			;599f
L_59A0:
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
	call L_59BD		;59b7
	djnz L_59A8		;59ba
	ret			;59bc
L_59BD:
	call L_59D0		;59bd
	ld d,a			;59c0
	call L_59D0		;59c1
	ld e,a			;59c4
	call L_59D0		;59c5
	ld h,a			;59c8
	push bc			;59c9
	call L_4E63		;59ca
	pop bc			;59cd
	inc l			;59ce
	ret			;59cf
L_59D0:
	ld a,(iy+000h)		;59d0
	inc iy		;59d3
	sub c			;59d5
	ret nc			;59d6
	xor a			;59d7
	ret			;59d8
L_59D9:
	ld iy,0d01dh		;59d9
	ld l,009h		;59dd
	ld c,000h		;59df
	call L_59BD		;59e1
	ret			;59e4
L_59E5:
	ld a,007h		;59e5
	ld (0cd04h),a		;59e7
L_59EA:
	ld iy,0d02ch		;59ea
	ld l,00eh		;59ee
	ld a,(0cd04h)		;59f0
	ld c,a			;59f3
	call L_59BD		;59f4
	ret			;59f7
L_59F8:
	call L_44B4		;59f8
	call L_59EA		;59fb
	call L_44B4		;59fe
	ld hl,0cd04h		;5a01
	dec (hl)			;5a04
	jp p,L_59F8		;5a05
	ret			;5a08

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5a09..0x5a2d  (36 bytes)
DATA_5A09:
	defb 000h,000h,000h,000h,000h,000h,001h,004h,004h,003h,007h,004h,001h,005h,001h,007h	; 5a09  ................
	defb 007h,007h,003h,000h,001h,005h,001h,003h,000h,003h,000h,000h,006h,000h,001h,006h	; 5a19  ................
	defb 006h,007h,007h,007h	; 5a29

; ======================================================================
; CODIGO 0x5a2d..0x5e18  (1003 bytes)
; ======================================================================


L_5A2D:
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
	ld a,020h		;5a4c
	ld (0ccbfh),a		;5a4e
	ld a,009h		;5a51
	ld (0ccc0h),a		;5a53
	call L_5AF3		;5a56
	call L_45D4		;5a59
	call L_7861		;5a5c
	call L_5A66		;5a5f
	call L_5D39		;5a62
	ret			;5a65
L_5A66:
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
L_5A82:
	ld hl,0cfaeh		;5a82
L_5A85:
	ld a,(hl)			;5a85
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
	push bc			;5a94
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
	ld (hl),c			;5aae
	inc hl			;5aaf
	ld a,(0cd1fh)		;5ab0
	push af			;5ab3
	ld a,(0ccbfh)		;5ab4
	push bc			;5ab7
	push hl			;5ab8
	call L_4B71		;5ab9
	pop hl			;5abc
	pop bc			;5abd
	pop af			;5abe
	ld (0cd1fh),a		;5abf
	ld a,(0ccbfh)		;5ac2
	ld (hl),a			;5ac5
	inc hl			;5ac6
	ld (hl),000h		;5ac7
	push af			;5ac9
	call L_5AEB		;5aca
	ld a,(0ccf6h)		;5acd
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
	call L_4B89		;5ae0
	pop hl			;5ae3
	pop bc			;5ae4
	call L_5AEB		;5ae5
L_5AE8:
	pop af			;5ae8
	or a			;5ae9
	ret			;5aea
L_5AEB:
	ld a,(0ccbfh)		;5aeb
	add a,b			;5aee
	ld (0ccbfh),a		;5aef
	ret			;5af2
L_5AF3:
	call L_45D4		;5af3
	call L_5D2A		;5af6
	ld hl,(0cc8eh)		;5af9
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
	call L_5B1C		;5b10
	pop bc			;5b13
	ld de,00034h		;5b14
	add ix,de		;5b17
	djnz L_5B0B		;5b19
	ret			;5b1b
L_5B1C:
	ld (ix+000h),000h		;5b1c
	ld (ix+001h),000h		;5b20
	ld a,(hl)			;5b24
	cp 0f0h		;5b25
	ret nc			;5b27
	ld a,(0cd01h)		;5b28
	or a			;5b2b
	jp nz,L_5CEE		;5b2c
	ld a,(hl)			;5b2f
	or a			;5b30
	jr nz,L_5B38		;5b31
	inc hl			;5b33
	inc hl			;5b34
	jp L_5B1C		;5b35
L_5B38:
	ld (ix+000h),081h		;5b38
	ld (ix+001h),a		;5b3c
	inc hl			;5b3f
	cp 001h		;5b40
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
	jp L_5B1C		;5b51
L_5B54:
	cp 06dh		;5b54
	jr z,L_5B64		;5b56
	cp 06eh		;5b58
	jr z,L_5B64		;5b5a
	cp 01fh		;5b5c
	jr c,L_5B6D		;5b5e
	cp 024h		;5b60
	jr nc,L_5B6D		;5b62
L_5B64:
	call L_5D16		;5b64
	ld a,(hl)			;5b67
	inc hl			;5b68
	ld (ix+010h),a		;5b69
	ret			;5b6c
L_5B6D:
	cp 00eh		;5b6d
	jr nz,L_5B79		;5b6f
	ld a,0ffh		;5b71
	ld (0cd0eh),a		;5b73
	jp L_5B1C		;5b76
L_5B79:
	cp 002h		;5b79
	jr c,L_5BAE		;5b7b
	cp 006h		;5b7d
	jr nc,L_5BAE		;5b7f
	call L_5D16		;5b81
	ld a,(hl)			;5b84
	ld (ix+015h),a		;5b85
	inc hl			;5b88
	ld a,(hl)			;5b89
	and 00fh		;5b8a
	ld (ix+012h),a		;5b8c
	ld a,(hl)			;5b8f
	rrca			;5b90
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
	cp 018h		;5bae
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
	rlca			;5bd6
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
	cp 00bh		;5bfa
	jr nz,L_5C0C		;5bfc
	ld a,(0cd38h)		;5bfe
	ld (0cd19h),a		;5c01
	ld a,0ffh		;5c04
	ld (0cd18h),a		;5c06
	jp L_5B1C		;5c09
L_5C0C:
	cp 006h		;5c0c
	jr nz,L_5C24		;5c0e
	ld c,(hl)			;5c10
	inc hl			;5c11
	ld a,(0cd10h)		;5c12
	cp c			;5c15
	jr z,L_5C21		;5c16
	ld a,c			;5c18
	ld (0cd0fh),a		;5c19
	push hl			;5c1c
	call L_497E		;5c1d
	pop hl			;5c20
L_5C21:
	jp L_5B1C		;5c21
L_5C24:
	cp 040h		;5c24
	jr nz,L_5C31		;5c26
L_5C28:
	call L_5D12		;5c28
	ld a,(hl)			;5c2b
	inc hl			;5c2c
	ld (ix+010h),a		;5c2d
	ret			;5c30
L_5C31:
	cp 041h		;5c31
	jr nz,L_5C57		;5c33
	call L_5C3C		;5c35
	ld (ix+008h),d		;5c38
	ret			;5c3b
L_5C3C:
	call L_5D12		;5c3c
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
	cp 033h		;5c57
	jr nz,L_5C62		;5c59
	call L_5C3C		;5c5b
	ld (ix+009h),d		;5c5e
	ret			;5c61
L_5C62:
	cp 00ch		;5c62
	jr nz,L_5C6E		;5c64
	ld a,001h		;5c66
	ld (0cd33h),a		;5c68
	jp L_5B1C		;5c6b
L_5C6E:
	cp 06bh		;5c6e
	jr z,L_5C28		;5c70
	cp 042h		;5c72
	jr nz,L_5C78		;5c74
	jr L_5C28		;5c76
L_5C78:
	cp 00dh		;5c78
	jr nz,L_5C8D		;5c7a
	push hl			;5c7c
	ld hl,(0cc8eh)		;5c7d
	ld (0cd1bh),hl		;5c80
	ld a,(0cd38h)		;5c83
	ld (0cd1dh),a		;5c86
	pop hl			;5c89
	jp L_5B1C		;5c8a
L_5C8D:
	cp 04eh		;5c8d
	jr z,L_5C9D		;5c8f
	cp 052h		;5c91
	jr z,L_5C9D		;5c93
	cp 016h		;5c95
	jr z,L_5C9D		;5c97
	cp 043h		;5c99
	jr nz,L_5CAE		;5c9b
L_5C9D:
	call L_5D12		;5c9d
	ld a,(hl)			;5ca0
	inc hl			;5ca1
	ld (ix+02eh),a		;5ca2
	ld a,(hl)			;5ca5
	inc hl			;5ca6
	ld (ix+02ch),a		;5ca7
	ld (ix+02dh),a		;5caa
	ret			;5cad
L_5CAE:
	cp 014h		;5cae
	jr nz,L_5CB6		;5cb0
	call L_5D12		;5cb2
	ret			;5cb5
L_5CB6:
	cp 007h		;5cb6
	jr nz,L_5CC2		;5cb8
	ld a,0ffh		;5cba
	ld (0cd66h),a		;5cbc
	jp L_5B1C		;5cbf
L_5CC2:
	cp 02fh		;5cc2
	jr nz,L_5CDA		;5cc4
	call L_5D16		;5cc6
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
	cp 009h		;5cda
	jr nz,L_5CE4		;5cdc
	call 0a324h		;5cde
	jp L_5B1C		;5ce1
L_5CE4:
	cp 050h		;5ce4
	jr nz,L_5CEE		;5ce6
	ld a,(hl)			;5ce8
	inc hl			;5ce9
	ld (ix+010h),a		;5cea
	ret			;5ced
L_5CEE:
	call L_5D16		;5cee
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
L_5D12:
	ld e,00fh		;5d12
	jr L_5D18		;5d14
L_5D16:
	ld e,007h		;5d16
L_5D18:
	ld d,(hl)			;5d18
	inc hl			;5d19
	ld a,d			;5d1a
	and e			;5d1b
	rlca			;5d1c
	rlca			;5d1d
	rlca			;5d1e
	rlca			;5d1f
	ld (ix+002h),a		;5d20
	ld a,d			;5d23
	and 0f0h		;5d24
	ld (ix+003h),a		;5d26
	ret			;5d29
L_5D2A:
	ld hl,0d25bh		;5d2a
	ld c,00ch		;5d2d
	xor a			;5d2f
L_5D30:
	ld b,034h		;5d30
	call L_4462		;5d32
	dec c			;5d35
	jr nz,L_5D30		;5d36
	ret			;5d38
L_5D39:
	xor a			;5d39
	ld (0cd22h),a		;5d3a
	ld hl,0cd20h		;5d3d
	ld a,(hl)			;5d40
	or a			;5d41
	jr z,L_5D45		;5d42
	dec (hl)			;5d44
L_5D45:
	ld ix,0d25bh		;5d45
	ld b,00ch		;5d49
L_5D4B:
	call L_45D4		;5d4b
	ld a,(ix+000h)		;5d4e
	bit 7,a		;5d51
	jr z,L_5D9F		;5d53
	push bc			;5d55
	ld c,(ix+001h)		;5d56
	ld b,000h		;5d59
	ld hl,05e18h		;5d5b
	add hl,bc			;5d5e
	add hl,bc			;5d5f
	ld e,(hl)			;5d60
	inc hl			;5d61
	ld d,(hl)			;5d62
	ld hl,L_5D9E		;5d63
	push hl			;5d66
	push de			;5d67
	bit 0,a		;5d68
	ret z			;5d6a
	push af			;5d6b
	res 0,(ix+000h)		;5d6c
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
L_5D9E:
	pop bc			;5d9e
L_5D9F:
	ld de,00034h		;5d9f
	add ix,de		;5da2
	djnz L_5D4B		;5da4
	ret			;5da6
L_5DA7:
	ld a,001h		;5da7
	jr L_5DAC		;5da9
L_5DAB:
	xor a			;5dab
L_5DAC:
	ld (0ccf6h),a		;5dac
L_5DAF:
	ld a,(0ccc0h)		;5daf
	add a,b			;5db2
	cp 01eh		;5db3
	ccf			;5db5
	ret c			;5db6
	push bc			;5db7
	push de			;5db8
	ld c,b			;5db9
	call L_4C20		;5dba
	ld (ix+004h),a		;5dbd
	ld (ix+006h),l		;5dc0
	ld (ix+007h),h		;5dc3
	pop de			;5dc6
	pop bc			;5dc7
	push bc			;5dc8
	push de			;5dc9
	ld c,d			;5dca
	ld b,e			;5dcb
	call L_5A82		;5dcc
	ld (ix+005h),a		;5dcf
	pop de			;5dd2
	pop bc			;5dd3
	ret c			;5dd4
	push de			;5dd5
	ld a,d			;5dd6
	cp 080h		;5dd7
	jr c,L_5DDD		;5dd9
	ld d,080h		;5ddb
L_5DDD:
	ld a,(ix+004h)		;5ddd
	ld b,c			;5de0
	ld c,d			;5de1
	call L_4C33		;5de2
	pop de			;5de5
	ld l,(ix+004h)		;5de6
	ld h,000h		;5de9
	inc hl			;5deb
	add hl,hl			;5dec
	add hl,hl			;5ded
	add hl,hl			;5dee
	add hl,hl			;5def
	ld bc,07400h		;5df0
	add hl,bc			;5df3
	ld (ix+016h),l		;5df4
	ld (ix+017h),h		;5df7
	ld a,d			;5dfa
	cp 080h		;5dfb
	jr c,L_5E01		;5dfd
	ld a,080h		;5dff
L_5E01:
	ld l,a			;5e01
	ld h,000h		;5e02
	inc hl			;5e04
	add hl,hl			;5e05
	add hl,hl			;5e06
	add hl,hl			;5e07
	add hl,hl			;5e08
	ld bc,0db4bh		;5e09
	add hl,bc			;5e0c
	ld (ix+018h),l		;5e0d
	ld (ix+019h),h		;5e10
	call L_45D4		;5e13
	or a			;5e16
	ret			;5e17

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5e18..0x5ef6  (222 bytes)
DATA_5E18:
	defb 0f6h,05eh,0f6h,05eh,053h,064h,053h,064h,053h,064h,073h,063h,0f6h,05eh,0f6h,05eh	; 5e18  .^.^SdSdSdsc.^.^
	defb 0d8h,09dh,0f6h,05eh,0cah,09eh,0f6h,05eh,0f6h,05eh,0f6h,05eh,0f6h,05eh,053h,0a3h	; 5e28  ...^...^.^.^.^S.
	defb 0a9h,0a6h,001h,0a7h,0eeh,09fh,0ebh,0a7h,07ah,0a2h,0ech,0a0h,02bh,0a0h,053h,064h	; 5e38  ........z...+.Sd
	defb 0ech,0a0h,009h,061h,0cch,0a1h,063h,0a2h,033h,0a3h,0f6h,05eh,0f2h,05fh,070h,060h	; 5e48  ...a..c.3..^._p`
	defb 0f6h,05eh,02ch,062h,043h,062h,064h,062h,09bh,062h,0d1h,061h,097h,061h,053h,061h	; 5e58  .^,bCbdb.b.a.aSa
	defb 021h,090h,0ech,091h,003h,093h,0c0h,093h,01eh,094h,012h,095h,0a7h,095h,059h,08ch	; 5e68  !.............Y.
	defb 05eh,096h,076h,098h,04bh,097h,064h,08fh,09ch,097h,0b7h,098h,004h,099h,05dh,099h	; 5e78  ^.v.K.d.......].
	defb 08eh,09ah,0f4h,09ah,022h,0a9h,04dh,09bh,0d9h,09bh,04eh,09ch,069h,09dh,0d4h,062h	; 5e88  ....".M...N.i..b
	defb 0b3h,09dh,080h,08fh,038h,08fh,043h,08eh,040h,08dh,07dh,08ch,07dh,08ch,02ah,08ch	; 5e98  ....8.C.@.}.}.*.
	defb 043h,08ch,01eh,094h,0ech,091h,01dh,08ch,00fh,060h,021h,090h,098h,08ah,0f6h,05eh	; 5ea8  C........`!....^
	defb 0e3h,08bh,021h,090h,04ah,08bh,03fh,091h,010h,08ch,0c0h,093h,012h,095h,05eh,096h	; 5eb8  ..!.J.?.......^.
	defb 0b7h,098h,09ch,097h,046h,09ah,05dh,099h,08eh,09ah,0f4h,09ah,04dh,09bh,004h,099h	; 5ec8  ....F.].....M...
	defb 04eh,09ch,003h,093h,0d8h,060h,0abh,060h,087h,060h,03ch,08ah,0bch,089h,0f6h,089h	; 5ed8  N....`.`.`<.....
	defb 0f6h,05eh,017h,05fh,0f7h,05eh,038h,08fh,0f4h,0a9h,06ah,08ah,081h,08ah	; 5ee8  .^._.^8...j...

; ======================================================================
; CODIGO 0x5ef6..0x5f51  (91 bytes)
; ======================================================================


L_5EF6:
	ret			;5ef6
L_5EF7:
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
	call L_630D		;5f11
	jp 089afh		;5f14
L_5F17:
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
	jp nc,089afh		;5f2d
	call L_630D		;5f30
	jp 089afh		;5f33
L_5F36:
	ld a,002h		;5f36
	call L_453C		;5f38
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
	call L_5709		;5f4c
	jr L_5F43		;5f4f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5f51..0x5f70  (31 bytes)
DATA_5F51:
	defb 0b0h,0c0h,00ch,0c0h,0c0h,00dh,0d0h,0c0h,00eh,0c0h,0d0h,021h,0d0h,0d0h,022h,0e0h	; 5f51  ...........!..".
	defb 0d0h,023h,0f0h,0c0h,00fh,0f0h,0d0h,00fh,080h,0c0h,01fh,070h,0c0h,002h,001h	; 5f61  .#.........p...

; ======================================================================
; CODIGO 0x5f70..0x5fee  (126 bytes)
; ======================================================================


L_5F70:
	call L_56AF		;5f70
	call L_4E54		;5f73
	ld iy,0cfc2h		;5f76
	ld de,000d0h		;5f7a
	ld b,010h		;5f7d
L_5F7F:
	ld a,(iy+000h)		;5f7f
	cp 0ffh		;5f82
	call nz,L_5F99		;5f84
	ld a,d			;5f87
	add a,010h		;5f88
	ld d,a			;5f8a
	inc iy		;5f8b
	inc iy		;5f8d
	inc iy		;5f8f
	inc iy		;5f91
	djnz L_5F7F		;5f93
	call L_45D4		;5f95
	ret			;5f98
L_5F99:
	push bc			;5f99
	push de			;5f9a
	ld l,(iy+000h)		;5f9b
	ld h,(iy+001h)		;5f9e
	call L_4F24		;5fa1
	call L_5173		;5fa4
	call L_5FC1		;5fa7
	ld a,(hl)			;5faa
	ld (iy+003h),a		;5fab
	ld a,(ix+028h)		;5fae
	ld (hl),a			;5fb1
	ld a,(iy+002h)		;5fb2
	ld e,(iy+000h)		;5fb5
	ld d,(iy+001h)		;5fb8
	call L_5709		;5fbb
	pop de			;5fbe
	pop bc			;5fbf
	ret			;5fc0
L_5FC1:
	ld l,(iy+000h)		;5fc1
	ld h,(iy+001h)		;5fc4
	ld a,h			;5fc7
	rrca			;5fc8
	rrca			;5fc9
	rrca			;5fca
	rrca			;5fcb
	and 00fh		;5fcc
	add a,l			;5fce
	ld e,a			;5fcf
	ld d,000h		;5fd0
	ld hl,0ce90h		;5fd2
	add hl,de			;5fd5
	ret			;5fd6
L_5FD7:
	ld de,(0ccc6h)		;5fd7
	inc d			;5fdb
	ld l,039h		;5fdc
	call L_51CF		;5fde
	ld de,01603h		;5fe1
	ld c,002h		;5fe4
	ld iy,05feeh		;5fe6
	call L_4CC3		;5fea
	ret			;5fed

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5fee..0x5ff2  (4 bytes)
DATA_5FEE:
	defb 000h,000h,000h,002h	; 5fee

; ======================================================================
; CODIGO 0x5ff2..0x6018  (38 bytes)
; ======================================================================


L_5FF2:
	jr z,L_5FFF		;5ff2
	ld hl,06270h		;5ff4
	call 087bfh		;5ff7
	ld (ix+010h),009h		;5ffa
	ret			;5ffe
L_5FFF:
	call L_6300		;5fff
	ret nc			;6002
	call L_76A9		;6003
	ld a,005h		;6006
	call L_49C7		;6008
	call L_4A03		;600b
	ret			;600e
L_600F:
	jr z,$+19		;600f
	ld hl,06018h		;6011
	call 087bfh		;6014
	ret			;6017

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6018..0x6022  (10 bytes)
DATA_6018:
	defb 004h,090h,001h,004h,004h,062h,040h,063h,010h,020h	; 6018  .....b@c.

; ======================================================================
; CODIGO 0x6022..0x606a  (72 bytes)
; ======================================================================


L_6022:
	ld l,01eh		;6022
	call L_6210		;6024
	ret nc			;6027
	ld l,01fh		;6028
	jp nz,L_6209		;602a
	ld l,020h		;602d
	call L_51CF		;602f
	call L_6043		;6032
	ld a,01eh		;6035
	call L_66D4		;6037
	ld l,021h		;603a
	jp L_6209		;603c
L_603F:
	ld a,012h		;603f
	jr L_6045		;6041
L_6043:
	ld a,015h		;6043
L_6045:
	call L_49C7		;6045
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
	call L_44B4		;605d
	call L_598E		;6060
	pop bc			;6063
	djnz L_604A		;6064
	call L_4A03		;6066
	ret			;6069

; ----------------------------------------------------------------------
; DATOS sin identificar  0x606a..0x6070  (6 bytes)
DATA_606A:
	defb 000h,000h,000h,005h,005h,005h	; 606a

; ======================================================================
; CODIGO 0x6070..0x6079  (9 bytes)
; ======================================================================


L_6070:
	jr z,$+19		;6070
	ld hl,06079h		;6072
	call 087bfh		;6075
	ret			;6078

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6079..0x6083  (10 bytes)
DATA_6079:
	defb 004h,090h,001h,004h,004h,044h,002h,043h,010h,020h	; 6079  .....D.C.

; ======================================================================
; CODIGO 0x6083..0x6090  (13 bytes)
; ======================================================================


L_6083:
	call L_6300		;6083
	ret			;6086
L_6087:
	jr z,$+18		;6087
	ld hl,06090h		;6089
	call 087bfh		;608c
	ret			;608f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6090..0x6099  (9 bytes)
DATA_6090:
	defb 004h,052h,004h,004h,021h,015h,033h,010h,020h	; 6090  .R..!.3.

; ======================================================================
; CODIGO 0x6099..0x60b4  (27 bytes)
; ======================================================================


L_6099:
	ld a,037h		;6099
	call L_66B6		;609b
	ld a,01bh		;609e
	jr nz,L_60A4		;60a0
	ld a,01dh		;60a2
L_60A4:
	ld (ix+010h),a		;60a4
	call L_6300		;60a7
	ret			;60aa
L_60AB:
	jr z,$+19		;60ab
	ld hl,060b4h		;60ad
	call 087bfh		;60b0
	ret			;60b3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x60b4..0x60be  (10 bytes)
DATA_60B4:
	defb 004h,090h,001h,004h,004h,000h,033h,074h,010h,020h	; 60b4  ......3t.

; ======================================================================
; CODIGO 0x60be..0x60e1  (35 bytes)
; ======================================================================


L_60BE:
	call L_621D		;60be
	ret nc			;60c1
	ld l,022h		;60c2
	call L_51CF		;60c4
	ld a,(0ccd2h)		;60c7
	ld (0ccd3h),a		;60ca
	call 080bch		;60cd
	call L_603F		;60d0
	ld l,023h		;60d3
	jp L_6209		;60d5
L_60D8:
	jr z,$+19		;60d8
	ld hl,060e1h		;60da
	call 087bfh		;60dd
	ret			;60e0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x60e1..0x60eb  (10 bytes)
DATA_60E1:
	defb 004h,080h,001h,004h,004h,001h,051h,052h,010h,020h	; 60e1  ......QR.

; ======================================================================
; CODIGO 0x60eb..0x6112  (39 bytes)
; ======================================================================


L_60EB:
	ld l,024h		;60eb
	call L_6210		;60ed
	ret nc			;60f0
	ld l,025h		;60f1
	jp nz,L_6209		;60f3
	ld de,0000ah		;60f6
	call 0811fh		;60f9
	ld l,026h		;60fc
	jp c,L_6209		;60fe
	call 08126h		;6101
	ld l,027h		;6104
	jp L_6209		;6106
L_6109:
	jr z,$+19		;6109
	ld hl,06112h		;610b
	call 087bfh		;610e
	ret			;6111

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6112..0x611c  (10 bytes)
DATA_6112:
	defb 004h,090h,001h,004h,004h,011h,050h,063h,010h,020h	; 6112  ......Pc.

; ======================================================================
; CODIGO 0x611c..0x615c  (64 bytes)
; ======================================================================


L_611C:
	ld l,028h		;611c
	call L_6210		;611e
	ret nc			;6121
	ld l,02ah		;6122
	jp nz,L_6209		;6124
	ld de,00014h		;6127
	call 0811fh		;612a
	ld l,036h		;612d
	jp c,L_6209		;612f
	call 08126h		;6132
	ld l,02dh		;6135
	call L_51CF		;6137
	call L_790F		;613a
	push af			;613d
	call L_6043		;613e
	pop af			;6141
	and 01fh		;6142
	ld l,02bh		;6144
	jp nz,L_6209		;6146
	ld a,01eh		;6149
	call L_66D4		;614b
	ld l,02ch		;614e
	jp L_6209		;6150
L_6153:
	jr z,$+19		;6153
	ld hl,0615ch		;6155
	call 087bfh		;6158
	ret			;615b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x615c..0x6166  (10 bytes)
DATA_615C:
	defb 004h,0fch,001h,004h,004h,007h,032h,075h,010h,020h	; 615c  ......2u.

; ======================================================================
; CODIGO 0x6166..0x61a0  (58 bytes)
; ======================================================================


L_6166:
	ld l,02eh		;6166
	call L_6210		;6168
	ret nc			;616b
	jp nz,L_620C		;616c
	ld de,00014h		;616f
	call 0811fh		;6172
	ld l,02fh		;6175
	jp c,L_6209		;6177
	ld a,(0cd76h)		;617a
	cp 059h		;617d
	ld l,031h		;617f
	jp nc,L_6209		;6181
	call 08126h		;6184
	call L_76A9		;6187
	ld a,005h		;618a
	call L_49C7		;618c
	call L_4A03		;618f
	ld l,030h		;6192
	jp L_6209		;6194
L_6197:
	jr z,$+19		;6197
	ld hl,061a0h		;6199
	call 087bfh		;619c
	ret			;619f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61a0..0x61aa  (10 bytes)
DATA_61A0:
	defb 004h,0fch,001h,004h,004h,022h,052h,075h,010h,020h	; 61a0  ....."Ru.

; ======================================================================
; CODIGO 0x61aa..0x61da  (48 bytes)
; ======================================================================


L_61AA:
	ld l,032h		;61aa
	call L_6210		;61ac
	ret nc			;61af
	jp nz,L_620C		;61b0
	ld de,0001eh		;61b3
	call 0811fh		;61b6
	ld l,033h		;61b9
	jp c,L_6209		;61bb
	call 08126h		;61be
	call L_76BB		;61c1
	ld a,005h		;61c4
	call L_49C7		;61c6
	call L_4A03		;61c9
	ld l,034h		;61cc
	jp L_6209		;61ce
L_61D1:
	jr z,$+19		;61d1
	ld hl,061dah		;61d3
	call 087bfh		;61d6
	ret			;61d9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61da..0x61e4  (10 bytes)
DATA_61DA:
	defb 004h,090h,001h,004h,004h,062h,022h,064h,010h,020h	; 61da  .....b"d.

; ======================================================================
; CODIGO 0x61e4..0x6235  (81 bytes)
; ======================================================================


L_61E4:
	ld l,035h		;61e4
	call L_6210		;61e6
	ret nc			;61e9
	ld l,037h		;61ea
	jr nz,L_6209		;61ec
	ld de,00028h		;61ee
	call 0811fh		;61f1
	ld l,036h		;61f4
	jr c,L_6209		;61f6
	call 08126h		;61f8
	ld a,(0ccd2h)		;61fb
	ld (0ccd3h),a		;61fe
	call 080bch		;6201
	call L_603F		;6204
	ld l,038h		;6207
L_6209:
	call L_51CF		;6209
L_620C:
	call L_6318		;620c
	ret			;620f
L_6210:
	call L_621D		;6210
	ret nc			;6213
	call L_51CF		;6214
	call L_5FD7		;6217
	or a			;621a
	scf			;621b
	ret			;621c
L_621D:
	push hl			;621d
	call 0890fh		;621e
	call 0870fh		;6221
	call 08746h		;6224
	call L_6328		;6227
	pop hl			;622a
	ret			;622b
L_622C:
	jr z,$+19		;622c
	ld hl,06235h		;622e
	call 087bfh		;6231
	ret			;6234

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6235..0x623f  (10 bytes)
DATA_6235:
	defb 004h,0fch,001h,004h,004h,016h,012h,075h,010h,020h	; 6235  .......u.

; ======================================================================
; CODIGO 0x623f..0x624c  (13 bytes)
; ======================================================================


L_623F:
	call L_6300		;623f
	ret			;6242
L_6243:
	jr z,$+18		;6243
	ld hl,0624ch		;6245
	call 087bfh		;6248
	ret			;624b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x624c..0x6255  (9 bytes)
DATA_624C:
	defb 004h,052h,004h,004h,003h,023h,053h,010h,020h	; 624c  .R...#S.

; ======================================================================
; CODIGO 0x6255..0x6270  (27 bytes)
; ======================================================================


L_6255:
	ld a,001h		;6255
	ld (0cd65h),a		;6257
	call L_6300		;625a
	ret nc			;625d
	ld a,002h		;625e
	ld (0cd65h),a		;6260
	ret			;6263
L_6264:
	jr z,$+29		;6264
	ld hl,06270h		;6266
	call 087bfh		;6269
	call 0890fh		;626c
	ret			;626f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6270..0x6281  (17 bytes)
DATA_6270:
	defb 004h,088h,001h,008h,004h,064h,064h,075h,010h,020h,000h,000h,000h,001h,001h,00ch	; 6270  .....ddu. ......
	defb 002h	; 6280

; ======================================================================
; CODIGO 0x6281..0x62a4  (35 bytes)
; ======================================================================


L_6281:
	call L_6288		;6281
	call L_6309		;6284
	ret			;6287
L_6288:
	call 086d7h		;6288
	call 085f4h		;628b
	jp c,089aah		;628e
	call 086f7h		;6291
	call 0870fh		;6294
	call 08746h		;6297
	ret			;629a
L_629B:
	jr z,$+18		;629b
	ld hl,062a4h		;629d
	call 087bfh		;62a0
	ret			;62a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x62a4..0x62ad  (9 bytes)
DATA_62A4:
	defb 004h,052h,004h,004h,003h,020h,054h,010h,020h	; 62a4  .R... T.

; ======================================================================
; CODIGO 0x62ad..0x6389  (220 bytes)
; ======================================================================


L_62AD:
	ld a,001h		;62ad
	ld (0cd65h),a		;62af
	ld a,(0ccf8h)		;62b2
	or a			;62b5
	ld a,005h		;62b6
	jr z,L_62BC		;62b8
	ld a,007h		;62ba
L_62BC:
	ld (ix+010h),a		;62bc
	call L_6300		;62bf
	ret nc			;62c2
	ld a,0ffh		;62c3
	ld (0ccf8h),a		;62c5
	ld a,(ix+010h)		;62c8
	cp 007h		;62cb
	ret nz			;62cd
	ld a,002h		;62ce
	ld (0cd65h),a		;62d0
	ret			;62d3
L_62D4:
	jr z,L_62DD		;62d4
	ld hl,06079h		;62d6
	call 087bfh		;62d9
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
	call L_6300		;62f0
	ret nc			;62f3
	ld a,(ix+010h)		;62f4
	cp 015h		;62f7
	ret z			;62f9
	ld a,002h		;62fa
	ld (0cd65h),a		;62fc
	ret			;62ff
L_6300:
	call 0890fh		;6300
	call 0870fh		;6303
	call 08746h		;6306
L_6309:
	call L_6328		;6309
	ret nc			;630c
L_630D:
	ld l,(ix+010h)		;630d
	call L_6315		;6310
	scf			;6313
	ret			;6314
L_6315:
	call L_51CF		;6315
L_6318:
	call L_79C3		;6318
	or a			;631b
	jr nz,L_6324		;631c
	call L_79D4		;631e
	or a			;6321
	jr z,L_6318		;6322
L_6324:
	call L_54F5		;6324
	ret			;6327
L_6328:
	ld a,(0ccabh)		;6328
	or a			;632b
	ret z			;632c
	call 08460h		;632d
	jr nc,L_6356		;6330
	ld a,(0ccb0h)		;6332
	or a			;6335
	jr nz,L_6356		;6336
	ld a,(ix+003h)		;6338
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
	scf			;6354
	ret			;6355
L_6356:
	or a			;6356
	ret			;6357
L_6358:
	ld a,007h		;6358
	call L_453C		;635a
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
	call L_586B		;6378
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
	call L_497E		;63ad
	pop ix		;63b0
	call 0a2fch		;63b2
	call L_63CC		;63b5
	ret			;63b8
L_63B9:
	call L_45D4		;63b9
	call 0ab21h		;63bc
	call L_64EC		;63bf
	ld (0cc8eh),hl		;63c2
	ld sp,(0cc82h)		;63c5
	jp L_42FD		;63c9
L_63CC:
	ld a,00eh		;63cc
	call L_49C7		;63ce
	ld b,016h		;63d1
L_63D3:
	push bc			;63d3
	call L_63E5		;63d4
	ld b,003h		;63d7
	call L_44C2		;63d9
	pop bc			;63dc
	djnz L_63D3		;63dd
	ld a,000h		;63df
	call L_49C7		;63e1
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
	call L_4F24		;63fb
	ld a,(ix+003h)		;63fe
	add a,03eh		;6401
	ld d,a			;6403
	sub 002h		;6404
	ld h,a			;6406
	call L_4F1B		;6407
	ld a,(ix+003h)		;640a
	add a,006h		;640d
	ld h,a			;640f
	ld de,00440h		;6410
	ld b,011h		;6413
	call L_4E99		;6415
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
	call L_4F24		;6432
	ld a,(ix+003h)		;6435
	add a,008h		;6438
	ld h,a			;643a
	ld a,(ix+003h)		;643b
	add a,034h		;643e
	ld d,a			;6440
	call L_4F24		;6441
	ld a,(ix+003h)		;6444
	sub 024h		;6447
	ld h,a			;6449
	ld de,05840h		;644a
	ld b,011h		;644d
	call L_4E99		;644f
	ret			;6452
L_6453:
	jr z,$+42		;6453
	ld a,(ix+001h)		;6455
	cp 002h		;6458
	ld hl,06476h		;645a
	call z,087c3h		;645d
	ld hl,0647ah		;6460
	call L_586B		;6463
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
	call L_45D4		;64c0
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
	call L_49C7		;64e3
	call L_55C4		;64e6
	jp L_41BA		;64e9
L_64EC:
	ld a,(ix+001h)		;64ec
	cp 017h		;64ef
	jr z,L_650A		;64f1
	ld c,(ix+015h)		;64f3
	call L_6572		;64f6
	ld a,(ix+012h)		;64f9
	rlca			;64fc
	rlca			;64fd
	rlca			;64fe
	rlca			;64ff
	ld e,a			;6500
	ld a,(ix+013h)		;6501
	rlca			;6504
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
	call 0877bh		;6523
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
	call L_6315		;654e
	ret			;6551
L_6552:
	ld l,03bh		;6552
	call L_51CF		;6554
	call L_5FD7		;6557
	call L_54F5		;655a
	or a			;655d
	ret nz			;655e
	ld a,(ix+010h)		;655f
	call L_66D4		;6562
	ld hl,0cd75h		;6565
	dec (hl)			;6568
	call L_77AC		;6569
	ld a,007h		;656c
	call L_49C7		;656e
	ret			;6571
L_6572:
	push bc			;6572
	call L_45D4		;6573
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
	scf			;658d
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
	scf			;65cb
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
	scf			;65df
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
	call L_4F24		;6612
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
	call L_4F08		;6631
	ld b,(ix+014h)		;6634
	ld c,000h		;6637
L_6639:
	push bc			;6639
	ld a,c			;663a
	call L_664F		;663b
	ld hl,00610h		;663e
	ld (0cc84h),hl		;6641
	ld hl,0a0c0h		;6644
	call L_4F08		;6647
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
	call L_51CF		;665e
	ld de,0141bh		;6661
	ld l,058h		;6664
	call L_51CF		;6666
	ret			;6669
L_666A:
	ld a,004h		;666a
	call L_453C		;666c
	add hl,hl			;666f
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
	call L_45D4		;66a2
	ret			;66a5
L_66A6:
	call L_4BA6		;66a6
	push hl			;66a9
	ld hl,0d1b0h		;66aa
	ld bc,00020h		;66ad
	call L_50AA		;66b0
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
	scf			;689b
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
	scf			;68b7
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
	scf			;68f7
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
	scf			;6914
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
	scf			;6931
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
	scf			;6948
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
	scf			;6980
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
	scf			;699b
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
	scf			;69bb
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
	rrca			;6a0f
	rrca			;6a10
	rrca			;6a11
	rrca			;6a12
	and 00fh		;6a13
	add a,l			;6a15
	ld l,a			;6a16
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
	scf			;6a65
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
	scf			;6a76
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
	call L_497E		;6b2e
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
	call L_4ECA		;6c86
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
	push hl			;6cd2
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
	ld l,a			;6cfc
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
	call 087b0h		;6d14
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
	call L_49BA		;6f74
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
	ld l,a			;6f91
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
	call L_508E		;710f
	ei			;7112
	ld a,009h		;7113
	call L_49C7		;7115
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
	call L_50B4		;71e1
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
	add a,a			;725c
	add a,a			;725d
	ld e,a			;725e
	ld a,(0cd24h)		;725f
	or a			;7262
	ret z			;7263
	dec a			;7264
	add a,e			;7265
	ld l,a			;7266
	ld h,000h		;7267
	add hl,hl			;7269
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
	ld l,a			;7280
	ld h,000h		;7281
	add hl,hl			;7283
	ld de,072d0h		;7284
	add hl,de			;7287
	ld e,(hl)			;7288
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
	call L_50D4		;7358
L_735B:
	ld de,L_75D0		;735b
	ld b,030h		;735e
	ld a,00eh		;7360
	call L_50D4		;7362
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
	push hl			;7436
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
	add a,a			;7476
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
	ld e,(hl)			;74f3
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
	call L_4F24		;7545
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
	scf			;75dd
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
	ld l,a			;764d
	ld h,000h		;764e
	ld d,h			;7650
	ld e,l			;7651
	add hl,hl			;7652
	add hl,de			;7653
	ld de,0765fh		;7654
	add hl,de			;7657
	ld c,(hl)			;7658
	inc hl			;7659
	ld e,(hl)			;765a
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
	ld l,a			;769e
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
	call L_49C7		;76f0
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
	call L_453C		;7765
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
	call L_5709		;778f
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
	call L_4DF0		;77c1
	ret			;77c4
L_77C5:
	call L_77D5		;77c5
	ret c			;77c8
L_77C9:
	push af			;77c9
	push bc			;77ca
	ld b,040h		;77cb
	call L_508E		;77cd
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
	ld l,a			;77e0
	ld h,000h		;77e1
	add hl,hl			;77e3
	add hl,hl			;77e4
	add hl,hl			;77e5
	add hl,hl			;77e6
	add hl,hl			;77e7
	add hl,hl			;77e8
	ld de,07b00h		;77e9
	add hl,de			;77ec
	ex de,hl			;77ed
	call L_7808		;77ee
	ld l,a			;77f1
	ld h,000h		;77f2
	add hl,hl			;77f4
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
	scf			;784a
	ret			;784b
L_784C:
	ld a,d			;784c
	or a			;784d
	ret			;784e
L_784F:
	cp 003h		;784f
	ret z			;7851
	add a,a			;7852
	ld l,a			;7853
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
	call L_453C		;787a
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
	call L_50B4		;789e
	ei			;78a1
	call L_45D4		;78a2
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
	call L_4BA6		;78b0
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
	call L_4BA6		;78f6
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
	ld e,a			;795a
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
	scf			;7a23
	ret			;7a24
L_7A25:
	ld hl,07ca5h		;7a25
	ld (0cd3dh),hl		;7a28
	ld a,005h		;7a2b
	ld (0cd3fh),a		;7a2d
	call L_5930		;7a30
	ld a,007h		;7a33
	call L_453C		;7a35
	ld hl,0a600h		;7a38
	ld de,0db4bh		;7a3b
	ld bc,00400h		;7a3e
	ldir		;7a41
	call L_4C80		;7a43
	call L_56C2		;7a46
	ld a,014h		;7a49
	ld (0cc9fh),a		;7a4b
	call L_5891		;7a4e
	call L_4C87		;7a51
	call L_7FD5		;7a54
	ld hl,000c0h		;7a57
	ld (0cc84h),hl		;7a5a
	ld hl,00000h		;7a5d
	ld (0cc87h),hl		;7a60
	ld hl,00100h		;7a63
	ld (0cc89h),hl		;7a66
	ld h,000h		;7a69
	ld d,000h		;7a6b
	call L_4EF4		;7a6d
	call L_594F		;7a70
	ld a,0ffh		;7a73
	ld (0cd3ch),a		;7a75
	ld a,009h		;7a78
	call L_497E		;7a7a
	ld hl,0db4bh		;7a7d
	ld (0cd6eh),hl		;7a80
	xor a			;7a83
	ld (0cd70h),a		;7a84
	ld (0cd71h),a		;7a87
	call L_7C44		;7a8a
	call L_44B4		;7a8d
L_7A90:
	call L_44A7		;7a90
	ld hl,0cd70h		;7a93
	inc (hl)			;7a96
	call L_5173		;7a97
	call L_7BFC		;7a9a
	call L_5173		;7a9d
	call L_7C18		;7aa0
	call L_7BCF		;7aa3
	ld c,006h		;7aa6
	call L_44AC		;7aa8
	call L_4E36		;7aab
	call L_4E22		;7aae
	ld a,(0cd71h)		;7ab1
	or a			;7ab4
	jr z,L_7A90		;7ab5
	ld b,03ch		;7ab7
	call L_44C2		;7ab9
L_7ABC:
	call L_59E5		;7abc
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
	call L_4EF4		;7add
	call L_7C44		;7ae0
	ld c,00fh		;7ae3
	ld de,00619h		;7ae5
	call L_7B6D		;7ae8
	ld c,00fh		;7aeb
	ld de,0061bh		;7aed
	call L_7B6D		;7af0
	call L_59F8		;7af3
	ld b,03ch		;7af6
	call L_44C2		;7af8
	xor a			;7afb
	ld (0cd72h),a		;7afc
L_7AFF:
	call L_44A7		;7aff
	call L_7B77		;7b02
	ld c,005h		;7b05
	call L_44AC		;7b07
	call L_4E36		;7b0a
	call L_4E22		;7b0d
	ld hl,0cd72h		;7b10
	inc (hl)			;7b13
	ld a,(hl)			;7b14
	cp 00ah		;7b15
	jr c,L_7AFF		;7b17
	ld b,0b4h		;7b19
	call L_44C2		;7b1b
	xor a			;7b1e
	ld (0cd73h),a		;7b1f
L_7B22:
	call L_44A7		;7b22
	call L_7BAB		;7b25
	ld c,003h		;7b28
	call L_44AC		;7b2a
	call L_4E36		;7b2d
	call L_4E22		;7b30
	ld hl,0cd73h		;7b33
	inc (hl)			;7b36
	ld a,(hl)			;7b37
	cp 008h		;7b38
	jr c,L_7B22		;7b3a
	ld b,03ch		;7b3c
	call L_44C2		;7b3e
	ld hl,(0cd6eh)		;7b41
	ld a,(hl)			;7b44
	cp 0efh		;7b45
	jp nz,L_7ABC		;7b47
	call L_59E5		;7b4a
	call L_4E1E		;7b4d
	ld hl,07c50h		;7b50
	ld c,00eh		;7b53
	ld de,00911h		;7b55
	call L_51E6		;7b58
	ld c,00eh		;7b5b
	ld de,00912h		;7b5d
	call L_51E6		;7b60
	ld b,01eh		;7b63
	call L_44C2		;7b65
	call L_59F8		;7b68
L_7B6B:
	jr L_7B6B		;7b6b
L_7B6D:
	ld hl,(0cd6eh)		;7b6d
	call L_51E0		;7b70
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
	ld l,a			;7b93
	ld h,000h		;7b94
	ld (0cc87h),hl		;7b96
	ld (0cc89h),de		;7b99
	ld hl,0d008h		;7b9d
	ld (0cc84h),hl		;7ba0
	ld h,018h		;7ba3
	ld d,018h		;7ba5
	call L_4EF4		;7ba7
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
	call L_4E95		;7bc3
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
	call L_51E0		;7be7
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
	call L_4EF4		;7c14
	ret			;7c17
L_7C18:
	ld hl,0c001h		;7c18
	ld (0cc84h),hl		;7c1b
	call L_7C3C		;7c1e
	ld a,(0cd70h)		;7c21
	and 00fh		;7c24
	add a,0c0h		;7c26
	ld l,a			;7c28
	ld h,000h		;7c29
	ld (0cc87h),hl		;7c2b
	ld e,0afh		;7c2e
	ld (0cc89h),de		;7c30
	ld h,018h		;7c34
	ld d,020h		;7c36
	call L_4EF4		;7c38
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
	call L_4E99		;7c4c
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
	call L_59D9		;7c8f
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
	ld e,a			;7ccc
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
	ld a,d			;7dcc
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
	call L_56C2		;7e25
	ld hl,0cd53h		;7e28
	xor a			;7e2b
	ld b,00dh		;7e2c
	call L_4462		;7e2e
	ld a,003h		;7e31
	ld (0cd64h),a		;7e33
	call L_7F96		;7e36
	ld l,04bh		;7e39
L_7E3B:
	call L_51CF		;7e3b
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
	call L_4498		;7e5e
	ld de,0070dh		;7e61
	ld l,04dh		;7e64
	call L_51CF		;7e66
	ld de,0b868h		;7e69
	call L_434E		;7e6c
	call L_7CC1		;7e6f
	ld hl,0cd64h		;7e72
	dec (hl)			;7e75
	ld l,04ch		;7e76
	jr nz,L_7E3B		;7e78
	call L_5930		;7e7a
	scf			;7e7d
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
	call L_497E		;7e90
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
	call L_44B4		;7ea7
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
	call L_49C7		;7eca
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
	ld e,a			;7f13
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
	call L_4E99		;7f51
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
	call L_4E5A		;7f63
	ld a,(hl)			;7f66
	rlca			;7f67
	rlca			;7f68
	rlca			;7f69
	ld h,a			;7f6a
	ld l,0d0h		;7f6b
	call L_4F24		;7f6d
	ld a,002h		;7f70
	ld (0cc84h),a		;7f72
	ld a,e			;7f75
	add a,008h		;7f76
	ld e,a			;7f78
	ld hl,000d8h		;7f79
	call L_4F24		;7f7c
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
	call L_4E99		;7f9e
	ld l,049h		;7fa1
	ld de,0001ah		;7fa3
	call L_51CF		;7fa6
	ld de,0001bh		;7fa9
	call L_51CF		;7fac
	ret			;7faf
L_7FB0:
	ld de,00012h		;7fb0
	ld l,04eh		;7fb3
	call L_51CF		;7fb5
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
	call L_51D1		;7fd1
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
	call L_51CF		;7ff5
	pop de			;7ff8
	inc e			;7ff9
	ret			;7ffa

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7ffb..0x8000  (5 bytes)
DATA_7FFB:
	defb 000h,000h,000h,000h,0ffh	; 7ffb
