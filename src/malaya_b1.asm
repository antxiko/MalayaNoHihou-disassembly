; ==========================================================================
; MALAYA NO HIHOU - Pony Canyon (1988) - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x82af  (687 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La vida, el oro y el marcador =====
; ----------------------------------------------------------------------
aplica_golpe:		; El golpe o la cura pendiente (0xCCBB) a la vida (0xCCD3) y su barra; despues 50 cuadros sin golpes
	call 04e5ah		;8000   ; tamano_8: Ordenes de 8 x 8
	ld a,(0ccbdh)		;8003   ; aun parpadea: no le pasa nada
	or a			;8006
	jr z,L_800E		;8007
	dec a			;8009
	ld (0ccbdh),a		;800a   ; 0xCCBD cuadros sin golpes
	ret			;800d
L_800E:
	xor a			;800e
	ld (0cd17h),a		;800f
	ld a,(0ccbbh)		;8012   ; 0xCCBB golpe o cura pendiente
	or a			;8015
	ret z			;8016
	ld b,a			;8017
	ld a,(0ccd3h)		;8018   ; golpe (negativo) o cura
	jp p,cura		;801b   ; cura: La cura
	or a			;801e
	ret z			;801f
	ld c,a			;8020   ; los trozos de barra que pierde (borrandolos de derecha a izquierda)
	add a,a			;8021   ; * 8
	add a,a			;8022
	add a,a			;8023
	add a,000h		;8024
	ld d,a			;8026
	ld e,098h		;8027
	ld a,b			;8029
	neg		;802a
	ld b,a			;802c
	ld hl,050c8h		;802d
L_8030:
	call 04f24h		;8030   ; copia_hmmm: HMMM
	ld a,d			;8033
	sub 008h		;8034
	ld d,a			;8036
	dec c			;8037
	jr z,L_803C		;8038
	djnz L_8030		;803a
L_803C:
	ld a,c			;803c
	ld (0ccd3h),a		;803d   ; 0xCCD3 vida
	ld a,032h		;8040   ; 50 cuadros sin golpes
	ld (0ccbdh),a		;8042   ; 0xCCBD cuadros sin golpes
	ld a,c			;8045
	or a			;8046
	jr nz,L_807B		;8047
	ld a,(0cca3h)		;8049   ; sin vida: un frasco la rellena (salvo al caer por abajo)
	cp 070h		;804c
	jr nz,L_8056		;804e
	ld a,(0cd0eh)		;8050
	or a			;8053
	jr nz,L_807B		;8054
L_8056:
	ld a,(0cd77h)		;8056   ; 0xCD77 frascos
	or a			;8059
	jr z,L_807B		;805a
	ld a,(0ccbbh)		;805c   ; 0xCCBB golpe o cura pendiente
	cp 0feh		;805f
	jr c,L_807B		;8061
	ld hl,0cd77h		;8063   ; un frasco menos y cura entera
	dec (hl)			;8066
	call 077bah		;8067   ; pinta_frascos: Los frascos
	ld a,(0ccd2h)		;806a   ; 0xCCD2 vida maxima
	ld (0ccbbh),a		;806d   ; 0xCCBB golpe o cura pendiente
	xor a			;8070
	ld (0ccbdh),a		;8071   ; 0xCCBD cuadros sin golpes
	ld a,006h		;8074
	call 049b2h		;8076   ; efecto_ya: Efecto A aunque suene otro
	jr aplica_golpe		;8079
L_807B:
	call 071b5h		;807b   ; golpeado: el arma baja un nivel y el efecto 6
	ld a,(0ccffh)		;807e   ; 0xCCFF arma fuerte
	or a			;8081
	call nz,arma_normal		;8082   ; arma_normal: El arma normal y sus patrones
	ld a,006h		;8085
	call 049b2h		;8087   ; efecto_ya: Efecto A aunque suene otro
	ret			;808a
cura:		; La cura: trozos de barra de izquierda a derecha hasta el maximo
	ld c,a			;808b
	add a,a			;808c   ; * 8
	add a,a			;808d
	add a,a			;808e
	add a,008h		;808f
	ld d,a			;8091
	ld e,098h		;8092
	ld a,(0ccd2h)		;8094   ; 0xCCD2 vida maxima
	cp c			;8097
	jr z,L_80AD		;8098
	ld hl,048c8h		;809a
L_809D:
	call 04f24h		;809d   ; copia_hmmm: HMMM
	ld a,d			;80a0
	add a,008h		;80a1
	ld d,a			;80a3
	inc c			;80a4
	ld a,(0ccd2h)		;80a5   ; 0xCCD2 vida maxima
	cp c			;80a8
	jr z,L_80AD		;80a9
	djnz L_809D		;80ab
L_80AD:
	ld a,c			;80ad
	ld (0ccd3h),a		;80ae   ; 0xCCD3 vida
	ld a,032h		;80b1
	ld (0ccbdh),a		;80b3   ; 0xCCBD cuadros sin golpes
	ld a,0ffh		;80b6
	ld (0cd17h),a		;80b8
	ret			;80bb
barra_de_vida:		; La barra entera: los trozos llenos hasta la vida y vacios hasta el maximo
	ld hl,00898h		;80bc   ; borra la barra
	ld de,07808h		;80bf
	ld b,011h		;80c2
	call 04e99h		;80c4   ; rellena_hmmv: HMMV
	call 04e5ah		;80c7   ; tamano_8: Ordenes de 8 x 8
	ld hl,048c8h		;80ca
	ld de,00898h		;80cd
	ld a,(0ccd2h)		;80d0   ; 0xCCD2 vida maxima
	ld b,a			;80d3
	ld a,(0ccd3h)		;80d4   ; 0xCCD3 vida
	ld c,a			;80d7
	or a			;80d8
	jr nz,L_80DD		;80d9
	ld h,050h		;80db
L_80DD:
	push bc			;80dd
	call 04f24h		;80de   ; copia_hmmm: HMMM
	pop bc			;80e1
	dec c			;80e2
	jr nz,L_80E7		;80e3
	ld h,050h		;80e5
L_80E7:
	ld a,d			;80e7
	add a,008h		;80e8
	ld d,a			;80ea
	djnz L_80DD		;80eb
	ret			;80ed
suma_oro_poco_a_poco:		; Cada cuadro pasa una moneda de lo pendiente (0xCCD6) al oro (0xCCD4, hasta 8191)
	ld hl,(0ccd6h)		;80ee   ; 0xCCD6 oro pendiente
	ld a,h			;80f1   ; HL = 0?
	or l			;80f2
	ret z			;80f3
	dec hl			;80f4
	ld (0ccd6h),hl		;80f5   ; 0xCCD6 oro pendiente
	ld hl,(0ccd4h)		;80f8   ; 0xCCD4 oro
	inc hl			;80fb
	ld de,01fffh		;80fc
	call 04224h		;80ff   ; compara_hl_de: CF si HL < DE
	jr c,L_8105		;8102
	ex de,hl			;8104
L_8105:
	ld (0ccd4h),hl		;8105   ; 0xCCD4 oro
	call pinta_oro		;8108   ; pinta_oro: El oro en
	ret			;810b
oro_pendiente:		; Suma HL al oro pendiente
	ld de,(0ccd6h)		;810c   ; 0xCCD6 oro pendiente
	add hl,de			;8110
	ld (0ccd6h),hl		;8111   ; 0xCCD6 oro pendiente
	ret			;8114
pinta_oro:		; El oro en (0x28, 0xA8)
	ld de,028a8h		;8115
	ld hl,(0ccd4h)		;8118   ; 0xCCD4 oro
	call 04d9eh		;811b   ; pinta_numero_5: HL en decimal
	ret			;811e
hay_oro:		; CF si el oro es menos que DE
	ld hl,(0ccd4h)		;811f   ; 0xCCD4 oro
	call 04224h		;8122   ; compara_hl_de: CF si HL < DE
	ret			;8125
paga:		; Resta DE al oro y lo pinta
	ld hl,(0ccd4h)		;8126   ; 0xCCD4 oro
	or a			;8129   ; sin acarreo
	sbc hl,de		;812a   ; HL - DE
	ld (0ccd4h),hl		;812c   ; 0xCCD4 oro
	call pinta_oro		;812f   ; pinta_oro: El oro en
	ret			;8132
pinta_vidas_marcador:		; Las vidas (0xCCBC): 9 casillas llenas o vacias
	ld a,(0ccbch)		;8133   ; 0xCCBC vidas
	ld c,a			;8136
	ld b,009h		;8137
	call 04e5ah		;8139   ; tamano_8: Ordenes de 8 x 8
	ld de,008b0h		;813c
L_813F:
	push bc			;813f   ; una casilla de vida
	push de			;8140
	ld a,c			;8141
	or a			;8142
	ld h,058h		;8143   ; llena (0x58) mientras quedan, vacia (0x68) despues
	jr nz,L_8149		;8145
	ld h,068h		;8147
L_8149:
	ld l,0c8h		;8149
	call 04f24h		;814b   ; copia_hmmm: HMMM
	pop de			;814e
	pop bc			;814f
	ld a,d			;8150   ; 8 a la derecha
	add a,008h		;8151
	ld d,a			;8153
	ld a,c			;8154   ; una vida menos por pintar
	or a			;8155
	jr z,L_8159		;8156
	dec c			;8158
L_8159:
	djnz L_813F		;8159
	ret			;815b
botones_sueltos:		; Los botones sin pulsar y sin vuelta guardada
	xor a			;815c
	ld (0cca7h),a		;815d   ; 0xCCA7 salto el cuadro de antes
	ld (0cca8h),a		;8160   ; 0xCCA8 accion el cuadro de antes
	ld (0cd18h),a		;8163
	ret			;8166
partida_nueva:		; Todo a cero: cosas, oro, vida 5 de 5, sin botas, banderas de las puertas a 1 (la primera a 0x7F)
	xor a			;8167
	ld (0cd74h),a		;8168   ; 0xCD74 magia (cuenta)
	ld (0cd76h),a		;816b   ; 0xCD76 bombas
	ld (0cd77h),a		;816e   ; 0xCD77 frascos
	ld (0cd75h),a		;8171   ; 0xCD75 llaves
	ld hl,00000h		;8174
	ld (0ccd4h),hl		;8177   ; 0xCCD4 oro
	ld a,005h		;817a
	ld (0ccd2h),a		;817c   ; 0xCCD2 vida maxima
	ld (0ccd3h),a		;817f   ; 0xCCD3 vida
	xor a			;8182
	ld (0cd78h),a		;8183   ; 0xCD78 botas
	xor a			;8186
	ld (0cd21h),a		;8187
	ld a,000h		;818a
	ld (0ccf8h),a		;818c   ; 0xCCF8 arma
	call protagonista_inicial		;818f   ; protagonista_inicial: Quieto, en el suelo, mirando a la derecha, sin oro pendiente
	call vidas_iniciales		;8192   ; vidas_iniciales: 2 vidas y la magia inicial
	ld hl,0cfa6h		;8195   ; 0xCFA6 banderas de las puertas
	ld b,008h		;8198
	ld a,0ffh		;819a
	call 04462h		;819c   ; rellena: B bytes de A desde HL
	ld a,07fh		;819f
	ld (0cfa6h),a		;81a1   ; 0xCFA6 banderas de las puertas
	ret			;81a4
vidas_iniciales:		; 2 vidas y la magia inicial
	ld a,002h		;81a5
	ld (0ccbch),a		;81a7   ; 0xCCBC vidas
	call 07206h		;81aa   ; magia_inicial: Sin magia, arma a 0, 0xCD28 = 0, 0xCD29 = 2 y dibujos pequenos
	ret			;81ad
protagonista_inicial:		; Quieto, en el suelo, mirando a la derecha, sin oro pendiente
	ld hl,06df6h		;81ae
	ld (0ccb6h),hl		;81b1
	xor a			;81b4
	ld (0ccafh),a		;81b5   ; 0xCCAF impulso
	ld (0ccb0h),a		;81b8   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ld (0ccb9h),a		;81bb   ; 0xCCB9 paso de andar
	ld (0ccbah),a		;81be
	ld (0ccbdh),a		;81c1   ; 0xCCBD cuadros sin golpes
	ld (0ccf9h),a		;81c4   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	ld (0ccabh),a		;81c7   ; 0xCCAB accion pulsada
	ld (0ccfeh),a		;81ca
	ld (0cd09h),a		;81cd
	ld a,001h		;81d0
	ld (0ccadh),a		;81d2   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld hl,00000h		;81d5
	ld (0ccd6h),hl		;81d8   ; 0xCCD6 oro pendiente
	ret			;81db
sin_cambio_de_pantalla:		; 0xCCEE y 0xCC9E a 0
	xor a			;81dc
	ld (0cceeh),a		;81dd   ; 0xCCEE cambio de pantalla
	ld (0cc9eh),a		;81e0   ; 0xCC9E juego de casillas en el banco
	ret			;81e3
intro:		; La intro (solo en la vuelta 1): la avioneta sobre las montanas, que baja con su efecto
	ld a,(0cd1dh)		;81e4   ; 0xCD1D vuelta
	cp 001h		;81e7
	ret nz			;81e9
	call 04b62h		;81ea   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call 04c5ah		;81ed   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld a,0ffh		;81f0
	ld (0ccb8h),a		;81f2   ; 0xCCB8 postura
	ld hl,(0cc8eh)		;81f5   ; 0xCC8E entrada del mapa
	push hl			;81f8
	ld hl,0ac3fh		;81f9   ; la pantalla de la intro (b1:AC3F)
	ld (0cc8eh),hl		;81fc   ; 0xCC8E entrada del mapa
	call 055f1h		;81ff
	pop hl			;8202
	ld (0cc8eh),hl		;8203   ; 0xCC8E entrada del mapa
	ld a,02ch		;8206   ; los patrones y colores de la avioneta
	ld c,004h		;8208
	ld b,006h		;820a
	call 04b82h		;820c   ; carga_patrones_casa: carga_patrones y vuelve al banco 1
	ld a,008h		;820f
	ld c,008h		;8211
	ld b,001h		;8213
	call 04c33h		;8215   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	ld a,009h		;8218
	ld c,004h		;821a
	ld b,004h		;821c
	call 04c33h		;821e   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	xor a			;8221
	ld (0cd04h),a		;8222   ; 0xCD04 oscuridad
	ld hl,082afh		;8225
	call 05877h		;8228   ; nibbles_a_colores: 6 nibbles de HL a 0xD020
	call 0598eh		;822b   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ld a,00ch		;822e   ; el efecto 0x0C
	call 049c7h		;8230   ; efecto: Efecto A en la cuarta pista si esta libre
	ld hl,0ec28h		;8233
	ld (0cd7ah),hl		;8236
L_8239:
	call 04b62h		;8239   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call avioneta_avanza		;823c   ; avioneta_avanza: La avioneta
	call avioneta_sprites		;823f   ; avioneta_sprites: Sus tres sprites
	call 079e3h		;8242   ; una tecla la corta
	or a			;8245
	ret nz			;8246
	call 04c5ah		;8247   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld a,(0cd7bh)		;824a
	cp 090h		;824d
	jr nc,L_825A		;824f
	di			;8251
	ld hl,(0cf9bh)		;8252
	inc hl			;8255
	ld (0cf9bh),hl		;8256
	ei			;8259
L_825A:
	ld a,(0cd7bh)		;825a
	rrca			;825d   ; los 4 bits altos abajo (/ 16)
	rrca			;825e
	rrca			;825f
	rrca			;8260
	and 00fh		;8261
	cp 004h		;8263
	jr nc,L_8271		;8265
	ld c,a			;8267
	ld a,003h		;8268
	sub c			;826a
	ld (0cd04h),a		;826b   ; 0xCD04 oscuridad
	call 0598ah		;826e   ; paleta_12: Los 12 primeros colores con la oscuridad de 0xCD04
L_8271:
	ld a,(0cd7bh)		;8271
	or a			;8274
	jr nz,L_8239		;8275
	call 04b62h		;8277   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call 04c5ah		;827a   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld a,001h		;827d   ; la cancion 1 y el mensaje 0x46 (la historia)
	call 0497eh		;827f   ; pon_cancion: Cancion A
	ld de,00605h		;8282
	ld l,046h		;8285
	call 051cfh		;8287   ; mensaje: Escribe el mensaje L en DE
	ret c			;828a
	ld b,0f0h		;828b   ; 240 + 200 cuadros o una tecla
	call 044c8h		;828d   ; espera_o_tecla: Espera B cuadros
	jr c,L_829F		;8290
	ld b,0c8h		;8292
	call 044c8h		;8294   ; espera_o_tecla: Espera B cuadros
	jr c,L_829F		;8297
	call baja_volumen		;8299   ; baja_volumen: Baja el volumen de los tres canales un paso cada 30 cuadros hasta 8
	call 05934h		;829c   ; funde_a_negro_desde: Fundido a negro desde la oscuridad de 0xCD04
L_829F:
	ret			;829f
baja_volumen:		; Baja el volumen de los tres canales un paso cada 30 cuadros hasta 8
	call atenua_canales		;82a0   ; atenua_canales: Un paso mas de atenuacion en los tres canales
	push af			;82a3
	ld b,01eh		;82a4
	call 044c2h		;82a6   ; espera_cuadros: Espera B cuadros
	pop af			;82a9
	cp 008h		;82aa
	jr nz,baja_volumen		;82ac
	ret			;82ae

; ----------------------------------------------------------------------
; DATOS colores_intro: Los colores de la intro (nibbles)
;   0x82af..0x82b2  (3 bytes)
DATA_82AF:
	defb 002h,021h,044h	; 82af

; ======================================================================
; CODIGO 0x82b2..0x8a50  (1950 bytes)
; ======================================================================


atenua_canales:		; Un paso mas de atenuacion en los tres canales (hasta 15); A = la mayor
	di			;82b2
	ld c,000h		;82b3
	ld hl,0cf6dh		;82b5
	call atenua_uno		;82b8   ; atenua_uno: Un paso en
	ld hl,0cf7fh		;82bb
	call atenua_uno		;82be   ; atenua_uno: Un paso en
	ld hl,0cf91h		;82c1
	call atenua_uno		;82c4   ; atenua_uno: Un paso en
	ei			;82c7
	ld a,c			;82c8
	ret			;82c9
atenua_uno:		; Un paso en (HL), y C = el mayor
	ld a,(hl)			;82ca
	cp 00fh		;82cb
	jr z,L_82D1		;82cd
	inc a			;82cf
	ld (hl),a			;82d0
L_82D1:
	cp c			;82d1
	jr c,L_82D5		;82d2
	ld c,a			;82d4
L_82D5:
	ret			;82d5
avioneta_avanza:		; La avioneta (0xCD7A): baja una linea cada 4 cuadros (cada 2 mas abajo de 0x80) y avanza
	ld hl,(0cd7ah)		;82d6
	dec h			;82d9   ; una linea mas abajo
	ld a,h			;82da
	cp 080h		;82db   ; por encima de 0x80, cada 4 cuadros avanza; por debajo, cada 2
	ld c,003h		;82dd
	jr nc,L_82E3		;82df
	ld c,001h		;82e1
L_82E3:
	and c			;82e3
	jr nz,L_82E7		;82e4
	inc l			;82e6
L_82E7:
	ld (0cd7ah),hl		;82e7
	ret			;82ea
avioneta_sprites:		; Sus tres sprites (0xCDA0): la helice (0xC0/0xC4 alternando) y el cuerpo (0xB0)
	ld hl,0cda0h		;82eb
	ld de,(0cd7ah)		;82ee
	ld a,(0cd7bh)		;82f2
	rlca			;82f5
	and 004h		;82f6
	add a,0c0h		;82f8
	ld c,a			;82fa
	call sprite_uno		;82fb   ; sprite_uno: Un atributo
	ld c,0b0h		;82fe
	call sprite_par		;8300   ; sprite_par: Dos atributos
	call sprite_par		;8303   ; sprite_par: Dos atributos
	ret			;8306

; ----------------------------------------------------------------------
; ===== El golpe del arma: 0xCCF9 (1 preparando, 2 golpeando) y su caja en 0xD1D8 =====
; ----------------------------------------------------------------------
golpea:		; En el suelo, con la accion y sin arriba solo: prepara el golpe (8 cuadros)
	ld a,(0ccb0h)		;8307   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 002h		;830a
	jr nc,sin_golpe		;830c
	ld a,(0ccf9h)		;830e   ; ya golpeando
	or a			;8311
	jr nz,golpe_en_marcha		;8312
	ld a,(0ccabh)		;8314   ; 0xCCAB accion pulsada
	or a			;8317
	ret z			;8318
	ld a,(0cca6h)		;8319   ; arriba solo es la bomba
	and 00bh		;831c
	cp 008h		;831e
	ret z			;8320
	ld a,001h		;8321
	ld (0ccf9h),a		;8323   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	ld a,008h		;8326
	ld (0ccfah),a		;8328
	ret			;832b
sin_golpe:		; Acaba el golpe y quita los empujones de los objetos
	xor a			;832c
	ld (0ccf9h),a		;832d   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	ld (0ccfeh),a		;8330
	call apaga_bit7_de_1A		;8333   ; apaga_bit7_de_1A: Quita el bit 7 de +1A en los 12 objetos
	ret			;8336
golpe_en_marcha:		; Preparando: al acabar (o soltando) golpea 28 cuadros con el efecto 2; golpeando, mientras se mantenga (30 en el aire)
	ld hl,0ccfah		;8337
	cp 001h		;833a
	jr nz,L_8355		;833c
	ld a,(0ccach)		;833e   ; 0xCCAC accion mantenida
	or a			;8341
	jr z,L_8346		;8342
	dec (hl)			;8344
	ret nz			;8345
L_8346:
	ld (hl),01ch		;8346
	ld hl,0ccf9h		;8348   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	inc (hl)			;834b
	ld a,002h		;834c
	call 049bah		;834e   ; efecto_si_otro: Efecto A salvo que sea el mismo que suena
	call punto_del_golpe		;8351   ; punto_del_golpe: El sentido y la posicion del golpe
	ret			;8354
L_8355:
	push hl			;8355
	call punto_del_golpe		;8356   ; punto_del_golpe: El sentido y la posicion del golpe
	pop hl			;8359
	ld a,(0ccach)		;835a   ; 0xCCAC accion mantenida
	or a			;835d
	jr z,L_836C		;835e
	dec (hl)			;8360
	ret nz			;8361
	ld a,(0ccb0h)		;8362   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 001h		;8365
	jr nz,L_836C		;8367
	ld (hl),01eh		;8369
	ret			;836b
L_836C:
	jr sin_golpe		;836c
punto_del_golpe:		; El sentido y la posicion del golpe (0xCCFB, 0xCCFC); agachado (0x0B), 5 mas abajo
	ld a,(0ccadh)		;836e   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld (0ccfbh),a		;8371
	ld hl,(0cca1h)		;8374   ; 0xCCA1 Y del protagonista
	ld a,(0ccb8h)		;8377   ; 0xCCB8 postura
	cp 00bh		;837a
	jr nz,L_8382		;837c
	ld a,l			;837e
	add a,005h		;837f
	ld l,a			;8381
L_8382:
	ld (0ccfch),hl		;8382
	ret			;8385
caja_del_golpe:		; La caja del golpe en 0xD1D8 (con arma y golpeando; no en los bordes): +1/+2 a +0E/+0F y el sentido
	ld ix,0d1d8h		;8386   ; 0xD1D8 caja del golpe
	ld (ix+000h),000h		;838a   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ld a,(0ccf8h)		;838e   ; 0xCCF8 arma
	or a			;8391
	ret z			;8392
	ld a,(0ccf9h)		;8393   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	cp 002h		;8396
	ret nz			;8398
	call golpe_en_el_borde		;8399   ; golpe_en_el_borde: CF si golpea hacia fuera de la pantalla
	ret c			;839c
	call tamano_del_golpe		;839d   ; tamano_del_golpe: El alcance del golpe
	ld a,(0cca5h)		;83a0   ; agachado: 6 mas abajo
	or a			;83a3
	ld c,001h		;83a4
	jr z,L_83AA		;83a6
	ld c,006h		;83a8
L_83AA:
	ld (ix+000h),040h		;83aa   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ld (ix+003h),002h		;83ae   ; +0x03 lo que hace (0 magia, 1 bomba, 2 punto)
	ld a,(0cca1h)		;83b2   ; 0xCCA1 Y del protagonista
	add a,l			;83b5
	add a,c			;83b6
	ld (ix+001h),a		;83b7   ; +0x01 caja: Y
	ld a,(0cca2h)		;83ba   ; 0xCCA2 X del protagonista
	add a,h			;83bd
	ld (ix+002h),a		;83be   ; +0x02 caja: X
	ld a,(0cca1h)		;83c1   ; 0xCCA1 Y del protagonista
	add a,e			;83c4
	add a,c			;83c5
	ld (ix+00eh),a		;83c6   ; +0x0E caja: Y de abajo
	ld a,(0cca2h)		;83c9   ; 0xCCA2 X del protagonista
	add a,d			;83cc
	ld (ix+00fh),a		;83cd   ; +0x0F caja: X de la derecha
	ld a,(0ccadh)		;83d0   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;83d3
	ld a,001h		;83d5
	jr z,L_83DB		;83d7
	ld a,0ffh		;83d9
L_83DB:
	ld (ix+006h),a		;83db   ; +0x06 sentido / fuerza
	ret			;83de
tamano_del_golpe:		; El alcance del golpe (L, E arriba-abajo y H, D izquierda-derecha): normal o con el arma fuerte (0xCCFF)
	ld a,(0ccffh)		;83df   ; 0xCCFF arma fuerte
	or a			;83e2
	jr nz,L_83F8		;83e3
	ld l,00dh		;83e5
	ld e,00eh		;83e7
	ld h,010h		;83e9
	ld d,017h		;83eb
	ld a,(0ccadh)		;83ed   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;83f0
	ret z			;83f2
	ld h,0f8h		;83f3
	ld d,0ffh		;83f5
	ret			;83f7
L_83F8:
	ld l,00bh		;83f8
	ld e,00fh		;83fa
	ld h,010h		;83fc
	ld d,01dh		;83fe
	ld a,(0ccadh)		;8400   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;8403
	ret z			;8405
	ld h,0f2h		;8406
	ld d,0ffh		;8408
	ret			;840a
golpe_en_el_borde:		; CF si golpea hacia fuera de la pantalla
	ld hl,(0cca1h)		;840b   ; 0xCCA1 Y del protagonista
	ld a,(0ccadh)		;840e   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;8411
	ld a,h			;8413
	jr nz,L_841C		;8414
	cp 0e8h		;8416
	jr nc,L_8422		;8418
	or a			;841a
	ret			;841b
L_841C:
	cp 010h		;841c
	jr c,L_8422		;841e
	or a			;8420
	ret			;8421
L_8422:
	scf			;8422   ; acarreo: si
	ret			;8423
arma_brilla:		; Con el arma fuerte, el color del sprite 0 alterna 0x0E y 0x0F cada cuadro
	ld a,(0ccffh)		;8424   ; 0xCCFF arma fuerte
	or a			;8427
	ret z			;8428
	ld hl,0cd00h		;8429
	inc (hl)			;842c
	bit 0,(hl)		;842d
	ld a,00eh		;842f
	jr z,L_8435		;8431
L_8433:
	ld a,00fh		;8433
L_8435:
	ld de,07400h		;8435
	ld b,010h		;8438
	call 050d4h		;843a   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;843d
	ret			;843e
arma_fuerte:		; El arma fuerte (0xCCFF = FF) y sus patrones
	ld a,0ffh		;843f
	jr L_8444		;8441
arma_normal:		; El arma normal y sus patrones
	xor a			;8443
L_8444:
	ld (0ccffh),a		;8444   ; 0xCCFF arma fuerte
	call 07878h		;8447   ; patrones_protagonista_extra: Los patrones del banco 4
	call L_8433		;844a
	xor a			;844d
	ld (0cd00h),a		;844e
	ret			;8451
marca_en_el_borde:		; Pone el bit 6 de +0 si el objeto esta en un borde (X 0 o >= 0xEE)
	ld a,(ix+003h)		;8452   ; +0x03 X
	or a			;8455
	jr z,L_845B		;8456
	cp 0eeh		;8458
	ret c			;845a
L_845B:
	set 6,(ix+000h)		;845b   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret			;845f
de_frente:		; CF si el objeto esta delante del protagonista segun donde mira
	ld a,(0ccadh)		;8460   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;8463
	ld a,001h		;8465
	jr z,L_846B		;8467
	ld a,0ffh		;8469
L_846B:
	cp (ix+008h)		;846b   ; +0x08 sentido en X (1 / -1)
	ret z			;846e
	cp 0ffh		;846f
	jr z,L_847A		;8471
	ld a,(0cca2h)		;8473   ; 0xCCA2 X del protagonista
	cp (ix+003h)		;8476   ; +0x03 X
	ret			;8479
L_847A:
	ld a,(0cca2h)		;847a   ; 0xCCA2 X del protagonista
	cp (ix+003h)		;847d   ; +0x03 X
	ccf			;8480
	ret			;8481
recoge_si_es:		; Si el tipo es A: lee 3 bytes de HL (+25, +14, +11) y Z
	cp (ix+001h)		;8482   ; +0x01 tipo (b0:5E18)
	ret nz			;8485
	call 0586bh		;8486   ; los 3 bytes de antes
	ld a,(hl)			;8489
	inc hl			;848a
	ld (ix+025h),a		;848b   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ld a,(hl)			;848e
	inc hl			;848f
	ld (ix+014h),a		;8490   ; +0x14 vida
	ld a,(hl)			;8493
	inc hl			;8494
	ld (ix+011h),a		;8495   ; +0x11 lo que deja (b0:7636)
	xor a			;8498
	ret			;8499
rebota_en_x:		; Si el objeto llega al borde (X >= 0xEE yendo a la derecha, X < 2 a la izquierda) le da la vuelta
	ld a,(ix+003h)		;849a   ; +0x03 X
	bit 7,(ix+008h)		;849d   ; yendo a la izquierda?
	jr nz,L_84A8		;84a1
	cp 0eeh		;84a3   ; borde derecho
	ret c			;84a5
	jr L_84AB		;84a6
L_84A8:
	cp 002h		;84a8   ; borde izquierdo
	ret nc			;84aa
L_84AB:
	call da_la_vuelta_x		;84ab   ; da_la_vuelta_x: Sentido en X
	ret			;84ae
rumbo_al_protagonista:		; Sentido (D, E: -1/+1) y pasos hacia el protagonista: el eje mas lejano manda
	call distancia_x		;84af   ; distancia en X
	ld b,a			;84b2
	call distancia_y		;84b3   ; distancia en Y
	ld c,a			;84b6
	ld d,000h		;84b7
	ld a,b			;84b9   ; B = la menor, C = la mayor; D = 1 si la mayor es la Y
	cp c			;84ba
	jr c,L_84C1		;84bb
	ld b,c			;84bd
	ld c,a			;84be
	ld d,001h		;84bf
L_84C1:
	push de			;84c1
	ld a,c			;84c2   ; umbrales: la mayor / 4 y / 8
	srl a		;84c3
	srl a		;84c5
	ld d,a			;84c7
	srl a		;84c8
	ld e,a			;84ca
	ld hl,000ffh		;84cb   ; H/L = pasos en cada eje segun la proporcion de las dos distancias
	call supera_umbral		;84ce   ; supera_umbral: CF si B
	jr c,L_84EE		;84d1
	ld hl,022fdh		;84d3
	call supera_umbral		;84d6   ; supera_umbral: CF si B
	jr c,L_84EE		;84d9
	ld hl,025dfh		;84db
	call supera_umbral		;84de   ; supera_umbral: CF si B
	jr c,L_84EE		;84e1
	ld hl,055ddh		;84e3
	call supera_umbral		;84e6   ; supera_umbral: CF si B
	jr c,L_84EE		;84e9
	ld hl,05b5bh		;84eb
L_84EE:
	pop de			;84ee
	rrc d		;84ef   ; si la mayor era la Y, cambia los pasos de eje
	jr nc,L_84F6		;84f1
	ld a,h			;84f3
	ld h,l			;84f4
	ld l,a			;84f5
L_84F6:
	call sentido_x_al_protagonista		;84f6   ; D = sentido en X
	ld d,a			;84f9
	call sentido_y_al_protagonista		;84fa   ; E = sentido en Y
	ld e,a			;84fd
	ret			;84fe
supera_umbral:		; CF si B (la menor) es menor que E; si no, E sube D y sigue
	ld a,b			;84ff   ; la menor llega al umbral?
	cp e			;8500
	ret c			;8501
	ld a,d			;8502   ; el umbral sube D
	add a,e			;8503
	ld e,a			;8504
	or a			;8505
	ret			;8506
avanza_por_mascara:		; Rota las mascaras de velocidad (+31 Y, +32 X): cada bit que sale avanza un paso doble
	rlc (ix+031h)		;8507   ; +0x31 mascara de velocidad Y
	call c,avanza_y_doble		;850b   ; avanza_y_doble: Suma a la Y dos veces el sentido
	rlc (ix+032h)		;850e   ; +0x32 mascara de velocidad X
	call c,avanza_x_doble		;8512   ; avanza_x_doble: Suma a la X dos veces el sentido
	ret			;8515
avanza_por_mascara_1:		; Como avanza_por_mascara, de un paso
	rlc (ix+031h)		;8516   ; +0x31 mascara de velocidad Y
	call c,avanza_y		;851a   ; avanza_y: Suma a la Y el sentido
	rlc (ix+032h)		;851d   ; +0x32 mascara de velocidad X
	call c,avanza_x		;8521   ; avanza_x: Suma a la X el sentido
	ret			;8524
pon_ritmo_animacion:		; A = cuadros por dibujo: cuenta (+1F) y recarga (+20)
	ld (ix+01fh),a		;8525   ; +0x1F cuenta del dibujo
	ld (ix+020h),a		;8528   ; +0x20 cuadros por dibujo
	ret			;852b
pon_ritmo_movimiento:		; A = cuadros por paso: cuenta (+0E) y recarga (+26)
	ld (ix+00eh),a		;852c   ; +0x0E cuenta del paso
	ld (ix+026h),a		;852f   ; +0x26 cuadros por paso
	ret			;8532
alinea_y_16:		; Y a multiplo de 16 (casilla)
	ld a,(ix+002h)		;8533   ; +0x02 Y
	and 0f0h		;8536
	ld (ix+002h),a		;8538   ; +0x02 Y
	ret			;853b
avanza_x:		; Suma a la X el sentido (+8)
	ld a,(ix+008h)		;853c   ; +0x08 sentido en X (1 / -1)
	jr L_8545		;853f
avanza_x_doble:		; Suma a la X dos veces el sentido (+8)
	ld a,(ix+008h)		;8541   ; +0x08 sentido en X (1 / -1)
	add a,a			;8544
L_8545:
	add a,(ix+003h)		;8545   ; +0x03 X
	ld (ix+003h),a		;8548   ; +0x03 X
	ret			;854b
avanza_y:		; Suma a la Y el sentido (+9)
	ld a,(ix+009h)		;854c   ; +0x09 sentido en Y (1 / -1)
	jr L_8555		;854f
avanza_y_doble:		; Suma a la Y dos veces el sentido (+9)
	ld a,(ix+009h)		;8551   ; +0x09 sentido en Y (1 / -1)
	add a,a			;8554
L_8555:
	add a,(ix+002h)		;8555   ; +0x02 Y
	ld (ix+002h),a		;8558   ; +0x02 Y
	ret			;855b
L_855C:
	dec (ix+02ch)		;855c   ; +0x2C cuenta del ritmo
	ret nz			;855f
	ld a,(ix+02dh)		;8560   ; +0x2D recarga del ritmo
	ld (ix+02ch),a		;8563   ; +0x2C cuenta del ritmo
	rlc (ix+02eh)		;8566   ; +0x2E mascara del ritmo
	ret			;856a
L_856B:
	ld a,(ix+02ch)		;856b   ; +0x2C cuenta del ritmo
	cp 001h		;856e
	ret nz			;8570
	ld a,(ix+02eh)		;8571   ; +0x2E mascara del ritmo
	rrca			;8574
	ret			;8575
L_8576:
	ld iy,0d25bh		;8576   ; 0xD25B fichas de los objetos
	ld de,00034h		;857a
	ld b,00ch		;857d
L_857F:
	or a			;857f
	bit 7,(iy+000h)		;8580
	ret z			;8584
	add iy,de		;8585
	djnz L_857F		;8587
	scf			;8589   ; acarreo: si
	ret			;858a
L_858B:
	ld a,(ix+003h)		;858b   ; +0x03 X
	cp 0e0h		;858e
	ret nz			;8590
	ld (ix+003h),0eeh		;8591   ; +0x03 X
	ld (ix+02bh),0eeh		;8595   ; +0x2B X de salida
	ret			;8599
L_859A:
	ld d,001h		;859a
	jr L_85A0		;859c
L_859E:
	ld d,000h		;859e
L_85A0:
	bit 6,(ix+000h)		;85a0   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	jr z,L_85E3		;85a4
	ld a,(ix+029h)		;85a6   ; +0x29 espera
	or a			;85a9
	jr z,L_85B1		;85aa
	dec (ix+029h)		;85ac   ; +0x29 espera
	jr L_85E5		;85af
L_85B1:
	ld a,(0cd20h)		;85b1
	or a			;85b4
	jr nz,L_85E5		;85b5
	ld a,0ffh		;85b7
	rrc d		;85b9
	call c,distancia_x		;85bb   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 032h		;85be
	jr c,L_85E5		;85c0
	ld a,0ffh		;85c2
	rrc d		;85c4
	call c,distancia_y		;85c6   ; distancia_y: A = |Y del protagonista + 6 - Y del objeto|
	cp 032h		;85c9
	jr c,L_85E5		;85cb
	call L_85E7		;85cd
	call encara_x		;85d0   ; encara_x: Sentido en X hacia el protagonista
	call encara_y		;85d3   ; encara_y: Sentido en Y hacia el protagonista
	res 6,(ix+000h)		;85d6   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ld (ix+028h),000h		;85da   ; +0x28 estado
	ld a,01eh		;85de
	ld (0cd20h),a		;85e0
L_85E3:
	or a			;85e3
	ret			;85e4
L_85E5:
	scf			;85e5   ; acarreo: si
	ret			;85e6
L_85E7:
	ld l,(ix+02ah)		;85e7   ; +0x2A Y de salida
	ld (ix+002h),l		;85ea   ; +0x02 Y
	ld h,(ix+02bh)		;85ed   ; +0x2B X de salida
	ld (ix+003h),h		;85f0   ; +0x03 X
	ret			;85f3
fuera_de_la_zona:		; CF si el objeto se sale: X + ancho pasa de 0xFF, o Y + alto pasa de 0x90
	ld a,(ix+003h)		;85f4   ; +0x03 X
	inc a			;85f7
	add a,(ix+01ch)		;85f8   ; +0x1C ancho
	ret c			;85fb   ; por la derecha
	ld a,(ix+002h)		;85fc   ; +0x02 Y
	add a,(ix+01dh)		;85ff   ; +0x1D alto
	cp 090h		;8602   ; por abajo (0x90: el suelo de la zona de juego)
	ccf			;8604
	ret			;8605
mira_al_protagonista:		; CF si el objeto va hacia el protagonista (X de 0xCCA2 contra la suya y su sentido)
	ld a,(0cca2h)		;8606   ; 0xCCA2 X del protagonista
	sub (ix+003h)		;8609   ; +0x03 X
	jr nc,L_8616		;860c
	bit 7,(ix+008h)		;860e   ; +0x08 sentido en X (1 / -1)
	jr z,L_861E		;8612
	scf			;8614   ; acarreo: si
	ret			;8615
L_8616:
	bit 7,(ix+008h)		;8616   ; +0x08 sentido en X (1 / -1)
	jr nz,L_861E		;861a
	scf			;861c   ; acarreo: si
	ret			;861d
L_861E:
	or a			;861e
	ret			;861f
pon_recorrido:		; HL = tabla de recorridos (+12/+13); empieza por el 0 (+15) y lo carga
	ld (ix+012h),l		;8620   ; +0x12 tabla de recorridos / destino (bajo)
	ld (ix+013h),h		;8623   ; +0x13 tabla de recorridos / destino (alto)
	ld (ix+015h),000h		;8626   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;862a   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;862d
carga_recorrido:		; +0C/+0D = la palabra +15 de la tabla de recorridos
	ld e,(ix+012h)		;862e   ; +0x12 tabla de recorridos / destino (bajo)
	ld d,(ix+013h)		;8631   ; +0x13 tabla de recorridos / destino (alto)
	ld l,(ix+015h)		;8634   ; +0x15 recorrido elegido / vida pintada
	ld h,000h		;8637
	add hl,hl			;8639   ; * 2: palabras
	add hl,de			;863a
	ld e,(hl)			;863b   ; DE = la palabra de (HL)
	inc hl			;863c
	ld d,(hl)			;863d
	ld (ix+00ch),e		;863e   ; +0x0C recorrido (bajo)
	ld (ix+00dh),d		;8641   ; +0x0D recorrido (alto)
	ret			;8644
recorrido2_en_x:		; Paso del segundo recorrido (+2F) aplicado a la X con el sentido
	call paso_de_recorrido2		;8645   ; paso_de_recorrido2: A = el siguiente byte del segundo recorrido
	jr L_864D		;8648
recorrido_en_x:		; Paso del recorrido (+0C) aplicado a la X con el sentido (+8)
	call paso_de_recorrido		;864a   ; paso_de_recorrido: A = el siguiente byte del recorrido de +0C/+0D
L_864D:
	bit 7,(ix+008h)		;864d   ; hacia la izquierda: el paso cambia de signo
	jr z,L_8655		;8651
	neg		;8653
L_8655:
	add a,(ix+003h)		;8655   ; +0x03 X
	ld (ix+003h),a		;8658   ; +0x03 X
	ret			;865b
recorrido_en_y_con_sentido:		; Paso del recorrido aplicado a la Y con el sentido (+9)
	call paso_de_recorrido		;865c   ; paso_de_recorrido: A = el siguiente byte del recorrido de +0C/+0D
	bit 7,(ix+009h)		;865f   ; +0x09 sentido en Y (1 / -1)
	jr z,L_8667		;8663
	neg		;8665
L_8667:
	add a,(ix+002h)		;8667   ; +0x02 Y
	ld (ix+002h),a		;866a   ; +0x02 Y
	ret			;866d
recorrido_en_y:		; Paso del recorrido (+0C) sumado a la Y
	call paso_de_recorrido		;866e   ; paso_de_recorrido: A = el siguiente byte del recorrido de +0C/+0D
	add a,(ix+002h)		;8671   ; +0x02 Y
	ld (ix+002h),a		;8674   ; +0x02 Y
	ret			;8677
paso_de_recorrido:		; A = el siguiente byte del recorrido de +0C/+0D (interpretando 80/81/82)
	ld l,(ix+00ch)		;8678   ; +0x0C recorrido (bajo)
	ld h,(ix+00dh)		;867b   ; +0x0D recorrido (alto)
	call lee_recorrido		;867e   ; lee_recorrido: Un byte de un recorrido
guarda_recorrido:		; Guarda HL en +0C/+0D
	ld (ix+00ch),l		;8681   ; +0x0C recorrido (bajo)
	ld (ix+00dh),h		;8684   ; +0x0D recorrido (alto)
	ret			;8687
recorrido2_x:		; Paso del segundo recorrido sumado a la X
	call paso_de_recorrido2		;8688   ; paso_de_recorrido2: A = el siguiente byte del segundo recorrido
	add a,(ix+003h)		;868b   ; +0x03 X
	ld (ix+003h),a		;868e   ; +0x03 X
	ret			;8691
paso_de_recorrido2:		; A = el siguiente byte del segundo recorrido (+2F/+30)
	ld l,(ix+02fh)		;8692   ; +0x2F segundo recorrido (bajo)
	ld h,(ix+030h)		;8695   ; +0x30 segundo recorrido (alto)
	call lee_recorrido		;8698   ; lee_recorrido: Un byte de un recorrido
guarda_recorrido2:		; Guarda HL en +2F/+30
	ld (ix+02fh),l		;869b   ; +0x2F segundo recorrido (bajo)
	ld (ix+030h),h		;869e   ; +0x30 segundo recorrido (alto)
	ret			;86a1
lee_recorrido:		; Un byte de un recorrido: 80 = repetir el de antes, 81 nn = saltar a nn, 82 = marca (+0 bit 4)
	res 4,(ix+000h)		;86a2   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
L_86A6:
	ld a,(hl)			;86a6
	cp 080h		;86a7   ; 0x80: vuelve atras y repite
	jr nz,L_86AE		;86a9
	dec hl			;86ab
	jr L_86A6		;86ac
L_86AE:
	cp 081h		;86ae   ; 0x81: la palabra de detras es la nueva direccion
	jr nz,L_86B9		;86b0
	inc hl			;86b2
	ld e,(hl)			;86b3   ; DE = la palabra de (HL)
	inc hl			;86b4
	ld d,(hl)			;86b5
	ex de,hl			;86b6
	jr L_86A6		;86b7
L_86B9:
	cp 082h		;86b9   ; 0x82: pone la marca (bit 4 de +0) y sigue
	jr nz,L_86C4		;86bb
	set 4,(ix+000h)		;86bd   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	inc hl			;86c1
	jr L_86A6		;86c2
L_86C4:
	ld a,(hl)			;86c4   ; cualquier otro: el paso
	inc hl			;86c5
	ld d,a			;86c6
	ret			;86c7
recorrido_y_al_azar:		; Entre 1 y 32 pasos del recorrido en Y de golpe (azar de b0:790F)
	call 0790fh		;86c8   ; azar: Un numero al azar
	and 01fh		;86cb
	inc a			;86cd
	ld b,a			;86ce
L_86CF:
	push bc			;86cf
	call recorrido_en_y		;86d0   ; recorrido_en_y: Paso del recorrido
	pop bc			;86d3
	djnz L_86CF		;86d4
	ret			;86d6
cuenta_paso_x:		; Cuenta los cuadros del paso (+0E); al acabar recarga (+26), avanza en X y CF
	or a			;86d7
	dec (ix+00eh)		;86d8   ; +0x0E cuenta del paso
	ret nz			;86db
	ld a,(ix+026h)		;86dc   ; +0x26 cuadros por paso
	ld (ix+00eh),a		;86df   ; +0x0E cuenta del paso
	call avanza_x		;86e2   ; avanza_x: Suma a la X el sentido
	scf			;86e5   ; acarreo: si
	ret			;86e6
cuenta_paso_y:		; Cuenta los cuadros del paso (+0E); al acabar recarga (+26), avanza en Y y CF
	or a			;86e7
	dec (ix+00eh)		;86e8   ; +0x0E cuenta del paso
	ret nz			;86eb
	ld a,(ix+026h)		;86ec   ; +0x26 cuadros por paso
	ld (ix+00eh),a		;86ef   ; +0x0E cuenta del paso
	call avanza_y		;86f2   ; avanza_y: Suma a la Y el sentido
	scf			;86f5   ; acarreo: si
	ret			;86f6
anima:		; Cuenta los cuadros del dibujo (+1F); al acabar suma 1 al contador de dibujos (+1E) y recarga (+20)
	ld a,001h		;86f7
	jr L_86FE		;86f9
anima_con_sentido:		; Como anima, sumando el sentido (+8) al contador de dibujos
	ld a,(ix+008h)		;86fb   ; +0x08 sentido en X (1 / -1)
L_86FE:
	dec (ix+01fh)		;86fe   ; +0x1F cuenta del dibujo
	ret nz			;8701
	add a,(ix+01eh)		;8702   ; +0x1E contador de dibujos
	ld (ix+01eh),a		;8705   ; +0x1E contador de dibujos
	ld a,(ix+020h)		;8708   ; +0x20 cuadros por dibujo
	ld (ix+01fh),a		;870b   ; +0x1F cuenta del dibujo
	ret			;870e
dibujo_de_2:		; Dibujo del objeto con un ciclo de 2 (contador & 1)
	call L_8733		;870f
dibujo_n:		; Dibujo = base (+5) + A * paso (+22), mas el desplazamiento de la izquierda (+21) si mira a la derecha
	ld b,a			;8712
	inc b			;8713
	xor a			;8714
L_8715:
	dec b			;8715
	jr z,L_871D		;8716
	add a,(ix+022h)		;8718   ; +0x22 paso entre dibujos
	jr L_8715		;871b
L_871D:
	add a,(ix+005h)		;871d   ; +0x05 primer patron (dibujo base)
	bit 7,(ix+008h)		;8720   ; mirando a la izquierda: sin desplazamiento
	ret nz			;8724
	add a,(ix+021h)		;8725   ; +0x21 desplazamiento del dibujo mirando a la derecha
	ret			;8728
dibujo_de_ciclo:		; Dibujo con el ciclo de b0:7907 (contador)
	call L_8739		;8729
	jr dibujo_n		;872c
dibujo_de_4:		; Dibujo con un ciclo de 4 (contador & 3)
	call L_8740		;872e
	jr dibujo_n		;8731
L_8733:
	ld a,(ix+01eh)		;8733   ; +0x1E contador de dibujos
	and 001h		;8736
	ret			;8738
L_8739:
	ld a,(ix+01eh)		;8739   ; +0x1E contador de dibujos
	call 07907h		;873c   ; ciclo_de_3: A & 3, con el 3 convertido en 1
	ret			;873f
L_8740:
	ld a,(ix+01eh)		;8740   ; +0x1E contador de dibujos
	and 003h		;8743
	ret			;8745
pon_sprites:		; Escribe el objeto en la tabla de atributos (+6/+7): columnas de 16 segun el alto (+1D) y el ancho (+1C)
	call prepara_sprites		;8746   ; prepara_sprites: C = dibujo * 4
	ld b,(ix+01dh)		;8749   ; filas de 16 = alto / 16
	srl b		;874c
	srl b		;874e
	srl b		;8750
	srl b		;8752
L_8754:
	push de			;8754
	call sprite_par		;8755   ; la primera columna (dos sprites: color y contorno)
	ld a,(ix+01ch)		;8758   ; +0x1C ancho
	cp 010h		;875b   ; 16 de ancho: una columna
	jr z,L_876C		;875d
	call sprite_par		;875f   ; sprite_par: Dos atributos
	ld a,(ix+01ch)		;8762   ; +0x1C ancho
	cp 020h		;8765   ; 32 de ancho: dos
	jr z,L_876C		;8767
	call sprite_par		;8769   ; sprite_par: Dos atributos
L_876C:
	pop de			;876c
	ld a,e			;876d   ; la fila de debajo
	add a,010h		;876e
	ld e,a			;8770
	cp 0dfh		;8771   ; fuera de la pantalla por abajo (0xDF...): se acaba
	jr nc,L_8778		;8773
	cp 07fh		;8775
	ret nc			;8777
L_8778:
	djnz L_8754		;8778
	ret			;877a
prepara_sprites:		; C = dibujo * 4 (numero de patron), HL = sus atributos (+6/+7), E = Y, D = X
	add a,a			;877b   ; * 4
	add a,a			;877c
	ld c,a			;877d
	ld l,(ix+006h)		;877e   ; +0x06 atributos (baja)
	ld h,(ix+007h)		;8781   ; +0x07 atributos (alta)
	ld e,(ix+002h)		;8784   ; +0x02 Y
	ld d,(ix+003h)		;8787   ; +0x03 X
	dec e			;878a
	inc e			;878b
	ret			;878c
sprite_par:		; Dos atributos (Y, X, patron) seguidos con el patron + 4 y la X + 16
	ld (hl),e			;878d   ; Y
	inc hl			;878e
	ld (hl),d			;878f   ; X
	inc hl			;8790
	ld (hl),c			;8791   ; patron
	inc hl			;8792
	inc hl			;8793
	ld a,c			;8794
	add a,004h		;8795
	ld c,a			;8797
L_8798:
	ld (hl),e			;8798   ; un atributo: Y, X, patron
	inc hl			;8799
	ld (hl),d			;879a
	inc hl			;879b
	ld (hl),c			;879c
	inc hl			;879d
	inc hl			;879e
	ld a,c			;879f   ; el patron siguiente (+4)
	add a,004h		;87a0
	ld c,a			;87a2
	ld a,d			;87a3
	add a,010h		;87a4   ; la siguiente columna, 16 a la derecha
	ld d,a			;87a6
	ret			;87a7
sprite_uno:		; Un atributo: Y, X, patron
	ld (hl),e			;87a8   ; Y
	inc hl			;87a9
	ld (hl),d			;87aa   ; X
	inc hl			;87ab
	ld (hl),c			;87ac   ; patron
	inc hl			;87ad
	inc hl			;87ae
	ret			;87af
sprite_uno_mas:		; Un atributo y el patron siguiente (+4)
	call sprite_uno		;87b0   ; sprite_uno: Un atributo
	ld a,c			;87b3
	add a,004h		;87b4
	ld c,a			;87b6
	ret			;87b7
crea_objeto_2:		; crea_objeto con el modo 2 (A en 0xCD67)
	ld (0cd67h),a		;87b8
	ld a,002h		;87bb
	jr L_87C4		;87bd
crea_objeto:		; Rellena la ficha desde el descriptor de HL (modo 1: con desplazamiento de dibujo a la derecha)
	ld a,001h		;87bf
	jr L_87C4		;87c1
crea_objeto_0:		; Rellena la ficha desde el descriptor de HL (modo 0)
	xor a			;87c3
L_87C4:
	ld (0ccf6h),a		;87c4   ; el modo en 0xCCF6
	ld b,(hl)			;87c7   ; B = primer byte, D = segundo
	inc hl			;87c8
	ld d,(hl)			;87c9
	inc hl			;87ca
	bit 7,d		;87cb   ; D bit 7: lleva un byte mas para 0xCD1F
	jr z,L_87D4		;87cd
	ld a,(hl)			;87cf
	inc hl			;87d0
	ld (0cd1fh),a		;87d1   ; 0xCD1F juego de patrones altos
L_87D4:
	ld e,(hl)			;87d4   ; E = desplazamiento de dibujo a la derecha, C = paso de dibujo
	inc hl			;87d5
	ld c,(hl)			;87d6
	inc hl			;87d7
	ld (ix+021h),000h		;87d8   ; +0x21 desplazamiento del dibujo mirando a la derecha
	ld a,(0ccf6h)		;87dc   ; 0xCCF6 modo de dibujos
	or a			;87df
	jr z,L_87E5		;87e0
	ld (ix+021h),e		;87e2   ; +0x21 desplazamiento del dibujo mirando a la derecha
L_87E5:
	ld (ix+022h),c		;87e5   ; +0x22 paso entre dibujos
	push hl			;87e8
	call 05dafh		;87e9   ; reserva sprites y patrones (b0:5DAF); CF = no caben (30 sprites como mucho)
	pop hl			;87ec
	jp c,borra_objeto		;87ed   ; borra_objeto: Libera la ficha
	bit 7,(hl)		;87f0   ; bit 7 a cero: los 3 bytes de aqui van a 0xD258 (b0:586B)
	inc hl			;87f2
	jr nz,L_87F9		;87f3
	dec hl			;87f5
	call 0586bh		;87f6   ; copia_a_d258: Copia 3 bytes de HL a 0xD258
L_87F9:
	ld a,(hl)			;87f9   ; ancho
	ld (ix+01ch),a		;87fa   ; +0x1C ancho
	inc hl			;87fd
	ld a,(hl)			;87fe   ; alto
	ld (ix+01dh),a		;87ff   ; +0x1D alto
	inc hl			;8802
	ld a,(hl)			;8803
	ld (ix+014h),a		;8804   ; +14
	inc hl			;8807
	ld a,(hl)			;8808
	ld (ix+011h),a		;8809   ; +11
	inc hl			;880c
	ld a,(hl)			;880d
	ld (ix+025h),a		;880e   ; banderas +25
	inc hl			;8811
	ld a,(hl)			;8812
	ld (ix+023h),a		;8813   ; +23
	inc hl			;8816
	ld a,(hl)			;8817
	ld (ix+024h),a		;8818   ; +24
	inc hl			;881b
	ld a,(hl)			;881c
	call pon_ritmo_animacion		;881d   ; ritmo de animacion
	inc hl			;8820
	ld a,(hl)			;8821
	call pon_ritmo_movimiento		;8822   ; ritmo de movimiento
	inc hl			;8825
	ret			;8826
apaga_bit7_de_1A:		; Quita el bit 7 de +1A en los 12 objetos (0xD275 = 0xD25B + 0x1A)
	ld hl,0d275h		;8827
	ld de,00034h		;882a
	ld b,00ch		;882d
L_882F:
	res 7,(hl)		;882f
	add hl,de			;8831
	djnz L_882F		;8832
	ret			;8834
choques_del_objeto:		; Choque con el protagonista o sus disparos; si muere salta a b1:9DDA
	call datos_de_choque		;8835   ; datos_de_choque: C = banderas
	call 07588h		;8838   ; b0:7588: tocado?
	jr nc,L_8842		;883b
	call quita_vida		;883d   ; b1:8984: le quita vida; CF = muerto
	jr c,L_8849		;8840
L_8842:
	call empujon		;8842   ; empujon: Si esta tocado
	call parpadeo_tocado		;8845   ; parpadeo_tocado: Mientras +1B cuenta, copia sus patrones
	ret			;8848
L_8849:
	bit 6,(ix+01ah)		;8849   ; +1A bit 6: no muere, se marca (bit 5)
	jr z,L_8855		;884d
	set 5,(ix+01ah)		;884f   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	or a			;8853
	ret			;8854
L_8855:
	pop hl			;8855   ; muerto: no vuelve a la rutina del objeto
	jp L_9DDA		;8856
datos_de_choque:		; C = banderas (+25), D = +23, E = +24
	ld c,(ix+025h)		;8859   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ld d,(ix+023h)		;885c   ; +0x23 media caja en X
	ld e,(ix+024h)		;885f   ; +0x24 media caja en Y
	ret			;8862
empujon:		; Si esta tocado (+1B) le empuja en X (+33 * 2) salvo que choque con la pared
	ld a,(ix+01bh)		;8863   ; +0x1B cuadros de parpadeo (tocado)
	or a			;8866
	jr nz,L_886E		;8867
	ld (ix+033h),000h		;8869   ; +0x33 empuje
	ret			;886d
L_886E:
	bit 5,(ix+025h)		;886e   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ret nz			;8872
	call 066fah		;8873   ; b0:66FA: pared?
	ret c			;8876
	bit 3,(ix+025h)		;8877   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	jr z,L_8881		;887b
	call 06720h		;887d   ; pisa_suelo_3: Suelo
	ret nc			;8880
L_8881:
	ld a,(ix+033h)		;8881   ; X + empuje * 2
	add a,a			;8884
	add a,(ix+003h)		;8885   ; +0x03 X
	ld c,a			;8888
	add a,(ix+01ch)		;8889   ; se saldria por la derecha
	ret c			;888c
	ld (ix+003h),c		;888d   ; +0x03 X
	ret			;8890
parpadeo_tocado:		; Mientras +1B cuenta, copia sus patrones (+18/+19; en los cuadros impares los de 0xE33B) a la VRAM (+16/+17)
	ld a,(ix+01bh)		;8891   ; +0x1B cuadros de parpadeo (tocado)
	or a			;8894
	ret z			;8895
	dec (ix+01bh)		;8896   ; +0x1B cuadros de parpadeo (tocado)
	call 05173h		;8899   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call sprites_del_objeto		;889c   ; sprites_del_objeto: B =
	ld l,(ix+018h)		;889f   ; +0x18 colores en la RAM (bajo)
	ld h,(ix+019h)		;88a2   ; +0x19 colores en la RAM (alto)
	ld e,(ix+016h)		;88a5   ; +0x16 colores en la VRAM (bajo)
	ld d,(ix+017h)		;88a8   ; +0x17 colores en la VRAM (alto)
L_88AB:
	push bc			;88ab
	bit 0,(ix+01bh)		;88ac   ; cuadros impares: los patrones de 0xE33B
	jr z,L_88B5		;88b0
	ld hl,0e33bh		;88b2
L_88B5:
	push hl			;88b5
	push de			;88b6
	ld b,010h		;88b7
	call 0508eh		;88b9   ; 16 bytes a la VRAM (b0:508E)
	ei			;88bc
	ld bc,00020h		;88bd
	pop hl			;88c0
	add hl,bc			;88c1
	ex de,hl			;88c2
	pop hl			;88c3
	add hl,bc			;88c4
	pop bc			;88c5
	djnz L_88AB		;88c6
	or a			;88c8
	bit 4,(ix+025h)		;88c9   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ret nz			;88cd
	scf			;88ce   ; acarreo: si
	ret			;88cf
sprites_del_objeto:		; B = (ancho / 16) * (alto / 16): cuantos sprites de 16 ocupa
	ld b,(ix+01ch)		;88d0   ; +0x1C ancho
	srl b		;88d3
	srl b		;88d5
	srl b		;88d7
	srl b		;88d9
	ld c,(ix+01dh)		;88db   ; +0x1D alto
	srl c		;88de
	srl c		;88e0
	srl c		;88e2
	srl c		;88e4
	xor a			;88e6
L_88E7:
	add a,c			;88e7
	djnz L_88E7		;88e8
	ld b,a			;88ea
	ret			;88eb
da_la_vuelta_x:		; Sentido en X (+8) cambia de signo
	ld a,(ix+008h)		;88ec   ; +0x08 sentido en X (1 / -1)
	neg		;88ef
	ld (ix+008h),a		;88f1   ; +0x08 sentido en X (1 / -1)
	ret			;88f4
da_la_vuelta_y:		; Sentido en Y (+9) cambia de signo
	ld a,(ix+009h)		;88f5   ; +0x09 sentido en Y (1 / -1)
	neg		;88f8
	ld (ix+009h),a		;88fa   ; +0x09 sentido en Y (1 / -1)
	ret			;88fd
vuelta_x_al_azar:		; La mitad de las veces da la vuelta en X
	call 0790fh		;88fe   ; azar: Un numero al azar
	rrca			;8901
	rrca			;8902
	call c,da_la_vuelta_x		;8903   ; da_la_vuelta_x: Sentido en X
	ret			;8906
vuelta_y_al_azar:		; La mitad de las veces da la vuelta en Y
	call 0790fh		;8907   ; azar: Un numero al azar
	rrca			;890a
	call c,da_la_vuelta_y		;890b   ; da_la_vuelta_y: Sentido en Y
	ret			;890e
encara_x:		; Sentido en X hacia el protagonista
	call sentido_x_al_protagonista		;890f   ; sentido_x_al_protagonista: A = -1 si el protagonista
	ld (ix+008h),a		;8912   ; +0x08 sentido en X (1 / -1)
	ret			;8915
sentido_x_al_protagonista:		; A = -1 si el protagonista (0xCCA2) esta a la izquierda, +1 si no
	ld a,(0cca2h)		;8916   ; 0xCCA2 X del protagonista
	add a,000h		;8919
	cp (ix+003h)		;891b   ; +0x03 X
	ld a,0ffh		;891e
	ret c			;8920
	ld a,001h		;8921
	ret			;8923
encara_y:		; Sentido en Y hacia el protagonista
	call sentido_y_al_protagonista		;8924   ; sentido_y_al_protagonista: A = -1 si el protagonista
	ld (ix+009h),a		;8927   ; +0x09 sentido en Y (1 / -1)
	ret			;892a
sentido_y_al_protagonista:		; A = -1 si el protagonista (0xCCA1 + 6) esta arriba, +1 si no
	ld a,(0cca1h)		;892b   ; 0xCCA1 Y del protagonista
	add a,006h		;892e
	cp (ix+002h)		;8930   ; +0x02 Y
	ld a,0ffh		;8933
	ret c			;8935
	ld a,001h		;8936
	ret			;8938
encara_contra_el_protagonista:		; Sentido en X contrario a donde mira el protagonista (0xCCAD = 1: derecha)
	ld a,(0ccadh)		;8939   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;893c
	ld a,0ffh		;893e
	jr z,L_8944		;8940
	ld a,001h		;8942
L_8944:
	ld (ix+008h),a		;8944   ; +0x08 sentido en X (1 / -1)
	ret			;8947
toca_al_protagonista_2:		; Como toca_al_protagonista con el choque de b0:6A3C
	call 06a3ch		;8948   ; toca_caja_hl: CF si la caja H-D
	ret nc			;894b
	jr L_8952		;894c
toca_al_protagonista:		; Si el objeto toca al protagonista (b0:6A1E) le marca el golpe (0xCCBB = FF)
	call 06a1eh		;894e   ; toca_caja: CF si la caja del objeto
	ret nc			;8951
L_8952:
	bit 6,(ix+025h)		;8952   ; +25 bit 6: hace dano aunque parpadee
	jr nz,L_895D		;8956
	ld a,(ix+01bh)		;8958   ; +0x1B cuadros de parpadeo (tocado)
	or a			;895b
	ret nz			;895c
L_895D:
	ld a,(0ccbbh)		;895d   ; ya tiene un golpe en este cuadro
	or a			;8960
	ret nz			;8961
	ld a,0ffh		;8962
	ld (0ccbbh),a		;8964   ; 0xCCBB golpe o cura pendiente
	ret			;8967
distancia_x:		; A = |X del protagonista - X del objeto|
	ld a,(0cca2h)		;8968   ; 0xCCA2 X del protagonista
	ld c,a			;896b
	sub (ix+003h)		;896c   ; +0x03 X
	ret nc			;896f
	ld a,(ix+003h)		;8970   ; +0x03 X
	sub c			;8973
	ret			;8974
distancia_y:		; A = |Y del protagonista + 6 - Y del objeto|
	ld a,(0cca1h)		;8975   ; 0xCCA1 Y del protagonista
	add a,006h		;8978
	ld c,a			;897a
	sub (ix+002h)		;897b   ; +0x02 Y
	ret nc			;897e
	ld a,(ix+002h)		;897f   ; +0x02 Y
	sub c			;8982
	ret			;8983
quita_vida:		; Resta la fuerza del disparo (0xCD13) a la vida (+14); CF si se acaba. Parpadea 16 cuadros y suena el 3
	ld a,(0cd13h)		;8984   ; 0xCD13 fuerza del golpe recibido
	ld c,a			;8987
	ld a,(ix+014h)		;8988   ; +0x14 vida
	sub c			;898b
	jr z,L_8990		;898c
	jr nc,L_8992		;898e
L_8990:
	xor a			;8990   ; sin vida: 0 y CF
	scf			;8991
L_8992:
	ld (ix+014h),a		;8992   ; +0x14 vida
	ld (ix+01bh),010h		;8995   ; 16 cuadros de parpadeo
	push af			;8999
	bit 7,(ix+025h)		;899a   ; +25 bit 7: b0:65E1
	call nz,065e1h		;899e   ; barra_de_vida: La barra de vida del jefe
	pop af			;89a1
	push af			;89a2
	ld a,003h		;89a3   ; sonido 3 (b0:49C7)
	call 049c7h		;89a5   ; efecto: Efecto A en la cuarta pista si esta libre
	pop af			;89a8
	ret			;89a9
borra_objeto:		; Libera la ficha (bit 7 de +0 a cero)
	res 7,(ix+000h)		;89aa   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret			;89ae
marca_bit6:		; Pone el bit 6 de +0
	set 6,(ix+000h)		;89af   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret			;89b3
L_89B4:
	bit 6,(ix+000h)		;89b4   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	scf			;89b8
	ret nz			;89b9
	or a			;89ba
	ret			;89bb
objeto_66:		; La rutina de los objetos de tipo 0x66 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_89CF		;89bc   ; Z: ya creado; NZ: crearlo
	call 04498h		;89be   ; calla_todo: Cancion 0 y efecto 0
	ld a,0ffh		;89c1
	ld (0cd44h),a		;89c3   ; 0xCD44 mandos automaticos
	xor a			;89c6
	ld (0cd45h),a		;89c7   ; 0xCD45 direccion automatica
	ld (ix+028h),000h		;89ca   ; +0x28 estado
	ret			;89ce
L_89CF:
	ld a,(ix+028h)		;89cf   ; +0x28 estado
	or a			;89d2
	jr nz,L_89E4		;89d3
	ld a,001h		;89d5
	ld (0cd45h),a		;89d7   ; 0xCD45 direccion automatica
	ld a,(0cca2h)		;89da   ; 0xCCA2 X del protagonista
	cp 0a0h		;89dd
	ret c			;89df
	inc (ix+028h)		;89e0   ; +0x28 estado
	ret			;89e3
L_89E4:
	cp 001h		;89e4
	jr nz,L_89F1		;89e6
	ld a,002h		;89e8
	ld (0cd45h),a		;89ea   ; 0xCD45 direccion automatica
	inc (ix+028h)		;89ed   ; +0x28 estado
	ret			;89f0
L_89F1:
	xor a			;89f1
	ld (0cd45h),a		;89f2   ; 0xCD45 direccion automatica
	ret			;89f5
objeto_67:		; La rutina de los objetos de tipo 0x67 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_8A07		;89f6   ; Z: ya creado; NZ: crearlo
	ld hl,06270h		;89f8   ; el descriptor
	call crea_objeto		;89fb   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld (ix+028h),000h		;89fe   ; +0x28 estado
	ld (ix+010h),05bh		;8a02   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8a06
L_8A07:
	ld a,(ix+028h)		;8a07   ; +0x28 estado
	or a			;8a0a
	jr nz,L_8A1C		;8a0b
	ld a,(0cca2h)		;8a0d   ; 0xCCA2 X del protagonista
	cp 09eh		;8a10
	ret c			;8a12
	ld (ix+028h),001h		;8a13   ; +0x28 estado
	ld (ix+00fh),050h		;8a17
	ret			;8a1b
L_8A1C:
	cp 001h		;8a1c
	jr nz,L_8A28		;8a1e
	dec (ix+00fh)		;8a20
	ret nz			;8a23
	inc (ix+028h)		;8a24   ; +0x28 estado
	ret			;8a27
L_8A28:
	call 06288h		;8a28   ; paseante_anda: Paso en X, se borra fuera, anima y sprites
	ld a,(ix+003h)		;8a2b   ; +0x03 X
	cp 050h		;8a2e
	ret c			;8a30
	call 0630dh		;8a31   ; su_mensaje: El mensaje del objeto
	ld b,050h		;8a34
	call 044c2h		;8a36   ; espera_cuadros: Espera B cuadros
	jp 07a25h		;8a39   ; final: El final
objeto_65:		; La rutina de los objetos de tipo 0x65 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+29		;8a3c   ; Z: ya creado; NZ: crearlo
	ld hl,08a50h		;8a3e   ; el descriptor
	call crea_objeto_0		;8a41   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	xor a			;8a44
	ld (0cd40h),a		;8a45
	ld (0cd41h),a		;8a48
	set 4,(ix+01ah)		;8a4b   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ret			;8a4f

; ----------------------------------------------------------------------
; DATOS descriptor_8A50: Descriptor de objeto que carga b1:8A3E (para
;   crea_objeto_0)
;   0x8a50..0x8a59  (9 bytes)
DATA_descriptor_8A50:
	defb 002h,040h,002h,002h,0ffh,010h,010h,001h,023h	; 8a50  .@......#

; ======================================================================
; CODIGO 0x8a59..0x8a73  (26 bytes)
; ======================================================================


L_8A59:
	ld hl,(0cd42h)		;8a59
	ld (ix+002h),l		;8a5c   ; +0x02 Y
	ld (ix+003h),h		;8a5f   ; +0x03 X
	ld a,(0cd40h)		;8a62
	or a			;8a65
	jp nz,L_9DDA		;8a66
	ret			;8a69
objeto_6D:		; La rutina de los objetos de tipo 0x6D (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+19		;8a6a   ; Z: ya creado; NZ: crearlo
	ld hl,08a73h		;8a6c   ; el descriptor
	call crea_objeto		;8a6f   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;8a72

; ----------------------------------------------------------------------
; DATOS descriptor_8A73: Descriptor de objeto que carga b1:8A6C (para
;   crea_objeto)
;   0x8a73..0x8a7d  (10 bytes)
DATA_descriptor_8A73:
	defb 004h,0e4h,002h,004h,004h,000h,033h,074h,010h,020h	; 8a73  ......3t.

; ======================================================================
; CODIGO 0x8a7d..0x8a8a  (13 bytes)
; ======================================================================


L_8A7D:
	call 06300h		;8a7d   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret			;8a80
objeto_6E:		; La rutina de los objetos de tipo 0x6E (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+19		;8a81   ; Z: ya creado; NZ: crearlo
	ld hl,08a8ah		;8a83   ; el descriptor
	call crea_objeto		;8a86   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;8a89

; ----------------------------------------------------------------------
; DATOS descriptor_8A8A: Descriptor de objeto que carga b1:8A83 (para
;   crea_objeto)
;   0x8a8a..0x8a94  (10 bytes)
DATA_descriptor_8A8A:
	defb 004h,0e8h,002h,004h,004h,014h,013h,074h,010h,020h	; 8a8a  .......t.

; ======================================================================
; CODIGO 0x8a94..0x8aa1  (13 bytes)
; ======================================================================


L_8A94:
	call 06300h		;8a94   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret			;8a97
objeto_4E:		; La rutina de los objetos de tipo 0x4E (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+23		;8a98   ; Z: ya creado; NZ: crearlo
	ld hl,08aa1h		;8a9a   ; el descriptor
	call crea_objeto_0		;8a9d   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;8aa0

; ----------------------------------------------------------------------
; DATOS descriptor_8AA1: Descriptor de objeto que carga b1:8A9A (para
;   crea_objeto_0)
;   0x8aa1..0x8aaf  (14 bytes)
DATA_descriptor_8AA1:
	defb 004h,076h,008h,004h,0ffh,010h,020h,004h,001h,032h,005h,00ch,005h,001h	; 8aa1  .v.... ..2....

; ======================================================================
; CODIGO 0x8aaf..0x8b26  (119 bytes)
; ======================================================================


L_8AAF:
	call L_855C		;8aaf
	call choques_del_objeto		;8ab2   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_8AC0		;8ab5
	call anima		;8ab7   ; anima: Cuenta los cuadros del dibujo
	call L_8AD9		;8aba
	call toca_al_protagonista		;8abd   ; toca_al_protagonista: Si el objeto toca al protagonista
L_8AC0:
	call L_8AC4		;8ac0
	ret			;8ac3
L_8AC4:
	ld a,(ix+028h)		;8ac4   ; +0x28 estado
	or a			;8ac7
	ret z			;8ac8
	cp 001h		;8ac9
	jr nz,L_8AD2		;8acb
	bit 0,(ix+010h)		;8acd   ; +0x10 dato (mensaje, bandera o cuenta)
	ret z			;8ad1
L_8AD2:
	call dibujo_de_2		;8ad2   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;8ad5   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8ad8
L_8AD9:
	ld a,(ix+028h)		;8ad9   ; +0x28 estado
	or a			;8adc
	jr nz,L_8AF3		;8add
	call L_856B		;8adf
	ret nc			;8ae2
	inc (ix+028h)		;8ae3   ; +0x28 estado
	ld (ix+010h),028h		;8ae6   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+002h),07fh		;8aea   ; +0x02 Y
	ld (ix+009h),0ffh		;8aee   ; +0x09 sentido en Y (1 / -1)
	ret			;8af2
L_8AF3:
	cp 001h		;8af3
	jr nz,L_8B04		;8af5
	dec (ix+010h)		;8af7   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8afa
	inc (ix+028h)		;8afb   ; +0x28 estado
	ld a,014h		;8afe
	call 049b2h		;8b00   ; efecto_ya: Efecto A aunque suene otro
	ret			;8b03
L_8B04:
	cp 002h		;8b04
	jr nz,L_8B1B		;8b06
	call avanza_y		;8b08   ; avanza_y: Suma a la Y el sentido
	call avanza_y_doble		;8b0b   ; avanza_y_doble: Suma a la Y dos veces el sentido
	cp 030h		;8b0e
	ret nc			;8b10
	inc (ix+028h)		;8b11   ; +0x28 estado
	ld hl,08b26h		;8b14
	call guarda_recorrido		;8b17   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;8b1a
L_8B1B:
	call recorrido_en_y		;8b1b   ; recorrido_en_y: Paso del recorrido
	cp 080h		;8b1e
	ret c			;8b20
	ld (ix+028h),000h		;8b21   ; +0x28 estado
	ret			;8b25

; ----------------------------------------------------------------------
; DATOS recorrido_8B26: Recorrido que carga b1:8B14 (para guarda_recorrido)
;   0x8b26..0x8b4a  (36 bytes)
DATA_recorrido_8B26:
	defb 0feh,0feh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h	; 8b26  ................
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,001h,000h,000h,001h,000h,001h,000h,001h	; 8b36  ................
	defb 001h,001h,002h,080h	; 8b46

; ======================================================================
; CODIGO 0x8b4a..0x8b53  (9 bytes)
; ======================================================================


objeto_52:		; La rutina de los objetos de tipo 0x52 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+23		;8b4a   ; Z: ya creado; NZ: crearlo
	ld hl,08b53h		;8b4c   ; el descriptor
	call crea_objeto_0		;8b4f   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;8b52

; ----------------------------------------------------------------------
; DATOS descriptor_8B53: Descriptor de objeto que carga b1:8B4C (para
;   crea_objeto_0)
;   0x8b53..0x8b61  (14 bytes)
DATA_descriptor_8B53:
	defb 006h,01eh,006h,006h,0ffh,010h,030h,001h,001h,000h,001h,008h,001h,001h	; 8b53  ......0.......

; ======================================================================
; CODIGO 0x8b61..0x8c62  (257 bytes)
; ======================================================================


L_8B61:
	call L_855C		;8b61
	call L_8BA3		;8b64
	call L_8B8A		;8b67
	call L_8B6E		;8b6a
	ret			;8b6d
L_8B6E:
	ld a,(ix+028h)		;8b6e   ; +0x28 estado
	cp 001h		;8b71
	ret nz			;8b73
	ld a,(ix+003h)		;8b74   ; +0x03 X
	add a,007h		;8b77
	ld h,a			;8b79
	add a,002h		;8b7a
	ld d,a			;8b7c
	ld a,(ix+002h)		;8b7d   ; +0x02 Y
	add a,010h		;8b80
	ld l,a			;8b82
	add a,01dh		;8b83
	ld e,a			;8b85
	call toca_al_protagonista_2		;8b86   ; toca_al_protagonista_2: Como toca_al_protagonista con el choque de b0
	ret			;8b89
L_8B8A:
	ld a,(ix+028h)		;8b8a   ; +0x28 estado
	or a			;8b8d
	ret z			;8b8e
	cp 001h		;8b8f
	jr z,L_8B9C		;8b91
	ld a,(ix+010h)		;8b93   ; +0x10 dato (mensaje, bandera o cuenta)
	cp 01eh		;8b96
	jr nc,L_8B9C		;8b98
	rrca			;8b9a
	ret nc			;8b9b
L_8B9C:
	ld a,(ix+005h)		;8b9c   ; +0x05 primer patron (dibujo base)
	call pon_sprites		;8b9f   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8ba2
L_8BA3:
	ld a,(ix+028h)		;8ba3   ; +0x28 estado
	or a			;8ba6
	jr nz,L_8BB5		;8ba7
	call L_856B		;8ba9
	ret nc			;8bac
	inc (ix+028h)		;8bad   ; +0x28 estado
	ld (ix+002h),0e0h		;8bb0   ; +0x02 Y
	ret			;8bb4
L_8BB5:
	cp 001h		;8bb5
	jr nz,L_8BDA		;8bb7
	ld a,(ix+002h)		;8bb9   ; +0x02 Y
	add a,006h		;8bbc
	ld (ix+002h),a		;8bbe   ; +0x02 Y
	cp 0c0h		;8bc1
	jr nc,L_8BC9		;8bc3
	cp 05ah		;8bc5
	jr nc,L_8BCD		;8bc7
L_8BC9:
	call 06787h		;8bc9   ; choca_pie_menos_8: Choque
	ret nc			;8bcc
L_8BCD:
	inc (ix+028h)		;8bcd   ; +0x28 estado
	ld (ix+010h),03ch		;8bd0   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,016h		;8bd4
	call 049c7h		;8bd6   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;8bd9
L_8BDA:
	dec (ix+010h)		;8bda   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8bdd
	ld (ix+028h),000h		;8bde   ; +0x28 estado
	ret			;8be2
objeto_50:		; La rutina de los objetos de tipo 0x50 (b0:5E18): con NZ los crea, con Z se mueven
	ret nz			;8be3   ; Z: ya creado; NZ: crearlo
	ld a,001h		;8be4
	ld (0cd65h),a		;8be6
	call L_8BF0		;8be9
	ret nc			;8bec
	jp L_8C54		;8bed
L_8BF0:
	ld iy,0d25bh		;8bf0   ; 0xD25B fichas de los objetos
	ld de,00034h		;8bf4
	ld b,00ch		;8bf7
	ld c,(ix+010h)		;8bf9   ; +0x10 dato (mensaje, bandera o cuenta)
L_8BFC:
	ld a,(iy+000h)		;8bfc   ; activo y no vencido (bits 7-6 = 10)?
	and 0c0h		;8bff
	cp 080h		;8c01
	jr nz,L_8C0A		;8c03
	ld a,(iy+001h)		;8c05   ; del tipo C?
	cp c			;8c08
	ret z			;8c09
L_8C0A:
	add iy,de		;8c0a
	djnz L_8BFC		;8c0c
	scf			;8c0e   ; acarreo: si
	ret			;8c0f
objeto_54:		; La rutina de los objetos de tipo 0x54 (b0:5E18): con NZ los crea, con Z se mueven
	ld a,001h		;8c10   ; Z: ya creado; NZ: crearlo
	ld (0cd65h),a		;8c12
	ld a,037h		;8c15
	call 066b6h		;8c17   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c1a
	jr L_8C54		;8c1b
objeto_4B:		; La rutina de los objetos de tipo 0x4B (b0:5E18): con NZ los crea, con Z se mueven
	ld a,001h		;8c1d   ; Z: ya creado; NZ: crearlo
	ld (0cd65h),a		;8c1f
	ld a,01eh		;8c22
	call 066b6h		;8c24   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c27
	jr L_8C54		;8c28
objeto_47:		; La rutina de los objetos de tipo 0x47 (b0:5E18): con NZ los crea, con Z se mueven
	ld a,001h		;8c2a   ; Z: ya creado; NZ: crearlo
	ld (0cd65h),a		;8c2c
	ld a,032h		;8c2f
	call 066b6h		;8c31   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c34
	ld a,033h		;8c35
	call 066b6h		;8c37   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c3a
	ld a,034h		;8c3b
	call 066b6h		;8c3d   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c40
	jr L_8C54		;8c41
objeto_48:		; La rutina de los objetos de tipo 0x48 (b0:5E18): con NZ los crea, con Z se mueven
	ld a,001h		;8c43   ; Z: ya creado; NZ: crearlo
	ld (0cd65h),a		;8c45
	ld a,035h		;8c48
	call 066b6h		;8c4a   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c4d
	ld a,036h		;8c4e
	call 066b6h		;8c50   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ret nz			;8c53
L_8C54:
	ld hl,0cd65h		;8c54
	inc (hl)			;8c57
	ret			;8c58
objeto_2F:		; La rutina de los objetos de tipo 0x2F (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+26		;8c59   ; Z: ya creado; NZ: crearlo
	ld hl,08c62h		;8c5b   ; el descriptor
	call crea_objeto		;8c5e   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;8c61

; ----------------------------------------------------------------------
; DATOS descriptor_8C62: Descriptor de objeto que carga b1:8C5B (para
;   crea_objeto)
;   0x8c62..0x8c73  (17 bytes)
DATA_descriptor_8C62:
	defb 004h,0cah,002h,008h,004h,022h,024h,044h,010h,020h,001h,028h,022h,008h,010h,001h	; 8c62  ....."$D. .("...
	defb 001h	; 8c72

; ======================================================================
; CODIGO 0x8c73..0x8c89  (22 bytes)
; ======================================================================


L_8C73:
	call choques_del_objeto		;8c73   ; choques_del_objeto: Choque con el protagonista o sus disparos
	call dibujo_de_2		;8c76   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;8c79   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8c7c
objeto_45_46:		; La rutina de los objetos de tipo 0x45, 0x46 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+29		;8c7d   ; Z: ya creado; NZ: crearlo
	ld hl,08c89h		;8c7f   ; el descriptor
	call crea_objeto		;8c82   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_8D1E		;8c85
	ret			;8c88

; ----------------------------------------------------------------------
; DATOS descriptor_8C89: Descriptor de objeto que carga b1:8C7F (para
;   crea_objeto)
;   0x8c89..0x8c9a  (17 bytes)
DATA_descriptor_8C89:
	defb 002h,0c8h,002h,002h,002h,012h,022h,064h,010h,010h,001h,001h,002h,005h,002h,001h	; 8c89  ......"d........
	defb 001h	; 8c99

; ======================================================================
; CODIGO 0x8c9a..0x8d2a  (144 bytes)
; ======================================================================


L_8C9A:
	call L_8CA9		;8c9a
	ld a,(ix+028h)		;8c9d   ; +0x28 estado
	or a			;8ca0
	ret z			;8ca1
	call dibujo_de_2		;8ca2   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;8ca5   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8ca8
L_8CA9:
	ld a,(ix+028h)		;8ca9   ; +0x28 estado
	or a			;8cac
	jr nz,L_8CEC		;8cad
	dec (ix+010h)		;8caf   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8cb2
	inc (ix+028h)		;8cb3   ; +0x28 estado
	call encara_contra_el_protagonista		;8cb6   ; encara_contra_el_protagonista: Sentido en X contrario a donde mira el protagonista
	cp 0ffh		;8cb9
	ld a,0f0h		;8cbb
	jr z,L_8CC0		;8cbd
	xor a			;8cbf
L_8CC0:
	ld (ix+003h),a		;8cc0   ; +0x03 X
	call distancia_x		;8cc3   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 030h		;8cc6
	jr c,L_8D1E		;8cc8
	ld a,011h		;8cca
	call 049c7h		;8ccc   ; efecto: Efecto A en la cuarta pista si esta libre
	call 0790fh		;8ccf   ; azar: Un numero al azar
	and 003h		;8cd2
	ld l,a			;8cd4   ; HL = A
	ld h,000h		;8cd5
	ld de,08d2ah		;8cd7
	add hl,de			;8cda
	ld a,(ix+001h)		;8cdb   ; +0x01 tipo (b0:5E18)
	cp 046h		;8cde
	ld e,0f0h		;8ce0
	jr z,L_8CE6		;8ce2
	ld e,000h		;8ce4
L_8CE6:
	ld a,(hl)			;8ce6
	add a,e			;8ce7
	ld (ix+002h),a		;8ce8   ; +0x02 Y
	ret			;8ceb
L_8CEC:
	dec a			;8cec
	jr nz,L_8D14		;8ced
	call avanza_x_doble		;8cef   ; avanza_x_doble: Suma a la X dos veces el sentido
	call fuera_de_la_zona		;8cf2   ; fuera_de_la_zona: CF si el objeto se sale
	jr c,L_8D1E		;8cf5
L_8CF7:
	call toca_al_protagonista		;8cf7   ; toca_al_protagonista: Si el objeto toca al protagonista
	call datos_de_choque		;8cfa   ; datos_de_choque: C = banderas
	call 07588h		;8cfd   ; tocado_por_disparos: CF si la caja del objeto toca algun disparo o la bomba
	ret nc			;8d00
	ld a,00dh		;8d01
	call 049c7h		;8d03   ; efecto: Efecto A en la cuarta pista si esta libre
	inc (ix+028h)		;8d06   ; +0x28 estado
	call da_la_vuelta_x		;8d09   ; da_la_vuelta_x: Sentido en X
	ld hl,08d2eh		;8d0c
	call guarda_recorrido		;8d0f   ; guarda_recorrido: Guarda HL en +0C/+0D
	scf			;8d12   ; acarreo: si
	ret			;8d13
L_8D14:
	call avanza_x_doble		;8d14   ; avanza_x_doble: Suma a la X dos veces el sentido
	call recorrido_en_y		;8d17   ; recorrido_en_y: Paso del recorrido
	call 067afh		;8d1a   ; choca_medio: Choque
	ret nc			;8d1d
L_8D1E:
	ld (ix+028h),000h		;8d1e   ; +0x28 estado
	call 0790fh		;8d22   ; azar: Un numero al azar
	inc a			;8d25
	ld (ix+010h),a		;8d26   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8d29

; ----------------------------------------------------------------------
; DATOS datos_8D2A: Datos que carga b1:8CD7
;   0x8d2a..0x8d2e  (4 bytes)
DATA_datos_8D2A:
	defb 038h,04bh,057h,05ch	; 8d2a

; ----------------------------------------------------------------------
; DATOS recorrido_8D2E: Recorrido que carga b1:8D0C (para guarda_recorrido)
;   0x8d2e..0x8d40  (18 bytes)
DATA_recorrido_8D2E:
	defb 0feh,0ffh,0feh,0ffh,0ffh,000h,0ffh,000h,000h,000h,001h,000h,001h,001h,002h,001h	; 8d2e  ................
	defb 002h,080h	; 8d3e

; ======================================================================
; CODIGO 0x8d40..0x8d4c  (12 bytes)
; ======================================================================


objeto_44:		; La rutina de los objetos de tipo 0x44 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+28		;8d40   ; Z: ya creado; NZ: crearlo
	ld hl,08d4ch		;8d42   ; el descriptor
	call crea_objeto_0		;8d45   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	call L_8E14		;8d48
	ret			;8d4b

; ----------------------------------------------------------------------
; DATOS descriptor_8D4C: Descriptor de objeto que carga b1:8D42 (para
;   crea_objeto_0)
;   0x8d4c..0x8d5c  (16 bytes)
DATA_descriptor_8D4C:
	defb 002h,04ch,004h,002h,022h,025h,055h,010h,010h,001h,081h,002h,006h,006h,001h,001h	; 8d4c  .L.."%U.........

; ======================================================================
; CODIGO 0x8d5c..0x8e20  (196 bytes)
; ======================================================================


L_8D5C:
	ld a,(ix+028h)		;8d5c   ; +0x28 estado
	cp 002h		;8d5f
	jr nz,L_8D68		;8d61
	call choques_del_objeto		;8d63   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_8D6B		;8d66
L_8D68:
	call L_8D99		;8d68
L_8D6B:
	call L_8D79		;8d6b
	or a			;8d6e
	ret z			;8d6f
	dec a			;8d70
	add a,a			;8d71
	add a,(ix+005h)		;8d72   ; +0x05 primer patron (dibujo base)
	call pon_sprites		;8d75   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8d78
L_8D79:
	ld a,(ix+028h)		;8d79   ; +0x28 estado
	or a			;8d7c
	ret z			;8d7d
	cp 001h		;8d7e
	jr nz,L_8D8A		;8d80
	ld a,(ix+010h)		;8d82   ; +0x10 dato (mensaje, bandera o cuenta)
	rrca			;8d85
	rrca			;8d86
	and 001h		;8d87
	ret			;8d89
L_8D8A:
	cp 002h		;8d8a
	jr nz,L_8D91		;8d8c
	ld a,001h		;8d8e
	ret			;8d90
L_8D91:
	ld a,(ix+010h)		;8d91   ; +0x10 dato (mensaje, bandera o cuenta)
	rrca			;8d94
	and 001h		;8d95
	add a,a			;8d97
	ret			;8d98
L_8D99:
	ld a,(ix+028h)		;8d99   ; +0x28 estado
	or a			;8d9c
	jr nz,L_8DAE		;8d9d
	dec (ix+010h)		;8d9f   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8da2
	inc (ix+028h)		;8da3   ; +0x28 estado
	call L_85E7		;8da6
	ld (ix+010h),028h		;8da9   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8dad
L_8DAE:
	dec a			;8dae
	jr nz,L_8DCE		;8daf
	dec (ix+010h)		;8db1   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8db4
	inc (ix+028h)		;8db5   ; +0x28 estado
L_8DB8:
	call 0790fh		;8db8   ; azar: Un numero al azar
	and 003h		;8dbb
	cp 002h		;8dbd
	jr c,L_8DC2		;8dbf
	inc a			;8dc1
L_8DC2:
	sub 002h		;8dc2
	ld (ix+008h),a		;8dc4   ; +0x08 sentido en X (1 / -1)
	ld hl,08e20h		;8dc7
	call guarda_recorrido		;8dca   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;8dcd
L_8DCE:
	dec a			;8dce
	jr nz,L_8E10		;8dcf
	ld a,(ix+003h)		;8dd1   ; +0x03 X
	add a,(ix+008h)		;8dd4   ; +0x08 sentido en X (1 / -1)
	ld (ix+003h),a		;8dd7   ; +0x03 X
	call 066ffh		;8dda   ; choca_borde: Choque
	call c,da_la_vuelta_x		;8ddd   ; da_la_vuelta_x: Sentido en X
	call recorrido_en_y		;8de0   ; recorrido_en_y: Paso del recorrido
	call fuera_de_la_zona		;8de3   ; fuera_de_la_zona: CF si el objeto se sale
	jr c,L_8E14		;8de6
	call 06792h		;8de8   ; choca_pie: Choque
	jr c,L_8E00		;8deb
	call toca_al_protagonista		;8ded   ; toca_al_protagonista: Si el objeto toca al protagonista
	bit 4,(ix+000h)		;8df0   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;8df4
	call 0674bh		;8df5   ; suelo_mas_abajo: Suelo 16 por debajo del pie
	ret c			;8df8
	ld a,00fh		;8df9
	call 049c7h		;8dfb   ; efecto: Efecto A en la cuarta pista si esta libre
	jr L_8DB8		;8dfe
L_8E00:
	inc (ix+028h)		;8e00   ; +0x28 estado
	call alinea_y_16		;8e03   ; alinea_y_16: Y a multiplo de 16
	ld (ix+010h),014h		;8e06   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,010h		;8e0a
	call 049c7h		;8e0c   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;8e0f
L_8E10:
	dec (ix+010h)		;8e10   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8e13
L_8E14:
	ld (ix+028h),000h		;8e14   ; +0x28 estado
	call 0790fh		;8e18   ; azar: Un numero al azar
	inc a			;8e1b
	ld (ix+010h),a		;8e1c   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8e1f

; ----------------------------------------------------------------------
; DATOS recorrido_8E20: Recorrido que carga b1:8DC7 (para guarda_recorrido)
;   0x8e20..0x8e43  (35 bytes)
DATA_recorrido_8E20:
	defb 0feh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,001h,000h	; 8e20  ................
	defb 001h,001h,001h,002h,002h,002h,002h,002h,002h,003h,002h,003h,002h,003h,003h,003h	; 8e30  ................
	defb 082h,003h,080h	; 8e40

; ======================================================================
; CODIGO 0x8e43..0x8e53  (16 bytes)
; ======================================================================


objeto_43:		; La rutina de los objetos de tipo 0x43 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+30		;8e43   ; Z: ya creado; NZ: crearlo
	ld hl,08e53h		;8e45   ; el descriptor
	call crea_objeto_0		;8e48   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	inc (ix+002h)		;8e4b   ; +0x02 Y
	ld (ix+022h),002h		;8e4e   ; +0x22 paso entre dibujos
	ret			;8e52

; ----------------------------------------------------------------------
; DATOS descriptor_8E53: Descriptor de objeto que carga b1:8E45 (para
;   crea_objeto_0)
;   0x8e53..0x8e61  (14 bytes)
DATA_descriptor_8E53:
	defb 00ah,068h,00eh,00ah,0ffh,010h,010h,001h,001h,00bh,008h,008h,003h,001h	; 8e53  .h............

; ======================================================================
; CODIGO 0x8e61..0x8f47  (230 bytes)
; ======================================================================


L_8E61:
	call L_855C		;8e61
	call anima		;8e64   ; anima: Cuenta los cuadros del dibujo
	call L_8E8E		;8e67
	call L_8EDF		;8e6a
	call L_8E71		;8e6d
	ret			;8e70
L_8E71:
	ld a,(ix+028h)		;8e71   ; +0x28 estado
	or a			;8e74
	ret z			;8e75
	cp 003h		;8e76
	ret nc			;8e78
	ld a,(ix+003h)		;8e79   ; +0x03 X
	add a,005h		;8e7c
	ld h,a			;8e7e
	add a,006h		;8e7f
	ld d,a			;8e81
	ld a,(ix+002h)		;8e82   ; +0x02 Y
	ld e,a			;8e85
	sub (ix+00fh)		;8e86
	ld l,a			;8e89
	call toca_al_protagonista_2		;8e8a   ; toca_al_protagonista_2: Como toca_al_protagonista con el choque de b0
	ret			;8e8d
L_8E8E:
	ld a,(ix+028h)		;8e8e   ; +0x28 estado
	or a			;8e91
	jr nz,L_8EA5		;8e92
	call L_856B		;8e94
	ret nc			;8e97
	inc (ix+028h)		;8e98   ; +0x28 estado
	ld (ix+00fh),008h		;8e9b
	ld a,014h		;8e9f
	call 049b2h		;8ea1   ; efecto_ya: Efecto A aunque suene otro
	ret			;8ea4
L_8EA5:
	cp 001h		;8ea5
	jr nz,L_8EBD		;8ea7
	inc (ix+00fh)		;8ea9
	inc (ix+00fh)		;8eac
	ld a,(ix+00fh)		;8eaf
	cp 040h		;8eb2
	ret c			;8eb4
	inc (ix+028h)		;8eb5   ; +0x28 estado
	ld (ix+010h),014h		;8eb8   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8ebc
L_8EBD:
	cp 002h		;8ebd
	jr nz,L_8ECD		;8ebf
	dec (ix+010h)		;8ec1   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;8ec4
	inc (ix+028h)		;8ec5   ; +0x28 estado
	ld (ix+010h),000h		;8ec8   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;8ecc
L_8ECD:
	cp 003h		;8ecd
	jr nz,L_8EDE		;8ecf
	inc (ix+010h)		;8ed1   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,(ix+010h)		;8ed4   ; +0x10 dato (mensaje, bandera o cuenta)
	cp 00ch		;8ed7
	ret c			;8ed9
	ld (ix+028h),000h		;8eda   ; +0x28 estado
L_8EDE:
	ret			;8ede
L_8EDF:
	ld a,(ix+005h)		;8edf   ; +0x05 primer patron (dibujo base)
	call prepara_sprites		;8ee2   ; prepara_sprites: C = dibujo * 4
	push de			;8ee5
	call sprite_par		;8ee6   ; sprite_par: Dos atributos
	pop de			;8ee9
	call L_8F19		;8eea
	ld a,(ix+028h)		;8eed   ; +0x28 estado
	or a			;8ef0
	ret z			;8ef1
L_8EF2:
	ld b,(ix+00fh)		;8ef2
	ld a,b			;8ef5
	cp 010h		;8ef6
	jr c,L_8F0F		;8ef8
L_8EFA:
	push bc			;8efa
	ld a,e			;8efb
	sub 010h		;8efc
	ld e,a			;8efe
	call sprite_uno_mas		;8eff   ; sprite_uno_mas: Un atributo y el patron siguiente
	call sprite_uno_mas		;8f02   ; sprite_uno_mas: Un atributo y el patron siguiente
	pop bc			;8f05
	ld a,b			;8f06
	sub 010h		;8f07
	ld b,a			;8f09
	ret z			;8f0a
	cp 010h		;8f0b
	jr nc,L_8EFA		;8f0d
L_8F0F:
	ld a,e			;8f0f
	sub b			;8f10
	ld e,a			;8f11
	call sprite_uno_mas		;8f12   ; sprite_uno_mas: Un atributo y el patron siguiente
	call sprite_uno_mas		;8f15   ; sprite_uno_mas: Un atributo y el patron siguiente
	ret			;8f18
L_8F19:
	ld a,(ix+028h)		;8f19   ; +0x28 estado
	cp 003h		;8f1c
	jr z,L_8F27		;8f1e
	call dibujo_de_ciclo		;8f20   ; dibujo_de_ciclo: Dibujo con el ciclo de b0
	add a,002h		;8f23
	jr L_8F34		;8f25
L_8F27:
	ld a,(ix+010h)		;8f27   ; +0x10 dato (mensaje, bandera o cuenta)
	rrca			;8f2a
	rrca			;8f2b
	and 003h		;8f2c
	rlca			;8f2e
	add a,008h		;8f2f
	add a,(ix+005h)		;8f31   ; +0x05 primer patron (dibujo base)
L_8F34:
	add a,a			;8f34   ; * 4
	add a,a			;8f35
	ld c,a			;8f36
	ret			;8f37
objeto_42_6B:		; La rutina de los objetos de tipo 0x42, 0x6B (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+29		;8f38   ; Z: ya creado; NZ: crearlo
	ld hl,08f47h		;8f3a   ; el descriptor
	call crea_objeto_0		;8f3d   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ld a,(ix+010h)		;8f40   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+011h),a		;8f43   ; +0x11 lo que deja (b0:7636)
	ret			;8f46

; ----------------------------------------------------------------------
; DATOS descriptor_8F47: Descriptor de objeto que carga b1:8F3A (para
;   crea_objeto_0)
;   0x8f47..0x8f55  (14 bytes)
DATA_descriptor_8F47:
	defb 002h,000h,002h,002h,0ffh,010h,010h,000h,000h,00bh,008h,008h,001h,001h	; 8f47  ..............

; ======================================================================
; CODIGO 0x8f55..0x8f8f  (58 bytes)
; ======================================================================


L_8F55:
	call 0676fh		;8f55   ; en_casilla_2: CF si la casilla de su
	ret c			;8f58
	ld a,(ix+001h)		;8f59   ; +0x01 tipo (b0:5E18)
	cp 042h		;8f5c
	jp z,L_9ED3		;8f5e
	jp L_9ECE		;8f61
objeto_33:		; La rutina de los objetos de tipo 0x33 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_8F6A		;8f64   ; Z: ya creado; NZ: crearlo
	call L_8F82		;8f66
	ret			;8f69
L_8F6A:
	call cuenta_paso_y		;8f6a   ; cuenta_paso_y: Cuenta los cuadros del paso
	jr nc,L_8F7D		;8f6d
	dec (ix+027h)		;8f6f   ; +0x27 va y viene
	jr nz,L_8F7D		;8f72
	call da_la_vuelta_y		;8f74   ; da_la_vuelta_y: Sentido en Y
	ld a,(ix+013h)		;8f77   ; +0x13 tabla de recorridos / destino (alto)
	ld (ix+027h),a		;8f7a   ; +0x27 va y viene
L_8F7D:
	jp L_8FAB		;8f7d
objeto_41:		; La rutina de los objetos de tipo 0x41 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+24		;8f80   ; Z: ya creado; NZ: crearlo
L_8F82:
	ld hl,08f8fh		;8f82   ; el descriptor
	call crea_objeto_0		;8f85   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ld a,(ix+012h)		;8f88   ; +0x12 tabla de recorridos / destino (bajo)
	call pon_ritmo_movimiento		;8f8b   ; pon_ritmo_movimiento: A = cuadros por paso
	ret			;8f8e

; ----------------------------------------------------------------------
; DATOS descriptor_8F8F: Descriptor de objeto que carga b1:8F82 (para
;   crea_objeto_0)
;   0x8f8f..0x8f98  (9 bytes)
DATA_descriptor_8F8F:
	defb 004h,056h,004h,004h,0ffh,020h,010h,001h,001h	; 8f8f  .V... ...

; ======================================================================
; CODIGO 0x8f98..0x904d  (181 bytes)
; ======================================================================


L_8F98:
	call cuenta_paso_x		;8f98   ; cuenta_paso_x: Cuenta los cuadros del paso
	jr nc,L_8FAB		;8f9b
	dec (ix+027h)		;8f9d   ; +0x27 va y viene
	jr nz,L_8FAB		;8fa0
	call da_la_vuelta_x		;8fa2   ; da_la_vuelta_x: Sentido en X
	ld a,(ix+013h)		;8fa5   ; +0x13 tabla de recorridos / destino (alto)
	ld (ix+027h),a		;8fa8   ; +0x27 va y viene
L_8FAB:
	call L_8FE0		;8fab
	jr nc,L_8FD9		;8fae
	ld a,0ffh		;8fb0
	ld (0cd22h),a		;8fb2
	xor a			;8fb5
	ld (0ccb5h),a		;8fb6   ; 0xCCB5 muelle
	ld a,(ix+002h)		;8fb9   ; +0x02 Y
	sub 01fh		;8fbc
	ld (0cca1h),a		;8fbe   ; 0xCCA1 Y del protagonista
	ld a,(ix+00eh)		;8fc1   ; +0x0E cuenta del paso
	cp (ix+026h)		;8fc4   ; +0x26 cuadros por paso
	jr nz,L_8FD9		;8fc7
	ld a,(ix+001h)		;8fc9   ; +0x01 tipo (b0:5E18)
	cp 033h		;8fcc
	jr z,L_8FD9		;8fce
	ld a,(0cca2h)		;8fd0   ; 0xCCA2 X del protagonista
	add a,(ix+008h)		;8fd3   ; +0x08 sentido en X (1 / -1)
	ld (0cca2h),a		;8fd6   ; 0xCCA2 X del protagonista
L_8FD9:
	ld a,(ix+005h)		;8fd9   ; +0x05 primer patron (dibujo base)
	call pon_sprites		;8fdc   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;8fdf
L_8FE0:
	ld a,(0ccb0h)		;8fe0   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 0ffh		;8fe3
	jr z,L_901F		;8fe5
	ld a,(ix+002h)		;8fe7   ; +0x02 Y
	add a,005h		;8fea
	ld e,a			;8fec
	ld a,(0cca1h)		;8fed   ; 0xCCA1 Y del protagonista
	add a,020h		;8ff0
	cp (ix+002h)		;8ff2   ; +0x02 Y
	jr c,L_901F		;8ff5
	cp e			;8ff7
	jr nc,L_901F		;8ff8
	ld a,(0cca2h)		;8ffa   ; 0xCCA2 X del protagonista
	add a,00eh		;8ffd
	cp (ix+003h)		;8fff   ; +0x03 X
	jr c,L_901F		;9002
	ld a,(ix+003h)		;9004   ; +0x03 X
	add a,01eh		;9007
	ld e,a			;9009
	ld a,(0cca2h)		;900a   ; 0xCCA2 X del protagonista
	cp e			;900d
	jr nc,L_901F		;900e
	ld a,(0ccb0h)		;9010   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 001h		;9013
	jr nz,L_901D		;9015
	ld a,(0ccb1h)		;9017
	or a			;901a
	jr z,L_901F		;901b
L_901D:
	scf			;901d   ; acarreo: si
	ret			;901e
L_901F:
	xor a			;901f
	ret			;9020
objeto_28_4D_51:		; La rutina de los objetos de tipo 0x28, 0x4D, 0x51 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+73		;9021   ; Z: ya creado; NZ: crearlo
	ld hl,09059h		;9023   ; el descriptor
	call crea_objeto_0		;9026   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	call L_90DE		;9029
	ld a,04dh		;902c
	ld hl,09053h		;902e
	call recoge_si_es		;9031   ; recoge_si_es: Si el tipo es A
	ld a,051h		;9034
	ld hl,0904dh		;9036
	call recoge_si_es		;9039   ; recoge_si_es: Si el tipo es A
	ret nz			;903c
	ld (ix+028h),002h		;903d   ; +0x28 estado
	ld a,(ix+002h)		;9041   ; +0x02 Y
	sub 003h		;9044
	ld (ix+002h),a		;9046   ; +0x02 Y
	call vuelta_x_al_azar		;9049   ; vuelta_x_al_azar: La mitad de las veces da la vuelta en X
	ret			;904c

; ----------------------------------------------------------------------
; DATOS datos_904D: Datos que carga b1:9036 (para recoge_si_es)
;   0x904d..0x9053  (6 bytes)
DATA_datos_904D:
	defb 002h,041h,066h,00bh,002h,024h	; 904d

; ----------------------------------------------------------------------
; DATOS datos_9053: Datos que carga b1:902E (para recoge_si_es)
;   0x9053..0x9059  (6 bytes)
DATA_datos_9053:
	defb 002h,021h,063h,00bh,002h,088h	; 9053

; ----------------------------------------------------------------------
; DATOS descriptor_9059: Descriptor de objeto que carga b1:9023 (para
;   crea_objeto_0)
;   0x9059..0x906a  (17 bytes)
DATA_descriptor_9059:
	defb 002h,0d6h,002h,00ch,002h,021h,035h,025h,010h,010h,001h,082h,00bh,006h,008h,018h	; 9059  .....!5%........
	defb 004h	; 9069

; ======================================================================
; CODIGO 0x906a..0x9122  (184 bytes)
; ======================================================================


L_906A:
	call L_89B4		;906a
	ret c			;906d
	call choques_del_objeto		;906e   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9088		;9071
	call L_90AC		;9073
	call fuera_de_la_zona		;9076   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9079   ; marca_bit6: Pone el bit 6 de +0
	call 0673eh		;907c   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;907f   ; da_la_vuelta_x: Sentido en X
	call anima		;9082   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9085   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9088:
	call L_908C		;9088
	ret			;908b
L_908C:
	ld a,(ix+028h)		;908c   ; +0x28 estado
	cp 003h		;908f
	jr z,L_90A3		;9091
	cp 002h		;9093
	jr z,L_909C		;9095
	call dibujo_de_2		;9097   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	jr L_90A8		;909a
L_909C:
	call dibujo_de_ciclo		;909c   ; dibujo_de_ciclo: Dibujo con el ciclo de b0
	add a,004h		;909f
	jr L_90A8		;90a1
L_90A3:
	ld a,(ix+005h)		;90a3   ; +0x05 primer patron (dibujo base)
	add a,00ah		;90a6
L_90A8:
	call pon_sprites		;90a8   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;90ab
L_90AC:
	ld a,(ix+028h)		;90ac   ; +0x28 estado
	or a			;90af
	jr nz,L_90D2		;90b0
	dec (ix+029h)		;90b2   ; +0x29 espera
	ret nz			;90b5
	inc (ix+028h)		;90b6   ; +0x28 estado
	call vuelta_x_al_azar		;90b9   ; vuelta_x_al_azar: La mitad de las veces da la vuelta en X
	ld hl,09128h		;90bc
	ld a,(ix+001h)		;90bf   ; +0x01 tipo (b0:5E18)
	cp 028h		;90c2
	jr z,L_90C9		;90c4
	ld hl,09122h		;90c6
L_90C9:
	call guarda_recorrido		;90c9   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,002h		;90cc
	call pon_ritmo_animacion		;90ce   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;90d1
L_90D2:
	cp 001h		;90d2
	jr nz,L_90F3		;90d4
	call recorrido_en_x		;90d6   ; recorrido_en_x: Paso del recorrido
	bit 4,(ix+000h)		;90d9   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;90dd
L_90DE:
	ld (ix+028h),000h		;90de   ; +0x28 estado
	ld a,008h		;90e2
	call pon_ritmo_animacion		;90e4   ; pon_ritmo_animacion: A = cuadros por dibujo
	call 0790fh		;90e7   ; azar: Un numero al azar
	and 03fh		;90ea
	add a,a			;90ec
	add a,014h		;90ed
	ld (ix+029h),a		;90ef   ; +0x29 espera
	ret			;90f2
L_90F3:
	cp 002h		;90f3
	jr nz,L_9116		;90f5
	call 0675bh		;90f7   ; techo: Choque
	call c,da_la_vuelta_x		;90fa   ; da_la_vuelta_x: Sentido en X
	call 06704h		;90fd   ; choca_delante: Choque
	call c,da_la_vuelta_x		;9100   ; da_la_vuelta_x: Sentido en X
	call cuenta_paso_x		;9103   ; cuenta_paso_x: Cuenta los cuadros del paso
	call distancia_x		;9106   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 014h		;9109
	ret nc			;910b
	inc (ix+028h)		;910c   ; +0x28 estado
	ld hl,09fc0h		;910f
	call guarda_recorrido		;9112   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;9115
L_9116:
	call recorrido_en_y		;9116   ; recorrido_en_y: Paso del recorrido
	call 06792h		;9119   ; choca_pie: Choque
	ret nc			;911c
	call alinea_y_16		;911d   ; alinea_y_16: Y a multiplo de 16
	jr L_90DE		;9120

; ----------------------------------------------------------------------
; DATOS recorrido_9122: Recorrido que carga b1:90C6 (para guarda_recorrido)
;   0x9122..0x9128  (6 bytes)
DATA_recorrido_9122:
	defb 003h,003h,002h,002h,002h,002h	; 9122

; ----------------------------------------------------------------------
; DATOS datos_9128: Datos que carga b1:90BC
;   0x9128..0x913f  (23 bytes)
DATA_datos_9128:
	defb 002h,002h,002h,001h,001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,000h,001h	; 9128  ................
	defb 000h,000h,000h,000h,082h,000h,080h	; 9138

; ======================================================================
; CODIGO 0x913f..0x9157  (24 bytes)
; ======================================================================


objeto_53:		; La rutina de los objetos de tipo 0x53 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+41		;913f   ; Z: ya creado; NZ: crearlo
	ld hl,09157h		;9141   ; el descriptor
	call crea_objeto		;9144   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_91A6		;9147
	call encara_y		;914a   ; encara_y: Sentido en Y hacia el protagonista
	ld hl,092bch		;914d
	call guarda_recorrido		;9150   ; guarda_recorrido: Guarda HL en +0C/+0D
	call recorrido_y_al_azar		;9153   ; recorrido_y_al_azar: Entre 1 y 32 pasos del recorrido en Y de golpe
	ret			;9156

; ----------------------------------------------------------------------
; DATOS descriptor_9157: Descriptor de objeto que carga b1:9141 (para
;   crea_objeto)
;   0x9157..0x9168  (17 bytes)
DATA_descriptor_9157:
	defb 002h,084h,000h,004h,002h,014h,003h,074h,010h,010h,001h,024h,003h,006h,006h,006h	; 9157  .......t...$....
	defb 002h	; 9167

; ======================================================================
; CODIGO 0x9168..0x920a  (162 bytes)
; ======================================================================


L_9168:
	call L_89B4		;9168
	ret c			;916b
	call choques_del_objeto		;916c   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9180		;916f
	call L_9187		;9171
	call fuera_de_la_zona		;9174   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9177   ; marca_bit6: Pone el bit 6 de +0
	call anima		;917a   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;917d   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9180:
	call dibujo_de_2		;9180   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9183   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9186
L_9187:
	ld a,(ix+028h)		;9187   ; +0x28 estado
	or a			;918a
	jr nz,L_91D4		;918b
	call recorrido_en_y		;918d   ; recorrido_en_y: Paso del recorrido
	call cuenta_paso_x		;9190   ; cuenta_paso_x: Cuenta los cuadros del paso
	call 06704h		;9193   ; choca_delante: Choque
	call c,da_la_vuelta_x		;9196   ; da_la_vuelta_x: Sentido en X
	dec (ix+00fh)		;9199
	ret nz			;919c
	call 0790fh		;919d   ; azar: Un numero al azar
	and 01fh		;91a0
	jr z,L_91C0		;91a2
	jr L_91AE		;91a4
L_91A6:
	ld a,006h		;91a6
	call pon_ritmo_animacion		;91a8   ; pon_ritmo_animacion: A = cuadros por dibujo
	call vuelta_x_al_azar		;91ab   ; vuelta_x_al_azar: La mitad de las veces da la vuelta en X
L_91AE:
	call 0790fh		;91ae   ; azar: Un numero al azar
	and 007h		;91b1
	add a,008h		;91b3
	ld (ix+00fh),a		;91b5
	ld (ix+028h),000h		;91b8   ; +0x28 estado
	call da_la_vuelta_x		;91bc   ; da_la_vuelta_x: Sentido en X
	ret			;91bf
L_91C0:
	ld (ix+028h),001h		;91c0   ; +0x28 estado
	ld (ix+00fh),010h		;91c4
	call vuelta_x_al_azar		;91c8   ; vuelta_x_al_azar: La mitad de las veces da la vuelta en X
	call vuelta_y_al_azar		;91cb   ; vuelta_y_al_azar: La mitad de las veces da la vuelta en Y
	ld a,002h		;91ce
	call pon_ritmo_animacion		;91d0   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;91d3
L_91D4:
	call avanza_x		;91d4   ; avanza_x: Suma a la X el sentido
	call 06704h		;91d7   ; choca_delante: Choque
	call c,da_la_vuelta_x		;91da   ; da_la_vuelta_x: Sentido en X
	call avanza_y		;91dd   ; avanza_y: Suma a la Y el sentido
	call 067ech		;91e0   ; choca_esquina: Choque
	call c,da_la_vuelta_y		;91e3   ; da_la_vuelta_y: Sentido en Y
	dec (ix+00fh)		;91e6
	ret nz			;91e9
	jr L_91A6		;91ea
objeto_29_4A:		; La rutina de los objetos de tipo 0x29, 0x4A (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+53		;91ec   ; Z: ya creado; NZ: crearlo
	ld hl,09210h		;91ee   ; el descriptor
	call crea_objeto		;91f1   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld hl,092b2h		;91f4
	call pon_recorrido		;91f7   ; pon_recorrido: HL = tabla de recorridos
	call recorrido_y_al_azar		;91fa   ; recorrido_y_al_azar: Entre 1 y 32 pasos del recorrido en Y de golpe
	ld (ix+027h),004h		;91fd   ; +0x27 va y viene
	ld a,04ah		;9201
	ld hl,0920ah		;9203
	call recoge_si_es		;9206   ; recoge_si_es: Si el tipo es A
	ret			;9209

; ----------------------------------------------------------------------
; DATOS datos_920A: Datos que carga b1:9203 (para recoge_si_es)
;   0x920a..0x9210  (6 bytes)
DATA_datos_920A:
	defb 002h,022h,065h,003h,001h,084h	; 920a

; ----------------------------------------------------------------------
; DATOS descriptor_9210: Descriptor de objeto que carga b1:91EE (para
;   crea_objeto)
;   0x9210..0x9221  (17 bytes)
DATA_descriptor_9210:
	defb 002h,084h,000h,004h,002h,023h,004h,053h,010h,010h,002h,014h,003h,006h,008h,004h	; 9210  .....#.S........
	defb 003h	; 9220

; ======================================================================
; CODIGO 0x9221..0x92b2  (145 bytes)
; ======================================================================


L_9221:
	call L_89B4		;9221
	ret c			;9224
	call choques_del_objeto		;9225   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9245		;9228
	call cuenta_paso_x		;922a   ; cuenta_paso_x: Cuenta los cuadros del paso
	call recorrido_en_y		;922d   ; recorrido_en_y: Paso del recorrido
	call 06704h		;9230   ; choca_delante: Choque
	call c,da_la_vuelta_x		;9233   ; da_la_vuelta_x: Sentido en X
	call L_924C		;9236
	call fuera_de_la_zona		;9239   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;923c   ; marca_bit6: Pone el bit 6 de +0
	call anima		;923f   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9242   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9245:
	call dibujo_de_2		;9245   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9248   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;924b
L_924C:
	ld a,(ix+015h)		;924c   ; +0x15 recorrido elegido / vida pintada
	or a			;924f
	jr nz,L_9276		;9250
	dec (ix+027h)		;9252   ; +0x27 va y viene
	jr nz,L_9263		;9255
	call 0790fh		;9257   ; azar: Un numero al azar
	and 01fh		;925a
	inc a			;925c
	ld (ix+027h),a		;925d   ; +0x27 va y viene
	call da_la_vuelta_x		;9260   ; da_la_vuelta_x: Sentido en X
L_9263:
	bit 4,(ix+000h)		;9263   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;9267
	call distancia_x		;9268   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 05ah		;926b
	ret nc			;926d
	ld (ix+015h),002h		;926e   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;9272   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;9275
L_9276:
	cp 002h		;9276
	jr nz,L_9297		;9278
	call 0674bh		;927a   ; suelo_mas_abajo: Suelo 16 por debajo del pie
	jr c,L_928C		;927d
	ld a,(ix+002h)		;927f   ; +0x02 Y
	cp 080h		;9282
	jr nc,L_928C		;9284
	call distancia_y		;9286   ; distancia_y: A = |Y del protagonista + 6 - Y del objeto|
	cp 009h		;9289
	ret nc			;928b
L_928C:
	inc (ix+015h)		;928c   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;928f   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ld (ix+028h),028h		;9292   ; +0x28 estado
	ret			;9296
L_9297:
	cp 003h		;9297
	jr nz,L_92A6		;9299
	dec (ix+028h)		;929b   ; +0x28 estado
	ret nz			;929e
	inc (ix+015h)		;929f   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;92a2   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;92a5
L_92A6:
	call 0675bh		;92a6   ; techo: Choque
	ret nc			;92a9
	ld (ix+015h),000h		;92aa   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;92ae   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;92b1

; ----------------------------------------------------------------------
; DATOS tabla_92B2: Tabla de recorridos que carga b1:91F4 (para pon_recorrido)
;   0x92b2..0x92bc  (10 bytes)
DATA_tabla_92B2:
	defb 0bch,092h,0bch,092h,0e8h,092h,0eah,092h,0f9h,092h	; 92b2  ..........

; ----------------------------------------------------------------------
; DATOS recorrido_92BC: Recorrido que carga b1:914D (para guarda_recorrido)
;   0x92bc..0x92da  (30 bytes)
DATA_recorrido_92BC:
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,001h,000h,000h	; 92bc  ................
	defb 001h,000h,001h,001h,001h,001h,000h,001h,000h,000h,001h,000h,000h,000h	; 92cc  ..............

; ----------------------------------------------------------------------
; DATOS recorrido_92DA: Recorrido que carga b1:A785 (para guarda_recorrido)
;   0x92da..0x9303  (41 bytes)
DATA_recorrido_92DA:
	defb 000h,000h,000h,0ffh,000h,000h,0ffh,000h,0ffh,0ffh,082h,081h,0bch,092h,003h,080h	; 92da  ................
	defb 002h,002h,002h,001h,001h,001h,000h,001h,000h,001h,000h,000h,001h,000h,080h,000h	; 92ea  ................
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,0feh,0feh,080h	; 92fa  .........

; ======================================================================
; CODIGO 0x9303..0x9317  (20 bytes)
; ======================================================================


objeto_2A_61:		; La rutina de los objetos de tipo 0x2A, 0x61 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+43		;9303   ; Z: ya creado; NZ: crearlo
	ld hl,0931dh		;9305   ; el descriptor
	call crea_objeto		;9308   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9398		;930b
	ld a,061h		;930e
	ld hl,09317h		;9310
	call recoge_si_es		;9313   ; recoge_si_es: Si el tipo es A
	ret			;9316

; ----------------------------------------------------------------------
; DATOS datos_9317: Datos que carga b1:9310 (para recoge_si_es)
;   0x9317..0x931d  (6 bytes)
DATA_datos_9317:
	defb 013h,032h,066h,00bh,002h,024h	; 9317

; ----------------------------------------------------------------------
; DATOS descriptor_931D: Descriptor de objeto que carga b1:9305 (para
;   crea_objeto)
;   0x931d..0x932e  (17 bytes)
DATA_descriptor_931D:
	defb 002h,088h,000h,004h,002h,024h,022h,054h,010h,010h,001h,085h,00bh,006h,008h,00ah	; 931d  .....$"T........
	defb 002h	; 932d

; ======================================================================
; CODIGO 0x932e..0x93a6  (120 bytes)
; ======================================================================


L_932E:
	call L_89B4		;932e
	ret c			;9331
	call choques_del_objeto		;9332   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9346		;9335
	call L_934D		;9337
	call fuera_de_la_zona		;933a   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;933d   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9340   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9343   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9346:
	call dibujo_de_2		;9346   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9349   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;934c
L_934D:
	ld a,(ix+028h)		;934d   ; +0x28 estado
	or a			;9350
	jr nz,L_936E		;9351
	call cuenta_paso_x		;9353   ; cuenta_paso_x: Cuenta los cuadros del paso
	call 0673eh		;9356   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;9359   ; da_la_vuelta_x: Sentido en X
	dec (ix+029h)		;935c   ; +0x29 espera
	ret nz			;935f
	inc (ix+028h)		;9360   ; +0x28 estado
	ld hl,093a6h		;9363
	call guarda_recorrido		;9366   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld (ix+029h),014h		;9369   ; +0x29 espera
	ret			;936d
L_936E:
	cp 001h		;936e
	jr nz,L_937A		;9370
	dec (ix+029h)		;9372   ; +0x29 espera
	ret nz			;9375
	inc (ix+028h)		;9376   ; +0x28 estado
	ret			;9379
L_937A:
	ld a,(ix+008h)		;937a   ; +0x08 sentido en X (1 / -1)
	add a,a			;937d
	add a,(ix+003h)		;937e   ; +0x03 X
	ld (ix+003h),a		;9381   ; +0x03 X
	call 066ffh		;9384   ; choca_borde: Choque
	call c,da_la_vuelta_x		;9387   ; da_la_vuelta_x: Sentido en X
	call recorrido_en_y		;938a   ; recorrido_en_y: Paso del recorrido
	call 06792h		;938d   ; choca_pie: Choque
	ret nc			;9390
	ld (ix+028h),000h		;9391   ; +0x28 estado
	call alinea_y_16		;9395   ; alinea_y_16: Y a multiplo de 16
L_9398:
	call 0790fh		;9398   ; azar: Un numero al azar
	and 03fh		;939b
	add a,005h		;939d
	ld (ix+029h),a		;939f   ; +0x29 espera
	call encara_x		;93a2   ; encara_x: Sentido en X hacia el protagonista
	ret			;93a5

; ----------------------------------------------------------------------
; DATOS recorrido_93A6: Recorrido que carga b1:9363 (para guarda_recorrido)
;   0x93a6..0x93c0  (26 bytes)
DATA_recorrido_93A6:
	defb 0fdh,0fdh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h,000h,001h,000h	; 93a6  ................
	defb 001h,001h,001h,001h,002h,002h,002h,003h,003h,080h	; 93b6  ..........

; ======================================================================
; CODIGO 0x93c0..0x93e7  (39 bytes)
; ======================================================================


objeto_2B_55:		; La rutina de los objetos de tipo 0x2B, 0x55 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+62		;93c0   ; Z: ya creado; NZ: crearlo
	ld hl,093edh		;93c2   ; el descriptor
	call crea_objeto		;93c5   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_858B		;93c8
	call marca_en_el_borde		;93cb   ; marca_en_el_borde: Pone el bit 6 de +0 si el objeto esta en un borde
	ld a,055h		;93ce
	ld hl,093e7h		;93d0
	call recoge_si_es		;93d3   ; recoge_si_es: Si el tipo es A
	ld a,(ix+001h)		;93d6   ; +0x01 tipo (b0:5E18)
	cp 055h		;93d9
	ret nz			;93db
	call 0790fh		;93dc   ; azar: Un numero al azar
	and 001h		;93df
	ret nz			;93e1
	ld (ix+011h),024h		;93e2   ; +0x11 lo que deja (b0:7636)
	ret			;93e6

; ----------------------------------------------------------------------
; DATOS datos_93E7: Datos que carga b1:93D0 (para recoge_si_es)
;   0x93e7..0x93ed  (6 bytes)
DATA_datos_93E7:
	defb 015h,014h,074h,00bh,003h,01bh	; 93e7

; ----------------------------------------------------------------------
; DATOS descriptor_93ED: Descriptor de objeto que carga b1:93C2 (para
;   crea_objeto)
;   0x93ed..0x93fe  (17 bytes)
DATA_descriptor_93ED:
	defb 004h,08ch,000h,008h,004h,050h,035h,065h,010h,020h,002h,024h,00bh,006h,010h,008h	; 93ed  .....P5e. .$....
	defb 001h	; 93fd

; ======================================================================
; CODIGO 0x93fe..0x943b  (61 bytes)
; ======================================================================


L_93FE:
	call L_859A		;93fe
	ret c			;9401
	ld (ix+029h),032h		;9402   ; +0x29 espera
	call choques_del_objeto		;9406   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9417		;9409
	call L_955F		;940b
	call fuera_de_la_zona		;940e   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9411   ; marca_bit6: Pone el bit 6 de +0
	call toca_al_protagonista		;9414   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9417:
	call dibujo_de_2		;9417   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;941a   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;941d
objeto_2C_49:		; La rutina de los objetos de tipo 0x2C, 0x49 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+52		;941e   ; Z: ya creado; NZ: crearlo
	ld hl,09441h		;9420   ; el descriptor
	call crea_objeto		;9423   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld hl,094feh		;9426
	call pon_recorrido		;9429   ; pon_recorrido: HL = tabla de recorridos
	call recorrido_y_al_azar		;942c   ; recorrido_y_al_azar: Entre 1 y 32 pasos del recorrido en Y de golpe
	call L_94E4		;942f
	ld a,049h		;9432
	ld hl,0943bh		;9434
	call recoge_si_es		;9437   ; recoge_si_es: Si el tipo es A
	ret			;943a

; ----------------------------------------------------------------------
; DATOS datos_943B: Datos que carga b1:9434 (para recoge_si_es)
;   0x943b..0x9441  (6 bytes)
DATA_datos_943B:
	defb 003h,022h,076h,002h,008h,0bch	; 943b

; ----------------------------------------------------------------------
; DATOS descriptor_9441: Descriptor de objeto que carga b1:9420 (para
;   crea_objeto)
;   0x9441..0x9452  (17 bytes)
DATA_descriptor_9441:
	defb 004h,094h,000h,008h,004h,044h,037h,056h,010h,020h,002h,094h,003h,003h,00ah,006h	; 9441  .....D7V. ......
	defb 001h	; 9451

; ======================================================================
; CODIGO 0x9452..0x94fe  (172 bytes)
; ======================================================================


L_9452:
	call L_89B4		;9452
	ret c			;9455
	call choques_del_objeto		;9456   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9473		;9459
	call recorrido_en_y		;945b   ; recorrido_en_y: Paso del recorrido
	call 06704h		;945e   ; choca_delante: Choque
	call c,da_la_vuelta_x		;9461   ; da_la_vuelta_x: Sentido en X
	call L_947A		;9464
	call fuera_de_la_zona		;9467   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;946a   ; marca_bit6: Pone el bit 6 de +0
	call anima		;946d   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9470   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9473:
	call dibujo_de_2		;9473   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9476   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9479
L_947A:
	ld a,(ix+015h)		;947a   ; +0x15 recorrido elegido / vida pintada
	or a			;947d
	jr nz,L_94AE		;947e
	call encara_x		;9480   ; encara_x: Sentido en X hacia el protagonista
	dec (ix+027h)		;9483   ; +0x27 va y viene
	jr z,L_94A6		;9486
	ld a,(ix+001h)		;9488   ; +0x01 tipo (b0:5E18)
	cp 049h		;948b
	ret nz			;948d
	dec (ix+010h)		;948e   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9491
	call L_9822		;9492
	ld (ix+010h),0c8h		;9495   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0790fh		;9499   ; azar: Un numero al azar
	and 01fh		;949c
	rlca			;949e
	add a,050h		;949f
	ld (ix+027h),064h		;94a1   ; +0x27 va y viene
	ret			;94a5
L_94A6:
	ld (ix+015h),002h		;94a6   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;94aa   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;94ad
L_94AE:
	cp 002h		;94ae
	jr nz,L_94CB		;94b0
	call cuenta_paso_x		;94b2   ; cuenta_paso_x: Cuenta los cuadros del paso
	call 0674bh		;94b5   ; suelo_mas_abajo: Suelo 16 por debajo del pie
	jr c,L_94C0		;94b8
	call distancia_y		;94ba   ; distancia_y: A = |Y del protagonista + 6 - Y del objeto|
	cp 009h		;94bd
	ret nc			;94bf
L_94C0:
	inc (ix+015h)		;94c0   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;94c3   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ld (ix+028h),010h		;94c6   ; +0x28 estado
	ret			;94ca
L_94CB:
	cp 003h		;94cb
	jr nz,L_94DD		;94cd
	call cuenta_paso_x		;94cf   ; cuenta_paso_x: Cuenta los cuadros del paso
	dec (ix+028h)		;94d2   ; +0x28 estado
	ret nz			;94d5
	inc (ix+015h)		;94d6   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;94d9   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	ret			;94dc
L_94DD:
	call cuenta_paso_x		;94dd   ; cuenta_paso_x: Cuenta los cuadros del paso
	call 0675bh		;94e0   ; techo: Choque
	ret nc			;94e3
L_94E4:
	ld (ix+015h),000h		;94e4   ; +0x15 recorrido elegido / vida pintada
	call carga_recorrido		;94e8   ; carga_recorrido: +0C/+0D = la palabra +15 de la tabla de recorridos
	call encara_x		;94eb   ; encara_x: Sentido en X hacia el protagonista
	ld (ix+010h),00eh		;94ee   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0790fh		;94f2   ; azar: Un numero al azar
	and 01fh		;94f5
	add a,a			;94f7
	add a,00ah		;94f8
	ld (ix+027h),a		;94fa   ; +0x27 va y viene
	ret			;94fd

; ----------------------------------------------------------------------
; DATOS tabla_94FE: Tabla de recorridos que carga b1:9426 (para pon_recorrido)
;   0x94fe..0x9512  (20 bytes)
DATA_tabla_94FE:
	defb 0bch,092h,0bch,092h,0e8h,092h,0eah,092h,008h,095h,000h,0ffh,000h,000h,0ffh,0ffh	; 94fe  ................
	defb 0feh,0feh,0fdh,080h	; 950e

; ======================================================================
; CODIGO 0x9512..0x952c  (26 bytes)
; ======================================================================


objeto_2D_56:		; La rutina de los objetos de tipo 0x2D, 0x56 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+49		;9512   ; Z: ya creado; NZ: crearlo
	ld hl,09532h		;9514   ; el descriptor
	call crea_objeto		;9517   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call encara_x		;951a   ; encara_x: Sentido en X hacia el protagonista
	call L_858B		;951d
	call marca_en_el_borde		;9520   ; marca_en_el_borde: Pone el bit 6 de +0 si el objeto esta en un borde
	ld a,056h		;9523
	ld hl,0952ch		;9525
	call recoge_si_es		;9528   ; recoge_si_es: Si el tipo es A
	ret			;952b

; ----------------------------------------------------------------------
; DATOS datos_952C: Datos que carga b1:9525 (para recoge_si_es)
;   0x952c..0x9532  (6 bytes)
DATA_datos_952C:
	defb 003h,030h,077h,003h,003h,08fh	; 952c

; ----------------------------------------------------------------------
; DATOS descriptor_9532: Descriptor de objeto que carga b1:9514 (para
;   crea_objeto)
;   0x9532..0x9543  (17 bytes)
DATA_descriptor_9532:
	defb 004h,09ch,000h,008h,004h,023h,024h,073h,010h,020h,002h,087h,003h,006h,010h,008h	; 9532  .....#$s. ......
	defb 001h	; 9542

; ======================================================================
; CODIGO 0x9543..0x959b  (88 bytes)
; ======================================================================


L_9543:
	call L_859A		;9543
	ret c			;9546
	call choques_del_objeto		;9547   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9558		;954a
	call L_955F		;954c
	call fuera_de_la_zona		;954f   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9552   ; marca_bit6: Pone el bit 6 de +0
	call toca_al_protagonista		;9555   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9558:
	call dibujo_de_2		;9558   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;955b   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;955e
L_955F:
	ld a,(ix+028h)		;955f   ; +0x28 estado
	or a			;9562
	jr nz,L_9589		;9563
	call anima		;9565   ; anima: Cuenta los cuadros del dibujo
	call 06704h		;9568   ; choca_delante: Choque
	call c,da_la_vuelta_x		;956b   ; da_la_vuelta_x: Sentido en X
	call cuenta_paso_x		;956e   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;9571   ; rebota_en_x: Si el objeto llega al borde
	call 067c2h		;9574   ; pisa_suelo_2: Suelo
	jr nc,L_957A		;9577
	ret			;9579
L_957A:
	ld (ix+028h),001h		;957a   ; +0x28 estado
	ld hl,0959bh		;957e
	call guarda_recorrido		;9581   ; guarda_recorrido: Guarda HL en +0C/+0D
	res 0,(ix+01eh)		;9584   ; +0x1E contador de dibujos
	ret			;9588
L_9589:
	call recorrido_en_y		;9589   ; recorrido_en_y: Paso del recorrido
	call 067c2h		;958c   ; pisa_suelo_2: Suelo
	ret nc			;958f
	ld (ix+028h),000h		;9590   ; +0x28 estado
	call alinea_y_16		;9594   ; alinea_y_16: Y a multiplo de 16
	call encara_x		;9597   ; encara_x: Sentido en X hacia el protagonista
	ret			;959a

; ----------------------------------------------------------------------
; DATOS recorrido_959B: Recorrido que carga b1:957E (para guarda_recorrido)
;   0x959b..0x95a7  (12 bytes)
DATA_recorrido_959B:
	defb 000h,000h,000h,001h,000h,001h,001h,001h,001h,001h,002h,080h	; 959b  ............

; ======================================================================
; CODIGO 0x95a7..0x95b9  (18 bytes)
; ======================================================================


objeto_2E:		; La rutina de los objetos de tipo 0x2E (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+35		;95a7   ; Z: ya creado; NZ: crearlo
	ld hl,095b9h		;95a9   ; el descriptor
	call crea_objeto		;95ac   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_964C		;95af
	call L_858B		;95b2
	call marca_en_el_borde		;95b5   ; marca_en_el_borde: Pone el bit 6 de +0 si el objeto esta en un borde
	ret			;95b8

; ----------------------------------------------------------------------
; DATOS descriptor_95B9: Descriptor de objeto que carga b1:95A9 (para
;   crea_objeto)
;   0x95b9..0x95ca  (17 bytes)
DATA_descriptor_95B9:
	defb 002h,0a4h,000h,004h,002h,013h,033h,066h,010h,010h,001h,083h,003h,006h,008h,00ah	; 95b9  ......3f........
	defb 002h	; 95c9

; ======================================================================
; CODIGO 0x95ca..0x9679  (175 bytes)
; ======================================================================


L_95CA:
	call L_859E		;95ca
	ret c			;95cd
	call choques_del_objeto		;95ce   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_95ED		;95d1
	call 06704h		;95d3   ; choca_delante: Choque
	call c,da_la_vuelta_x		;95d6   ; da_la_vuelta_x: Sentido en X
	call L_95F4		;95d9
	ld a,(ix+028h)		;95dc   ; +0x28 estado
	or a			;95df
	ret z			;95e0
	call fuera_de_la_zona		;95e1   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;95e4   ; marca_bit6: Pone el bit 6 de +0
	call anima		;95e7   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;95ea   ; toca_al_protagonista: Si el objeto toca al protagonista
L_95ED:
	call dibujo_de_2		;95ed   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;95f0   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;95f3
L_95F4:
	ld a,(ix+028h)		;95f4   ; +0x28 estado
	or a			;95f7
	jr nz,L_9605		;95f8
	dec (ix+010h)		;95fa   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;95fd
	inc (ix+028h)		;95fe   ; +0x28 estado
	call encara_x		;9601   ; encara_x: Sentido en X hacia el protagonista
	ret			;9604
L_9605:
	cp 001h		;9605
	jr nz,L_961F		;9607
	call avanza_x_doble		;9609   ; avanza_x_doble: Suma a la X dos veces el sentido
	call distancia_x		;960c   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 03ch		;960f
	ret nc			;9611
	inc (ix+028h)		;9612   ; +0x28 estado
	ld (ix+010h),01ch		;9615   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,004h		;9619
	call pon_ritmo_animacion		;961b   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;961e
L_961F:
	cp 002h		;961f
	jr nz,L_962F		;9621
	dec (ix+010h)		;9623   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9626
	inc (ix+028h)		;9627   ; +0x28 estado
	ld (ix+009h),001h		;962a   ; +0x09 sentido en Y (1 / -1)
	ret			;962e
L_962F:
	cp 003h		;962f
	jr nz,L_9645		;9631
	call avanza_x		;9633   ; avanza_x: Suma a la X el sentido
	call avanza_y_doble		;9636   ; avanza_y_doble: Suma a la Y dos veces el sentido
	cp 054h		;9639
	ret c			;963b
	inc (ix+028h)		;963c   ; +0x28 estado
	ld a,008h		;963f
	call pon_ritmo_animacion		;9641   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;9644
L_9645:
	call avanza_x		;9645   ; avanza_x: Suma a la X el sentido
	call fuera_de_la_zona		;9648   ; fuera_de_la_zona: CF si el objeto se sale
	ret nc			;964b
L_964C:
	ld (ix+028h),000h		;964c   ; +0x28 estado
	ld (ix+029h),001h		;9650   ; +0x29 espera
	ld (ix+010h),014h		;9654   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,008h		;9658
	call pon_ritmo_animacion		;965a   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;965d
objeto_30_57:		; La rutina de los objetos de tipo 0x30, 0x57 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+50		;965e   ; Z: ya creado; NZ: crearlo
	ld hl,0967fh		;9660
	ld a,008h		;9663
	call crea_objeto_2		;9665   ; crea_objeto_2: crea_objeto con el modo 2
	call L_9719		;9668
	ld a,057h		;966b
	ld hl,09679h		;966d
	call recoge_si_es		;9670   ; recoge_si_es: Si el tipo es A
	ld d,01bh		;9673
	call L_9792		;9675
	ret			;9678

; ----------------------------------------------------------------------
; DATOS datos_9679: Datos que carga b1:966D (para recoge_si_es)
;   0x9679..0x967f  (6 bytes)
DATA_datos_9679:
	defb 021h,025h,045h,00bh,002h,082h	; 9679

; ----------------------------------------------------------------------
; DATOS datos_967F: Datos que carga b1:9660
;   0x967f..0x9690  (17 bytes)
DATA_datos_967F:
	defb 004h,0ach,000h,014h,004h,013h,023h,054h,010h,020h,001h,08ah,00bh,006h,010h,00ah	; 967f  ......#T. ......
	defb 002h	; 968f

; ======================================================================
; CODIGO 0x9690..0x9759  (201 bytes)
; ======================================================================


L_9690:
	call L_89B4		;9690
	ret c			;9693
	ld a,(ix+028h)		;9694   ; +0x28 estado
	cp 002h		;9697
	jr nz,L_96A0		;9699
	call choques_del_objeto		;969b   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_96A4		;969e
L_96A0:
	call L_96AB		;96a0
	ret			;96a3
L_96A4:
	call dibujo_de_2		;96a4   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;96a7   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;96aa
L_96AB:
	ld a,(ix+028h)		;96ab   ; +0x28 estado
	or a			;96ae
	jr nz,L_96C9		;96af
	call cuenta_paso_x		;96b1   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;96b4   ; rebota_en_x: Si el objeto llega al borde
	call 0673eh		;96b7   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;96ba   ; da_la_vuelta_x: Sentido en X
	dec (ix+010h)		;96bd   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;96c0
	inc (ix+028h)		;96c1   ; +0x28 estado
	ld (ix+010h),000h		;96c4   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;96c8
L_96C9:
	cp 001h		;96c9
	jr nz,L_96EA		;96cb
	call L_972C		;96cd
	inc (ix+010h)		;96d0   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,(ix+010h)		;96d3   ; +0x10 dato (mensaje, bandera o cuenta)
	cp 018h		;96d6
	ret c			;96d8
	inc (ix+028h)		;96d9   ; +0x28 estado
	call 0790fh		;96dc   ; azar: Un numero al azar
	and 01fh		;96df
	add a,050h		;96e1
	ld (ix+010h),a		;96e3   ; +0x10 dato (mensaje, bandera o cuenta)
	call encara_x		;96e6   ; encara_x: Sentido en X hacia el protagonista
	ret			;96e9
L_96EA:
	cp 002h		;96ea
	jr nz,L_9712		;96ec
	call rebota_en_x		;96ee   ; rebota_en_x: Si el objeto llega al borde
	call 06704h		;96f1   ; choca_delante: Choque
	call c,da_la_vuelta_x		;96f4   ; da_la_vuelta_x: Sentido en X
	call cuenta_paso_x		;96f7   ; cuenta_paso_x: Cuenta los cuadros del paso
	call anima		;96fa   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;96fd   ; toca_al_protagonista: Si el objeto toca al protagonista
	call dibujo_de_2		;9700   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9703   ; pon_sprites: Escribe el objeto en la tabla de atributos
	dec (ix+010h)		;9706   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9709
	inc (ix+028h)		;970a   ; +0x28 estado
	ld (ix+010h),018h		;970d   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;9711
L_9712:
	call L_972C		;9712
	dec (ix+010h)		;9715   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9718
L_9719:
	ld (ix+028h),000h		;9719   ; +0x28 estado
	call 0790fh		;971d   ; azar: Un numero al azar
	and 01fh		;9720
	rlca			;9722
	add a,00ah		;9723
	ld (ix+010h),a		;9725   ; +0x10 dato (mensaje, bandera o cuenta)
	call encara_x		;9728   ; encara_x: Sentido en X hacia el protagonista
	ret			;972b
L_972C:
	ld a,(ix+010h)		;972c   ; +0x10 dato (mensaje, bandera o cuenta)
	rrca			;972f
	rrca			;9730
	and 007h		;9731
	add a,a			;9733
	add a,008h		;9734
	add a,(ix+005h)		;9736   ; +0x05 primer patron (dibujo base)
	call prepara_sprites		;9739   ; prepara_sprites: C = dibujo * 4
	call sprite_uno_mas		;973c   ; sprite_uno_mas: Un atributo y el patron siguiente
	inc hl			;973f
	inc hl			;9740
	inc hl			;9741
	inc hl			;9742
	ld a,e			;9743
	add a,010h		;9744
	ld e,a			;9746
	call sprite_uno		;9747   ; sprite_uno: Un atributo
	ret			;974a
objeto_32:		; La rutina de los objetos de tipo 0x32 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+31		;974b   ; Z: ya creado; NZ: crearlo
	ld hl,09759h		;974d   ; el descriptor
	call crea_objeto		;9750   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld d,01ch		;9753
	call L_9792		;9755
	ret			;9758

; ----------------------------------------------------------------------
; DATOS descriptor_9759: Descriptor de objeto que carga b1:974D (para
;   crea_objeto)
;   0x9759..0x976a  (17 bytes)
DATA_descriptor_9759:
	defb 002h,0c8h,000h,004h,002h,033h,012h,063h,010h,010h,002h,019h,00bh,006h,008h,00ah	; 9759  .....3.c........
	defb 005h	; 9769

; ======================================================================
; CODIGO 0x976a..0x97b0  (70 bytes)
; ======================================================================


L_976A:
	call L_89B4		;976a
	ret c			;976d
	call choques_del_objeto		;976e   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_978B		;9771
	call cuenta_paso_x		;9773   ; cuenta_paso_x: Cuenta los cuadros del paso
	call encara_x		;9776   ; encara_x: Sentido en X hacia el protagonista
	call 0673eh		;9779   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;977c   ; da_la_vuelta_x: Sentido en X
	call fuera_de_la_zona		;977f   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9782   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9785   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9788   ; toca_al_protagonista: Si el objeto toca al protagonista
L_978B:
	call dibujo_de_2		;978b   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;978e   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9791
L_9792:
	call 0790fh		;9792   ; azar: Un numero al azar
	and 003h		;9795
	ret nz			;9797
	ld (ix+011h),d		;9798   ; +0x11 lo que deja (b0:7636)
	ret			;979b
objeto_34_59:		; La rutina de los objetos de tipo 0x34, 0x59 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+43		;979c   ; Z: ya creado; NZ: crearlo
	ld hl,097b6h		;979e   ; el descriptor
	call crea_objeto		;97a1   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9809		;97a4
	ld a,059h		;97a7
	ld hl,097b0h		;97a9
	call recoge_si_es		;97ac   ; recoge_si_es: Si el tipo es A
	ret			;97af

; ----------------------------------------------------------------------
; DATOS datos_97B0: Datos que carga b1:97A9 (para recoge_si_es)
;   0x97b0..0x97b6  (6 bytes)
DATA_datos_97B0:
	defb 002h,061h,076h,02bh,002h,000h	; 97b0

; ----------------------------------------------------------------------
; DATOS descriptor_97B6: Descriptor de objeto que carga b1:979E (para
;   crea_objeto)
;   0x97b6..0x97c7  (17 bytes)
DATA_descriptor_97B6:
	defb 002h,0d0h,000h,004h,002h,032h,041h,050h,010h,010h,001h,000h,00bh,006h,008h,008h	; 97b6  .....2AP........
	defb 001h	; 97c6

; ======================================================================
; CODIGO 0x97c7..0x984d  (134 bytes)
; ======================================================================


L_97C7:
	call L_89B4		;97c7
	ret c			;97ca
	call choques_del_objeto		;97cb   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_97D6		;97ce
	call L_97DD		;97d0
	call toca_al_protagonista		;97d3   ; toca_al_protagonista: Si el objeto toca al protagonista
L_97D6:
	call dibujo_de_2		;97d6   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;97d9   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;97dc
L_97DD:
	ld a,(ix+028h)		;97dd   ; +0x28 estado
	or a			;97e0
	jr nz,L_97F7		;97e1
	call encara_x		;97e3   ; encara_x: Sentido en X hacia el protagonista
	dec (ix+010h)		;97e6   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;97e9
	inc (ix+028h)		;97ea   ; +0x28 estado
	ld (ix+010h),028h		;97ed   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,004h		;97f1
	call pon_ritmo_animacion		;97f3   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;97f6
L_97F7:
	cp 001h		;97f7
	jr nz,L_9806		;97f9
	call anima		;97fb   ; anima: Cuenta los cuadros del dibujo
	dec (ix+010h)		;97fe   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9801
	inc (ix+028h)		;9802   ; +0x28 estado
	ret			;9805
L_9806:
	call L_9822		;9806
L_9809:
	ld (ix+028h),000h		;9809   ; +0x28 estado
	call 0790fh		;980d   ; azar: Un numero al azar
	and 018h		;9810
	add a,03ch		;9812
	ld (ix+010h),a		;9814   ; +0x10 dato (mensaje, bandera o cuenta)
	res 0,(ix+01eh)		;9817   ; +0x1E contador de dibujos
	ret			;981b
L_981C:
	push ix		;981c
	pop iy		;981e
	jr L_982B		;9820
L_9822:
	ld c,031h		;9822
L_9824:
	call L_9853		;9824
	ret nc			;9827
	call L_983C		;9828
L_982B:
	call rumbo_al_protagonista		;982b   ; rumbo_al_protagonista: Sentido
	ld (iy+008h),d		;982e
	ld (iy+009h),e		;9831
	ld (iy+031h),l		;9834
	ld (iy+032h),h		;9837
	scf			;983a   ; acarreo: si
	ret			;983b
L_983C:
	ld (iy+028h),001h		;983c
	ld a,(ix+002h)		;9840   ; +0x02 Y
	ld (iy+002h),a		;9843
	ld a,(ix+003h)		;9846   ; +0x03 X
	ld (iy+003h),a		;9849
	ret			;984c

; ----------------------------------------------------------------------
; DATOS entrada_sin_uso: `ld c,65h / jr` que nadie llama: otra entrada de
;   b1:9853
;   0x984d..0x9851  (4 bytes)
DATA_entrada_sin_uso:
	defb 00eh,065h,018h,002h	; 984d

; ======================================================================
; CODIGO 0x9851..0x987f  (46 bytes)
; ======================================================================


L_9851:
	ld c,05ah		;9851
L_9853:
	ld iy,0d25bh		;9853   ; 0xD25B fichas de los objetos
	ld de,00034h		;9857
	ld b,00ch		;985a
L_985C:
	bit 7,(iy+000h)		;985c
	jr z,L_9870		;9860
	ld a,(iy+001h)		;9862
	cp c			;9865
	jr nz,L_9870		;9866
	ld a,(iy+028h)		;9868
	or a			;986b
	jr nz,L_9870		;986c
	scf			;986e   ; acarreo: si
	ret			;986f
L_9870:
	add iy,de		;9870
	djnz L_985C		;9872
	or a			;9874
	ret			;9875
objeto_31:		; La rutina de los objetos de tipo 0x31 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+23		;9876   ; Z: ya creado; NZ: crearlo
	ld hl,0987fh		;9878   ; el descriptor
	call crea_objeto_0		;987b   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;987e

; ----------------------------------------------------------------------
; DATOS descriptor_987F: Descriptor de objeto que carga b1:9878 (para
;   crea_objeto_0)
;   0x987f..0x988d  (14 bytes)
DATA_descriptor_987F:
	defb 002h,044h,008h,002h,0ffh,010h,010h,001h,000h,000h,002h,002h,005h,001h	; 987f  .D............

; ======================================================================
; CODIGO 0x988d..0x98ce  (65 bytes)
; ======================================================================


L_988D:
	call L_989B		;988d
	ret z			;9890
	call anima_con_sentido		;9891   ; anima_con_sentido: Como anima, sumando el sentido
	call dibujo_de_4		;9894   ; dibujo_de_4: Dibujo con un ciclo de 4
	call pon_sprites		;9897   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;989a
L_989B:
	ld a,(ix+028h)		;989b   ; +0x28 estado
	or a			;989e
	ret z			;989f
	call avanza_por_mascara		;98a0   ; avanza_por_mascara: Rota las mascaras de velocidad
	call 067d6h		;98a3   ; choca_centro: Choque
	jr c,L_98B2		;98a6
	call fuera_de_la_zona		;98a8   ; fuera_de_la_zona: CF si el objeto se sale
	jr c,L_98B2		;98ab
	call toca_al_protagonista		;98ad   ; toca_al_protagonista: Si el objeto toca al protagonista
	scf			;98b0   ; acarreo: si
	ret			;98b1
L_98B2:
	xor a			;98b2
	ld (ix+028h),a		;98b3   ; +0x28 estado
	ret			;98b6
objeto_35_58:		; La rutina de los objetos de tipo 0x35, 0x58 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+46		;98b7   ; Z: ya creado; NZ: crearlo
	ld hl,098d4h		;98b9   ; el descriptor
	call crea_objeto		;98bc   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld a,058h		;98bf
	ld hl,098ceh		;98c1
	call recoge_si_es		;98c4   ; recoge_si_es: Si el tipo es A
	ret nz			;98c7
	ld a,002h		;98c8
	call pon_ritmo_movimiento		;98ca   ; pon_ritmo_movimiento: A = cuadros por paso
	ret			;98cd

; ----------------------------------------------------------------------
; DATOS datos_98CE: Datos que carga b1:98C1 (para recoge_si_es)
;   0x98ce..0x98d4  (6 bytes)
DATA_datos_98CE:
	defb 004h,044h,077h,003h,006h,0e4h	; 98ce

; ----------------------------------------------------------------------
; DATOS descriptor_98D4: Descriptor de objeto que carga b1:98B9 (para
;   crea_objeto)
;   0x98d4..0x98e5  (17 bytes)
DATA_descriptor_98D4:
	defb 004h,0d4h,000h,008h,004h,042h,026h,055h,010h,020h,004h,099h,003h,006h,010h,00ah	; 98d4  .....B&U. ......
	defb 003h	; 98e4

; ======================================================================
; CODIGO 0x98e5..0x991e  (57 bytes)
; ======================================================================


L_98E5:
	call L_89B4		;98e5
	ret c			;98e8
	call choques_del_objeto		;98e9   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_98FD		;98ec
	call encara_x		;98ee   ; encara_x: Sentido en X hacia el protagonista
	call L_955F		;98f1
	call fuera_de_la_zona		;98f4   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;98f7   ; marca_bit6: Pone el bit 6 de +0
	call toca_al_protagonista		;98fa   ; toca_al_protagonista: Si el objeto toca al protagonista
L_98FD:
	call dibujo_de_2		;98fd   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9900   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9903
objeto_36_5F:		; La rutina de los objetos de tipo 0x36, 0x5F (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+49		;9904   ; Z: ya creado; NZ: crearlo
	ld hl,09924h		;9906   ; el descriptor
	call crea_objeto		;9909   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call encara_x		;990c   ; encara_x: Sentido en X hacia el protagonista
	ld a,05fh		;990f
	ld hl,0991eh		;9911
	call recoge_si_es		;9914   ; recoge_si_es: Si el tipo es A
	ret z			;9917
	ld d,09eh		;9918
	call L_9792		;991a
	ret			;991d

; ----------------------------------------------------------------------
; DATOS datos_991E: Datos que carga b1:9911 (para recoge_si_es)
;   0x991e..0x9924  (6 bytes)
DATA_datos_991E:
	defb 010h,024h,016h,00bh,004h,099h	; 991e

; ----------------------------------------------------------------------
; DATOS descriptor_9924: Descriptor de objeto que carga b1:9906 (para
;   crea_objeto)
;   0x9924..0x9935  (17 bytes)
DATA_descriptor_9924:
	defb 004h,0dch,000h,008h,004h,003h,011h,052h,010h,020h,002h,024h,00bh,006h,010h,005h	; 9924  .......R. .$....
	defb 001h	; 9934

; ======================================================================
; CODIGO 0x9935..0x9992  (93 bytes)
; ======================================================================


L_9935:
	call L_89B4		;9935
	ret c			;9938
	call choques_del_objeto		;9939   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9956		;993c
	call cuenta_paso_x		;993e   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;9941   ; rebota_en_x: Si el objeto llega al borde
	call 0673eh		;9944   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;9947   ; da_la_vuelta_x: Sentido en X
	call fuera_de_la_zona		;994a   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;994d   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9950   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9953   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9956:
	call dibujo_de_2		;9956   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9959   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;995c
objeto_37_5B:		; La rutina de los objetos de tipo 0x37, 0x5B (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+76		;995d   ; Z: ya creado; NZ: crearlo
	ld hl,09998h		;995f   ; el descriptor
	call crea_objeto		;9962   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call encara_x		;9965   ; encara_x: Sentido en X hacia el protagonista
	call L_9A25		;9968
	call L_99D7		;996b
	ld a,05bh		;996e
	ld hl,09992h		;9970
	call recoge_si_es		;9973   ; recoge_si_es: Si el tipo es A
	call 0790fh		;9976   ; azar: Un numero al azar
	and 003h		;9979
	jr z,L_997F		;997b
	add a,01ch		;997d
L_997F:
	ld (ix+011h),a		;997f   ; +0x11 lo que deja (b0:7636)
	ld a,(ix+001h)		;9982   ; +0x01 tipo (b0:5E18)
	cp 05bh		;9985
	ret nz			;9987
	ld a,(ix+011h)		;9988   ; +0x11 lo que deja (b0:7636)
	or a			;998b
	ret nz			;998c
	ld (ix+011h),01ch		;998d   ; +0x11 lo que deja (b0:7636)
	ret			;9991

; ----------------------------------------------------------------------
; DATOS datos_9992: Datos que carga b1:9970 (para recoge_si_es)
;   0x9992..0x9998  (6 bytes)
DATA_datos_9992:
	defb 041h,047h,037h,00ah,003h,01ch	; 9992

; ----------------------------------------------------------------------
; DATOS descriptor_9998: Descriptor de objeto que carga b1:995F (para
;   crea_objeto)
;   0x9998..0x99a9  (17 bytes)
DATA_descriptor_9998:
	defb 004h,0e4h,000h,008h,004h,005h,021h,065h,010h,020h,002h,01ch,00ah,006h,010h,00ah	; 9998  ......!e. ......
	defb 004h	; 99a8

; ======================================================================
; CODIGO 0x99a9..0x9a4f  (166 bytes)
; ======================================================================


L_99A9:
	call L_89B4		;99a9
	ret c			;99ac
	call choques_del_objeto		;99ad   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_99C4		;99b0
	call L_99DC		;99b2
	call L_99CB		;99b5
	call fuera_de_la_zona		;99b8   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;99bb   ; marca_bit6: Pone el bit 6 de +0
	call anima		;99be   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;99c1   ; toca_al_protagonista: Si el objeto toca al protagonista
L_99C4:
	call dibujo_de_2		;99c4   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;99c7   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;99ca
L_99CB:
	dec (ix+015h)		;99cb   ; +0x15 recorrido elegido / vida pintada
	ret nz			;99ce
	call L_9A2F		;99cf
	ld a,002h		;99d2
	call c,049c7h		;99d4   ; efecto: Efecto A en la cuarta pista si esta libre
L_99D7:
	ld (ix+015h),064h		;99d7   ; +0x15 recorrido elegido / vida pintada
	ret			;99db
L_99DC:
	ld a,(ix+028h)		;99dc   ; +0x28 estado
	or a			;99df
	jr nz,L_9A19		;99e0
	call encara_x		;99e2   ; encara_x: Sentido en X hacia el protagonista
	call distancia_x		;99e5   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 030h		;99e8
	ret z			;99ea
	jr c,L_99F4		;99eb
	call 0673eh		;99ed   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call nc,cuenta_paso_x		;99f0   ; cuenta_paso_x: Cuenta los cuadros del paso
	ret			;99f3
L_99F4:
	call da_la_vuelta_x		;99f4   ; da_la_vuelta_x: Sentido en X
	call 0673eh		;99f7   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	jr c,L_9A03		;99fa
	call avanza_x		;99fc   ; avanza_x: Suma a la X el sentido
	call da_la_vuelta_x		;99ff   ; da_la_vuelta_x: Sentido en X
	ret			;9a02
L_9A03:
	call da_la_vuelta_x		;9a03   ; da_la_vuelta_x: Sentido en X
	call distancia_x		;9a06   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 018h		;9a09
	ret nc			;9a0b
	inc (ix+028h)		;9a0c   ; +0x28 estado
	ld (ix+010h),030h		;9a0f   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,006h		;9a13
	call pon_ritmo_animacion		;9a15   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;9a18
L_9A19:
	call 0673eh		;9a19   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	jr c,L_9A25		;9a1c
	call avanza_x_doble		;9a1e   ; avanza_x_doble: Suma a la X dos veces el sentido
	dec (ix+010h)		;9a21   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9a24
L_9A25:
	ld (ix+028h),000h		;9a25   ; +0x28 estado
	ld a,00ah		;9a29
	call pon_ritmo_animacion		;9a2b   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;9a2e
L_9A2F:
	call L_9851		;9a2f
	ret nc			;9a32
	call L_983C		;9a33
	ld a,(iy+002h)		;9a36
	add a,008h		;9a39
	ld (iy+002h),a		;9a3b
	ld a,(ix+008h)		;9a3e   ; +0x08 sentido en X (1 / -1)
	ld (iy+008h),a		;9a41
	scf			;9a44   ; acarreo: si
	ret			;9a45
objeto_5A:		; La rutina de los objetos de tipo 0x5A (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+24		;9a46   ; Z: ya creado; NZ: crearlo
	ld hl,09a4fh		;9a48   ; el descriptor
	call crea_objeto		;9a4b   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ret			;9a4e

; ----------------------------------------------------------------------
; DATOS descriptor_9A4F: Descriptor de objeto que carga b1:9A48 (para
;   crea_objeto)
;   0x9a4f..0x9a5e  (15 bytes)
DATA_descriptor_9A4F:
	defb 002h,0e2h,002h,002h,002h,0ffh,010h,010h,001h,000h,002h,007h,003h,001h,001h	; 9a4f  ...............

; ======================================================================
; CODIGO 0x9a5e..0x9a9d  (63 bytes)
; ======================================================================


L_9A5E:
	ld a,(ix+028h)		;9a5e   ; +0x28 estado
	or a			;9a61
	ret z			;9a62
	call L_9A6D		;9a63
	call dibujo_de_2		;9a66   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9a69   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9a6c
L_9A6D:
	cp 001h		;9a6d
	jr nz,L_9A8A		;9a6f
	call avanza_x_doble		;9a71   ; avanza_x_doble: Suma a la X dos veces el sentido
	call fuera_de_la_zona		;9a74   ; fuera_de_la_zona: CF si el objeto se sale
	jr c,L_9A85		;9a77
	call 06704h		;9a79   ; choca_delante: Choque
	jr c,L_9A85		;9a7c
	call toca_al_protagonista		;9a7e   ; toca_al_protagonista: Si el objeto toca al protagonista
	call L_8CF7		;9a81
	ret			;9a84
L_9A85:
	ld (ix+028h),000h		;9a85   ; +0x28 estado
	ret			;9a89
L_9A8A:
	call L_8D14		;9a8a
	ret			;9a8d
objeto_38_5C:		; La rutina de los objetos de tipo 0x38, 0x5C (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+38		;9a8e   ; Z: ya creado; NZ: crearlo
	ld hl,09aa3h		;9a90   ; el descriptor
	call crea_objeto		;9a93   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9AE6		;9a96
	call encara_x		;9a99   ; encara_x: Sentido en X hacia el protagonista
	ret			;9a9c

; ----------------------------------------------------------------------
; DATOS restos_9A9D: 6 bytes que nadie lee: ni `ld` ni palabra en la ROM los
;   apunta (barrido de bytes)
;   0x9a9d..0x9aa3  (6 bytes)
DATA_restos_9A9D:
	defb 013h,014h,074h,00bh,003h,014h	; 9a9d

; ----------------------------------------------------------------------
; DATOS descriptor_9AA3: Descriptor de objeto que carga b1:9A90 (para
;   crea_objeto)
;   0x9aa3..0x9ab4  (17 bytes)
DATA_descriptor_9AA3:
	defb 004h,0ech,000h,008h,004h,034h,027h,065h,010h,020h,002h,019h,00bh,006h,010h,008h	; 9aa3  .....4'e. ......
	defb 002h	; 9ab3

; ======================================================================
; CODIGO 0x9ab4..0x9b0b  (87 bytes)
; ======================================================================


L_9AB4:
	call L_89B4		;9ab4
	ret c			;9ab7
	call choques_del_objeto		;9ab8   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9AD8		;9abb
	call L_9ADF		;9abd
	call cuenta_paso_x		;9ac0   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;9ac3   ; rebota_en_x: Si el objeto llega al borde
	call 0673eh		;9ac6   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;9ac9   ; da_la_vuelta_x: Sentido en X
	call fuera_de_la_zona		;9acc   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9acf   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9ad2   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9ad5   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9AD8:
	call dibujo_de_2		;9ad8   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9adb   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9ade
L_9ADF:
	dec (ix+010h)		;9adf   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9ae2
	call da_la_vuelta_x		;9ae3   ; da_la_vuelta_x: Sentido en X
L_9AE6:
	call 0790fh		;9ae6   ; azar: Un numero al azar
	and 007h		;9ae9
	rlca			;9aeb
	rlca			;9aec
	rlca			;9aed
	add a,020h		;9aee
	ld (ix+010h),a		;9af0   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;9af3
objeto_39_5D:		; La rutina de los objetos de tipo 0x39, 0x5D (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+46		;9af4   ; Z: ya creado; NZ: crearlo
	ld hl,09b11h		;9af6   ; el descriptor
	call crea_objeto		;9af9   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9AE6		;9afc
	call encara_x		;9aff   ; encara_x: Sentido en X hacia el protagonista
	ld a,05dh		;9b02
	ld hl,09b0bh		;9b04
	call recoge_si_es		;9b07   ; recoge_si_es: Si el tipo es A
	ret			;9b0a

; ----------------------------------------------------------------------
; DATOS datos_9B0B: Datos que carga b1:9B04 (para recoge_si_es)
;   0x9b0b..0x9b11  (6 bytes)
DATA_datos_9B0B:
	defb 006h,001h,053h,00bh,002h,0bch	; 9b0b

; ----------------------------------------------------------------------
; DATOS descriptor_9B11: Descriptor de objeto que carga b1:9AF6 (para
;   crea_objeto)
;   0x9b11..0x9b22  (17 bytes)
DATA_descriptor_9B11:
	defb 004h,0f4h,000h,008h,004h,042h,031h,053h,010h,020h,001h,09eh,00bh,006h,010h,006h	; 9b11  .....B1S. ......
	defb 001h	; 9b21

; ======================================================================
; CODIGO 0x9b22..0x9b64  (66 bytes)
; ======================================================================


L_9B22:
	call L_89B4		;9b22
	ret c			;9b25
	call choques_del_objeto		;9b26   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9B46		;9b29
	call L_9ADF		;9b2b
	call cuenta_paso_x		;9b2e   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;9b31   ; rebota_en_x: Si el objeto llega al borde
	call 0673eh		;9b34   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;9b37   ; da_la_vuelta_x: Sentido en X
	call fuera_de_la_zona		;9b3a   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9b3d   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9b40   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9b43   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9B46:
	call dibujo_de_2		;9b46   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9b49   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9b4c
objeto_3B_5E:		; La rutina de los objetos de tipo 0x3B, 0x5E (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+46		;9b4d   ; Z: ya creado; NZ: crearlo
	ld hl,09b6ah		;9b4f   ; el descriptor
	call crea_objeto		;9b52   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9C6D		;9b55
	call L_9BC9		;9b58
	ld a,05eh		;9b5b
	ld hl,09b64h		;9b5d
	call recoge_si_es		;9b60   ; recoge_si_es: Si el tipo es A
	ret			;9b63

; ----------------------------------------------------------------------
; DATOS datos_9B64: Datos que carga b1:9B5D (para recoge_si_es)
;   0x9b64..0x9b6a  (6 bytes)
DATA_datos_9B64:
	defb 014h,013h,063h,003h,002h,0a8h	; 9b64

; ----------------------------------------------------------------------
; DATOS descriptor_9B6A: Descriptor de objeto que carga b1:9B4F (para
;   crea_objeto)
;   0x9b6a..0x9b7b  (17 bytes)
DATA_descriptor_9B6A:
	defb 002h,0a8h,000h,004h,002h,053h,026h,055h,010h,010h,001h,094h,003h,006h,008h,00ah	; 9b6a  .....S&U........
	defb 001h	; 9b7a

; ======================================================================
; CODIGO 0x9b7b..0x9bee  (115 bytes)
; ======================================================================


L_9B7B:
	call L_89B4		;9b7b
	ret c			;9b7e
	call choques_del_objeto		;9b7f   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9B90		;9b82
	call L_9B97		;9b84
	call fuera_de_la_zona		;9b87   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9b8a   ; marca_bit6: Pone el bit 6 de +0
	call toca_al_protagonista		;9b8d   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9B90:
	call dibujo_de_2		;9b90   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9b93   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9b96
L_9B97:
	ld a,(ix+028h)		;9b97   ; +0x28 estado
	or a			;9b9a
	jr nz,L_9BB6		;9b9b
	call anima		;9b9d   ; anima: Cuenta los cuadros del dibujo
	call L_9CC6		;9ba0
	call L_9CDD		;9ba3
	dec (ix+010h)		;9ba6   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9ba9
	inc (ix+028h)		;9baa   ; +0x28 estado
	ld (ix+010h),00ah		;9bad   ; +0x10 dato (mensaje, bandera o cuenta)
	res 0,(ix+01eh)		;9bb1   ; +0x1E contador de dibujos
	ret			;9bb5
L_9BB6:
	cp 001h		;9bb6
	jr nz,L_9BC5		;9bb8
	call L_9822		;9bba
	inc (ix+028h)		;9bbd   ; +0x28 estado
	ld (ix+010h),028h		;9bc0   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;9bc4
L_9BC5:
	dec (ix+010h)		;9bc5   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;9bc8
L_9BC9:
	ld (ix+028h),000h		;9bc9   ; +0x28 estado
	call 0790fh		;9bcd   ; azar: Un numero al azar
	and 01fh		;9bd0
	rlca			;9bd2
	add a,028h		;9bd3
	ld (ix+010h),a		;9bd5   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;9bd8
objeto_3C:		; La rutina de los objetos de tipo 0x3C (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+38		;9bd9   ; Z: ya creado; NZ: crearlo
	ld hl,09beeh		;9bdb   ; el descriptor
	call crea_objeto		;9bde   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_858B		;9be1
	call marca_en_el_borde		;9be4   ; marca_en_el_borde: Pone el bit 6 de +0 si el objeto esta en un borde
	call 0790fh		;9be7   ; azar: Un numero al azar
	ld (ix+010h),a		;9bea   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;9bed

; ----------------------------------------------------------------------
; DATOS descriptor_9BEE: Descriptor de objeto que carga b1:9BDB (para
;   crea_objeto)
;   0x9bee..0x9bff  (17 bytes)
DATA_descriptor_9BEE:
	defb 002h,098h,001h,004h,002h,014h,022h,065h,010h,010h,001h,082h,003h,006h,008h,002h	; 9bee  ......"e........
	defb 002h	; 9bfe

; ======================================================================
; CODIGO 0x9bff..0x9c8d  (142 bytes)
; ======================================================================


L_9BFF:
	inc (ix+010h)		;9bff   ; +0x10 dato (mensaje, bandera o cuenta)
	call L_859A		;9c02
	ret c			;9c05
	ld (ix+029h),014h		;9c06   ; +0x29 espera
	call choques_del_objeto		;9c0a   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9C1E		;9c0d
	call L_9C25		;9c0f
	call fuera_de_la_zona		;9c12   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9c15   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9c18   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9c1b   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9C1E:
	call dibujo_de_2		;9c1e   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9c21   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9c24
L_9C25:
	ld a,(ix+028h)		;9c25   ; +0x28 estado
	or a			;9c28
	jr nz,L_9C32		;9c29
	call L_981C		;9c2b
	inc (ix+028h)		;9c2e   ; +0x28 estado
	ret			;9c31
L_9C32:
	call avanza_por_mascara_1		;9c32   ; avanza_por_mascara_1: Como avanza_por_mascara, de un paso
	bit 0,(ix+010h)		;9c35   ; +0x10 dato (mensaje, bandera o cuenta)
	call nz,avanza_por_mascara_1		;9c39   ; avanza_por_mascara_1: Como avanza_por_mascara, de un paso
	call 067ech		;9c3c   ; choca_esquina: Choque
	jr nc,L_9C47		;9c3f
	call da_la_vuelta_y		;9c41   ; da_la_vuelta_y: Sentido en Y
	call avanza_y		;9c44   ; avanza_y: Suma a la Y el sentido
L_9C47:
	call 06704h		;9c47   ; choca_delante: Choque
	call c,da_la_vuelta_x		;9c4a   ; da_la_vuelta_x: Sentido en X
	ret			;9c4d
objeto_3D_60:		; La rutina de los objetos de tipo 0x3D, 0x60 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+86		;9c4e   ; Z: ya creado; NZ: crearlo
	ld hl,09c93h		;9c50   ; el descriptor
	call crea_objeto		;9c53   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	call L_9C6D		;9c56
	ld a,060h		;9c59
	ld hl,09c8dh		;9c5b
	call recoge_si_es		;9c5e   ; recoge_si_es: Si el tipo es A
	ret z			;9c61
	call 0790fh		;9c62   ; azar: Un numero al azar
	cp 01ah		;9c65
	ret nz			;9c67
	ld (ix+011h),01ah		;9c68   ; +0x11 lo que deja (b0:7636)
	ret			;9c6c
L_9C6D:
	call encara_y		;9c6d   ; encara_y: Sentido en Y hacia el protagonista
	call L_9C83		;9c70
	call guarda_recorrido		;9c73   ; guarda_recorrido: Guarda HL en +0C/+0D
	call encara_x		;9c76   ; encara_x: Sentido en X hacia el protagonista
	call L_9C83		;9c79
	ld (ix+02fh),l		;9c7c   ; +0x2F segundo recorrido (bajo)
	ld (ix+030h),h		;9c7f   ; +0x30 segundo recorrido (alto)
	ret			;9c82
L_9C83:
	ld hl,09d2eh		;9c83
	bit 7,a		;9c86
	ret z			;9c88
	ld hl,09d62h		;9c89
	ret			;9c8c

; ----------------------------------------------------------------------
; DATOS datos_9C8D: Datos que carga b1:9C5B (para recoge_si_es)
;   0x9c8d..0x9c93  (6 bytes)
DATA_datos_9C8D:
	defb 072h,027h,027h,000h,001h,000h	; 9c8d

; ----------------------------------------------------------------------
; DATOS descriptor_9C93: Descriptor de objeto que carga b1:9C50 (para
;   crea_objeto)
;   0x9c93..0x9ca4  (17 bytes)
DATA_descriptor_9C93:
	defb 002h,09ch,001h,004h,002h,006h,010h,077h,010h,010h,014h,000h,002h,006h,008h,00ah	; 9c93  .......w........
	defb 005h	; 9ca3

; ======================================================================
; CODIGO 0x9ca4..0x9d01  (93 bytes)
; ======================================================================


L_9CA4:
	call L_89B4		;9ca4
	ret c			;9ca7
	call choques_del_objeto		;9ca8   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9CBF		;9cab
	call L_9CC6		;9cad
	call L_9CDD		;9cb0
	call fuera_de_la_zona		;9cb3   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9cb6   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9cb9   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9cbc   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9CBF:
	call dibujo_de_2		;9cbf   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9cc2   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9cc5
L_9CC6:
	call recorrido_en_y		;9cc6   ; recorrido_en_y: Paso del recorrido
	bit 4,(ix+000h)		;9cc9   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;9ccd
	ld d,(ix+009h)		;9cce   ; +0x09 sentido en Y (1 / -1)
	call encara_y		;9cd1   ; encara_y: Sentido en Y hacia el protagonista
	cp d			;9cd4
	ret z			;9cd5
	call L_9CF7		;9cd6
	call guarda_recorrido		;9cd9   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;9cdc
L_9CDD:
	call recorrido2_x		;9cdd   ; recorrido2_x: Paso del segundo recorrido sumado a la X
	bit 4,(ix+000h)		;9ce0   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;9ce4
	ld d,(ix+008h)		;9ce5   ; +0x08 sentido en X (1 / -1)
	call encara_x		;9ce8   ; encara_x: Sentido en X hacia el protagonista
	cp d			;9ceb
	ret z			;9cec
	call L_9CF7		;9ced
	ld (ix+02fh),l		;9cf0   ; +0x2F segundo recorrido (bajo)
	ld (ix+030h),h		;9cf3   ; +0x30 segundo recorrido (alto)
	ret			;9cf6
L_9CF7:
	ld hl,09d35h		;9cf7
	bit 7,a		;9cfa
	ret nz			;9cfc
	ld hl,09d01h		;9cfd
	ret			;9d00

; ----------------------------------------------------------------------
; DATOS datos_9D01: Datos que carga b1:9CFD
;   0x9d01..0x9d2e  (45 bytes)
DATA_datos_9D01:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h	; 9d01  ................
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 9d11  ................
	defb 000h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,001h,000h	; 9d21  .............

; ----------------------------------------------------------------------
; DATOS datos_9D2E: Datos que carga b1:9C83
;   0x9d2e..0x9d35  (7 bytes)
DATA_datos_9D2E:
	defb 082h,001h,082h,000h,081h,02eh,09dh	; 9d2e

; ----------------------------------------------------------------------
; DATOS datos_9D35: Datos que carga b1:9CF7
;   0x9d35..0x9d62  (45 bytes)
DATA_datos_9D35:
	defb 001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,001h,000h,000h	; 9d35  ................
	defb 001h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 9d45  ................
	defb 000h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h	; 9d55  .............

; ----------------------------------------------------------------------
; DATOS datos_9D62: Datos que carga b1:9C89
;   0x9d62..0x9d69  (7 bytes)
DATA_datos_9D62:
	defb 082h,0ffh,082h,000h,081h,062h,09dh	; 9d62

; ======================================================================
; CODIGO 0x9d69..0x9d7a  (17 bytes)
; ======================================================================


objeto_3E:		; La rutina de los objetos de tipo 0x3E (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+34		;9d69   ; Z: ya creado; NZ: crearlo
	ld hl,09d7ah		;9d6b   ; el descriptor
	call crea_objeto		;9d6e   ; crea_objeto: Rellena la ficha desde el descriptor de HL
	ld d,01bh		;9d71
	call L_9792		;9d73
	call encara_x		;9d76   ; encara_x: Sentido en X hacia el protagonista
	ret			;9d79

; ----------------------------------------------------------------------
; DATOS descriptor_9D7A: Descriptor de objeto que carga b1:9D6B (para
;   crea_objeto)
;   0x9d7a..0x9d8b  (17 bytes)
DATA_descriptor_9D7A:
	defb 002h,0f8h,001h,004h,002h,003h,034h,066h,010h,010h,001h,000h,009h,006h,008h,014h	; 9d7a  ......4f........
	defb 004h	; 9d8a

; ======================================================================
; CODIGO 0x9d8b..0x9dc2  (55 bytes)
; ======================================================================


L_9D8B:
	call L_89B4		;9d8b
	ret c			;9d8e
	call choques_del_objeto		;9d8f   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_9DAC		;9d92
	call cuenta_paso_x		;9d94   ; cuenta_paso_x: Cuenta los cuadros del paso
	call rebota_en_x		;9d97   ; rebota_en_x: Si el objeto llega al borde
	call 0673eh		;9d9a   ; puede_avanzar: NC si delante no hay pared y hay suelo debajo
	call c,da_la_vuelta_x		;9d9d   ; da_la_vuelta_x: Sentido en X
	call fuera_de_la_zona		;9da0   ; fuera_de_la_zona: CF si el objeto se sale
	jp c,marca_bit6		;9da3   ; marca_bit6: Pone el bit 6 de +0
	call anima		;9da6   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;9da9   ; toca_al_protagonista: Si el objeto toca al protagonista
L_9DAC:
	call dibujo_de_2		;9dac   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9daf   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9db2
objeto_40:		; La rutina de los objetos de tipo 0x40 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+27		;9db3   ; Z: ya creado; NZ: crearlo
	ld hl,09dc2h		;9db5   ; el descriptor
	call crea_objeto_0		;9db8   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ld a,(ix+010h)		;9dbb   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+011h),a		;9dbe   ; +0x11 lo que deja (b0:7636)
	ret			;9dc1

; ----------------------------------------------------------------------
; DATOS descriptor_9DC2: Descriptor de objeto que carga b1:9DB5 (para
;   crea_objeto_0)
;   0x9dc2..0x9dce  (12 bytes)
DATA_descriptor_9DC2:
	defb 002h,060h,002h,002h,0ffh,010h,010h,001h,000h,00bh,005h,008h	; 9dc2  .`..........

; ======================================================================
; CODIGO 0x9dce..0x9e68  (154 bytes)
; ======================================================================


L_9DCE:
	call choques_del_objeto		;9dce   ; choques_del_objeto: Choque con el protagonista o sus disparos
	call dibujo_de_2		;9dd1   ; dibujo_de_2: Dibujo del objeto con un ciclo de 2
	call pon_sprites		;9dd4   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;9dd7
objeto_08:		; La rutina de los objetos de tipo 0x08 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_9E20		;9dd8   ; Z: ya creado; NZ: crearlo
L_9DDA:
	ld (ix+001h),008h		;9dda   ; +0x01 tipo (b0:5E18)
	ld (ix+008h),000h		;9dde   ; +0x08 sentido en X (1 / -1)
	ld (ix+009h),002h		;9de2   ; +0x09 sentido en Y (1 / -1)
	ld (ix+00ah),001h		;9de6   ; +0x0A ancho de la puerta
	ld (ix+00bh),002h		;9dea
	ld (ix+00eh),001h		;9dee   ; +0x0E cuenta del paso
	ld hl,09e68h		;9df2
	call guarda_recorrido		;9df5   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,(ix+004h)		;9df8   ; +0x04 primer sprite
	ld c,00fh		;9dfb
	ld b,020h		;9dfd
	call 04b42h		;9dff   ; colorea_sprite: El sprite A entero
	ld a,(ix+01ch)		;9e02   ; +0x1C ancho
	rrca			;9e05
	sub 008h		;9e06
	add a,(ix+003h)		;9e08   ; +0x03 X
	ld (ix+003h),a		;9e0b   ; +0x03 X
	ld a,(ix+01dh)		;9e0e   ; +0x1D alto
	rrca			;9e11
	sub 008h		;9e12
	add a,(ix+002h)		;9e14   ; +0x02 Y
	ld (ix+002h),a		;9e17   ; +0x02 Y
	ld a,004h		;9e1a
	call 049b2h		;9e1c   ; efecto_ya: Efecto A aunque suene otro
	ret			;9e1f
L_9E20:
	ld l,(ix+00ch)		;9e20   ; +0x0C recorrido (bajo)
	ld h,(ix+00dh)		;9e23   ; +0x0D recorrido (alto)
	dec (ix+00eh)		;9e26   ; +0x0E cuenta del paso
	jr nz,L_9E3C		;9e29
	ld (ix+00eh),004h		;9e2b   ; +0x0E cuenta del paso
	ld de,00004h		;9e2f
	add hl,de			;9e32
	call guarda_recorrido		;9e33   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,(hl)			;9e36
	cp 080h		;9e37
	jp z,L_9ED3		;9e39
L_9E3C:
	call L_9E91		;9e3c
	ld e,(ix+006h)		;9e3f   ; +0x06 atributos (baja)
	ld d,(ix+007h)		;9e42   ; +0x07 atributos (alta)
	ld a,(ix+002h)		;9e45   ; +0x02 Y
	add a,(hl)			;9e48
	ld (de),a			;9e49
	inc hl			;9e4a
	inc de			;9e4b
	ld a,(ix+003h)		;9e4c   ; +0x03 X
	add a,(hl)			;9e4f
	ld (de),a			;9e50
	inc hl			;9e51
	inc de			;9e52
	ld a,b			;9e53
	ld (de),a			;9e54
	inc de			;9e55
	inc de			;9e56
	ld a,(ix+002h)		;9e57   ; +0x02 Y
	add a,(hl)			;9e5a
	ld (de),a			;9e5b
	inc hl			;9e5c
	inc de			;9e5d
	ld a,(ix+003h)		;9e5e   ; +0x03 X
	add a,(hl)			;9e61
	ld (de),a			;9e62
	inc hl			;9e63
	inc de			;9e64
	ld a,c			;9e65
	ld (de),a			;9e66
	ret			;9e67

; ----------------------------------------------------------------------
; DATOS recorrido_9E68: Recorrido que carga b1:9DF2 (para guarda_recorrido)
;   0x9e68..0x9e91  (41 bytes)
DATA_recorrido_9E68:
	defb 0fdh,0feh,002h,003h,0ffh,003h,005h,0fah,0fch,0fbh,003h,005h,0feh,001h,009h,0f7h	; 9e68  ................
	defb 0fah,0fdh,002h,002h,0fbh,009h,00bh,0fah,0f7h,0feh,007h,007h,0fch,003h,008h,0f7h	; 9e78  ................
	defb 0f9h,0fbh,002h,006h,0feh,007h,004h,0ffh,080h	; 9e88  .........

; ======================================================================
; CODIGO 0x9e91..0x9f9e  (269 bytes)
; ======================================================================


L_9E91:
	dec (ix+00ah)		;9e91   ; +0x0A ancho de la puerta
	jr nz,L_9E9D		;9e94
	ld (ix+00ah),002h		;9e96   ; +0x0A ancho de la puerta
	inc (ix+008h)		;9e9a   ; +0x08 sentido en X (1 / -1)
L_9E9D:
	dec (ix+00bh)		;9e9d
	jr nz,L_9EA9		;9ea0
	ld (ix+00bh),002h		;9ea2
	inc (ix+009h)		;9ea6   ; +0x09 sentido en Y (1 / -1)
L_9EA9:
	ld a,(ix+008h)		;9ea9   ; +0x08 sentido en X (1 / -1)
	and 003h		;9eac
	cp 003h		;9eae
	jr nz,L_9EB4		;9eb0
	ld a,002h		;9eb2
L_9EB4:
	add a,010h		;9eb4
	add a,a			;9eb6   ; * 4
	add a,a			;9eb7
	ld b,a			;9eb8
	ld a,(ix+009h)		;9eb9   ; +0x09 sentido en Y (1 / -1)
	and 003h		;9ebc
	cp 003h		;9ebe
	jr nz,L_9EC4		;9ec0
	ld a,002h		;9ec2
L_9EC4:
	add a,010h		;9ec4
	add a,a			;9ec6   ; * 4
	add a,a			;9ec7
	ld c,a			;9ec8
	ret			;9ec9
objeto_0A:		; La rutina de los objetos de tipo 0x0A (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_9F2A		;9eca   ; Z: ya creado; NZ: crearlo
	jr L_9ED3		;9ecc
L_9ECE:
	ld hl,09fa7h		;9ece
	jr L_9ED6		;9ed1
L_9ED3:
	ld hl,09faah		;9ed3
L_9ED6:
	call guarda_recorrido		;9ed6   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld (ix+001h),00ah		;9ed9   ; +0x01 tipo (b0:5E18)
	ld a,(ix+002h)		;9edd   ; +0x02 Y
	ld (ix+02ah),a		;9ee0   ; +0x2A Y de salida
	ld a,(ix+011h)		;9ee3   ; +0x11 lo que deja (b0:7636)
	or a			;9ee6
	jp z,borra_objeto		;9ee7   ; borra_objeto: Libera la ficha
	cp 028h		;9eea
	jr nz,L_9EF7		;9eec
	ld a,(ix+010h)		;9eee   ; +0x10 dato (mensaje, bandera o cuenta)
	call 066d4h		;9ef1   ; quita_bandera: Pone a 0 el bit A de 0xCFA6
	jp borra_objeto		;9ef4   ; borra_objeto: Libera la ficha
L_9EF7:
	call L_9F7C		;9ef7
	call 07636h		;9efa   ; objeto_a_recoger: HL = la rutina y C = el dato de lo que se recoge
	ld a,(ix+004h)		;9efd   ; +0x04 primer sprite
	ld b,002h		;9f00
	call 04c33h		;9f02   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	call 07636h		;9f05   ; objeto_a_recoger: HL = la rutina y C = el dato de lo que se recoge
	call 077c5h		;9f08   ; carga_dibujo_compartido: Carga los patrones del dibujo C en uno de los 4 huecos
	ld (ix+005h),c		;9f0b   ; +0x05 primer patron (dibujo base)
	ld (ix+010h),a		;9f0e   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+00fh),000h		;9f11
	ld (ix+01ch),010h		;9f15   ; +0x1C ancho
	ld (ix+01dh),010h		;9f19   ; +0x1D alto
	ld (ix+023h),004h		;9f1d   ; +0x23 media caja en X
	ld (ix+024h),004h		;9f21   ; +0x24 media caja en Y
	ld (ix+008h),0ffh		;9f25   ; +0x08 sentido en X (1 / -1)
	ret			;9f29
L_9F2A:
	call recorrido_en_y		;9f2a   ; recorrido_en_y: Paso del recorrido
	ld a,(ix+002h)		;9f2d   ; +0x02 Y
	cp 0d0h		;9f30
	jr nc,L_9F56		;9f32
	cp (ix+02ah)		;9f34   ; +0x2A Y de salida
	jr c,L_9F56		;9f37
	cp 080h		;9f39
	jp nc,borra_objeto		;9f3b   ; borra_objeto: Libera la ficha
	call 06792h		;9f3e   ; choca_pie: Choque
	jr nc,L_9F56		;9f41
	call alinea_y_16		;9f43   ; alinea_y_16: Y a multiplo de 16
	bit 7,(ix+00fh)		;9f46
	jr nz,L_9F56		;9f4a
	ld hl,09fceh		;9f4c
	call guarda_recorrido		;9f4f   ; guarda_recorrido: Guarda HL en +0C/+0D
	set 7,(ix+00fh)		;9f52
L_9F56:
	ld a,(ix+005h)		;9f56   ; +0x05 primer patron (dibujo base)
	call pon_sprites		;9f59   ; pon_sprites: Escribe el objeto en la tabla de atributos
	call 06a1eh		;9f5c   ; toca_caja: CF si la caja del objeto
	ret nc			;9f5f
	bit 4,(ix+01ah)		;9f60   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	jr z,L_9F6B		;9f64
	ld a,0ffh		;9f66
	ld (0cd41h),a		;9f68
L_9F6B:
	ld a,005h		;9f6b
	call 049c7h		;9f6d   ; efecto: Efecto A en la cuarta pista si esta libre
	call 07695h		;9f70   ; recoge: Hace lo de la cosa recogida
	ld a,(ix+010h)		;9f73   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0784fh		;9f76   ; suelta_hueco: Un uso menos del hueco A
	jp borra_objeto		;9f79   ; borra_objeto: Libera la ficha
L_9F7C:
	ld a,(ix+011h)		;9f7c   ; lo que deja: 0x1D, 0x1E o 0x1F, cada uno con su descriptor
	ld hl,09f9eh		;9f7f
	cp 01dh		;9f82
	jr z,L_9F95		;9f84
	ld hl,09fa1h		;9f86   ; 0x1E
	cp 01eh		;9f89
	jr z,L_9F95		;9f8b
	ld hl,09fa4h		;9f8d   ; 0x1F
	cp 01fh		;9f90
	jr z,L_9F95		;9f92
	ret			;9f94
L_9F95:
	call 05877h		;9f95   ; nibbles_a_colores: 6 nibbles de HL a 0xD020
	ld a,0ffh		;9f98
	ld (0cd12h),a		;9f9a
	ret			;9f9d

; ----------------------------------------------------------------------
; DATOS datos_9F9E: Datos que carga b1:9F7F
;   0x9f9e..0x9fa1  (3 bytes)
DATA_datos_9F9E:
	defb 070h,047h,077h	; 9f9e

; ----------------------------------------------------------------------
; DATOS datos_9FA1: Datos que carga b1:9F86
;   0x9fa1..0x9fa4  (3 bytes)
DATA_datos_9FA1:
	defb 006h,007h,077h	; 9fa1

; ----------------------------------------------------------------------
; DATOS datos_9FA4: Datos que carga b1:9F8D
;   0x9fa4..0x9fa7  (3 bytes)
DATA_datos_9FA4:
	defb 000h,057h,077h	; 9fa4

; ----------------------------------------------------------------------
; DATOS datos_9FA7: Datos que carga b1:9ECE
;   0x9fa7..0x9faa  (3 bytes)
DATA_datos_9FA7:
	defb 0fch,0fch,0fch	; 9fa7

; ----------------------------------------------------------------------
; DATOS recorrido_9FAA: Recorrido que carga b1:9ED3 (para guarda_recorrido)
;   0x9faa..0x9fc0  (22 bytes)
DATA_recorrido_9FAA:
	defb 0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; 9faa  ................
	defb 000h,0ffh,000h,0ffh,000h,000h	; 9fba

; ----------------------------------------------------------------------
; DATOS recorrido_9FC0: Recorrido que carga b1:910F (para guarda_recorrido)
;   0x9fc0..0x9fce  (14 bytes)
DATA_recorrido_9FC0:
	defb 000h,000h,001h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,080h	; 9fc0  ..............

; ----------------------------------------------------------------------
; DATOS recorrido_9FCE: Recorrido que carga b1:9F4C (para guarda_recorrido)
;   0x9fce..0x9fee  (32 bytes)
DATA_recorrido_9FCE:
	defb 0feh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,000h,001h,000h,001h,000h,001h,001h	; 9fce  ................
	defb 001h,002h,0ffh,0ffh,000h,0ffh,000h,000h,001h,000h,001h,001h,0ffh,000h,001h,080h	; 9fde  ................

; ======================================================================
; CODIGO 0x9fee..0x9ff7  (9 bytes)
; ======================================================================


objeto_12:		; La rutina de los objetos de tipo 0x12 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+22		;9fee   ; Z: ya creado; NZ: crearlo
	ld hl,09ff7h		;9ff0   ; el descriptor
	call crea_objeto_0		;9ff3   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;9ff6

; ----------------------------------------------------------------------
; DATOS descriptor_9FF7: Descriptor de objeto que carga b1:9FF0 (para
;   crea_objeto_0)
;   0x9ff7..0xa004  (13 bytes)
DATA_descriptor_9FF7:
	defb 001h,017h,003h,001h,0ffh,010h,010h,001h,001h,00ah,003h,003h,005h	; 9ff7  .............

; ======================================================================
; CODIGO 0xa004..0xa03b  (55 bytes)
; ======================================================================


L_A004:
	ld a,(ix+028h)		;a004   ; +0x28 estado
	or a			;a007
	ret nz			;a008
	call datos_de_choque		;a009   ; datos_de_choque: C = banderas
	call 07588h		;a00c   ; tocado_por_disparos: CF si la caja del objeto toca algun disparo o la bomba
	jr c,L_A01E		;a00f
	call anima		;a011   ; anima: Cuenta los cuadros del dibujo
	call dibujo_de_ciclo		;a014   ; dibujo_de_ciclo: Dibujo con el ciclo de b0
	call prepara_sprites		;a017   ; prepara_sprites: C = dibujo * 4
	call sprite_uno		;a01a   ; sprite_uno: Un atributo
	ret			;a01d
L_A01E:
	ld hl,0cd04h		;a01e   ; 0xCD04 oscuridad
	inc (hl)			;a021
	ld a,001h		;a022
	ld (0cd12h),a		;a024
	inc (ix+028h)		;a027   ; +0x28 estado
	ret			;a02a
objeto_16:		; La rutina de los objetos de tipo 0x16 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+21		;a02b   ; Z: ya creado; NZ: crearlo
	ld hl,0a03bh		;a02d   ; el descriptor
	call crea_objeto_0		;a030   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	call L_A0D4		;a033
	ld (ix+00fh),010h		;a036
	ret			;a03a

; ----------------------------------------------------------------------
; DATOS descriptor_A03B: Descriptor de objeto que carga b1:A02D (para
;   crea_objeto_0)
;   0xa03b..0xa040  (5 bytes)
DATA_descriptor_A03B:
	defb 00ah,01ah,004h,004h,0ffh	; a03b

; ======================================================================
; CODIGO 0xa040..0xa276  (566 bytes)
; ======================================================================


L_A040:
	call L_855C		;a040
	call L_A04D		;a043
	call L_A097		;a046
	call L_A0BB		;a049
	ret			;a04c
L_A04D:
	ld a,(ix+028h)		;a04d   ; +0x28 estado
	or a			;a050
	jr nz,L_A064		;a051
	call L_856B		;a053
	ret nc			;a056
	inc (ix+028h)		;a057   ; +0x28 estado
	ld (ix+00fh),010h		;a05a
	ld a,018h		;a05e
	call 049b2h		;a060   ; efecto_ya: Efecto A aunque suene otro
	ret			;a063
L_A064:
	cp 001h		;a064
	jr nz,L_A07B		;a066
	ld a,(ix+00fh)		;a068
	add a,004h		;a06b
	ld (ix+00fh),a		;a06d
	cp 040h		;a070
	ret c			;a072
	inc (ix+028h)		;a073   ; +0x28 estado
	ld (ix+010h),028h		;a076   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;a07a
L_A07B:
	cp 002h		;a07b
	jr nz,L_A087		;a07d
	dec (ix+010h)		;a07f   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a082
	inc (ix+028h)		;a083   ; +0x28 estado
	ret			;a086
L_A087:
	ld a,(ix+00fh)		;a087
	sub 002h		;a08a
	ld (ix+00fh),a		;a08c
	cp 011h		;a08f
	ret nc			;a091
	ld (ix+028h),000h		;a092   ; +0x28 estado
	ret			;a096
L_A097:
	ld a,(ix+005h)		;a097   ; +0x05 primer patron (dibujo base)
	add a,002h		;a09a
	call prepara_sprites		;a09c   ; prepara_sprites: C = dibujo * 4
	push de			;a09f
	ld de,00008h		;a0a0
	add hl,de			;a0a3
	pop de			;a0a4
	call L_8EF2		;a0a5
	ld a,e			;a0a8
	sub 010h		;a0a9
	ld e,a			;a0ab
	push de			;a0ac
	ld a,(ix+005h)		;a0ad   ; +0x05 primer patron (dibujo base)
	call prepara_sprites		;a0b0   ; prepara_sprites: C = dibujo * 4
	pop de			;a0b3
	call sprite_uno_mas		;a0b4   ; sprite_uno_mas: Un atributo y el patron siguiente
	call sprite_uno_mas		;a0b7   ; sprite_uno_mas: Un atributo y el patron siguiente
	ret			;a0ba
L_A0BB:
	ld a,(ix+003h)		;a0bb   ; +0x03 X
	add a,003h		;a0be
	ld h,a			;a0c0
	add a,00ah		;a0c1
	ld d,a			;a0c3
	ld a,(ix+002h)		;a0c4   ; +0x02 Y
	sub (ix+00fh)		;a0c7
	sub 00dh		;a0ca
	ld l,a			;a0cc
	add a,00dh		;a0cd
	ld e,a			;a0cf
	call toca_al_protagonista_2		;a0d0   ; toca_al_protagonista_2: Como toca_al_protagonista con el choque de b0
	ret			;a0d3
L_A0D4:
	ld a,(ix+004h)		;a0d4   ; +0x04 primer sprite
	add a,002h		;a0d7
	ld c,a			;a0d9
	ld b,004h		;a0da
L_A0DC:
	push bc			;a0dc
	ld a,c			;a0dd
	ld hl,0dd0bh		;a0de
	ld b,020h		;a0e1
	call 04b4bh		;a0e3   ; colores_sprite: Los 16 colores de linea del sprite A desde HL
	pop bc			;a0e6
	inc c			;a0e7
	inc c			;a0e8
	djnz L_A0DC		;a0e9
	ret			;a0eb
objeto_15_18:		; La rutina de los objetos de tipo 0x15, 0x18 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_A10B		;a0ec   ; Z: ya creado; NZ: crearlo
	ld a,(ix+001h)		;a0ee   ; +0x01 tipo (b0:5E18)
	cp 015h		;a0f1
	ld a,042h		;a0f3
	jr z,L_A0F9		;a0f5
	ld a,082h		;a0f7
L_A0F9:
	ld (ix+028h),a		;a0f9   ; +0x28 estado
	call L_A196		;a0fc
	ld a,(0cd65h)		;a0ff
	cp 002h		;a102
	call z,L_A189		;a104
	call 05f70h		;a107   ; piezas_cambiadas: Las piezas de 0xCFC2
	ret			;a10a
L_A10B:
	call 04e54h		;a10b   ; tamano_16: Ordenes de 16 x 16
	ld iy,0cfc2h		;a10e
	ld b,00fh		;a112
	ld de,000d0h		;a114
L_A117:
	push bc			;a117
	push de			;a118
	ld a,(iy+000h)		;a119
	cp 0ffh		;a11c
	jr z,L_A141		;a11e
	push de			;a120
	call L_A152		;a121
	pop de			;a124
	jr nc,L_A141		;a125
	ld l,(iy+000h)		;a127
	ld h,(iy+001h)		;a12a
	ex de,hl			;a12d
	call 04f24h		;a12e   ; copia_hmmm: HMMM
	call 05fc1h		;a131   ; choque_de_pieza: HL = el byte de choque
	ld a,(iy+003h)		;a134
	ld (hl),a			;a137
	ld (iy+000h),0ffh		;a138
	ld a,008h		;a13c
	call 049c7h		;a13e   ; efecto: Efecto A en la cuarta pista si esta libre
L_A141:
	pop de			;a141   ; la siguiente pieza, 16 a la derecha
	pop bc			;a142
	ld a,d			;a143
	add a,010h		;a144
	ld d,a			;a146
	inc iy		;a147   ; la siguiente pieza (4 bytes)
	inc iy		;a149
	inc iy		;a14b
	inc iy		;a14d
	djnz L_A117		;a14f
	ret			;a151
L_A152:
	ld a,(0cd65h)		;a152
	or a			;a155
	jr z,L_A15D		;a156
	cp 001h		;a158
	ret z			;a15a
	scf			;a15b   ; acarreo: si
	ret			;a15c
L_A15D:
	ld a,(0d1e8h)		;a15d   ; la bomba en marcha?
	bit 6,a		;a160
	jr z,L_A187		;a162
	ld hl,(0d1f6h)		;a164   ; su caja contra la casilla de IY (16 x 16)
	ld a,(iy+001h)		;a167
	cp h			;a16a
	jr nc,L_A187		;a16b
	add a,00fh		;a16d
	ld d,a			;a16f
	ld a,(iy+000h)		;a170
	cp l			;a173
	jr nc,L_A187		;a174
	add a,00fh		;a176
	ld e,a			;a178
	ld a,(0d1eah)		;a179
	cp d			;a17c
	jr nc,L_A187		;a17d
	ld a,(0d1e9h)		;a17f
	cp e			;a182
	jr nc,L_A187		;a183
	scf			;a185   ; acarreo: si
	ret			;a186
L_A187:
	or a			;a187
	ret			;a188
L_A189:
	push hl			;a189
	ld hl,0cfc2h		;a18a
	ld b,040h		;a18d
	ld a,0ffh		;a18f
	call 04462h		;a191   ; rellena: B bytes de A desde HL
	pop hl			;a194
	ret			;a195
L_A196:
	call piezas_recordadas		;a196   ; piezas_recordadas: DE = las piezas que quedaban
	ex de,hl			;a199
	ld iy,0cfc2h		;a19a
	ld de,00004h		;a19e
	ld b,010h		;a1a1
L_A1A3:
	add hl,hl			;a1a3
	jr c,L_A1AA		;a1a4
	ld (iy+000h),0ffh		;a1a6
L_A1AA:
	add iy,de		;a1aa
	djnz L_A1A3		;a1ac
	ret			;a1ae
L_A1AF:
	push hl			;a1af
	ld iy,0cfc2h		;a1b0
	ld de,00004h		;a1b4
	ld hl,00000h		;a1b7
	ld b,010h		;a1ba
L_A1BC:
	ld a,(iy+000h)		;a1bc   ; un bit por pieza: 1 si sigue (bit 0 de su X a 0)
	rrca			;a1bf
	ccf			;a1c0
	rl l		;a1c1
	rl h		;a1c3
	add iy,de		;a1c5   ; la siguiente pieza (4 bytes)
	djnz L_A1BC		;a1c7
	ex de,hl			;a1c9
	pop hl			;a1ca
	ret			;a1cb
objeto_1A:		; La rutina de los objetos de tipo 0x1A (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_A1E5		;a1cc   ; Z: ya creado; NZ: crearlo
	call L_A251		;a1ce
	ld (ix+00fh),a		;a1d1
	or a			;a1d4
	jp z,borra_objeto		;a1d5   ; borra_objeto: Libera la ficha
	ld (ix+00eh),000h		;a1d8   ; +0x0E cuenta del paso
	ld (ix+028h),000h		;a1dc   ; +0x28 estado
	ld (ix+029h),001h		;a1e0   ; +0x29 espera
	ret			;a1e4
L_A1E5:
	call 04e54h		;a1e5   ; tamano_16: Ordenes de 16 x 16
	dec (ix+029h)		;a1e8   ; +0x29 espera
	jr nz,L_A1F9		;a1eb
	ld (ix+029h),002h		;a1ed   ; +0x29 espera
	ld a,(ix+028h)		;a1f1   ; +0x28 estado
	add a,0feh		;a1f4
	ld (ix+028h),a		;a1f6   ; +0x28 estado
L_A1F9:
	inc (ix+00eh)		;a1f9   ; +0x0E cuenta del paso
	ld a,(ix+00eh)		;a1fc   ; +0x0E cuenta del paso
	cp (ix+00fh)		;a1ff
	jr c,L_A208		;a202
	ld (ix+00eh),000h		;a204   ; +0x0E cuenta del paso
L_A208:
	call L_A22C		;a208
L_A20B:
	ld a,(hl)			;a20b
	cp 037h		;a20c
	jr nz,L_A221		;a20e
	push de			;a210
	push hl			;a211
	ld a,(ix+028h)		;a212   ; +0x28 estado
	and 00fh		;a215
	add a,0c0h		;a217
	ld l,a			;a219
	ld h,0f0h		;a21a
	call 04f24h		;a21c   ; copia_hmmm: HMMM
	pop hl			;a21f
	pop de			;a220
L_A221:
	ld bc,0fff0h		;a221   ; la fila de arriba
	add hl,bc			;a224
	ld a,e			;a225
	sub 010h		;a226
	ld e,a			;a228
	jr nc,L_A20B		;a229
	ret			;a22b
L_A22C:
	ld hl,0ce60h		;a22c
	ld e,080h		;a22f
	ld d,000h		;a231
	ld b,010h		;a233
	ld c,(ix+00eh)		;a235   ; +0x0E cuenta del paso
	inc c			;a238
L_A239:
	ld a,(hl)			;a239   ; la casilla 0x37?
	cp 037h		;a23a
	jr nz,L_A242		;a23c
	or a			;a23e
	dec c			;a23f
	jr z,L_A24B		;a240
L_A242:
	inc hl			;a242
	ld a,d			;a243
	add a,010h		;a244
	ld d,a			;a246
	djnz L_A239		;a247
	scf			;a249   ; acarreo: si
	ret			;a24a
L_A24B:
	ld bc,00020h		;a24b
	add hl,bc			;a24e
	or a			;a24f
	ret			;a250
L_A251:
	ld hl,0ce60h		;a251
	ld c,000h		;a254
	ld b,010h		;a256
L_A258:
	ld a,(hl)			;a258
	cp 037h		;a259
	jr nz,L_A25E		;a25b
	inc c			;a25d
L_A25E:
	inc hl			;a25e
	djnz L_A258		;a25f
	ld a,c			;a261
	ret			;a262
objeto_1B:		; La rutina de los objetos de tipo 0x1B (b0:5E18): con NZ los crea, con Z se mueven
	ret z			;a263   ; Z: ya creado; NZ: crearlo
	ld (ix+028h),0d0h		;a264   ; +0x28 estado
	ld (ix+010h),023h		;a268   ; +0x10 dato (mensaje, bandera o cuenta)
	ld hl,0a276h		;a26c
	ld (ix+001h),014h		;a26f   ; +0x01 tipo (b0:5E18)
	jp L_A287		;a273

; ----------------------------------------------------------------------
; DATOS datos_A276: Datos que carga b1:A26C
;   0xa276..0xa27a  (4 bytes)
DATA_datos_A276:
	defb 0c0h,0d0h,0e0h,0d0h	; a276

; ======================================================================
; CODIGO 0xa27a..0xa2f8  (126 bytes)
; ======================================================================


objeto_14:		; La rutina de los objetos de tipo 0x14 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,L_A29E		;a27a   ; Z: ya creado; NZ: crearlo
	ld (ix+028h),0c0h		;a27c   ; +0x28 estado
	ld (ix+010h),038h		;a280   ; +0x10 dato (mensaje, bandera o cuenta)
	ld hl,0a2f8h		;a284
L_A287:
	ld (ix+012h),l		;a287   ; +0x12 tabla de recorridos / destino (bajo)
	ld (ix+013h),h		;a28a   ; +0x13 tabla de recorridos / destino (alto)
	ld e,(ix+002h)		;a28d   ; +0x02 Y
	ld d,000h		;a290
	ld hl,0ce00h		;a292   ; 0xCE00 casillas de la pantalla
	add hl,de			;a295
	call guarda_recorrido		;a296   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld (ix+00fh),000h		;a299
	ret			;a29d
L_A29E:
	inc (ix+00fh)		;a29e
	call 04e54h		;a2a1   ; tamano_16: Ordenes de 16 x 16
	ld l,(ix+00ch)		;a2a4   ; +0x0C recorrido (bajo)
	ld h,(ix+00dh)		;a2a7   ; +0x0D recorrido (alto)
	ld a,(ix+00fh)		;a2aa
	and 003h		;a2ad
	ld e,a			;a2af   ; DE = A
	ld d,000h		;a2b0
	add hl,de			;a2b2
	add a,a			;a2b3   ; * 16
	add a,a			;a2b4
	add a,a			;a2b5
	add a,a			;a2b6
	ld d,a			;a2b7
	ld e,(ix+002h)		;a2b8   ; +0x02 Y
	ld b,004h		;a2bb
L_A2BD:
	ld a,(hl)			;a2bd
	cp (ix+010h)		;a2be   ; +0x10 dato (mensaje, bandera o cuenta)
	jr nz,L_A2CF		;a2c1
	push hl			;a2c3
	call L_A2DA		;a2c4
	ld h,a			;a2c7
	ld l,(ix+028h)		;a2c8   ; +0x28 estado
	call 04f24h		;a2cb   ; copia_hmmm: HMMM
	pop hl			;a2ce
L_A2CF:
	ld a,d			;a2cf   ; 0x40 a la derecha
	add a,040h		;a2d0
	ld d,a			;a2d2
	inc hl			;a2d3   ; la siguiente (4 bytes)
	inc hl			;a2d4
	inc hl			;a2d5
	inc hl			;a2d6
	djnz L_A2BD		;a2d7
	ret			;a2d9
L_A2DA:
	push de			;a2da
	ld a,(ix+00fh)		;a2db
	rrca			;a2de
	rrca			;a2df
	and 003h		;a2e0
	ld e,a			;a2e2
	ld a,(ix+00fh)		;a2e3
	and 003h		;a2e6
	add a,e			;a2e8
	and 003h		;a2e9
	ld e,a			;a2eb   ; DE = A
	ld d,000h		;a2ec
	ld l,(ix+012h)		;a2ee   ; +0x12 tabla de recorridos / destino (bajo)
	ld h,(ix+013h)		;a2f1   ; +0x13 tabla de recorridos / destino (alto)
	add hl,de			;a2f4
	ld a,(hl)			;a2f5
	pop de			;a2f6
	ret			;a2f7

; ----------------------------------------------------------------------
; DATOS datos_A2F8: Datos que carga b1:A284
;   0xa2f8..0xa2fc  (4 bytes)
DATA_datos_A2F8:
	defb 0b0h,0c0h,0d0h,0c0h	; a2f8

; ======================================================================
; CODIGO 0xa2fc..0xa374  (120 bytes)
; ======================================================================


icono_senal:		; El icono de la senal (0xCD21) en el marcador (0xE8, 0x98): copiado de (0xC0, 0x80) o borrado
	ld a,(0cd21h)		;a2fc
	ld hl,080c0h		;a2ff
	ld de,0e898h		;a302
	jr icono		;a305
icono_botas:		; El icono de las botas (0xCD78) en (0xE8, 0xA8): copiado de (0xC0, 0x70) o borrado
	ld a,(0cd78h)		;a307   ; 0xCD78 botas
	ld hl,070c0h		;a30a
	ld de,0e8a8h		;a30d
icono:		; Con A distinto de 0 copia el icono de 16 x 16; si no, borra su sitio
	or a			;a310
	jr nz,L_A31D		;a311
	ex de,hl			;a313   ; sin el: borra
	ld de,01010h		;a314
	ld b,011h		;a317
	call 04e99h		;a319   ; rellena_hmmv: HMMV
	ret			;a31c
L_A31D:
	call 04e54h		;a31d   ; con el: lo copia
	call 04f24h		;a320   ; copia_hmmm: HMMM
	ret			;a323
cruza_al_otro_lado:		; El protagonista al otro borde: X + 16 si estaba en 0, X - 16 si no
	ld a,(0cca2h)		;a324   ; 0xCCA2 X del protagonista
	or a			;a327
	ld c,010h		;a328
	jr z,L_A32E		;a32a
	ld c,0f0h		;a32c
L_A32E:
	add a,c			;a32e
	ld (0cca2h),a		;a32f   ; 0xCCA2 X del protagonista
	ret			;a332
objeto_1C:		; La rutina de los objetos de tipo 0x1C (b0:5E18): con NZ los crea, con Z se mueven
	ld a,001h		;a333   ; Z: ya creado; NZ: crearlo
	ld (0cd65h),a		;a335
	push ix		;a338   ; HL = IX
	pop hl			;a33a
	ld de,00034h		;a33b
	or a			;a33e   ; sin acarreo
	sbc hl,de		;a33f   ; HL - DE
	bit 7,(hl)		;a341
	ret nz			;a343
	ld a,002h		;a344
	ld (0cd65h),a		;a346
	ret			;a349
L_A34A:
	ld a,030h		;a34a
	ld (0ccbfh),a		;a34c   ; 0xCCBF patrones usados
	call crea_objeto_0		;a34f   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;a352
objeto_0F:		; La rutina de los objetos de tipo 0x0F (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+50		;a353   ; Z: ya creado; NZ: crearlo
	ld hl,0a374h		;a355
	call L_A34A		;a358
	ld hl,00180h		;a35b
	ld b,004h		;a35e
	ld c,002h		;a360
	call 0666ah		;a362   ; patrones_espejo_alta: Copia patrones del banco 4
	call L_A45F		;a365
	ld (ix+010h),064h		;a368   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0661ch		;a36c   ; pinta_barra_de_vida: Los rotulos
	set 6,(ix+01ah)		;a36f   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ret			;a373

; ----------------------------------------------------------------------
; DATOS datos_A374: Datos que carga b1:A355 (para L_A34A)
;   0xa374..0xa385  (17 bytes)
DATA_datos_A374:
	defb 008h,080h,002h,008h,008h,034h,026h,054h,020h,020h,006h,023h,0f2h,00ch,008h,00ah	; a374  .....4&T  .#....
	defb 002h	; a384

; ======================================================================
; CODIGO 0xa385..0xa5d9  (596 bytes)
; ======================================================================


L_A385:
	ld a,(ix+028h)		;a385   ; +0x28 estado
	cp 008h		;a388
	jr nc,L_A3CB		;a38a
	call choques_del_objeto		;a38c   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_A3D9		;a38f
	bit 5,(ix+01ah)		;a391   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	jr z,L_A3CB		;a395
	ld a,0ffh		;a397
	ld (0cd40h),a		;a399
	ld a,(ix+002h)		;a39c   ; +0x02 Y
	add a,008h		;a39f
	ld (0cd42h),a		;a3a1
	ld a,(ix+003h)		;a3a4   ; +0x03 X
	add a,008h		;a3a7
	ld (0cd43h),a		;a3a9
	call L_A6C0		;a3ac
	ld hl,0a6d0h		;a3af
	call 05877h		;a3b2   ; nibbles_a_colores: 6 nibbles de HL a 0xD020
	ld a,0ffh		;a3b5
	ld (0cd12h),a		;a3b7
	ld (ix+028h),008h		;a3ba   ; +0x28 estado
	ld (ix+010h),050h		;a3be   ; +0x10 dato (mensaje, bandera o cuenta)
	set 3,(ix+01ah)		;a3c2   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ld a,0ffh		;a3c6
	call pon_ritmo_animacion		;a3c8   ; pon_ritmo_animacion: A = cuadros por dibujo
L_A3CB:
	call L_A40F		;a3cb
	call anima		;a3ce   ; anima: Cuenta los cuadros del dibujo
	ld a,(ix+028h)		;a3d1   ; +0x28 estado
	cp 008h		;a3d4
	call c,toca_al_protagonista		;a3d6   ; toca_al_protagonista: Si el objeto toca al protagonista
L_A3D9:
	ld a,(ix+028h)		;a3d9   ; +0x28 estado
	cp 00ah		;a3dc
	ret z			;a3de
	cp 008h		;a3df
	jr nz,L_A3E8		;a3e1
	bit 0,(ix+010h)		;a3e3   ; +0x10 dato (mensaje, bandera o cuenta)
	ret z			;a3e7
L_A3E8:
	or a			;a3e8
	ld c,002h		;a3e9
	jr z,L_A3EF		;a3eb
	ld c,000h		;a3ed
L_A3EF:
	call L_8733		;a3ef
	add a,c			;a3f2
	ld d,060h		;a3f3
	bit 3,(ix+01ah)		;a3f5   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	jr z,L_A3FD		;a3f9
	ld d,068h		;a3fb
L_A3FD:
	call L_AAC7		;a3fd
L_A400:
	call sube_lineas		;a400   ; sube_lineas: YMMM de B lineas a la Y 0xFC
	ld a,(ix+005h)		;a403   ; +0x05 primer patron (dibujo base)
	call pon_sprites		;a406   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;a409
L_A40A:
	call L_AACC		;a40a
	jr L_A400		;a40d
L_A40F:
	ld a,(ix+028h)		;a40f   ; +0x28 estado
	or a			;a412
	jr nz,L_A44E		;a413
	call encara_x		;a415   ; encara_x: Sentido en X hacia el protagonista
	call distancia_x		;a418   ; distancia_x: A = |X del protagonista - X del objeto|
	cp 028h		;a41b
	jr c,L_A437		;a41d
	dec (ix+010h)		;a41f   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a422
L_A423:
	ld (ix+028h),002h		;a423   ; +0x28 estado
	ld (ix+010h),010h		;a427   ; +0x10 dato (mensaje, bandera o cuenta)
	ld hl,0a633h		;a42b
	call guarda_recorrido		;a42e   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,006h		;a431
	call pon_ritmo_animacion		;a433   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a436
L_A437:
	call 0790fh		;a437   ; azar: Un numero al azar
	and 003h		;a43a
	jr z,L_A423		;a43c
	ld (ix+028h),001h		;a43e   ; +0x28 estado
	ld hl,0a635h		;a442
	call guarda_recorrido		;a445   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,006h		;a448
	call pon_ritmo_animacion		;a44a   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a44d
L_A44E:
	cp 001h		;a44e
	jr nz,L_A479		;a450
	call 066ffh		;a452   ; choca_borde: Choque
	call nc,avanza_x_doble		;a455   ; avanza_x_doble: Suma a la X dos veces el sentido
	call recorrido_en_y		;a458   ; recorrido_en_y: Paso del recorrido
	call 0672ah		;a45b   ; pisa_suelo: Suelo
	ret nc			;a45e
L_A45F:
	ld (ix+028h),000h		;a45f   ; +0x28 estado
	call 0790fh		;a463   ; azar: Un numero al azar
	rrca			;a466
	ld a,014h		;a467
	jr c,L_A46D		;a469
	ld a,03ch		;a46b
L_A46D:
	ld (ix+010h),a		;a46d   ; +0x10 dato (mensaje, bandera o cuenta)
	call encara_x		;a470   ; encara_x: Sentido en X hacia el protagonista
	ld a,00ch		;a473
	call pon_ritmo_animacion		;a475   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a478
L_A479:
	cp 002h		;a479
	jr nz,L_A48E		;a47b
	call recorrido_en_y		;a47d   ; recorrido_en_y: Paso del recorrido
	cp 018h		;a480
	ret nc			;a482
L_A483:
	ld (ix+028h),003h		;a483   ; +0x28 estado
	ld hl,0a662h		;a487
	call guarda_recorrido		;a48a   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;a48d
L_A48E:
	cp 003h		;a48e
	jr nz,L_A4A3		;a490
	call recorrido_en_y		;a492   ; recorrido_en_y: Paso del recorrido
	bit 4,(ix+000h)		;a495   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;a499
	ld (ix+028h),004h		;a49a   ; +0x28 estado
	ld (ix+010h),032h		;a49e   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;a4a2
L_A4A3:
	cp 004h		;a4a3
	jr nz,L_A4DD		;a4a5
	ld a,(ix+010h)		;a4a7   ; +0x10 dato (mensaje, bandera o cuenta)
	and 00fh		;a4aa
	call z,L_A8FF		;a4ac
	dec (ix+010h)		;a4af   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a4b2
	ld a,(ix+001h)		;a4b3   ; +0x01 tipo (b0:5E18)
	cp 00fh		;a4b6
	ld c,003h		;a4b8
	jr z,L_A4BE		;a4ba
	ld c,001h		;a4bc
L_A4BE:
	call 0790fh		;a4be   ; azar: Un numero al azar
	and c			;a4c1
	jr z,L_A4CF		;a4c2
	ld (ix+028h),005h		;a4c4   ; +0x28 estado
	ld hl,0a670h		;a4c8
	call guarda_recorrido		;a4cb   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;a4ce
L_A4CF:
	ld (ix+028h),006h		;a4cf   ; +0x28 estado
	ld (ix+010h),02dh		;a4d3   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,004h		;a4d7
	call pon_ritmo_animacion		;a4d9   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a4dc
L_A4DD:
	cp 005h		;a4dd
	jr nz,L_A4EE		;a4df
	call recorrido_en_y		;a4e1   ; recorrido_en_y: Paso del recorrido
L_A4E4:
	call 0672ah		;a4e4   ; pisa_suelo: Suelo
	ret nc			;a4e7
	call alinea_y_16		;a4e8   ; alinea_y_16: Y a multiplo de 16
	jp L_A45F		;a4eb
L_A4EE:
	cp 006h		;a4ee
	jr nz,L_A510		;a4f0
	call encara_x		;a4f2   ; encara_x: Sentido en X hacia el protagonista
	dec (ix+010h)		;a4f5   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a4f8
	inc (ix+028h)		;a4f9   ; +0x28 estado
	ld (ix+010h),000h		;a4fc   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+009h),001h		;a500   ; +0x09 sentido en Y (1 / -1)
	ld hl,0a67dh		;a504
	call guarda_recorrido		;a507   ; guarda_recorrido: Guarda HL en +0C/+0D
	ld a,004h		;a50a
	call pon_ritmo_animacion		;a50c   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a50f
L_A510:
	cp 007h		;a510
	jr nz,L_A53A		;a512
	call 066ffh		;a514   ; choca_borde: Choque
	call c,da_la_vuelta_x		;a517   ; da_la_vuelta_x: Sentido en X
	call avanza_x_doble		;a51a   ; avanza_x_doble: Suma a la X dos veces el sentido
	call recorrido_en_y		;a51d   ; recorrido_en_y: Paso del recorrido
	bit 4,(ix+000h)		;a520   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	jr z,L_A52A		;a524
	set 0,(ix+010h)		;a526   ; +0x10 dato (mensaje, bandera o cuenta)
L_A52A:
	bit 0,(ix+010h)		;a52a   ; +0x10 dato (mensaje, bandera o cuenta)
	jr z,L_A4E4		;a52e
	cp 018h		;a530
	jr nc,L_A4E4		;a532
	call encara_x		;a534   ; encara_x: Sentido en X hacia el protagonista
	jp L_A483		;a537
L_A53A:
	cp 008h		;a53a
	jr nz,L_A55C		;a53c
	dec (ix+010h)		;a53e   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a541
	inc (ix+028h)		;a542   ; +0x28 estado
	ld (ix+008h),001h		;a545   ; +0x08 sentido en X (1 / -1)
	ld (ix+009h),0ffh		;a549   ; +0x09 sentido en Y (1 / -1)
	ld hl,0a600h		;a54d
	call guarda_recorrido		;a550   ; guarda_recorrido: Guarda HL en +0C/+0D
	call guarda_recorrido2		;a553   ; guarda_recorrido2: Guarda HL en +2F/+30
	ld a,004h		;a556
	call pon_ritmo_animacion		;a558   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a55b
L_A55C:
	cp 009h		;a55c
	jr nz,L_A57D		;a55e
	ld a,(ix+002h)		;a560   ; +0x02 Y
	cp 0e4h		;a563
	jr nc,L_A56B		;a565
	cp 090h		;a567
	jr nc,L_A579		;a569
L_A56B:
	ld a,(ix+003h)		;a56b   ; +0x03 X
	cp 0e4h		;a56e
	jr nc,L_A579		;a570
	call avanza_y		;a572   ; avanza_y: Suma a la Y el sentido
	call recorrido2_en_x		;a575   ; recorrido2_en_x: Paso del segundo recorrido
	ret			;a578
L_A579:
	inc (ix+028h)		;a579   ; +0x28 estado
	ret			;a57c
L_A57D:
	cp 00ah		;a57d
	jr nz,L_A589		;a57f
	ld a,(0cd41h)		;a581
	or a			;a584
	ret z			;a585
	jp borra_objeto		;a586   ; borra_objeto: Libera la ficha
L_A589:
	cp 00bh		;a589
	jr nz,L_A5AA		;a58b
	dec (ix+010h)		;a58d   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a590
	inc (ix+028h)		;a591   ; +0x28 estado
	ld (ix+010h),032h		;a594   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+002h),0e8h		;a598   ; +0x02 Y
	ld (ix+008h),001h		;a59c   ; +0x08 sentido en X (1 / -1)
	ld (ix+009h),001h		;a5a0   ; +0x09 sentido en Y (1 / -1)
	ld a,004h		;a5a4
	call pon_ritmo_animacion		;a5a6   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a5a9
L_A5AA:
	cp 00ch		;a5aa
	jr nz,L_A5C5		;a5ac
	call avanza_x_doble		;a5ae   ; avanza_x_doble: Suma a la X dos veces el sentido
	call avanza_x		;a5b1   ; avanza_x: Suma a la X el sentido
	call avanza_y		;a5b4   ; avanza_y: Suma a la Y el sentido
	dec (ix+010h)		;a5b7   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a5ba
	inc (ix+028h)		;a5bb   ; +0x28 estado
	ld hl,0a5d9h		;a5be
	call guarda_recorrido2		;a5c1   ; guarda_recorrido2: Guarda HL en +2F/+30
	ret			;a5c4
L_A5C5:
	call encara_x		;a5c5   ; encara_x: Sentido en X hacia el protagonista
	call recorrido2_x		;a5c8   ; recorrido2_x: Paso del segundo recorrido sumado a la X
	call avanza_y		;a5cb   ; avanza_y: Suma a la Y el sentido
	call 0672ah		;a5ce   ; pisa_suelo: Suelo
	ret nc			;a5d1
	call alinea_y_16		;a5d2   ; alinea_y_16: Y a multiplo de 16
	call L_A45F		;a5d5
	ret			;a5d8

; ----------------------------------------------------------------------
; DATOS datos_A5D9: Datos que carga b1:A5BE (para guarda_recorrido2)
;   0xa5d9..0xa600  (39 bytes)
DATA_datos_A5D9:
	defb 003h,002h,003h,002h,003h,002h,002h,002h,002h,002h,001h,002h,001h,002h,001h,001h	; a5d9  ................
	defb 001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; a5e9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,080h	; a5f9

; ----------------------------------------------------------------------
; DATOS recorrido_A600: Recorrido que carga b1:A54D (para guarda_recorrido)
;   0xa600..0xa633  (51 bytes)
DATA_recorrido_A600:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; a600  ................
	defb 000h,000h,001h,000h,001h,000h,001h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; a610  ................
	defb 002h,001h,002h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,003h,002h,003h	; a620  ................
	defb 002h,003h,080h	; a630

; ----------------------------------------------------------------------
; DATOS recorrido_A633: Recorrido que carga b1:A42B (para guarda_recorrido)
;   0xa633..0xa635  (2 bytes)
DATA_recorrido_A633:
	defb 0fdh,080h	; a633

; ----------------------------------------------------------------------
; DATOS recorrido_A635: Recorrido que carga b1:A442 (para guarda_recorrido)
;   0xa635..0xa662  (45 bytes)
DATA_recorrido_A635:
	defb 0fch,0fch,0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0ffh,0ffh	; a635  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a645  ................
	defb 001h,000h,001h,000h,001h,001h,001h,002h,002h,002h,002h,003h,080h	; a655  .............

; ----------------------------------------------------------------------
; DATOS recorrido_A662: Recorrido que carga b1:A487 (para guarda_recorrido)
;   0xa662..0xa670  (14 bytes)
DATA_recorrido_A662:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,082h,000h,080h	; a662  ..............

; ----------------------------------------------------------------------
; DATOS recorrido_A670: Recorrido que carga b1:A4C8 (para guarda_recorrido)
;   0xa670..0xa67d  (13 bytes)
DATA_recorrido_A670:
	defb 000h,001h,000h,000h,001h,000h,000h,001h,000h,001h,000h,001h,080h	; a670  .............

; ----------------------------------------------------------------------
; DATOS recorrido_A67D: Recorrido que carga b1:A504 (para guarda_recorrido)
;   0xa67d..0xa6a9  (44 bytes)
DATA_recorrido_A67D:
	defb 003h,003h,003h,003h,003h,002h,003h,002h,002h,002h,002h,001h,002h,001h,001h,001h	; a67d  ................
	defb 001h,000h,001h,000h,000h,001h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,0ffh	; a68d  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh,082h,0feh,080h	; a69d  ............

; ======================================================================
; CODIGO 0xa6a9..0xa6cb  (34 bytes)
; ======================================================================


objeto_10:		; La rutina de los objetos de tipo 0x10 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+51		;a6a9   ; Z: ya creado; NZ: crearlo
	ld hl,0a6cbh		;a6ab
	call L_A34A		;a6ae
	call L_A6C0		;a6b1
	ld (ix+028h),00bh		;a6b4   ; +0x28 estado
	ld (ix+010h),014h		;a6b8   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0661ch		;a6bc   ; pinta_barra_de_vida: Los rotulos
	ret			;a6bf
L_A6C0:
	ld hl,001a0h		;a6c0
	ld b,004h		;a6c3
	ld c,002h		;a6c5
	call 0666ah		;a6c7   ; patrones_espejo_alta: Copia patrones del banco 4
	ret			;a6ca

; ----------------------------------------------------------------------
; DATOS datos_A6CB: Datos que carga b1:A6AB (para L_A34A)
;   0xa6cb..0xa6d0  (5 bytes)
DATA_datos_A6CB:
	defb 008h,0a0h,002h,008h,008h	; a6cb

; ----------------------------------------------------------------------
; DATOS datos_A6D0: Datos que carga b1:A3AF (para 05877h)
;   0xa6d0..0xa6dc  (12 bytes)
DATA_datos_A6D0:
	defb 014h,023h,076h,020h,020h,00ch,023h,0f2h,00ah,008h,00ch,001h	; a6d0  .#v  .#.....

; ======================================================================
; CODIGO 0xa6dc..0xa71d  (65 bytes)
; ======================================================================


L_A6DC:
	call choques_del_objeto		;a6dc   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_A6EA		;a6df
	call L_A40F		;a6e1
	call anima		;a6e4   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;a6e7   ; toca_al_protagonista: Si el objeto toca al protagonista
L_A6EA:
	ld a,(ix+028h)		;a6ea   ; +0x28 estado
	cp 00bh		;a6ed
	ret z			;a6ef
	or a			;a6f0
	ld c,002h		;a6f1
	jr z,L_A6F7		;a6f3
	ld c,000h		;a6f5
L_A6F7:
	call L_8733		;a6f7
	add a,c			;a6fa
	ld d,068h		;a6fb
	call L_A3FD		;a6fd
	ret			;a700
objeto_11:		; La rutina de los objetos de tipo 0x11 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+45		;a701   ; Z: ya creado; NZ: crearlo
	ld hl,0a71dh		;a703
	call L_A34A		;a706
	ld hl,00150h		;a709
	ld b,003h		;a70c
	ld c,003h		;a70e
	call 0666ah		;a710   ; patrones_espejo_alta: Copia patrones del banco 4
	call 0661ch		;a713   ; pinta_barra_de_vida: Los rotulos
	call encara_x		;a716   ; encara_x: Sentido en X hacia el protagonista
	call L_A77D		;a719
	ret			;a71c

; ----------------------------------------------------------------------
; DATOS datos_A71D: Datos que carga b1:A703 (para L_A34A)
;   0xa71d..0xa72e  (17 bytes)
DATA_datos_A71D:
	defb 00ch,0d0h,001h,00ch,00ch,001h,035h,037h,020h,030h,00fh,000h,0f2h,00ch,010h,00eh	; a71d  ......57 0......
	defb 002h	; a72d

; ======================================================================
; CODIGO 0xa72e..0xa7db  (173 bytes)
; ======================================================================


L_A72E:
	call choques_del_objeto		;a72e   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_A736		;a731
	call L_A74D		;a733
L_A736:
	ld a,(ix+028h)		;a736   ; +0x28 estado
	or a			;a739
	ret z			;a73a
	cp 002h		;a73b
	jr z,L_A744		;a73d
	bit 0,(ix+010h)		;a73f   ; +0x10 dato (mensaje, bandera o cuenta)
	ret z			;a743
L_A744:
	call L_8739		;a744
	ld d,054h		;a747
	call L_A40A		;a749
	ret			;a74c
L_A74D:
	ld a,(ix+028h)		;a74d   ; +0x28 estado
	or a			;a750
	jr nz,L_A76E		;a751
	dec (ix+010h)		;a753   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a756
	inc (ix+028h)		;a757   ; +0x28 estado
	ld (ix+010h),01eh		;a75a   ; +0x10 dato (mensaje, bandera o cuenta)
	call 0790fh		;a75e   ; azar: Un numero al azar
	and 00fh		;a761
	ld e,a			;a763   ; DE = A
	ld d,000h		;a764
	ld hl,0a7dbh		;a766
	add hl,de			;a769
	call 05d12h		;a76a   ; posicion_16: Y con 4 bits
	ret			;a76d
L_A76E:
	cp 001h		;a76e
	jr nz,L_A78C		;a770
	call encara_x		;a772   ; encara_x: Sentido en X hacia el protagonista
	dec (ix+010h)		;a775   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a778
	set 1,(ix+025h)		;a779   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
L_A77D:
	ld (ix+028h),002h		;a77d   ; +0x28 estado
	ld (ix+010h),050h		;a781   ; +0x10 dato (mensaje, bandera o cuenta)
	ld hl,092dah		;a785
	call guarda_recorrido		;a788   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;a78b
L_A78C:
	cp 002h		;a78c
	jr nz,L_A7C3		;a78e
	call encara_x		;a790   ; encara_x: Sentido en X hacia el protagonista
	call recorrido_en_y		;a793   ; recorrido_en_y: Paso del recorrido
	call anima		;a796   ; anima: Cuenta los cuadros del dibujo
	call toca_al_protagonista		;a799   ; toca_al_protagonista: Si el objeto toca al protagonista
	ld a,(ix+01bh)		;a79c   ; +0x1B cuadros de parpadeo (tocado)
	or a			;a79f
	jr nz,L_A7B6		;a7a0
	dec (ix+010h)		;a7a2   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a7a5
	call L_A8FF		;a7a6
L_A7A9:
	ld (ix+028h),003h		;a7a9   ; +0x28 estado
	ld (ix+010h),018h		;a7ad   ; +0x10 dato (mensaje, bandera o cuenta)
	res 1,(ix+025h)		;a7b1   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ret			;a7b5
L_A7B6:
	ld (ix+028h),004h		;a7b6   ; +0x28 estado
	ld (ix+010h),001h		;a7ba   ; +0x10 dato (mensaje, bandera o cuenta)
	res 1,(ix+025h)		;a7be   ; +0x25 banderas de choque (7 barra de vida, 6 dana parpadeando)
	ret			;a7c2
L_A7C3:
	cp 003h		;a7c3
	jr nz,L_A7D4		;a7c5
	dec (ix+010h)		;a7c7   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a7ca
	ld (ix+028h),000h		;a7cb   ; +0x28 estado
	ld (ix+010h),03ch		;a7cf   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;a7d3
L_A7D4:
	ld a,(ix+01bh)		;a7d4   ; +0x1B cuadros de parpadeo (tocado)
	or a			;a7d7
	ret nz			;a7d8
	jr L_A7A9		;a7d9

; ----------------------------------------------------------------------
; DATOS datos_A7DB: Datos que carga b1:A766
;   0xa7db..0xa7eb  (16 bytes)
DATA_datos_A7DB:
	defb 040h,080h,0b0h,051h,071h,0c1h,052h,0b2h,033h,063h,0a3h,0d3h,024h,074h,094h,0c4h	; a7db  @..Qq.R.3c..$t..

; ======================================================================
; CODIGO 0xa7eb..0xa804  (25 bytes)
; ======================================================================


objeto_13:		; La rutina de los objetos de tipo 0x13 (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+42		;a7eb   ; Z: ya creado; NZ: crearlo
	ld hl,0a804h		;a7ed
	call L_A34A		;a7f0
	ld hl,00120h		;a7f3
	ld b,004h		;a7f6
	ld c,003h		;a7f8
	call 0666ah		;a7fa   ; patrones_espejo_alta: Copia patrones del banco 4
	call 0661ch		;a7fd   ; pinta_barra_de_vida: Los rotulos
	call L_A8BC		;a800
	ret			;a803

; ----------------------------------------------------------------------
; DATOS datos_A804: Datos que carga b1:A7ED (para L_A34A)
;   0xa804..0xa815  (17 bytes)
DATA_datos_A804:
	defb 00ch,0a0h,001h,00ch,00ch,043h,014h,036h,020h,030h,014h,000h,0f2h,00ch,010h,00eh	; a804  .....C.6 0......
	defb 002h	; a814

; ======================================================================
; CODIGO 0xa815..0xa8ca  (181 bytes)
; ======================================================================


L_A815:
	call choques_del_objeto		;a815   ; choques_del_objeto: Choque con el protagonista o sus disparos
	jr c,L_A823		;a818
	call anima		;a81a   ; anima: Cuenta los cuadros del dibujo
	call L_A837		;a81d
	call toca_al_protagonista		;a820   ; toca_al_protagonista: Si el objeto toca al protagonista
L_A823:
	ld a,(ix+028h)		;a823   ; +0x28 estado
	or a			;a826
	ld c,002h		;a827
	jr z,L_A82D		;a829
	ld c,000h		;a82b
L_A82D:
	call L_8733		;a82d
	add a,c			;a830
	ld d,048h		;a831
	call L_A40A		;a833
	ret			;a836
L_A837:
	ld a,(ix+028h)		;a837   ; +0x28 estado
	or a			;a83a
	jr nz,L_A854		;a83b
	call 066ffh		;a83d   ; choca_borde: Choque
	call c,da_la_vuelta_x		;a840   ; da_la_vuelta_x: Sentido en X
	call avanza_x		;a843   ; avanza_x: Suma a la X el sentido
	dec (ix+010h)		;a846   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a849
	inc (ix+028h)		;a84a   ; +0x28 estado
	ld hl,0a8cah		;a84d
	call guarda_recorrido		;a850   ; guarda_recorrido: Guarda HL en +0C/+0D
	ret			;a853
L_A854:
	cp 001h		;a854
	jr nz,L_A875		;a856
	res 0,(ix+01eh)		;a858   ; +0x1E contador de dibujos
	call recorrido_en_y		;a85c   ; recorrido_en_y: Paso del recorrido
	bit 4,(ix+000h)		;a85f   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ret z			;a863
	inc (ix+028h)		;a864   ; +0x28 estado
	ld (ix+010h),0f0h		;a867   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+00fh),020h		;a86b
	ld a,008h		;a86f
	call pon_ritmo_animacion		;a871   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a874
L_A875:
	cp 002h		;a875
	jr nz,L_A894		;a877
	dec (ix+00fh)		;a879
	call z,L_A94B		;a87c
	dec (ix+010h)		;a87f   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a882
	inc (ix+028h)		;a883   ; +0x28 estado
	res 0,(ix+01eh)		;a886   ; +0x1E contador de dibujos
	ld hl,0a8ebh		;a88a
	call guarda_recorrido		;a88d   ; guarda_recorrido: Guarda HL en +0C/+0D
	call encara_x		;a890   ; encara_x: Sentido en X hacia el protagonista
	ret			;a893
L_A894:
	cp 003h		;a894
	jr nz,L_A8B4		;a896
	res 1,(ix+01eh)		;a898   ; +0x1E contador de dibujos
	call 066ffh		;a89c   ; choca_borde: Choque
	call c,da_la_vuelta_x		;a89f   ; da_la_vuelta_x: Sentido en X
	call recorrido_en_y		;a8a2   ; recorrido_en_y: Paso del recorrido
	call 0672ah		;a8a5   ; pisa_suelo: Suelo
	ret nc			;a8a8
	inc (ix+028h)		;a8a9   ; +0x28 estado
	call alinea_y_16		;a8ac   ; alinea_y_16: Y a multiplo de 16
	ld (ix+010h),014h		;a8af   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;a8b3
L_A8B4:
	res 0,(ix+01eh)		;a8b4   ; +0x1E contador de dibujos
	dec (ix+010h)		;a8b8   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;a8bb
L_A8BC:
	ld (ix+028h),000h		;a8bc   ; +0x28 estado
	ld (ix+010h),03ch		;a8c0   ; +0x10 dato (mensaje, bandera o cuenta)
	ld a,00ah		;a8c4
	call pon_ritmo_animacion		;a8c6   ; pon_ritmo_animacion: A = cuadros por dibujo
	ret			;a8c9

; ----------------------------------------------------------------------
; DATOS recorrido_A8CA: Recorrido que carga b1:A84D (para guarda_recorrido)
;   0xa8ca..0xa8eb  (33 bytes)
DATA_recorrido_A8CA:
	defb 0fbh,0fbh,0fch,0fch,0fch,0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh	; a8ca  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,082h,000h	; a8da  ................
	defb 080h	; a8ea

; ----------------------------------------------------------------------
; DATOS recorrido_A8EB: Recorrido que carga b1:A88A (para guarda_recorrido)
;   0xa8eb..0xa8ff  (20 bytes)
DATA_recorrido_A8EB:
	defb 000h,000h,001h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h	; a8eb  ................
	defb 003h,003h,004h,080h	; a8fb

; ======================================================================
; CODIGO 0xa8ff..0xa92b  (44 bytes)
; ======================================================================


L_A8FF:
	ld c,03ah		;a8ff
	call L_9824		;a901
	ret nc			;a904
	bit 7,(ix+008h)		;a905   ; +0x08 sentido en X (1 / -1)
	ret nz			;a909
	ld a,(iy+003h)		;a90a
	add a,010h		;a90d
	ld (iy+003h),a		;a90f
	ret			;a912
L_A913:
	ld c,03ah		;a913   ; la casilla 0x3A
	call L_9824		;a915
	ret nc			;a918
	ld a,(iy+003h)		;a919   ; 8 a la derecha
	add a,008h		;a91c
	ld (iy+003h),a		;a91e
	ret			;a921
objeto_3A:		; La rutina de los objetos de tipo 0x3A (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+23		;a922   ; Z: ya creado; NZ: crearlo
	ld hl,0a92bh		;a924   ; el descriptor
	call crea_objeto_0		;a927   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;a92a

; ----------------------------------------------------------------------
; DATOS descriptor_A92B: Descriptor de objeto que carga b1:A924 (para
;   crea_objeto_0)
;   0xa92b..0xa939  (14 bytes)
DATA_descriptor_A92B:
	defb 002h,062h,008h,002h,0ffh,010h,010h,001h,000h,000h,003h,003h,004h,001h	; a92b  .b............

; ======================================================================
; CODIGO 0xa939..0xa968  (47 bytes)
; ======================================================================


L_A939:
	ld a,(ix+028h)		;a939   ; +0x28 estado
	or a			;a93c
	ret z			;a93d
	call L_989B		;a93e
	call anima		;a941   ; anima: Cuenta los cuadros del dibujo
	call dibujo_de_ciclo		;a944   ; dibujo_de_ciclo: Dibujo con el ciclo de b0
	call pon_sprites		;a947   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;a94a
L_A94B:
	ld (ix+00fh),028h		;a94b   ; 0x28 cuadros
	ld c,06ch		;a94f
	call L_9853		;a951
	call L_983C		;a954
	ld a,(iy+003h)		;a957   ; 8 a la derecha y 16 mas abajo
	add a,008h		;a95a
	ld (iy+003h),a		;a95c
	ld a,(iy+002h)		;a95f
	add a,010h		;a962
	ld (iy+002h),a		;a964
	ret			;a967

; ----------------------------------------------------------------------
; DATOS datos_A968: Datos que carga b1:AA41
;   0xa968..0xa9f4  (140 bytes)
DATA_datos_A968:
	defb 088h,0a9h,094h,0a9h,09ah,0a9h,09fh,0a9h,0a7h,0a9h,0abh,0a9h,0b2h,0a9h,0b7h,0a9h	; a968  ................
	defb 0bdh,0a9h,0c1h,0a9h,0cah,0a9h,0d2h,0a9h,0dah,0a9h,0e4h,0a9h,0e8h,0a9h,0efh,0a9h	; a978  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,081h,088h,0a9h,000h,000h,001h,081h	; a988  ................
	defb 094h,0a9h,000h,001h,081h,09ah,0a9h,001h,001h,001h,001h,000h,081h,09fh,0a9h,001h	; a998  ................
	defb 081h,0a7h,0a9h,001h,001h,001h,002h,081h,0abh,0a9h,001h,002h,081h,0b2h,0a9h,002h	; a9a8  ................
	defb 002h,001h,081h,0b7h,0a9h,002h,081h,0bdh,0a9h,002h,002h,002h,002h,002h,003h,081h	; a9b8  ................
	defb 0c1h,0a9h,002h,002h,003h,002h,003h,081h,0cah,0a9h,002h,003h,002h,003h,003h,081h	; a9c8  ................
	defb 0d2h,0a9h,002h,003h,003h,003h,003h,003h,003h,081h,0dah,0a9h,003h,081h,0e4h,0a9h	; a9d8  ................
	defb 003h,003h,003h,004h,081h,0e8h,0a9h,003h,004h,081h,0efh,0a9h	; a9e8  ............

; ======================================================================
; CODIGO 0xa9f4..0xa9fd  (9 bytes)
; ======================================================================


objeto_6C:		; La rutina de los objetos de tipo 0x6C (b0:5E18): con NZ los crea, con Z se mueven
	jr z,$+23		;a9f4   ; Z: ya creado; NZ: crearlo
	ld hl,0a9fdh		;a9f6   ; el descriptor
	call crea_objeto_0		;a9f9   ; crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ret			;a9fc

; ----------------------------------------------------------------------
; DATOS descriptor_A9FD: Descriptor de objeto que carga b1:A9F6 (para
;   crea_objeto_0)
;   0xa9fd..0xaa0b  (14 bytes)
DATA_descriptor_A9FD:
	defb 002h,062h,008h,002h,0ffh,010h,010h,001h,000h,000h,003h,003h,004h,001h	; a9fd  .b............

; ======================================================================
; CODIGO 0xaa0b..0xaa87  (124 bytes)
; ======================================================================


L_AA0B:
	ld a,(ix+028h)		;aa0b   ; +0x28 estado
	or a			;aa0e
	ret z			;aa0f
	call L_AA29		;aa10
	call anima		;aa13   ; anima: Cuenta los cuadros del dibujo
	ld a,(ix+028h)		;aa16   ; +0x28 estado
	cp 003h		;aa19
	jr nz,L_AA22		;aa1b
	bit 0,(ix+010h)		;aa1d   ; +0x10 dato (mensaje, bandera o cuenta)
	ret z			;aa21
L_AA22:
	call dibujo_de_ciclo		;aa22   ; dibujo_de_ciclo: Dibujo con el ciclo de b0
	call pon_sprites		;aa25   ; pon_sprites: Escribe el objeto en la tabla de atributos
	ret			;aa28
L_AA29:
	cp 001h		;aa29
	jr nz,L_AA52		;aa2b
	ld hl,0aa87h		;aa2d
	call guarda_recorrido		;aa30   ; guarda_recorrido: Guarda HL en +0C/+0D
	call encara_x		;aa33   ; encara_x: Sentido en X hacia el protagonista
	call distancia_x		;aa36   ; distancia_x: A = |X del protagonista - X del objeto|
	and 0f0h		;aa39
	rrca			;aa3b
	rrca			;aa3c
	rrca			;aa3d
	ld e,a			;aa3e   ; DE = A
	ld d,000h		;aa3f
	ld hl,0a968h		;aa41
	add hl,de			;aa44
	ld a,(hl)			;aa45
	ld (ix+02fh),a		;aa46   ; +0x2F segundo recorrido (bajo)
	inc hl			;aa49
	ld a,(hl)			;aa4a
	ld (ix+030h),a		;aa4b   ; +0x30 segundo recorrido (alto)
	inc (ix+028h)		;aa4e   ; +0x28 estado
	ret			;aa51
L_AA52:
	cp 002h		;aa52
	jr nz,L_AA6E		;aa54
	call toca_al_protagonista		;aa56   ; toca_al_protagonista: Si el objeto toca al protagonista
	call recorrido_en_y		;aa59   ; recorrido_en_y: Paso del recorrido
	call 066ffh		;aa5c   ; choca_borde: Choque
	call nc,recorrido2_en_x		;aa5f   ; recorrido2_en_x: Paso del segundo recorrido
	call 0677fh		;aa62   ; choca_abajo_14: Choque
	ret nc			;aa65
	inc (ix+028h)		;aa66   ; +0x28 estado
	ld (ix+010h),020h		;aa69   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;aa6d
L_AA6E:
	cp 003h		;aa6e
	jr nz,L_AA7E		;aa70
	dec (ix+010h)		;aa72   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;aa75
	inc (ix+028h)		;aa76   ; +0x28 estado
	ld (ix+010h),014h		;aa79   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;aa7d
L_AA7E:
	dec (ix+010h)		;aa7e   ; +0x10 dato (mensaje, bandera o cuenta)
	ret nz			;aa81
	ld (ix+028h),000h		;aa82   ; +0x28 estado
	ret			;aa86

; ----------------------------------------------------------------------
; DATOS recorrido_AA87: Recorrido que carga b1:AA2D (para guarda_recorrido)
;   0xaa87..0xaac7  (64 bytes)
DATA_recorrido_AA87:
	defb 0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh	; aa87  ................
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,001h,000h,000h	; aa97  ................
	defb 000h,001h,000h,000h,001h,000h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h	; aaa7  ................
	defb 002h,002h,002h,002h,002h,002h,003h,003h,003h,003h,003h,003h,003h,003h,004h,080h	; aab7  ................

; ======================================================================
; CODIGO 0xaac7..0xac2c  (357 bytes)
; ======================================================================


L_AAC7:
	ld b,002h		;aac7
	add a,a			;aac9
	jr L_AAD1		;aaca
L_AACC:
	ld b,003h		;aacc
	ld c,a			;aace
	add a,a			;aacf
	add a,c			;aad0
L_AAD1:
	bit 7,(ix+008h)		;aad1   ; +0x08 sentido en X (1 / -1)
	jr z,L_AAD8		;aad5
	add a,d			;aad7
L_AAD8:
	ld l,a			;aad8   ; HL = A
	ld h,000h		;aad9
	ld de,00200h		;aadb
	bit 7,(ix+008h)		;aade   ; +0x08 sentido en X (1 / -1)
	jr nz,L_AAE7		;aae2
	ld de,002f4h		;aae4
L_AAE7:
	add hl,de			;aae7
	ret			;aae8
sube_lineas:		; YMMM de B lineas a la Y 0xFC
	ld de,000fch		;aae9
	call 04ecah		;aaec   ; mueve_lineas_ymmm: YMMM
	ei			;aaef
	ret			;aaf0
olvida_pantallas:		; Los 50 registros de la memoria de pantallas a cero (0x15E bytes)
	ld hl,0d052h		;aaf1
	ld bc,0015eh		;aaf4
	xor a			;aaf7
	call 04467h		;aaf8   ; rellena_bc: BC bytes de A desde HL
	ret			;aafb
olvida_casi_todo:		; Borra los registros de la memoria salvo los especiales (edad 0xFF)
	push ix		;aafc
	ld ix,0d052h		;aafe
	ld b,032h		;ab02
	ld de,00007h		;ab04
L_AB07:
	ld a,(ix+006h)		;ab07   ; especial?
	cp 0ffh		;ab0a
	jr z,L_AB1A		;ab0c
	ld (ix+000h),000h		;ab0e   ; borrado
	ld (ix+001h),000h		;ab12
	ld (ix+006h),000h		;ab16
L_AB1A:
	add ix,de		;ab1a
	djnz L_AB07		;ab1c
	pop ix		;ab1e
	ret			;ab20

; ----------------------------------------------------------------------
; ===== La memoria de las pantallas: 50 registros de 7 bytes en 0xD052 =====
; ----------------------------------------------------------------------
recuerda_pantalla:		; Al salir: apunta la entrada del mapa, los objetos que quedan, las piezas y si hay algo especial
	call registro_de_pantalla		;ab21   ; el registro de esta pantalla (o uno libre / el mas viejo)
	ld de,(0cc8eh)		;ab24   ; 0xCC8E entrada del mapa
	ld (hl),e			;ab28
	inc hl			;ab29
	ld (hl),d			;ab2a
	inc hl			;ab2b
	call objetos_vivos		;ab2c   ; los objetos vivos (b1:AB62)
	ld (hl),e			;ab2f
	inc hl			;ab30
	ld (hl),d			;ab31
	inc hl			;ab32
	call L_A1AF		;ab33   ; las piezas que quedan (b1:A1AF)
	ld (hl),e			;ab36
	inc hl			;ab37
	ld (hl),d			;ab38
	inc hl			;ab39
	ld a,(0cd16h)		;ab3a   ; especial (0xCD16 o 0xCD33): no se borra nunca (0xFF)
	or a			;ab3d
	jr nz,L_AB46		;ab3e
	ld a,(0cd33h)		;ab40
	or a			;ab43
	jr z,L_AB48		;ab44
L_AB46:
	ld a,0ffh		;ab46
L_AB48:
	ld (hl),a			;ab48
	ret			;ab49
objetos_recordados:		; DE = los objetos que quedaban en esta pantalla (0xFFFF si no se recuerda)
	call busca_registro		;ab4a   ; busca_registro: HL = el registro de esta pantalla
	jr nc,L_AB55		;ab4d
L_AB4F:
	inc hl			;ab4f
	inc hl			;ab50
	ld e,(hl)			;ab51   ; DE = la palabra de (HL)
	inc hl			;ab52
	ld d,(hl)			;ab53
	ret			;ab54
L_AB55:
	ld de,0ffffh		;ab55
	ret			;ab58
piezas_recordadas:		; DE = las piezas que quedaban
	call busca_registro		;ab59   ; busca_registro: HL = el registro de esta pantalla
	jr nc,L_AB55		;ab5c
	inc hl			;ab5e
	inc hl			;ab5f
	jr L_AB4F		;ab60
objetos_vivos:		; DE = un bit por objeto (12) activo; los del tipo 0x0A que no dejan 0x23 no cuentan
	push ix		;ab62
	push hl			;ab64
	ld ix,0d25bh		;ab65   ; 0xD25B fichas de los objetos
	ld de,00034h		;ab69
	ld hl,00000h		;ab6c
	ld b,010h		;ab6f
L_AB71:
	ld c,(ix+000h)		;ab71   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	bit 7,c		;ab74
	jr z,L_AB88		;ab76
	ld a,(ix+001h)		;ab78   ; +0x01 tipo (b0:5E18)
	cp 00ah		;ab7b
	jr nz,L_AB88		;ab7d
	ld a,(ix+011h)		;ab7f   ; +0x11 lo que deja (b0:7636)
	cp 023h		;ab82
	jr z,L_AB88		;ab84
	res 7,c		;ab86
L_AB88:
	rlc c		;ab88   ; el bit 7 al resultado
	rl l		;ab8a
	rl h		;ab8c
	add ix,de		;ab8e
	djnz L_AB71		;ab90
	ex de,hl			;ab92
	pop hl			;ab93
	pop ix		;ab94
	ret			;ab96
busca_registro:		; HL = el registro de esta pantalla (0xCC8E) y A su edad; CF si esta
	ld de,(0cc8eh)		;ab97   ; 0xCC8E entrada del mapa
	ld hl,0d052h		;ab9b
	ld b,032h		;ab9e
L_ABA0:
	ld a,e			;aba0   ; la entrada del mapa coincide?
	cp (hl)			;aba1
	inc hl			;aba2
	jr nz,L_ABB4		;aba3
	ld a,d			;aba5
	cp (hl)			;aba6
	jr nz,L_ABB4		;aba7
	push hl			;aba9   ; la edad (byte 6)
	inc hl			;abaa
	inc hl			;abab
	inc hl			;abac
	inc hl			;abad
	inc hl			;abae
	ld a,(hl)			;abaf
	pop hl			;abb0
	dec hl			;abb1
	scf			;abb2   ; acarreo: si
	ret			;abb3
L_ABB4:
	inc hl			;abb4   ; el siguiente registro (7 bytes)
	inc hl			;abb5
	inc hl			;abb6
	inc hl			;abb7
	inc hl			;abb8
	inc hl			;abb9
	djnz L_ABA0		;abba
	or a			;abbc
	ret			;abbd
registro_de_pantalla:		; Si no esta, uno libre o el mas viejo y todos envejecen; si esta, envejecen los mas nuevos que el
	call busca_registro		;abbe   ; busca_registro: HL = el registro de esta pantalla
	jr c,L_ABCB		;abc1
	call envejece_todos		;abc3   ; envejece_todos: Todos los registros un punto mas viejos
	call registro_libre		;abc6   ; registro_libre: HL = un registro libre o, si no hay, el de mas edad
	jr L_ABD0		;abc9
L_ABCB:
	cp 0ffh		;abcb
	call nz,envejece_menores		;abcd   ; envejece_menores: Los registros con edad menor que C, un punto mas viejos
L_ABD0:
	ret			;abd0
registro_libre:		; HL = un registro libre o, si no hay, el de mas edad
	ld hl,0d052h		;abd1
	ld b,032h		;abd4
	ld c,000h		;abd6
	ld de,0d059h		;abd8
L_ABDB:
	xor a			;abdb   ; libre (entrada 0)?
	cp (hl)			;abdc
	inc hl			;abdd
	jr nz,L_ABE5		;abde
	cp (hl)			;abe0
	jr nz,L_ABE5		;abe1
	dec hl			;abe3
	ret			;abe4
L_ABE5:
	inc hl			;abe5
	inc hl			;abe6
	inc hl			;abe7
	inc hl			;abe8
	inc hl			;abe9
	ld a,(hl)			;abea   ; su edad
	inc hl			;abeb
	cp 0ffh		;abec   ; 0xFF: no se borra
	jr z,L_ABF6		;abee
	cp c			;abf0
	jr c,L_ABF6		;abf1
	ld c,a			;abf3   ; el mas viejo hasta ahora
	ld d,h			;abf4
	ld e,l			;abf5
L_ABF6:
	djnz L_ABDB		;abf6
	ex de,hl			;abf8
	ld de,0fff9h		;abf9
	add hl,de			;abfc
	ret			;abfd
envejece_todos:		; Todos los registros un punto mas viejos
	ld a,0feh		;abfe
envejece_menores:		; Los registros con edad menor que C, un punto mas viejos
	ld c,a			;ac00
	push ix		;ac01
	ld ix,0d052h		;ac03
	ld de,00007h		;ac07
	ld b,032h		;ac0a
L_AC0C:
	ld a,(ix+000h)		;ac0c   ; el tipo
	or a			;ac0f   ; libre?
	jr nz,L_AC18		;ac10
	ld a,(ix+001h)		;ac12   ; vacio: no cuenta
	or a			;ac15
	jr z,L_AC25		;ac16
L_AC18:
	ld a,(ix+006h)		;ac18   ; 0xFF: no envejece
	cp 0ffh		;ac1b
	jr z,L_AC25		;ac1d
	cp c			;ac1f
	jr nc,L_AC25		;ac20
	inc (ix+006h)		;ac22
L_AC25:
	add ix,de		;ac25
	djnz L_AC0C		;ac27
	pop ix		;ac29
	ret			;ac2b

; ----------------------------------------------------------------------
; DATOS firma: Una firma en katakana de media anchura: "*ﾖｼﾀﾞ ﾏﾘｺ*No.43363*"
;   (Yoshida Mariko); nadie la lee
;   0xac2c..0xac3f  (19 bytes)
DATA_firma:
	defb 02ah,0d6h,0bch,0c0h,0deh,020h,0cfh,0d8h,0bah,02ah,04eh,06fh,02eh,034h,033h,033h,036h,033h,02ah	; ac2c  *.... ...*No.43363*

; ----------------------------------------------------------------------
; DATOS mundo: El mundo: 508 entradas (separador 0xF0-0xFE con el mapa,
;   pantalla y sus objetos); tools/formatos.py lo recorre entero
;   0xac3f..0xbee3  (4772 bytes)
DATA_mundo:
	defb 0f0h,001h,000h,001h,0f0h,00ah,006h,002h,001h,001h,001h,001h,004h,005h,00bh,00dh	; ac3f  ................
	defb 015h,033h,006h,043h,007h,034h,00fh,044h,00fh,035h,00fh,045h,00fh,036h,00fh,046h	; ac4f  .3.C.4.D.5.E.6.F
	defb 08fh,042h,033h,01bh,042h,043h,01bh,0f0h,00bh,004h,075h,014h,015h,0f0h,00ch,003h	; ac5f  .B3.BC....u.....
	defb 045h,015h,015h,003h,0a5h,016h,015h,0f0h,00bh,004h,075h,017h,015h,0f0h,00dh,003h	; ac6f  E.........u.....
	defb 075h,018h,015h,023h,0e5h,006h,0f0h,00eh,000h,002h,0f0h,005h,004h,055h,003h,075h	; ac7f  u..#.........U.u
	defb 001h,001h,001h,002h,095h,004h,075h,001h,0f0h,000h,014h,0f0h,014h,017h,005h,012h	; ac8f  ......u.........
	defb 05ch,0a4h,01fh,0c5h,001h,000h,015h,0f0h,015h,017h,005h,06dh,0c5h,002h,000h,016h	; ac9f  \..........m....
	defb 0f0h,016h,017h,005h,022h,0c5h,003h,000h,017h,0f0h,014h,017h,005h,012h,05ch,0a4h	; acaf  ....".........\.
	defb 026h,0c5h,000h,018h,0f1h,036h,017h,005h,024h,0c5h,015h,047h,030h,048h,0b0h,0f0h	; acbf  &....6..$..G0H..
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,037h,012h,063h,040h,085h,01bh,040h	; accf  .........7.c@..@
	defb 095h,018h,040h,0b4h,016h,040h,0c4h,015h,00ch,000h,003h,0f0h,006h,004h,075h,002h	; acdf  ..@..@........u.
	defb 055h,001h,002h,002h,0f0h,00fh,00dh,006h,002h,029h,091h,0f0h,010h,028h,04eh,05eh	; acef  U........)...(N^
	defb 076h,0f0h,011h,02bh,00dh,0e5h,0f0h,012h,028h,08dh,0cbh,0d3h,0f0h,011h,02bh,0edh	; acff  v..+....(.....+.
	defb 0edh,0e5h,0f0h,013h,029h,059h,082h,040h,0b6h,09eh,0f0h,000h,004h,0f0h,006h,004h	; ad0f  ....)Y.@........
	defb 075h,002h,095h,001h,005h,004h,0f0h,017h,00eh,014h,018h,00dh,006h,002h,028h,07dh	; ad1f  u.............(}
	defb 0a5h,0f0h,018h,00eh,014h,018h,02ah,06dh,08dh,0a5h,0f0h,019h,00eh,014h,018h,028h	; ad2f  ......*m.......(
	defb 07dh,08dh,095h,015h,056h,008h,066h,008h,057h,008h,067h,088h,042h,057h,014h,042h	; ad3f  }...V.f.W.g.BW.B
	defb 067h,020h,0f0h,01ah,00eh,014h,018h,02ah,0a5h,0f0h,01bh,00eh,014h,018h,02ah,07bh	; ad4f  g .....*......*{
	defb 083h,0f0h,01ch,00eh,014h,018h,028h,075h,015h,0d4h,08fh,042h,0d4h,015h,000h,005h	; ad5f  ......(u...B....
	defb 0f0h,004h,004h,075h,006h,075h,001h,005h,004h,0f0h,000h,006h,0f0h,006h,004h,075h	; ad6f  ...u.u.........u
	defb 005h,075h,001h,001h,001h,0f0h,01dh,00dh,006h,002h,001h,004h,005h,0f0h,00dh,003h	; ad7f  .u..............
	defb 075h,019h,015h,0f0h,01eh,004h,075h,01ah,015h,0f0h,00ch,003h,045h,01bh,015h,003h	; ad8f  u.....u.....E...
	defb 0a5h,01ch,015h,0f0h,01fh,000h,007h,0f0h,005h,002h,055h,009h,075h,002h,001h,001h	; ad9f  ..........U.u...
	defb 001h,004h,095h,008h,075h,0f0h,000h,019h,0f0h,015h,017h,005h,025h,0c5h,000h,01ah	; adaf  ....u.......%...
	defb 0f0h,014h,017h,005h,012h,05ch,0a4h,022h,0c5h,00dh,000h,01bh,0f0h,016h,017h,005h	; adbf  .....\."........
	defb 026h,0c5h,000h,01ch,0f0h,015h,017h,005h,027h,0c5h,0f0h,000h,008h,0f0h,006h,004h	; adcf  &.......'.......
	defb 075h,007h,095h,001h,002h,002h,0f0h,020h,00dh,006h,002h,02bh,0e5h,015h,023h,08fh	; addf  u...... ...+..#.
	defb 042h,023h,019h,0f0h,010h,02ah,06eh,086h,0f0h,021h,02ah,07ch,084h,0f0h,022h,029h	; adef  B#...*n..!*|..")
	defb 049h,05bh,07ah,091h,0f0h,023h,006h,002h,02bh,00dh,005h,0f0h,0f0h,0f0h,0f0h,0f0h	; adff  I[z..#..+.......
	defb 0f0h,0f0h,0f0h,026h,00eh,040h,023h,017h,040h,034h,01bh,040h,045h,01bh,040h,056h	; ae0f  ...&.@#.@4.@E.@V
	defb 0b2h,015h,0c7h,0aeh,042h,0c7h,014h,0f0h,025h,00eh,041h,046h,001h,050h,002h,0f0h	; ae1f  ....B...%.AF.P..
	defb 024h,006h,003h,00eh,007h,001h,008h,009h,053h,063h,0f0h,000h,009h,0f0h,006h,004h	; ae2f  $.......Sc......
	defb 075h,007h,055h,001h,002h,012h,0f0h,027h,00dh,006h,002h,02bh,0edh,0edh,0e5h,0f0h	; ae3f  u.U....'...+....
	defb 028h,04ah,059h,06bh,08ah,0a4h,0f0h,029h,04ah,079h,05ch,093h,0f0h,02ah,02bh,0ebh	; ae4f  (JYk...)Jy\..*+.
	defb 0ebh,0f0h,02bh,028h,07ch,08ch,094h,0f0h,02ch,04ah,069h,08ah,091h,000h,00ah,0f0h	; ae5f  ..+(|...,Ji.....
	defb 004h,004h,075h,00bh,075h,001h,002h,012h,0f0h,000h,00bh,0f0h,006h,004h,075h,00ah	; ae6f  ..u.u.........u.
	defb 075h,001h,007h,008h,0f0h,02fh,00dh,006h,002h,044h,069h,0c3h,0f0h,031h,00eh,014h	; ae7f  u..../...Di..1..
	defb 012h,01ah,011h,044h,04ah,0b3h,0f0h,032h,036h,07bh,093h,0f0h,033h,00eh,014h,013h	; ae8f  ...DJ..26{..3...
	defb 01ah,011h,034h,086h,031h,011h,031h,011h,0f0h,034h,00eh,014h,012h,01ah,011h,044h	; ae9f  ..4.1.1..4.....D
	defb 029h,0b1h,000h,00eh,0f0h,037h,004h,075h,00fh,015h,001h,007h,008h,006h,002h,044h	; aeaf  )....7.u.......D
	defb 049h,0a2h,0f0h,035h,044h,05ah,031h,015h,0d4h,0bah,042h,0d4h,014h,000h,00ch,0f0h	; aebf  I..5DZ1...B.....
	defb 004h,004h,075h,00dh,075h,001h,007h,008h,0f0h,000h,00dh,0f0h,006h,004h,075h,00ch	; aecf  ..u.u.........u.
	defb 075h,001h,002h,012h,0f0h,027h,00dh,006h,002h,02ch,06ah,0a1h,0f0h,029h,02ch,059h	; aedf  u....'...,j..),Y
	defb 07bh,092h,0f0h,02dh,004h,075h,01dh,025h,02ch,08ah,0a1h,0f0h,02eh,050h,02ch,02ch	; aeef  {..-.u.%,....P,,
	defb 05bh,07ch,0a3h,015h,0b5h,009h,0c5h,009h,0b6h,009h,0c6h,089h,042h,0b5h,014h,042h	; aeff  [|..........B..B
	defb 0c5h,018h,0f0h,000h,01dh,0f0h,016h,017h,005h,050h,02ch,015h,005h,030h,006h,030h	; af0f  .........P,..0.0
	defb 015h,030h,016h,0b0h,02ch,06ah,08bh,0a9h,0c2h,0f0h,000h,00fh,0f0h,038h,004h,005h	; af1f  .0..,j.......8..
	defb 00eh,075h,00dh,001h,00ah,00ah,006h,003h,025h,0c5h,0f0h,039h,0f0h,03ah,00eh,040h	; af2f  .u......%..9.:.@
	defb 026h,020h,029h,0b1h,015h,058h,0beh,0f0h,03bh,00eh,04ah,058h,07ah,0a1h,0f0h,03ch	; af3f  & )..X....JXz..<
	defb 00eh,04ah,081h,0f0h,04fh,040h,075h,014h,040h,095h,01eh,040h,0a4h,014h,040h,0c4h	; af4f  .J..O@u.@..@..@.
	defb 01ah,0f0h,0f0h,0f0h,0f0h,0f0h,040h,00dh,006h,003h,0f0h,04ch,030h,06dh,085h,0f0h	; af5f  ......@....L0m..
	defb 042h,007h,030h,095h,0f0h,043h,04ah,06ah,082h,0f0h,044h,00eh,053h,091h,041h,055h	; af6f  B.0..CJj..D.S.AU
	defb 002h,020h,002h,041h,087h,001h,030h,003h,0f0h,045h,00eh,053h,092h,041h,025h,001h	; af7f  . .A..0..E.S.A%.
	defb 020h,002h,041h,0a7h,002h,010h,003h,0f0h,046h,030h,075h,0f0h,047h,0f0h,0f0h,0f0h	; af8f   .A.....F0u.G...
	defb 0f0h,048h,032h,036h,0f0h,04ah,00eh,02ah,083h,015h,094h,0bch,042h,094h,014h,0f0h	; af9f  .H26.J.*....B...
	defb 04bh,007h,02bh,05ah,072h,015h,064h,03ch,074h,0bch,042h,064h,014h,042h,074h,015h	; afaf  K.+Zr.d<t.Bd.Bt.
	defb 0f0h,04ch,030h,06dh,095h,0f0h,04dh,030h,05dh,07dh,095h,0f0h,04eh,015h,0e4h,011h	; afbf  .L0m..M0]}..N...
	defb 04fh,011h,0e5h,011h,05fh,011h,0e6h,011h,06fh,091h,034h,046h,031h,011h,031h,011h	; afcf  O..._...o.4F1.1.
	defb 0f0h,04fh,040h,085h,019h,040h,095h,01fh,040h,0b4h,014h,040h,0c4h,019h,0f0h,0f0h	; afdf  .O@..@..@..@....
	defb 0f0h,050h,00eh,00ch,040h,066h,023h,022h,035h,00ch,0f0h,051h,00eh,0f0h,04dh,030h	; afef  .P..@f#"5..Q..M0
	defb 06dh,085h,0f0h,053h,00eh,029h,063h,04ah,092h,0f0h,054h,00eh,053h,061h,0f0h,055h	; afff  m..S.)cJ..T.Sa.U
	defb 00eh,053h,0aah,050h,0f0h,056h,00eh,000h,0c7h,0f0h,057h,005h,075h,032h,065h,003h	; b00f  .S.P.V....W.u2e.
	defb 0f0h,000h,032h,0f0h,05ah,00dh,00bh,001h,002h,013h,001h,004h,025h,006h,002h,02bh	; b01f  ..2.Z.......%..+
	defb 0e5h,0f0h,05bh,006h,002h,02bh,00dh,0e5h,0f0h,05ch,02bh,0edh,0e5h,0f0h,05dh,02ah	; b02f  ..[..+...\+...]*
	defb 07eh,096h,0f0h,05eh,02bh,0e5h,0f0h,05ch,02ah,07eh,08eh,096h,0f0h,05fh,006h,002h	; b03f  ~..^+..\*~..._..
	defb 02bh,0edh,0e5h,0f0h,060h,02ah,08eh,096h,000h,033h,0f0h,004h,004h,075h,034h,075h	; b04f  +...`*...3...u4u
	defb 001h,002h,013h,0f0h,0f0h,026h,00ch,040h,023h,01bh,040h,034h,014h,040h,045h,014h	; b05f  .....&.@#.@4.@E.
	defb 040h,056h,019h,0f0h,064h,006h,003h,007h,001h,008h,020h,053h,031h,0f0h,065h,00eh	; b06f  @V..d..... S1.e.
	defb 033h,045h,001h,020h,003h,033h,097h,002h,020h,003h,053h,063h,0f0h,066h,0f0h,065h	; b07f  3E. .3.. .Sc.f.e
	defb 00eh,041h,046h,001h,060h,002h,053h,064h,0f0h,066h,0f0h,067h,006h,003h,007h,001h	; b08f  .AF.`.Sd.f.g....
	defb 008h,020h,015h,0e3h,036h,03fh,036h,0e4h,036h,04fh,036h,0e5h,036h,05fh,0b6h,053h	; b09f  . ..6?6.6O6.6_.S
	defb 04ah,0c3h,0f0h,068h,00ch,040h,096h,01fh,040h,0a5h,014h,040h,0b4h,014h,040h,0c3h	; b0af  J..h.@..@..@..@.
	defb 020h,0f0h,000h,038h,0f0h,006h,004h,075h,035h,075h,001h,009h,00fh,0f0h,06eh,00dh	; b0bf   ..8...u5u....n.
	defb 006h,002h,02eh,0e9h,0e3h,015h,047h,0b1h,042h,047h,014h,0f0h,06fh,02eh,009h,00ah	; b0cf  ......G.BG..o...
	defb 0e9h,0e2h,0f0h,070h,02eh,009h,009h,0eah,0e3h,0f0h,071h,02eh,00ah,001h,015h,0d4h	; b0df  ...p......q.....
	defb 0b9h,042h,0d4h,014h,000h,039h,0f0h,005h,004h,055h,03bh,075h,001h,009h,00fh,004h	; b0ef  .B...9...U.u....
	defb 095h,03ch,075h,0f0h,0f0h,078h,00eh,044h,0c1h,0f0h,079h,036h,07bh,083h,0f0h,07ah	; b0ff  .<u..x.D..y6{..z
	defb 00eh,014h,013h,01ah,011h,034h,0d6h,031h,019h,011h,0f0h,07bh,00eh,015h,0d5h,03ah	; b10f  .....4.1...{...:
	defb 0e5h,03bh,05fh,03bh,0d6h,03ah,0e6h,03bh,06fh,03bh,0d7h,03bh,0e7h,03bh,07fh,0bbh	; b11f  .._..:..o.......
	defb 036h,0a5h,000h,03dh,0f0h,004h,002h,075h,03eh,075h,01ah,001h,007h,015h,0f0h,000h	; b12f  6..=...u>u......
	defb 03ch,0f0h,006h,004h,075h,039h,095h,001h,007h,015h,0f0h,07ch,00dh,006h,002h,044h	; b13f  <...u9.....|...D
	defb 07ah,0c1h,0f0h,07dh,00eh,014h,013h,01ah,011h,044h,05ah,0b1h,0f0h,07eh,00eh,014h	; b14f  z..}.....DZ..~..
	defb 012h,01ah,011h,034h,0b4h,031h,011h,031h,011h,0f0h,07fh,007h,036h,06dh,075h,0f0h	; b15f  ...4.1.1....6mu.
	defb 080h,044h,059h,090h,0f0h,081h,00eh,01ah,011h,036h,055h,0f0h,082h,044h,039h,062h	; b16f  .DY......6U..D9b
	defb 000h,03fh,0f0h,004h,004h,075h,040h,075h,001h,007h,015h,0f0h,000h,03bh,0f0h,006h	; b17f  .?...u@u........
	defb 004h,075h,039h,055h,001h,00bh,00bh,0f0h,083h,00dh,006h,002h,046h,011h,0f0h,084h	; b18f  .u9U........F...
	defb 046h,019h,011h,0f0h,085h,046h,019h,011h,028h,086h,015h,077h,087h,042h,077h,020h	; b19f  F....F..(..w.Bw
	defb 0f0h,086h,046h,019h,011h,0f0h,087h,046h,019h,011h,0f0h,088h,046h,019h,011h,0f0h	; b1af  ..F....F....F...
	defb 089h,028h,0beh,0c6h,0f0h,08ah,006h,002h,015h,0a7h,006h,0a8h,08fh,029h,059h,080h	; b1bf  .(...........)Y.
	defb 040h,0b6h,09eh,040h,0c6h,015h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,026h,040h	; b1cf  @..@..........&@
	defb 023h,020h,040h,034h,01dh,040h,045h,014h,040h,056h,014h,0f0h,025h,00eh,041h,036h	; b1df  # @4.@E.@V..%.A6
	defb 001h,080h,002h,0f0h,024h,006h,003h,007h,001h,008h,020h,053h,032h,000h,037h,0f0h	; b1ef  ....$..... S2.7.
	defb 006h,004h,075h,035h,055h,001h,002h,013h,0f0h,027h,00dh,006h,002h,02bh,0edh,0e5h	; b1ff  ..u5U....'...+..
	defb 0f0h,028h,02ch,072h,0f0h,029h,02ch,069h,0a2h,0f0h,02ah,02bh,0ebh,0e3h,0f0h,02bh	; b20f  .(,r.),i..*+...+
	defb 04dh,05eh,094h,0f0h,08bh,050h,049h,049h,06ah,091h,031h,011h,031h,011h,015h,0b5h	; b21f  M^...PIIj.1.1...
	defb 009h,0c5h,009h,0b6h,009h,0c6h,089h,042h,0b5h,018h,042h,0c5h,01ah,00ch,000h,034h	; b22f  .......B..B....4
	defb 0f0h,006h,004h,075h,033h,075h,001h,001h,014h,0f1h,001h,00dh,006h,002h,001h,004h	; b23f  ...u3u..........
	defb 025h,004h,085h,046h,015h,0f1h,002h,015h,057h,031h,0a7h,0b1h,042h,057h,014h,042h	; b24f  %..F....W1..BW.B
	defb 0a7h,014h,0f1h,003h,003h,045h,047h,015h,003h,0a5h,048h,015h,0f1h,004h,004h,075h	; b25f  .....EG...H....u
	defb 049h,015h,0f1h,005h,000h,035h,0f0h,005h,004h,055h,037h,075h,001h,001h,014h,002h	; b26f  I....5...U7u....
	defb 095h,038h,075h,014h,000h,046h,0f0h,014h,017h,005h,040h,0b6h,014h,012h,05ch,0a4h	; b27f  .8u..F....@...\.
	defb 06dh,0c5h,00ah,000h,047h,0f0h,015h,017h,005h,026h,0c5h,000h,048h,0f0h,016h,017h	; b28f  m...G....&..H...
	defb 005h,023h,0c5h,00eh,000h,049h,0f0h,014h,017h,005h,012h,05ch,0a4h,025h,0c5h,000h	; b29f  .#...I.....\.%..
	defb 040h,0f0h,006h,004h,075h,03fh,075h,001h,001h,014h,0f1h,006h,00dh,006h,002h,001h	; b2af  @...u?u.........
	defb 004h,025h,0f1h,007h,003h,035h,04ah,015h,003h,0b5h,04bh,015h,0f1h,008h,0f1h,009h	; b2bf  .%...5J...K.....
	defb 015h,0d5h,039h,0e5h,039h,05fh,039h,0d6h,039h,0e6h,039h,06fh,039h,0e2h,039h,02fh	; b2cf  ..9.9_9.9.9o9.9/
	defb 039h,0e3h,039h,03fh,0b9h,042h,0e3h,01ah,0f1h,00ah,004h,075h,04ch,015h,0f0h,000h	; b2df  9.9?.B.....uL...
	defb 04ah,0f0h,016h,017h,005h,06dh,0c5h,00fh,000h,04bh,0f0h,015h,017h,005h,027h,0c5h	; b2ef  J....m...K....'.
	defb 000h,04ch,0f1h,036h,017h,005h,022h,0c5h,010h,015h,047h,030h,048h,0b0h,0f0h,0f0h	; b2ff  .L.6.."...G0H...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,037h,012h,063h,040h,095h,01ah,040h,0a5h	; b30f  ........7.c@..@.
	defb 016h,040h,0c4h,01dh,040h,0d4h,01dh,00ch,000h,03eh,0f0h,006h,004h,075h,03dh,075h	; b31f  .@..@....>...u=u
	defb 001h,00ch,00ch,0f0h,08ch,00dh,006h,002h,034h,021h,031h,011h,031h,011h,0f0h,08dh	; b32f  ........4!1.1...
	defb 034h,086h,031h,011h,031h,011h,0f0h,08eh,032h,076h,000h,041h,0f0h,08fh,003h,074h	; b33f  4.1.1...2v.A...t
	defb 042h,015h,001h,00ch,00ch,006h,002h,0f0h,090h,034h,0d1h,031h,011h,031h,011h,0f0h	; b34f  B........4.1.1..
	defb 0f1h,018h,000h,063h,0f1h,019h,043h,066h,02ah,03ch,043h,0b6h,03dh,046h,0f1h,01ah	; b35f  ...c..Cf*<C.=F..
	defb 043h,066h,055h,046h,015h,095h,03ch,0a5h,03ch,096h,03ch,0a6h,0bch,042h,095h,01ch	; b36f  CfUF..<.<.<..B..
	defb 042h,0a5h,015h,0f1h,01bh,043h,0a6h,07dh,03ch,015h,025h,03ch,035h,03ch,026h,03ch	; b37f  B....C.}<.%<5<&<
	defb 036h,0bch,042h,025h,01eh,042h,035h,019h,0f1h,01ch,043h,046h,055h,050h,043h,0a6h	; b38f  6.B%.B5...CFUPC.
	defb 018h,032h,0f1h,01dh,041h,053h,001h,040h,001h,043h,065h,055h,03ch,043h,095h,0aah	; b39f  .2..AS.@.CeU<C..
	defb 046h,0f1h,01eh,039h,073h,000h,0e8h,0f1h,01fh,00dh,0f1h,020h,040h,055h,019h,040h	; b3af  F..9s...... @U.@
	defb 083h,015h,040h,0c4h,019h,0f1h,021h,040h,044h,019h,040h,072h,014h,040h,0b1h,019h	; b3bf  ..@...!@D.@r.@..
	defb 040h,0a5h,017h,040h,0e4h,019h,0f1h,022h,040h,023h,01ah,040h,033h,01bh,040h,043h	; b3cf  @..@..."@#.@3.@C
	defb 01bh,040h,055h,015h,040h,065h,020h,040h,075h,015h,0f1h,023h,015h,002h,02dh,012h	; b3df  .@U.@e @u..#..-.
	defb 02dh,003h,02dh,013h,02dh,004h,02dh,014h,0adh,007h,039h,085h,0f1h,024h,03bh,011h	; b3ef  -.-.-.-...9..$..
	defb 031h,011h,031h,011h,0f1h,025h,03dh,022h,0f1h,026h,038h,07dh,095h,0f1h,027h,015h	; b3ff  1.1..%=".&8}..'.
	defb 085h,03ch,095h,03ch,086h,03ch,096h,0bch,042h,085h,01bh,042h,095h,01bh,040h,0b4h	; b40f  .<.<.<..B..B..@.
	defb 01fh,040h,0c4h,019h,0f1h,022h,040h,023h,020h,040h,043h,01bh,040h,055h,014h,040h	; b41f  .@..."@# @C.@U.@
	defb 075h,015h,000h,05ah,0f1h,029h,0f1h,02ah,0f1h,02bh,000h,042h,0f1h,026h,004h,005h	; b42f  u..Z.).*.+.B.&..
	defb 041h,074h,001h,010h,016h,006h,006h,00dh,0f1h,02dh,038h,085h,0f1h,02eh,02ah,04ah	; b43f  At.......-8...*J
	defb 05ah,0aah,0b2h,0f1h,02fh,007h,038h,085h,0f1h,030h,03dh,019h,0e1h,0f1h,031h,015h	; b44f  Z.../.8..0=...1.
	defb 055h,03ch,065h,03ch,056h,03ch,066h,0bch,042h,055h,099h,042h,065h,021h,00ch,038h	; b45f  U<e<V<f.BU.Be!.8
	defb 083h,0f1h,032h,025h,0e5h,0f1h,033h,00ch,006h,005h,001h,012h,028h,03ah,019h,011h	; b46f  ..2%..3.....(:..
	defb 00fh,0b5h,01ch,011h,065h,011h,015h,05fh,03ch,06fh,0bch,000h,0dch,0f0h,057h,005h	; b47f  ....e.._<o....W.
	defb 075h,064h,055h,00ah,0f1h,035h,0f0h,000h,064h,0f0h,091h,00dh,00bh,001h,00ch,021h	; b48f  udU..5..d......!
	defb 001h,004h,026h,006h,002h,0f0h,092h,032h,06eh,096h,015h,075h,00fh,085h,00fh,076h	; b49f  ..&....2n..u...v
	defb 017h,086h,097h,042h,075h,015h,042h,085h,014h,0f0h,093h,034h,094h,031h,019h,011h	; b4af  ...Bu.B....4.1..
	defb 0f0h,094h,055h,0edh,0e5h,0f0h,095h,034h,0d1h,031h,019h,011h,000h,065h,0f0h,004h	; b4bf  ..U....4.1...e..
	defb 004h,075h,066h,075h,000h,066h,0f0h,006h,004h,075h,065h,075h,0f1h,00bh,00dh,001h	; b4cf  .ufu.f...ueu....
	defb 001h,01dh,001h,004h,026h,006h,002h,0f1h,00ch,003h,045h,06eh,015h,003h,0a5h,06fh	; b4df  ....&.....En...o
	defb 015h,0f1h,00dh,004h,075h,070h,015h,0f1h,00eh,015h,075h,008h,085h,008h,076h,008h	; b4ef  ....up....u...v.
	defb 086h,088h,042h,075h,014h,042h,085h,016h,0f1h,00ch,003h,045h,071h,015h,003h,0a5h	; b4ff  ..Bu.B.....Eq...
	defb 072h,015h,0f1h,00fh,015h,0d4h,088h,042h,0d4h,019h,000h,067h,0f0h,005h,002h,055h	; b50f  r......B...g...U
	defb 068h,075h,015h,004h,095h,069h,075h,000h,06eh,0f2h,027h,017h,005h,01fh,0c5h,011h	; b51f  hu...iu.n.'.....
	defb 000h,06fh,0f2h,02ah,017h,005h,027h,0c5h,000h,070h,0f2h,026h,017h,005h,012h,05bh	; b52f  .o.*..'..p.&...[
	defb 0a3h,06eh,0c5h,012h,000h,071h,0f2h,02ah,017h,005h,026h,0c5h,000h,072h,0f2h,027h	; b53f  .n...q.*..&..r.'
	defb 017h,005h,025h,0c5h,000h,06bh,0f0h,006h,004h,075h,06ah,055h,0f1h,00bh,00dh,001h	; b54f  ..%..k...ujU....
	defb 001h,01dh,001h,004h,026h,006h,002h,0f1h,010h,055h,0e5h,0f1h,00eh,015h,075h,008h	; b55f  ....&....U....u.
	defb 076h,008h,085h,008h,086h,088h,0f1h,00ch,003h,045h,073h,015h,003h,0a5h,074h,015h	; b56f  v........Es...t.
	defb 0f1h,010h,0f1h,011h,038h,0a5h,040h,0c6h,019h,0f0h,0f0h,0f0h,0f0h,0f0h,0f2h,02bh	; b57f  ....8.@........+
	defb 012h,08ch,0b4h,007h,021h,0c5h,017h,0f0h,0f0h,0f2h,02bh,012h,08ch,0b4h,007h,022h	; b58f  ....!.....+...."
	defb 0c5h,016h,0f0h,000h,073h,0f2h,02ah,017h,005h,01fh,0c5h,013h,000h,074h,0f2h,027h	; b59f  ....s.*......t.'
	defb 017h,005h,019h,0c5h,000h,069h,0f0h,006h,004h,075h,067h,095h,0f0h,096h,00dh,001h	; b5af  .....i...ug.....
	defb 00dh,01eh,001h,004h,026h,006h,002h,055h,0edh,0e5h,0f0h,097h,055h,00dh,0e5h,0f2h	; b5bf  ....&..U....U...
	defb 002h,055h,0ebh,0e3h,0f2h,003h,055h,00bh,003h,0f0h,098h,032h,086h,0f0h,099h,004h	; b5cf  .U....U....2....
	defb 075h,076h,015h,055h,00dh,0e5h,0f2h,002h,055h,0ebh,0ebh,0e3h,0f2h,004h,00ch,015h	; b5df  uv.U....U.......
	defb 045h,008h,085h,008h,095h,008h,0b5h,088h,06bh,045h,014h,06bh,085h,014h,06bh,095h	; b5ef  E.......kE.k..k.
	defb 020h,06bh,0b5h,014h,000h,076h,0f2h,02fh,017h,005h,023h,0c5h,018h,015h,047h,038h	; b5ff   k...v./..#...G8
	defb 048h,0b8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f2h,02bh,012h,08ch,0b4h	; b60f  H...........+...
	defb 007h,040h,0b6h,014h,040h,0c6h,014h,040h,0d6h,018h,0f0h,077h,00ch,040h,022h,014h	; b61f  .@..@..@...w.@".
	defb 040h,032h,014h,040h,042h,014h,040h,054h,01bh,040h,064h,01bh,040h,074h,01dh,0f0h	; b62f  @2.@B.@T.@d.@t..
	defb 0a3h,036h,055h,0f0h,0a4h,00eh,014h,015h,01ah,011h,044h,0c2h,0f0h,0a5h,0f0h,079h	; b63f  .6U.......D....y
	defb 034h,05ch,0a4h,031h,019h,011h,0f0h,07dh,00eh,014h,013h,01ah,011h,044h,04ah,0c1h	; b64f  4\.1...}.....DJ.
	defb 0f0h,0a6h,015h,047h,033h,048h,0bbh,055h,0e9h,0e1h,000h,082h,0f2h,005h,00eh,01ah	; b65f  ...G3H.U........
	defb 011h,006h,002h,003h,075h,083h,075h,0f2h,006h,00ch,015h,035h,034h,036h,0bch,042h	; b66f  ....u.u....546.B
	defb 036h,017h,036h,09dh,0adh,0b5h,000h,06ch,0f0h,006h,004h,075h,06ah,095h,0f0h,09fh	; b67f  6.6....l...uj...
	defb 00dh,001h,007h,01fh,006h,002h,036h,0a3h,0f0h,07eh,00eh,014h,012h,01ah,011h,044h	; b68f  ......6..~.....D
	defb 02bh,09ah,0c1h,0f0h,0a0h,00eh,01ah,011h,036h,093h,0f0h,0a1h,007h,036h,09ch,0a4h	; b69f  +.......6....6..
	defb 0f0h,07dh,00eh,014h,013h,01ah,011h,036h,06dh,095h,0f0h,0a2h,036h,09bh,0abh,0b3h	; b6af  .}.....6m...6...
	defb 0f0h,0a7h,007h,0f0h,07eh,00eh,014h,012h,01ah,011h,0f0h,0a8h,00ch,015h,085h,033h	; b6bf  ....~..........3
	defb 095h,033h,0a5h,033h,086h,03bh,096h,03bh,0a6h,0bbh,042h,085h,018h,042h,095h,020h	; b6cf  .3.3......B..B.
	defb 042h,0a5h,01fh,0f0h,000h,083h,0f2h,007h,00eh,001h,013h,023h,006h,004h,01ah,011h	; b6df  B..........#....
	defb 003h,075h,082h,075h,0f2h,008h,04ch,0c5h,000h,068h,0f0h,006h,004h,075h,067h,075h	; b6ef  .u.u..L..h...ugu
	defb 0f0h,09ah,00dh,001h,00eh,010h,006h,002h,03ch,0e2h,0f0h,09bh,03ch,009h,0e1h,0f0h	; b6ff  ........<...<...
	defb 09ch,03ch,0e9h,0e1h,0f0h,09dh,04bh,011h,018h,067h,01ch,077h,01ch,087h,01ch,097h	; b70f  .<....K..g.w....
	defb 01ch,068h,001h,078h,001h,088h,001h,098h,081h,03ch,009h,0e2h,0f0h,09bh,03ch,0e1h	; b71f  .h.x.....<....<.
	defb 0f0h,09eh,03ch,001h,000h,06ah,0f0h,005h,004h,055h,06bh,075h,002h,095h,06ch,075h	; b72f  ..<..j...Uku..lu
	defb 016h,0f0h,0f0h,0aah,00ch,040h,096h,01bh,040h,0a6h,019h,0f0h,0abh,00ch,015h,032h	; b73f  .....@..@......2
	defb 01bh,042h,09bh,042h,032h,020h,042h,042h,014h,04ah,04ch,07dh,0a4h,0f0h,0ach,018h	; b74f  .B.B2 BB.JL}....
	defb 078h,03eh,088h,03eh,098h,0beh,0f0h,0adh,057h,06dh,075h,0f0h,0aeh,03eh,05ch,066h	; b75f  x>.>....Wmu..>\f
	defb 000h,061h,0f0h,0afh,006h,003h,00dh,001h,00fh,011h,04ah,0c2h,040h,036h,020h,00ch	; b76f  .a........J.@6 .
	defb 0f0h,0b0h,057h,07dh,0a5h,0f0h,0b1h,04ah,07ah,093h,0f0h,0b2h,01bh,017h,04eh,087h	; b77f  ..W}...Jz.....N.
	defb 05dh,032h,0f0h,0b3h,057h,09dh,0a5h,0f0h,0b4h,000h,078h,0f0h,0b5h,004h,0a5h,079h	; b78f  ]2..W.....x....y
	defb 0a5h,0f0h,0b6h,040h,036h,018h,040h,074h,019h,040h,0b6h,01ah,0f0h,0dah,040h,033h	; b79f  ...@6.@t.@....@3
	defb 01bh,040h,043h,01dh,040h,064h,014h,040h,074h,014h,0f0h,0b8h,007h,034h,093h,031h	; b7af  .@C.@d.@t....4.1
	defb 019h,011h,000h,07ah,0f0h,0b9h,004h,054h,07bh,0a5h,0f0h,0bah,01bh,017h,04eh,037h	; b7bf  ...z...T{.....N7
	defb 066h,028h,04eh,087h,017h,032h,0f0h,0bbh,03eh,04eh,0a6h,0f0h,0bch,053h,0c2h,018h	; b7cf  f(N..2..>N...S..
	defb 097h,0beh,042h,097h,020h,000h,07dh,0f0h,0bdh,007h,004h,044h,07ch,0a5h,0f0h,0beh	; b7df  ..B. .}....D|...
	defb 01bh,017h,032h,046h,0f0h,0d1h,01bh,017h,053h,032h,0f0h,0c0h,032h,044h,015h,025h	; b7ef  ..2F....S2..2D.%
	defb 0bch,042h,025h,01ah,0f0h,0c1h,02fh,086h,002h,034h,00ch,0f0h,0c2h,007h,0f0h,0c3h	; b7ff  .B%.../..4......
	defb 057h,05ch,074h,0f0h,0c4h,041h,054h,002h,020h,001h,041h,086h,001h,020h,002h,01bh	; b80f  W\t..AT. .A.. ..
	defb 017h,0f0h,0c5h,03eh,06dh,085h,0f0h,0c6h,015h,0e3h,013h,03fh,013h,0e4h,00bh,04fh	; b81f  ...>m......?...O
	defb 00bh,0e5h,013h,05fh,013h,0e6h,00bh,06fh,093h,01bh,017h,04eh,057h,052h,032h,0f0h	; b82f  ..._...o...NWR2.
	defb 0c7h,040h,0b3h,014h,040h,0c3h,014h,015h,084h,003h,094h,003h,085h,013h,095h,013h	; b83f  .@..@...........
	defb 086h,00bh,096h,08bh,042h,084h,017h,042h,094h,016h,00ch,0f0h,0c8h,029h,04ah,06dh	; b84f  ....B..B.....)Jm
	defb 07bh,0a4h,0f0h,0dbh,01bh,017h,007h,04eh,077h,05dh,032h,053h,042h,0f0h,0cah,007h	; b85f  {......Nw]2SB...
	defb 03eh,09eh,0b6h,0f0h,0b0h,057h,05dh,095h,0f0h,0b2h,01bh,017h,000h,079h,0f0h,0b5h	; b86f  >....W]......y..
	defb 004h,0a5h,078h,0a5h,0f0h,0ceh,01eh,035h,0f0h,0cfh,007h,0f0h,0d0h,01bh,017h,04eh	; b87f  ..x....5.......N
	defb 047h,055h,03ch,04eh,0b7h,0aah,032h,0f0h,0d1h,01bh,017h,015h,0c7h,003h,0c8h,08bh	; b88f  GU<N..2.........
	defb 04eh,077h,05ah,03ch,06ah,0c7h,0f0h,0cah,007h,057h,085h,0f0h,0d3h,057h,075h,0f0h	; b89f  NwZ<j....W...Wu.
	defb 0d0h,01bh,017h,04eh,047h,055h,032h,04eh,0b7h,077h,03ch,0f0h,0b0h,057h,05dh,095h	; b8af  ...NGU2N.w<..W].
	defb 000h,07ch,0f0h,0b5h,004h,0a5h,07dh,044h,0f0h,0d7h,022h,025h,008h,047h,011h,015h	; b8bf  .|....}D.."%.G..
	defb 047h,01dh,057h,01dh,067h,01dh,077h,01dh,087h,01dh,097h,01dh,0a7h,01dh,0b7h,09dh	; b8cf  G.W.g.w.........
	defb 00ch,0f0h,0b0h,053h,04ah,06bh,07ah,093h,000h,07bh,0f0h,0b5h,004h,0a5h,07ah,054h	; b8df  ...SJkz..{....zT
	defb 0f0h,0dah,00ch,02fh,032h,001h,032h,0f0h,0dbh,01bh,017h,007h,0f0h,0dch,0f0h,0cah	; b8ef  .../2.2.........
	defb 007h,053h,089h,0b3h,0f0h,0deh,033h,094h,001h,040h,002h,01bh,017h,04eh,077h,05ch	; b8ff  .S....3..@...Nw\
	defb 032h,00eh,0f0h,0dfh,033h,036h,002h,020h,002h,033h,075h,001h,030h,002h,033h,0a5h	; b90f  2...36. .3u.0.3.
	defb 002h,030h,003h,01bh,017h,00eh,0f0h,0e0h,041h,075h,002h,030h,002h,02fh,0c5h,002h	; b91f  .0......Au.0./..
	defb 033h,01bh,017h,00eh,00ch,000h,062h,0f0h,0e1h,00dh,006h,003h,01bh,017h,00eh,04eh	; b92f  3.....b........N
	defb 0c1h,07fh,032h,0f0h,0e2h,033h,057h,002h,030h,002h,033h,0b4h,001h,030h,003h,01bh	; b93f  ..2..3W.0.3..0..
	defb 017h,00eh,0f0h,0e3h,033h,053h,001h,050h,001h,01bh,017h,00eh,006h,003h,0f0h,0e4h	; b94f  ....3S.P........
	defb 00ch,006h,005h,001h,012h,029h,009h,03ah,019h,019h,019h,011h,010h,001h,01ch,011h	; b95f  .....).:........
	defb 015h,003h,013h,03fh,013h,004h,00bh,04fh,00bh,005h,013h,05fh,013h,006h,00bh,06fh	; b96f  ...?...O..._...o
	defb 00bh,007h,013h,07fh,093h,000h,0ddh,0f0h,057h,005h,075h,096h,055h,006h,0f0h,000h	; b97f  ........W.u.U...
	defb 096h,0f1h,054h,00dh,00bh,001h,001h,018h,001h,008h,01ch,001h,011h,017h,001h,004h	; b98f  ..T.............
	defb 027h,006h,007h,0f1h,055h,004h,075h,0aah,015h,0f1h,056h,003h,045h,0abh,015h,003h	; b99f  '...U.u...V.E...
	defb 0a5h,0ach,015h,0f1h,055h,004h,075h,0adh,015h,0f1h,057h,006h,007h,000h,097h,0f0h	; b9af  ....U.u...W.....
	defb 004h,004h,075h,098h,075h,0f0h,000h,0aah,0f2h,028h,017h,005h,012h,04bh,083h,01fh	; b9bf  ..u.u....(...K..
	defb 0c5h,014h,000h,0abh,0f2h,029h,017h,005h,06eh,0c5h,019h,000h,0ach,0f2h,02eh,017h	; b9cf  .....)..n.......
	defb 005h,026h,0c5h,000h,0adh,0f2h,028h,017h,005h,012h,04bh,083h,025h,0c5h,000h,0a0h	; b9df  .&....(...K.%...
	defb 0f0h,006h,004h,075h,09fh,075h,0f1h,058h,00dh,006h,007h,001h,004h,027h,0f1h,056h	; b9ef  ...u.u.X.....'.V
	defb 003h,045h,0aeh,015h,003h,0a5h,0afh,015h,0f1h,055h,004h,075h,0b0h,015h,0f1h,059h	; b9ff  .E.......U.u...Y
	defb 0f0h,000h,0b0h,0f2h,028h,017h,005h,012h,04bh,083h,062h,0c5h,000h,0aeh,0f2h,02eh	; ba0f  ....(...K.b.....
	defb 017h,005h,027h,0c5h,000h,0afh,0f2h,02ch,017h,005h,012h,05ch,0a4h,03fh,0c5h,015h	; ba1f  ..'....,...\.?..
	defb 047h,038h,048h,0b8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f2h,02dh,040h	; ba2f  G8H...........-@
	defb 0c4h,023h,012h,063h,00ch,0f1h,03ch,059h,021h,031h,019h,011h,0f1h,039h,02dh,0ebh	; ba3f  .#.c..<Y!1...9-.
	defb 0e3h,0f1h,03dh,059h,0d1h,031h,019h,011h,000h,099h,0f0h,005h,004h,055h,09ah,075h	; ba4f  ..=Y.1.......U.u
	defb 004h,095h,09bh,075h,0f0h,000h,098h,0f0h,006h,004h,075h,097h,075h,0f1h,038h,00dh	; ba5f  ...u......u.u.8.
	defb 006h,007h,001h,011h,017h,0f1h,039h,02dh,0ebh,0e3h,0f1h,03ah,02dh,00bh,003h,0f1h	; ba6f  ......9-...:-...
	defb 039h,059h,0a4h,031h,019h,011h,0f1h,03bh,007h,0f0h,0f1h,044h,0f1h,045h,006h,007h	; ba7f  9Y.1.......D.E..
	defb 035h,093h,0f1h,042h,00eh,059h,0d1h,031h,019h,011h,000h,09ch,0f0h,005h,002h,055h	; ba8f  5..B.Y.1.......U
	defb 09dh,075h,017h,004h,095h,09eh,075h,0f0h,0f0h,0f0h,000h,09ah,0f0h,006h,004h,075h	; ba9f  .u....u........u
	defb 099h,055h,0f1h,03eh,00dh,006h,007h,035h,0a3h,0f1h,043h,006h,007h,059h,091h,031h	; baaf  .U.>...5..C..Y.1
	defb 019h,011h,0f2h,016h,007h,0f1h,046h,006h,003h,00eh,007h,0f1h,047h,00eh,0f1h,04ah	; babf  ......F.....G..J
	defb 030h,044h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,046h,006h,003h,00eh,007h,0f1h,047h,00eh	; bacf  0D......F.....G.
	defb 053h,05eh,0a6h,0f1h,048h,00eh,041h,046h,001h,060h,001h,053h,059h,091h,0f1h,049h	; badf  S^..H.AF.`.SY..I
	defb 00eh,053h,049h,06bh,09ch,0c2h,0f0h,024h,007h,0f0h,000h,09bh,0f0h,006h,004h,075h	; baef  .SIk...$.......u
	defb 099h,095h,0f1h,03eh,00dh,006h,007h,056h,0e3h,0f1h,03ah,032h,086h,0f1h,039h,058h	; baff  ...>...V..:2..9X
	defb 0a3h,0f1h,03fh,00eh,03ch,009h,0e9h,0e3h,0f1h,040h,00eh,0f1h,041h,03ch,0e9h,0e0h	; bb0f  ..?.<....@..A<..
	defb 0f1h,042h,00eh,006h,007h,059h,0d1h,031h,011h,031h,011h,000h,09fh,0f0h,004h,004h	; bb1f  .B...Y.1.1......
	defb 075h,0a0h,075h,0f1h,03ch,023h,035h,01ch,0f2h,00ch,03ch,009h,0e1h,0f2h,00dh,03ch	; bb2f  u.u.<#5...<....<
	defb 009h,0e2h,0f2h,00eh,006h,007h,015h,0d3h,03eh,0d4h,03eh,0d5h,03eh,067h,0a7h,042h	; bb3f  ........>.>.>g.B
	defb 0d5h,018h,000h,09dh,0f0h,006h,004h,075h,09ch,055h,0f1h,038h,00eh,00dh,006h,007h	; bb4f  .......u.U.8....
	defb 056h,0edh,0e5h,0f1h,039h,00eh,056h,0ebh,0e3h,0f2h,009h,006h,007h,03ch,0e9h,0ebh	; bb5f  V...9.V......<..
	defb 0e5h,0f2h,00ah,035h,071h,0f2h,00bh,035h,075h,0f1h,03bh,007h,035h,099h,073h,0f2h	; bb6f  ...5q..5u...5.s.
	defb 014h,00ch,018h,0a8h,03eh,0b8h,03eh,0c8h,0beh,041h,064h,001h,040h,002h,040h,025h	; bb7f  ....>.>..Ad.@.@%
	defb 01eh,040h,035h,014h,0f1h,047h,053h,0a9h,0bch,04eh,062h,0f2h,015h,006h,003h,007h	; bb8f  .@5..GS..Nb.....
	defb 030h,03ah,0d2h,0f0h,0f0h,0f0h,026h,00ch,040h,023h,024h,040h,045h,0a8h,053h,0abh	; bb9f  0:....&.@#$@E.S.
	defb 065h,0f0h,064h,006h,003h,007h,053h,03ch,0a3h,0f2h,00fh,053h,059h,0a1h,0f1h,047h	; bbaf  e.d...S<...SY..G
	defb 0f2h,010h,00ch,040h,084h,01dh,040h,094h,020h,040h,0b3h,014h,040h,0c3h,014h,0f2h	; bbbf  ...@..@. @..@...
	defb 011h,00ch,02fh,092h,001h,037h,0f2h,012h,053h,099h,07eh,0c4h,0f2h,013h,007h,030h	; bbcf  ../..7..S.~....0
	defb 06ch,074h,0f0h,000h,09eh,0f0h,006h,004h,075h,09ch,095h,0f1h,050h,00eh,00dh,006h	; bbdf  lt......u...P...
	defb 007h,033h,0a6h,001h,010h,004h,059h,021h,031h,019h,011h,0f1h,051h,00eh,058h,075h	; bbef  .3....Y!1...Q.Xu
	defb 0f1h,052h,00eh,03ch,009h,0e2h,041h,0a5h,002h,060h,002h,0f1h,04ch,00eh,03ch,0e9h	; bbff  .R.<..A..`..L.<.
	defb 0e2h,033h,055h,002h,030h,003h,033h,094h,001h,040h,004h,0f1h,04eh,00eh,058h,0a5h	; bc0f  .3U.0.3..@..N.X.
	defb 0f1h,04bh,00eh,059h,0b6h,031h,011h,0f1h,04ch,00eh,03ch,009h,0e3h,041h,067h,002h	; bc1f  .K.Y.1..L.<..Ag.
	defb 040h,002h,033h,0a4h,001h,040h,003h,0f1h,053h,00eh,058h,0b5h,033h,046h,001h,010h	; bc2f  @.3..@..S.X.3F..
	defb 002h,0f2h,017h,054h,011h,015h,0d4h,007h,0e4h,007h,04fh,007h,0d5h,007h,0e5h,007h	; bc3f  ...T......O.....
	defb 05fh,007h,0d6h,007h,0e6h,007h,06fh,087h,064h,0c5h,000h,0deh,0f0h,057h,005h,075h	; bc4f  _.....o.d....W.u
	defb 0c8h,065h,007h,0f0h,000h,0c8h,0f1h,06fh,00dh,00bh,001h,00ch,019h,006h,007h,000h	; bc5f  .e.....o........
	defb 0c9h,0f1h,070h,003h,074h,0cah,015h,006h,007h,0f1h,071h,063h,0c5h,0f0h,0f1h,019h	; bc6f  ..p.t.....qc....
	defb 0f1h,027h,040h,0b4h,024h,040h,0c4h,024h,040h,0d4h,020h,040h,076h,024h,040h,086h	; bc7f  .'@.$@.$@. @v$@.
	defb 024h,040h,096h,024h,0f1h,05eh,052h,040h,055h,032h,052h,090h,0aah,028h,052h,0c0h	; bc8f  $@.$.^R@U2R..(R.
	defb 00fh,028h,0f1h,024h,05eh,029h,0d1h,0f1h,031h,00ch,015h,065h,03ch,066h,0bch,042h	; bc9f  .(.$^)..1..e<f.B
	defb 066h,017h,051h,079h,089h,091h,0f1h,05fh,052h,0a0h,055h,032h,0f1h,060h,05ch,083h	; bcaf  f.Qy..._R.U2.`\.
	defb 052h,0a0h,055h,032h,0f1h,061h,050h,05bh,009h,015h,004h,03ch,005h,03ch,006h,03ch	; bcbf  R.U2.aP[...<.<.<
	defb 04fh,03ch,05fh,03ch,06fh,0bch,05bh,085h,05ah,011h,0f1h,062h,00ch,048h,011h,02fh	; bccf  O<_<o.[.Z..b.H./
	defb 025h,001h,035h,02fh,0c5h,002h,036h,015h,047h,02dh,057h,02dh,067h,02dh,077h,02dh	; bcdf  %.5/..6.G-W-g-w-
	defb 087h,02dh,097h,02dh,0a7h,0adh,0f0h,0f1h,05ch,007h,015h,0c7h,03ch,0c8h,0bch,0f1h	; bcef  .-.-....\...<...
	defb 02dh,0f1h,02fh,007h,0f1h,025h,05dh,055h,0f1h,02dh,037h,085h,05ah,011h,0f1h,024h	; bcff  -./..%]U.-7.Z..$
	defb 052h,040h,05fh,01eh,052h,090h,06bh,028h,0f1h,02dh,015h,04fh,03ch,05fh,03ch,06fh	; bd0f  R@_.R.k(.-.O<_<o
	defb 0bch,051h,049h,069h,079h,0b1h,0f1h,027h,00ch,040h,0b4h,014h,040h,0c4h,014h,040h	; bd1f  .QIiy..'.@..@..@
	defb 0d4h,014h,015h,095h,03ch,096h,0bch,042h,096h,020h,0f1h,063h,040h,096h,01ah,00ch	; bd2f  ....<..B. .c@...
	defb 0f0h,0f1h,05dh,007h,040h,024h,019h,040h,034h,01ah,040h,044h,019h,040h,056h,019h	; bd3f  ..].@$.@4.@D.@V.
	defb 040h,066h,019h,040h,076h,019h,00ch,0f1h,022h,040h,023h,017h,040h,033h,01bh,040h	; bd4f  @f.@v..."@#.@3.@
	defb 043h,01bh,040h,055h,015h,040h,065h,015h,040h,075h,014h,00ch,0f1h,05bh,015h,002h	; bd5f  C.@U.@e.@u...[..
	defb 03ch,003h,03ch,004h,0bch,053h,04ah,06bh,09ah,0bch,074h,0f1h,02fh,007h,0f1h,02dh	; bd6f  <.<..SJk..t./..-
	defb 037h,095h,05ah,011h,0f1h,025h,05eh,02ah,0d2h,0f1h,027h,025h,0c3h,0f0h,0f1h,064h	; bd7f  7.Z..%^*..'%...d
	defb 040h,026h,020h,040h,036h,01dh,0f0h,000h,0cah,0f1h,026h,017h,005h,00dh,001h,010h	; bd8f  @& @6.....&.....
	defb 01ah,001h,00fh,01bh,006h,006h,05ch,095h,0f1h,024h,052h,040h,0aeh,028h,052h,0a0h	; bd9f  ......\..$R@.(R.
	defb 05bh,028h,0f1h,02dh,051h,049h,081h,0f1h,026h,05ch,095h,0f1h,05ah,018h,058h,0bbh	; bdaf  [(.-QI..&\..Z.X.
	defb 051h,091h,0f1h,02fh,007h,039h,095h,0f1h,031h,051h,059h,091h,0f1h,027h,040h,0a4h	; bdbf  Q../.9..1QY..'@.
	defb 014h,040h,0b4h,014h,040h,0c4h,014h,040h,0d4h,015h,032h,086h,00ch,0f1h,063h,040h	; bdcf  .@..@..@..2...c@
	defb 063h,014h,040h,096h,014h,0f0h,0f0h,0f0h,0f0h,0f2h,01bh,040h,024h,01bh,040h,034h	; bddf  c.@........@$.@4
	defb 014h,040h,044h,014h,015h,025h,083h,042h,025h,017h,0f2h,01ah,0f2h,019h,050h,04dh	; bdef  .@D..%.B%.....PM
	defb 009h,04dh,07eh,096h,015h,003h,011h,004h,011h,005h,011h,006h,011h,03fh,011h,04fh	; bdff  .M~..........?.O
	defb 011h,05fh,011h,06fh,091h,0f2h,019h,052h,030h,07fh,028h,052h,070h,0efh,02ah,052h	; be0f  ._.o...R0.(Rp.*R
	defb 0a0h,0bfh,02dh,0f2h,019h,050h,05eh,009h,05eh,02ah,0dah,059h,091h,015h,003h,011h	; be1f  ..-..P^.^*.Y....
	defb 004h,011h,005h,011h,006h,011h,03fh,011h,04fh,011h,05fh,011h,06fh,091h,000h,0e1h	; be2f  ......?.O._.o...
	defb 0f2h,018h,00dh,006h,006h,0f2h,01ch,040h,0a4h,015h,040h,0b4h,014h,040h,0c4h,014h	; be3f  .......@..@..@..
	defb 0f0h,0f0h,0f0h,0f0h,0f2h,01dh,0f2h,01eh,01bh,017h,04eh,0b8h,077h,032h,015h,055h	; be4f  ..........N.w2.U
	defb 083h,042h,055h,018h,0f2h,01fh,01bh,017h,04eh,038h,07fh,032h,04eh,088h,07fh,028h	; be5f  .BU.....N8.2N..(
	defb 04eh,0c8h,05bh,032h,0f2h,020h,01bh,017h,04eh,058h,093h,028h,04eh,0b8h,056h,028h	; be6f  N.[2. ..NX.(N.V(
	defb 0f2h,021h,01bh,017h,04eh,048h,09ah,032h,04eh,098h,0b5h,01eh,000h,0e7h,0f2h,022h	; be7f  .!..NH.2N......"
	defb 00ch,050h,037h,009h,015h,001h,011h,002h,011h,003h,011h,004h,011h,005h,011h,006h	; be8f  .P7.............
	defb 011h,05fh,011h,06fh,091h,037h,0e5h,05ah,011h,069h,003h,0f2h,023h,00ch,006h,005h	; be9f  ._.o.7.Z.i..#...
	defb 001h,012h,024h,009h,03ah,011h,011h,0b3h,01ch,011h,015h,005h,01eh,05fh,01dh,006h	; beaf  ..$.:........_..
	defb 01eh,06fh,09dh,0f2h,024h,00ch,009h,06ch,019h,019h,019h,011h,013h,0b4h,01ch,011h	; bebf  .o..$..l........
	defb 015h,05fh,01dh,06fh,09dh,000h,0e6h,0f2h,025h,001h,00fh,02ah,066h,011h,067h,005h	; becf  ._.o....%..*f.g.
	defb 0f0h,000h,0ffh,0f0h	; bedf

; ======================================================================
; CODIGO 0xbee3..0xbff5  (274 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El selector de pantallas (secreto) =====
; ----------------------------------------------------------------------
selector_de_pantallas:		; Desde el bucle: con la prueba de musicas abierta (0xCD46, b0:7E7F) y SELECT, un numero de 3 cifras; la accion lleva a esa pantalla de la lista de b1:AC3F
	ld a,(0cd46h)		;bee3
	or a			;bee6
	ret z			;bee7
	call 07a05h		;bee8   ; tecla_select: Fila 7 bit 6
	ret nc			;beeb
	ld l,048h		;beec   ; el mensaje 0x48
	call 051cfh		;beee   ; mensaje: Escribe el mensaje L en DE
L_BEF1:
	call 07a05h		;bef1   ; espera a que se suelte SELECT
	jr c,L_BEF1		;bef4
	xor a			;bef6
	ld (0cd4bh),a		;bef7
	ld (0cd4ch),a		;befa
	call pinta_cifras		;befd   ; pinta_cifras: Las 3 cifras en
L_BF00:
	call 044b4h		;bf00   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd4ch		;bf03
	inc (hl)			;bf06
	call cursor_cifra		;bf07   ; cursor_cifra: El cursor bajo la cifra elegida
	call 07a05h		;bf0a   ; SELECT otra vez: sale
	jr c,L_BF20		;bf0d
	call 07924h		;bf0f   ; lee_mandos: Los mandos de este cuadro
	ld a,(0ccabh)		;bf12   ; la accion: va
	or a			;bf15
	jr nz,va_a_pantalla		;bf16
	call cambia_cifra		;bf18   ; arriba/abajo cambian la cifra, izquierda/derecha eligen cual
	call pinta_cifras		;bf1b   ; pinta_cifras: Las 3 cifras en
	jr L_BF00		;bf1e
L_BF20:
	call 07a05h		;bf20   ; tecla_select: Fila 7 bit 6
	jr c,L_BF20		;bf23
	ret			;bf25
va_a_pantalla:		; La pantalla del numero elegido: si esta en la lista, la monta y vuelve al bucle
	call numero_elegido		;bf26   ; numero_elegido: HL = centenas * 100 + decenas * 10 + unidades
	ld c,l			;bf29
	call 06572h		;bf2a   ; busca_destino: En b1
	jr c,L_BF3C		;bf2d
	ld (0cc8eh),hl		;bf2f   ; 0xCC8E entrada del mapa
	ld sp,(0cc82h)		;bf32   ; 0xCC82 pila del bucle
	call 055c4h		;bf36   ; entra_en_pantalla: Monta la pantalla de 0xCC8E
	jp 041bah		;bf39   ; bucle: Un cuadro de juego
L_BF3C:
	ret			;bf3c
numero_elegido:		; HL = centenas * 100 + decenas * 10 + unidades (0xCD4E-0xCD50)
	ld hl,00000h		;bf3d
	ld de,00064h		;bf40
	ld a,(0cd4eh)		;bf43
	call suma_veces		;bf46   ; suma_veces: HL + DE * A
	ld de,0000ah		;bf49
	ld a,(0cd4fh)		;bf4c
	call suma_veces		;bf4f   ; suma_veces: HL + DE * A
	ld de,00001h		;bf52
	ld a,(0cd50h)		;bf55
	call suma_veces		;bf58   ; suma_veces: HL + DE * A
	ret			;bf5b
suma_veces:		; HL + DE * A
	or a			;bf5c
	ret z			;bf5d
	ld b,a			;bf5e
L_BF5F:
	add hl,de			;bf5f
	djnz L_BF5F		;bf60
	ret			;bf62
cambia_cifra:		; Una pulsacion: arriba resta, abajo suma (0-9); a los lados cambia de cifra (0-2)
	ld a,(0cca6h)		;bf63   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	or a			;bf66
	jr nz,L_BF6E		;bf67
	xor a			;bf69
	ld (0cd4dh),a		;bf6a
	ret			;bf6d
L_BF6E:
	ld a,(0cd4dh)		;bf6e
	or a			;bf71
	ret nz			;bf72
	ld a,0ffh		;bf73
	ld (0cd4dh),a		;bf75
	ld a,(0cd4bh)		;bf78
	ld e,a			;bf7b   ; DE = A
	ld d,000h		;bf7c
	ld hl,0cd4eh		;bf7e
	add hl,de			;bf81
	ld a,(0cca6h)		;bf82   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	bit 3,a		;bf85
	jr z,L_BF8E		;bf87
	dec (hl)			;bf89
	ret p			;bf8a
	ld (hl),009h		;bf8b
	ret			;bf8d
L_BF8E:
	bit 2,a		;bf8e   ; abajo: suma (de 9 pasa a 0)
	jr z,L_BF9A		;bf90
	inc (hl)			;bf92
	ld a,(hl)			;bf93
	cp 00ah		;bf94
	ret c			;bf96
	ld (hl),000h		;bf97   ; vuelta a 0
	ret			;bf99
L_BF9A:
	xor a			;bf9a
	ld (0cd4ch),a		;bf9b
	call cursor_cifra		;bf9e   ; cursor_cifra: El cursor bajo la cifra elegida
	ld hl,0cd4bh		;bfa1
	ld a,(0cca6h)		;bfa4   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	bit 1,a		;bfa7
	jr z,L_BFB0		;bfa9
	dec (hl)			;bfab
	ret p			;bfac
	ld (hl),002h		;bfad
	ret			;bfaf
L_BFB0:
	inc (hl)			;bfb0   ; derecha: la cifra de la derecha (0-2)
	ld a,(hl)			;bfb1
	cp 003h		;bfb2
	ret c			;bfb4
	ld (hl),000h		;bfb5   ; vuelta a la primera
	ret			;bfb7
cursor_cifra:		; El cursor bajo la cifra elegida (parpadea cada 8 cuadros)
	ld a,(0cd4bh)		;bfb8   ; la X de la cifra: (elegida + 4) * 8
	add a,004h		;bfbb
	rlca			;bfbd
	rlca			;bfbe
	rlca			;bfbf
	ld h,a			;bfc0
	ld l,040h		;bfc1   ; en la Y 0x40, 8 x 2
	ld de,00802h		;bfc3
	ld a,(0cd4ch)		;bfc6   ; visible 8 cuadros de cada 16
	ld b,0ddh		;bfc9
	bit 3,a		;bfcb
	jr nz,L_BFD1		;bfcd
	ld b,011h		;bfcf   ; el color de fondo: borrado
L_BFD1:
	call 04e99h		;bfd1   ; HMMV
	ret			;bfd4
pinta_cifras:		; Las 3 cifras en (4, 7) con la fuente de la fila 0xC0
	ld hl,0cd4eh		;bfd5
	ld de,00407h		;bfd8
	ld b,003h		;bfdb
L_BFDD:
	push bc			;bfdd
	push de			;bfde
	push hl			;bfdf
	ld a,(hl)			;bfe0
	rlca			;bfe1
	rlca			;bfe2
	rlca			;bfe3
	ld h,a			;bfe4
	ld l,0c0h		;bfe5
	call 0422ah		;bfe7   ; por_8_de: D y E * 8
	call 04f24h		;bfea   ; copia_hmmm: HMMM
	pop hl			;bfed
	pop de			;bfee
	pop bc			;bfef
	inc d			;bff0
	inc hl			;bff1
	djnz L_BFDD		;bff2
	ret			;bff4

; ----------------------------------------------------------------------
; DATOS relleno_b1: Relleno del final del banco 1
;   0xbff5..0xc000  (11 bytes)
DATA_relleno_b1:
	defb 022h,078h,00fh,02ah,078h,00bh,0ffh,000h,000h,000h,000h	; bff5  "x.*x......
