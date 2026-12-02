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
; DATOS cabecera: La cabecera del cartucho: "AB" y la direccion de INIT
;   (0x4026)
;   0x4000..0x4004  (4 bytes)
DATA_cabecera:
	defb 041h,042h,026h,040h	; 4000

; ======================================================================
; CODIGO 0x4004..0x42f1  (749 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Cabecera y arranque =====
; ----------------------------------------------------------------------
salida_sin_uso:		; Restos de otra version: vuelve a la BIOS (H.KEYI, sonido, teclado) y salta a 0xC003; solo llega el `jp c` de b0:421B, que nunca salta
	call pon_casa		;4004   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call muestra_pagina_0		;4007   ; muestra_pagina_0: Ensena la pagina 0
	ld a,009h		;400a   ; registro 9
	ld d,080h		;400c   ; valor 0x80
	call pon_registro		;400e   ; pon_registro: Registro A del VDP = D
	call reinicia_pistas		;4011   ; reinicia_pistas: Las 4 pistas a cero
	call borra_atributos		;4014   ; borra_atributos: Los 32 atributos con la plantilla de b0
	call sprites_a_vram		;4017   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	call suelta_interrupcion		;401a   ; suelta_interrupcion: Devuelve H.KEYI a como estaba
	call lee_c000_sin_uso		;401d   ; lee_c000_sin_uso: Copiaria la pagina 0 a 0xC000
	call 00156h		;4020   ; BIOS KILBUF - Clears keyboard buffer
	jp 0c003h		;4023
inicio:		; INIT de la cabecera: pila, cartucho en 0x8000, SCREEN 5, sprites de 16, interrupcion y al titulo
	ld sp,0e470h		;4026
	call cartucho_en_8000		;4029   ; cartucho_en_8000: Pone el slot del cartucho tambien en 0x8000
	call guarda_c000_sin_uso		;402c   ; guarda_c000_sin_uso: Copiaria 0xC000 a la pagina 0
	xor a			;402f
	ld (0f3dbh),a		;4030   ; 0xF3DB: sin clic de las teclas
	ld a,0ffh		;4033
	ld (0cca0h),a		;4035
	ld a,001h		;4038   ; colores de la BIOS
	ld (0f3eah),a		;403a
	ld (0f3ebh),a		;403d
	ld a,005h		;4040   ; SCREEN 5
	call 0005fh		;4042   ; BIOS CHGMOD - Switches to given screen mode
	ld a,001h		;4045   ; R#1 = 0x62: sprites de 16 x 16
	ld d,062h		;4047   ; valor 0x62
	call pon_registro		;4049   ; pon_registro: Registro A del VDP = D
	ld a,009h		;404c   ; R#9 = 0: 192 lineas, 60 Hz
	ld d,000h		;404e   ; valor 0x00
	call pon_registro		;4050   ; pon_registro: Registro A del VDP = D
	call borra_atributos		;4053   ; borra_atributos: Los 32 atributos con la plantilla de b0
	call reinicia_pistas		;4056   ; reinicia_pistas: Las 4 pistas a cero
	ld hl,0cd4eh		;4059   ; 0xCD4E-0xCD50 a 0
	ld b,003h		;405c   ; 3 bytes
	xor a			;405e
	call rellena		;405f   ; rellena: B bytes de A desde HL
	xor a			;4062
	ld (0cd3ch),a		;4063
	ld (0cd44h),a		;4066   ; 0xCD44 mandos automaticos
	ld (0cd46h),a		;4069
	call engancha_interrupcion		;406c   ; la interrupcion
	call pon_casa		;406f   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call muestra_pagina_0		;4072   ; muestra_pagina_0: Ensena la pagina 0
	call 0815ch		;4075   ; b1 botones_sueltos: Los botones sin pulsar y sin vuelta guardada
	call copia_paletas_de_zona		;4078   ; copia_paletas_de_zona: Copia la paleta de cada zona
titulo:		; Vuelve aqui al acabar una partida: pila, graficos y el titulo
	ld sp,0e470h		;407b
	call graficos_a_vram		;407e   ; los graficos de la VRAM (b0:425F)
menu_titulo:		; El titulo y su menu: START, CONTINUE o PASSWORD
	call copia_sonido		;4081   ; copia_sonido: Copia las canciones
	call calla_todo		;4084   ; calla_todo: Cancion 0 y efecto 0
	ld a,002h		;4087   ; al sprite 2
	ld c,000h		;4089   ; desde los colores 0
	ld b,004h		;408b   ; 4 sprites
	call colores_sprites		;408d   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	call borra_d258		;4090   ; borra_d258: Los 3 bytes de 0xD258 a 0
	call paleta_negra		;4093   ; paleta_negra: Los 16 colores a negro
	call borra_pantalla		;4096   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	call borra_textos_marcador		;4099   ; borra_textos_marcador: El mensaje 0x40 en cuatro sitios del marcador
	call pon_casa		;409c   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 08443h		;409f   ; b1 arma_normal: El arma normal y sus patrones
	call sin_sprites		;40a2   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call 081dch		;40a5   ; b1 sin_cambio_de_pantalla: 0xCCEE y 0xCC9E a 0
	call pinta_titulo		;40a8   ; el rotulo
	ld de,00c0ah		;40ab   ; los textos 0x44 y 0x45: las opciones y el (C)
	ld l,044h		;40ae   ; mensaje 0x44
	call mensaje		;40b0   ; mensaje: Escribe el mensaje L en DE
	ld de,00312h		;40b3   ; en la casilla (0x03, 0x12)
	ld l,045h		;40b6   ; mensaje 0x45
	call mensaje		;40b8   ; mensaje: Escribe el mensaje L en DE
	xor a			;40bb
	ld (0cc9fh),a		;40bc   ; 0xCC9F zona
	call paleta_de_zona		;40bf   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call aparece		;40c2   ; aparece: Fundido de negro a la paleta
	xor a			;40c5
	ld (0cd1ah),a		;40c6
	ld c,003h		;40c9   ; 3 opciones
	ld de,00b0ah		;40cb
	ld iy,044a1h		;40ce
	call menu_con_salida		;40d2   ; menu_con_salida: Menu
	call pon_casa		;40d5   ; pon_casa: Banco 1, el de las rutinas de los objetos
	or a			;40d8
	jr z,empieza_partida		;40d9   ; START
	cp 002h		;40db   ; PASSWORD
	jr z,partida_con_contrasena		;40dd
	ld a,(0cd18h)		;40df   ; CONTINUE: solo si hay vuelta guardada (0xCD18)
	or a			;40e2
	jr z,empieza_partida		;40e3
	call 081a5h		;40e5   ; b1 vidas_iniciales: 2 vidas y la magia inicial
	ld a,0ffh		;40e8
	ld (0cd1ah),a		;40ea
	jr prepara_partida		;40ed
empieza_partida:		; Partida nueva: b1:8167, b0:5840 y la zona 1
	call 08167h		;40ef   ; b1 partida_nueva: Todo a cero
	call copia_paletas_de_zona		;40f2   ; copia_paletas_de_zona: Copia la paleta de cada zona
	ld a,001h		;40f5   ; vuelta 1
	call punto_de_vuelta		;40f7   ; punto_de_vuelta: La vuelta
	jr prepara_partida		;40fa
partida_con_contrasena:		; La pantalla de la contrasena; si vale, la partida que guarda
	call pantalla_contrasena		;40fc   ; pantalla_contrasena: La pantalla de la contrasena
	jp c,menu_titulo		;40ff   ; menu_titulo: El titulo y su menu
	call 08167h		;4102   ; b1 partida_nueva: Todo a cero
	call lee_contrasena		;4105   ; lee_contrasena: Reparte los bits de la contrasena por las variables de la partida
	ld a,(0cd38h)		;4108   ; 0xCD38 vuelta actual
	call punto_de_vuelta		;410b   ; punto_de_vuelta: La vuelta
	ld a,(0cd28h)		;410e   ; 0xCD28: con algo especial, 0xCD29 = 3
	or a			;4111
	jr z,prepara_partida		;4112
	ld a,003h		;4114
	ld (0cd29h),a		;4116
prepara_partida:		; El marcador, la paleta, las magias y el arma de la partida
	call 0aaf1h		;4119   ; olvida las pantallas (b1:AAF1)
	call funde_a_negro		;411c   ; funde_a_negro: Fundido de la paleta a negro
	call borra_textos_marcador		;411f   ; borra_textos_marcador: El mensaje 0x40 en cuatro sitios del marcador
	call pinta_marcador		;4122   ; pinta_marcador: Pinta las casillas del marcador
	call menu_principal		;4125   ; menu_principal: Los textos del menu
	call pinta_cosas		;4128   ; pinta_cosas: Las 4 cosas del marcador
	call pon_casa		;412b   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call vida_entera		;412e   ; vida_entera: La vida
	ld a,(0cd1ah)		;4131   ; al continuar no se pinta el marcador de nuevo
	or a			;4134
	call z,081e4h		;4135   ; b1 intro: La intro
	call calla_todo		;4138   ; calla_todo: Cancion 0 y efecto 0
	ld a,001h		;413b   ; el bucle ya corre
	ld (0cc9fh),a		;413d   ; 0xCC9F zona
vida_nueva:		; Una vida nueva: pila, la entrada del mapa de la vuelta y la pantalla
	ld sp,0e470h		;4140   ; la pila de siempre
	ld hl,(0cd1bh)		;4143   ; 0xCD1B entrada del mapa de la vuelta
	ld (0cc8eh),hl		;4146   ; 0xCC8E entrada del mapa
	ld a,(0cd1dh)		;4149   ; 0xCD1D vuelta
	ld (0cd38h),a		;414c   ; 0xCD38 vuelta actual
	call calla_todo		;414f   ; calla_todo: Cancion 0 y efecto 0
	call paleta_negra		;4152   ; paleta_negra: Los 16 colores a negro
	call pon_casa		;4155   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0aafch		;4158   ; olvida las pantallas menos las especiales (b1:AAFC)
	call 08443h		;415b   ; b1 arma_normal: El arma normal y sus patrones
	call patrones_protagonista_extra		;415e   ; patrones_protagonista_extra: Los patrones del banco 4
	call sin_sprites		;4161   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_zona_juego		;4164   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	call pon_casa		;4167   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call colores_disparos		;416a   ; colores_disparos: Los colores de los sprites de los disparos
	call 081aeh		;416d   ; b1 protagonista_inicial: Quieto, en el suelo, mirando a la derecha, sin oro pendiente
	call 080bch		;4170   ; b1 barra_de_vida: La barra entera
	call 08115h		;4173   ; b1 pinta_oro: El oro en
	call pinta_barra_fuego		;4176   ; pinta_barra_fuego: La barra FIRE del marcador
	call 08133h		;4179   ; b1 pinta_vidas_marcador: Las vidas
	call 0a2fch		;417c   ; los iconos de la senal y las botas
	call 0a307h		;417f   ; b1 icono_botas: El icono de las botas
	call pinta_vidas		;4182   ; pinta_vidas: Las vidas del marcador, la vida
	call paleta_de_zona_ya		;4185   ; paleta_de_zona_ya: La paleta de la zona sin fundido
	ld b,064h		;4188   ; 100 cuadros
	call espera_cuadros		;418a   ; espera_cuadros: Espera B cuadros
	ld hl,0ffdfh		;418d   ; posicion de la intro
	ld (0cca1h),hl		;4190   ; 0xCCA1 Y del protagonista
	call paleta_negra		;4193   ; paleta_negra: Los 16 colores a negro
	ld a,001h		;4196   ; `ld a,1 / or a`: siempre NZ, espera 60 cuadros
	or a			;4198
	ld b,03ch		;4199   ; 60 cuadros
	call nz,espera_cuadros		;419b   ; espera_cuadros: Espera B cuadros
	call entra_en_pantalla		;419e   ; entra_en_pantalla: Monta la pantalla de 0xCC8E
	call pon_casa		;41a1   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld hl,05020h		;41a4   ; la posicion de salida: Y 0x20, X 0x50
	ld (0cca1h),hl		;41a7   ; 0xCCA1 Y del protagonista
	ld a,001h		;41aa   ; mirando a la derecha
	ld (0ccadh),a		;41ac   ; 0xCCAD a donde mira (1 der, 2 izq)
	call baja_al_suelo		;41af   ; baja_al_suelo: Pone la Y del protagonista en la primera fila con suelo
	xor a			;41b2   ; sin el quinto sprite
	ld (0cd7ch),a		;41b3
	ld (0cc82h),sp		;41b6   ; la pila del bucle (0xCC82), para salir de las puertas
bucle:		; Un cuadro de juego: fundido, protagonista, objetos, disparos, marcador, pantallas
	xor a			;41ba   ; cada cuadro: sin golpe ni cambios pendientes
	ld (0ccbbh),a		;41bb   ; 0xCCBB golpe o cura pendiente
	ld (0cd15h),a		;41be   ; sin golpe de pinchos
	ld (0cd12h),a		;41c1   ; sin fundido
	ld (0cd65h),a		;41c4   ; sin vecino hablando
	call pon_casa		;41c7   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call sigue_fundido		;41ca   ; sigue_fundido: Un paso del fundido de entrada
	call esconde_sprites		;41cd   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call 08424h		;41d0   ; b1 arma_brilla: Con el arma fuerte, el color del sprite 0 alterna 0x0E y 0x0F cada cua
	call 08307h		;41d3   ; b1 golpea: En el suelo, con la accion y sin arriba solo
	call mueve_protagonista		;41d6   ; mueve_protagonista: Cada cuadro
	call caja_protagonista		;41d9   ; caja_protagonista: La caja de choque del protagonista en 0xCD34-0xCD37
	call dispara_magia		;41dc   ; dispara_magia: Con arma, magia
	call mueve_disparos		;41df   ; mueve_disparos: Cada cuadro, los disparos activos
	call 08386h		;41e2   ; b1 caja_del_golpe: La caja del golpe en 0xD1D8
	call lanza_bomba		;41e5   ; lanza_bomba: Con arriba solo y el boton de hablar
	call mueve_bomba		;41e8   ; mueve_bomba: Un cuadro de la bomba
	call mueve_objetos		;41eb   ; mueve_objetos: Cada cuadro
	call pon_casa		;41ee   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call pinchos		;41f1   ; pinchos: Cuenta de la invulnerabilidad
	call 080eeh		;41f4   ; b1 suma_oro_poco_a_poco: Cada cuadro pasa una moneda de lo pendiente
	call 08000h		;41f7   ; b1 aplica_golpe: El golpe o la cura pendiente
	ld a,(0ccd3h)		;41fa   ; sin efecto en marcha: b0:6B0C?
	or a			;41fd   ; si no esta muriendo
	call z,muere		;41fe   ; muere: El protagonista muere
	call alterna_sprites_quinto		;4201   ; el quinto sprite
	call sprites_a_vram		;4204   ; los sprites a la VRAM
	ld a,(0cd12h)		;4207   ; fundiendo?
	or a			;420a
	call nz,paleta_16		;420b   ; 0xCD12: fundido
	ld a,(0cceeh)		;420e   ; 0xCCEE cambio de pantalla
	or a			;4211   ; cambiando de pantalla?
	call nz,sale_de_la_pantalla		;4212   ; 0xCCEE: cambio de pantalla
	ld a,001h		;4215   ; `ld a,1 / or a`: CF a 0, el `jp c` de detras no salta nunca
	or a			;4217
	call z,tecla_esc		;4218   ; tecla_esc: Fila 7 bit 2
	jp c,salida_sin_uso		;421b   ; salida_sin_uso: Restos de otra version
	call 0bee3h		;421e   ; b3:BEE3
	jp bucle		;4221   ; bucle: Un cuadro de juego
compara_hl_de:		; CF si HL < DE (sin tocar HL)
	push hl			;4224
	or a			;4225   ; sin acarreo
	sbc hl,de		;4226   ; HL - DE
	pop hl			;4228
	ret			;4229
por_8_de:		; D y E * 8 (cuadros de 8 a puntos)
	sla d		;422a
	sla d		;422c
	sla d		;422e
por_8_e:		; E * 8
	sla e		;4230
	sla e		;4232
	sla e		;4234
	ret			;4236
por_8_hl:		; H y L * 8
	sla h		;4237   ; H * 8
	sla h		;4239
	sla h		;423b
	sla l		;423d   ; L * 8
	sla l		;423f
	sla l		;4241
	ret			;4243
borra_textos_marcador:		; El mensaje 0x40 en cuatro sitios del marcador
	ld l,040h		;4244   ; mensaje 0x40
	ld de,00018h		;4246   ; en la casilla (0x00, 0x18)
	call mensaje		;4249   ; mensaje: Escribe el mensaje L en DE
	ld de,00019h		;424c   ; en la casilla (0x00, 0x19)
	call mensaje		;424f   ; mensaje: Escribe el mensaje L en DE
	ld de,01218h		;4252   ; en la casilla (0x12, 0x18)
	call mensaje		;4255   ; mensaje: Escribe el mensaje L en DE
	ld de,01219h		;4258   ; en la casilla (0x12, 0x19)
	call mensaje		;425b   ; mensaje: Escribe el mensaje L en DE
	ret			;425e
graficos_a_vram:		; Los bancos 4 y 5 a la VRAM alta, los colores de los sprites (b5:9800), el blanco, los patrones del arma y los del protagonista
	ld a,001h		;425f
	or a			;4261
	call nz,copia_bancos_4_5_a_vram		;4262   ; copia_bancos_4_5_a_vram: Copia los bancos 4 y 5 enteros a la VRAM alta
	ld a,005h		;4265
	call pon_banco		;4267   ; banco 5
	xor a			;426a
	ld (0cd1fh),a		;426b   ; 0xCD1F juego de patrones altos
	ld hl,09800h		;426e   ; b5:9800 -> 0xDB4B: los colores de los sprites
	ld de,0db4bh		;4271
	ld bc,00800h		;4274
	ldir		;4277
	ld hl,0e34bh		;4279
	ld b,006h		;427c
L_427E:
	push bc			;427e
	ld a,00ah		;427f   ; con 0x0A
	ld b,010h		;4281   ; 16 bytes
	call rellena		;4283   ; rellena: B bytes de A desde HL
	ld a,041h		;4286   ; con 0x41
	ld b,010h		;4288   ; 16 bytes
	call rellena		;428a   ; rellena: B bytes de A desde HL
	pop bc			;428d
	djnz L_427E		;428e
	ld a,004h		;4290   ; banco 4
	call pon_banco		;4292   ; banco 4 en 0x8000
	ld de,0d74bh		;4295   ; b4:8580/8B40/8C40 -> 0xD74B
	ld hl,08580h		;4298
	ld bc,00300h		;429b
	ldir		;429e
	ld hl,08b40h		;42a0
	ld bc,000c0h		;42a3
	ldir		;42a6
	ld hl,08c40h		;42a8
	ld bc,00040h		;42ab
	ldir		;42ae
	call patrones_arma		;42b0   ; patrones_arma: Los patrones del arma
	call pon_casa		;42b3   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld a,000h		;42b6   ; al sprite 0
	ld c,010h		;42b8   ; desde los colores 16
	ld b,002h		;42ba   ; 2 sprites
	call colores_sprites		;42bc   ; colores_sprites: Los colores de B sprites desde el C de 0xDB4B
	ld a,010h		;42bf   ; al patron 0x10
	ld c,014h		;42c1   ; desde el 0x14
	ld b,003h		;42c3   ; 3 patrones
	call carga_patrones		;42c5   ; carga_patrones: B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM
	ld a,014h		;42c8   ; al patron 0x14
	ld c,028h		;42ca   ; desde el 0x28
	ld b,002h		;42cc   ; 2 patrones
	call carga_patrones		;42ce   ; carga_patrones: B patrones de 16 x 16 desde el C del banco 4 al A de la VRAM
	call carga_patrones_espejo		;42d1   ; carga_patrones_espejo: Como carga_patrones, volteados de izquierda a derecha
	call pinta_marcador		;42d4   ; pinta_marcador: Pinta las casillas del marcador
	ret			;42d7
punto_de_vuelta:		; La vuelta (0xCD1D) A (hasta 5): su entrada del mapa de b0:42F1 en 0xCD1B
	cp 006h		;42d8
	jr c,L_42DE		;42da
	ld a,001h		;42dc
L_42DE:
	ld (0cd1dh),a		;42de   ; 0xCD1D vuelta
	add a,a			;42e1
	ld e,a			;42e2   ; DE = A
	ld d,000h		;42e3
	ld hl,042f1h		;42e5
	add hl,de			;42e8
	ld e,(hl)			;42e9   ; DE = la palabra de (HL)
	inc hl			;42ea
	ld d,(hl)			;42eb
	ld (0cd1bh),de		;42ec   ; 0xCD1B entrada del mapa de la vuelta
	ret			;42f0

; ----------------------------------------------------------------------
; DATOS vueltas: Las 6 entradas del mapa donde se vuelve
;   0x42f1..0x42fd  (12 bytes)
DATA_vueltas:
	defw 0ac43h,0ac43h,0b022h,0b498h,0b990h,0bc65h	; 42f1

; ======================================================================
; CODIGO 0x42fd..0x4408  (267 bytes)
; ======================================================================


fin_de_vida:		; El marcador y la vuelta siguiente (0xCD38 + 1) tras perder la vida
	call funde_a_negro		;42fd   ; funde_a_negro: Fundido de la paleta a negro
	call sin_sprites		;4300   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_zona_juego		;4303   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	ld de,00904h		;4306
	call mensaje_3e_y_numero		;4309   ; mensaje_3e_y_numero: El mensaje 0x3E en DE y el numero de 0xCD38 al lado
	ld l,03dh		;430c   ; mensaje 0x3D
	call mensaje		;430e   ; mensaje: Escribe el mensaje L en DE
	ld hl,0cd38h		;4311   ; 0xCD38 vuelta actual
	inc (hl)			;4314
	ld a,(0cd38h)		;4315   ; 0xCD38 vuelta actual
	call punto_de_vuelta		;4318   ; punto_de_vuelta: La vuelta
	call rotulo_contrasena		;431b   ; rotulo_contrasena: Borra la franja y los mensajes 0x49 y 0x4A
	ld de,00a09h		;431e   ; en la casilla (0x0A, 0x09)
	ld l,03ch		;4321   ; mensaje 0x3C
	call mensaje		;4323   ; mensaje: Escribe el mensaje L en DE
	call hace_contrasena		;4326   ; hace_contrasena: Monta la contrasena de la partida
	ld e,00bh		;4329
	call pinta_contrasena		;432b   ; pinta_contrasena: Las 13 letras desde la fila E
	call aparece		;432e   ; aparece: Fundido de negro a la paleta
	ld de,08068h		;4331
	call espera_con_rotulo		;4334   ; espera_con_rotulo: Espera una tecla con el rotulo parpadeando
	call funde_a_negro		;4337   ; funde_a_negro: Fundido de la paleta a negro
	call borra_textos_marcador		;433a   ; borra_textos_marcador: El mensaje 0x40 en cuatro sitios del marcador
	call pinta_marcador		;433d   ; pinta_marcador: Pinta las casillas del marcador
	ld b,078h		;4340   ; 120 cuadros
	call espera_cuadros		;4342   ; espera_cuadros: Espera B cuadros
	call pon_casa		;4345   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0aaf1h		;4348   ; b1 olvida_pantallas: Los 50 registros de la memoria de pantallas a cero
	jp vida_nueva		;434b   ; vida_nueva: Una vida nueva
espera_con_rotulo:		; Espera una tecla con el rotulo parpadeando (cada 8 cuadros)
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
	call alguna_tecla		;4365   ; alguna_tecla: A distinto de 0 si se pulsa el salto o la accion
	or a			;4368
	ret nz			;4369
	jr espera_con_rotulo		;436a
pierde_vida:		; Una vida menos (0xCCBC); sin vidas, la pantalla del fin de la partida
	call pon_casa		;436c   ; pon_casa: Banco 1, el de las rutinas de los objetos
	xor a			;436f
	ld (0cd78h),a		;4370   ; 0xCD78 botas
	ld (0cd28h),a		;4373
	ld a,002h		;4376
	ld (0cd29h),a		;4378
	xor a			;437b
	ld (0cd25h),a		;437c   ; 0xCD25 nivel del arma
	ld hl,0cd24h		;437f   ; 0xCD24 nivel de magia
	ld a,(hl)			;4382
	or a			;4383
	jr z,L_4388		;4384
	ld (hl),001h		;4386
L_4388:
	call prepara_disparos		;4388   ; prepara_disparos: Los recorridos de la magia y nivel, cuantos salen a la vez
	ld hl,0ccbch		;438b   ; 0xCCBC vidas
	dec (hl)			;438e
	jp m,L_439B		;438f   ; aun quedan: otra vida
	ld a,(0ccd2h)		;4392   ; 0xCCD2 vida maxima
	ld (0ccd3h),a		;4395   ; 0xCCD3 vida
	jp vida_nueva		;4398   ; vida_nueva: Una vida nueva
L_439B:
	ld a,008h		;439b   ; fin: la cancion 8 y los mensajes
	call pon_cancion		;439d   ; pon_cancion: Cancion A
	call esconde_sprites		;43a0   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call dibuja_protagonista		;43a3   ; dibuja_protagonista: Copia sus 4 patrones de la linea 0x280 + postura
	call sprites_a_vram		;43a6   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld hl,04408h		;43a9
	call nibbles_a_colores		;43ac   ; nibbles_a_colores: 6 nibbles de HL a 0xD020
	ld de,07420h		;43af
	ld b,010h		;43b2   ; 16 bytes
	ld a,00ah		;43b4   ; con 0x0A
	call rellena_vram		;43b6   ; rellena_vram: Escribe B veces A en la VRAM DE
	ld de,07440h		;43b9
	ld b,010h		;43bc   ; 16 bytes
	ld a,00ah		;43be   ; con 0x0A
	call rellena_vram		;43c0   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;43c3
	xor a			;43c4
	ld (0cd04h),a		;43c5   ; 0xCD04 oscuridad
	ld b,003h		;43c8   ; tres pasos de paleta
L_43CA:
	push bc			;43ca
	ld hl,0cd04h		;43cb   ; 0xCD04 oscuridad
	inc (hl)			;43ce
	call paleta_menos_10_11		;43cf   ; paleta_menos_10_11: Los 16 colores oscurecidos menos el 10 y el 11
	ld b,005h		;43d2   ; 5 cuadros
	call espera_o_tecla		;43d4   ; espera_o_tecla: Espera B cuadros
	pop bc			;43d7
	djnz L_43CA		;43d8
	ld c,00bh		;43da   ; el mensaje 0x47; con tecla, se acaba
	ld de,00705h		;43dc   ; en la casilla (0x07, 0x05)
	ld l,047h		;43df   ; mensaje 0x47
	call mensaje_color		;43e1   ; mensaje_color: El mensaje L en DE con el color C
	jr c,L_43FA		;43e4
	ld b,0f0h		;43e6   ; 240 cuadros
	call espera_o_tecla		;43e8   ; espera_o_tecla: Espera B cuadros
	jr c,L_43FA		;43eb
	ld b,0b4h		;43ed   ; 180 cuadros
	call espera_o_tecla		;43ef   ; espera_o_tecla: Espera B cuadros
	jr c,L_43FA		;43f2
	call 082a0h		;43f4   ; b1 baja_volumen: Baja el volumen de los tres canales un paso cada 30 cuadros hasta 8
	call funde_a_negro_desde		;43f7   ; funde_a_negro_desde: Fundido a negro desde la oscuridad de 0xCD04
L_43FA:
	ld a,000h		;43fa   ; cancion 0x00
	call pon_cancion		;43fc   ; pon_cancion: Cancion A
	call esconde_sprites		;43ff   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call sprites_a_vram		;4402   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	jp titulo		;4405   ; titulo: Vuelve aqui al acabar una partida

; ----------------------------------------------------------------------
; DATOS colores_vidas: Los colores (nibbles) que pone b0:43A9 al acabar la
;   partida
;   0x4408..0x440b  (3 bytes)
DATA_colores_vidas:
	defb 014h,047h,077h	; 4408

; ======================================================================
; CODIGO 0x440b..0x44a1  (150 bytes)
; ======================================================================


pinta_vidas:		; Las vidas del marcador, la vida (b1:8133) y el mensaje 0x3F
	ld de,00c04h		;440b
	call mensaje_3e_y_numero		;440e   ; mensaje_3e_y_numero: El mensaje 0x3E en DE y el numero de 0xCD38 al lado
	call pon_casa		;4411   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 08133h		;4414   ; b1 pinta_vidas_marcador: Las vidas
	ld hl,06034h		;4417
	ld (0cca1h),hl		;441a   ; 0xCCA1 Y del protagonista
	ld a,001h		;441d
	ld (0ccadh),a		;441f   ; 0xCCAD a donde mira (1 der, 2 izq)
	xor a			;4422
	ld (0ccbdh),a		;4423   ; 0xCCBD cuadros sin golpes
	ld (0ccb8h),a		;4426   ; 0xCCB8 postura
	call esconde_sprites		;4429   ; esconde_sprites: Los 32 sprites de 0xCD80 con Y = 0xEF
	call dibuja_protagonista		;442c   ; dibuja_protagonista: Copia sus 4 patrones de la linea 0x280 + postura
	call sprites_a_vram		;442f   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	ld de,00f08h		;4432   ; en la casilla (0x0F, 0x08)
	ld l,03fh		;4435   ; mensaje 0x3F
	call mensaje		;4437   ; mensaje: Escribe el mensaje L en DE
	ld a,(0ccbch)		;443a   ; 0xCCBC vidas
	ld de,08040h		;443d
	call pinta_numero_2		;4440   ; pinta_numero_2: A
	ret			;4443
mensaje_3e_y_numero:		; El mensaje 0x3E en DE y el numero de 0xCD38 al lado; D avanza 8
	push de			;4444   ; el mensaje 0x3E
	ld l,03eh		;4445   ; mensaje 0x3E
	call mensaje		;4447   ; mensaje: Escribe el mensaje L en DE
	pop de			;444a
	push de			;444b
	ld a,d			;444c   ; la X: (D + 5) * 8
	add a,005h		;444d
	rlca			;444f
	rlca			;4450
	rlca			;4451
	ld d,a			;4452
	call por_8_e		;4453   ; por_8_e: E * 8
	ld a,(0cd38h)		;4456   ; la vuelta (0xCD38)
	call pinta_numero_2		;4459   ; pinta_numero_2: A
	pop de			;445c
	ld a,d			;445d   ; D + 8
	add a,008h		;445e
	ld d,a			;4460
	ret			;4461
rellena:		; B bytes de A desde HL
	ld (hl),a			;4462
	inc hl			;4463
	djnz rellena		;4464
	ret			;4466
rellena_bc:		; BC bytes de A desde HL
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
; DATOS opciones_titulo: Las casillas de las 3 opciones del titulo
;   0x44a1..0x44a7  (6 bytes)
DATA_opciones_titulo:
	defb 000h,000h,000h,002h,000h,004h	; 44a1

; ======================================================================
; CODIGO 0x44a7..0x453e  (151 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Cuadros: la interrupcion y las esperas =====
; ----------------------------------------------------------------------
pon_reloj_a_0:		; 0xCC9D (cuadros desde...) a 0
	xor a			;44a7
	ld (0cc9dh),a		;44a8   ; 0xCC9D reloj de cuadros
	ret			;44ab
espera_reloj:		; Espera a que 0xCC9D llegue a C cuadros
	ei			;44ac
	ld a,(0cc9dh)		;44ad   ; 0xCC9D reloj de cuadros
	cp c			;44b0
	jr c,espera_reloj		;44b1
	ret			;44b3
espera_cuadro:		; Espera a la siguiente interrupcion (0xCC9C lo pone a 1)
	ei			;44b4
	push af			;44b5
	xor a			;44b6
	ld (0cc9ch),a		;44b7   ; 0xCC9C ha llegado el cuadro
L_44BA:
	ld a,(0cc9ch)		;44ba   ; 0xCC9C ha llegado el cuadro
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
	call alguna_tecla		;44ca   ; alguna_tecla: A distinto de 0 si se pulsa el salto o la accion
	pop bc			;44cd
	scf			;44ce
	ret nz			;44cf
	call espera_cuadro		;44d0   ; espera_cuadro: Espera a la siguiente interrupcion
	djnz L_44C9		;44d3
	or a			;44d5
	ret			;44d6
engancha_interrupcion:		; Guarda H.KEYI (0xFD9A) en 0xCC91 y pone `jp 44FE`
	di			;44d7
	ld hl,0fd9ah		;44d8   ; guarda los 5 bytes de H.KEYI
	ld de,0cc91h		;44db
	ld bc,00005h		;44de
	ldir		;44e1
	ld a,0c3h		;44e3   ; y pone `jp interrupcion`
	ld (0fd9ah),a		;44e5
	ld hl,interrupcion		;44e8
	ld (0fd9bh),hl		;44eb
	ei			;44ee
	ret			;44ef
suelta_interrupcion:		; Devuelve H.KEYI a como estaba
	di			;44f0
	ld hl,0cc91h		;44f1   ; los 5 bytes guardados vuelven a H.KEYI
	ld de,0fd9ah		;44f4
	ld bc,00005h		;44f7
	ldir		;44fa
	ei			;44fc
	ret			;44fd
interrupcion:		; Cada cuadro: marca el cuadro, cuenta el reloj, toca el sonido y lee S#0
	di			;44fe
	ld a,001h		;44ff   ; el cuadro ha llegado (b0:44B4)
	ld (0cc9ch),a		;4501   ; 0xCC9C ha llegado el cuadro
	ld hl,0cc9dh		;4504   ; el reloj
	inc (hl)			;4507
	call toca_sonido		;4508   ; el motor de sonido
	call lee_estado_0		;450b   ; S#0 (borra el aviso del VDP) en 0xCC8D
	ld (0cc8dh),a		;450e   ; 0xCC8D S#0 del cuadro
	ld a,(0cd3ch)		;4511   ; 0xCD3C: algo mas que hacer en cada cuadro (b0:7C72)
	or a			;4514
	ret z			;4515
	call parpadeo_color_9		;4516   ; parpadeo_color_9: Desde la interrupcion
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
	ld a,001h		;45ab   ; `ld a,1 / or a / ret z`: sigue siempre
	or a			;45ad
	ret z			;45ae
	di			;45af
	call 00138h		;45b0   ; BIOS RSLREG - Reads the primary slot register | el slot primario de la pagina 1 (el del cartucho)
	and 00ch		;45b3   ; el slot primario de la pagina 1 (la del cartucho)
	rrca			;45b5
	rrca			;45b6
	ld c,a			;45b7   ; su numero en C
	ld b,000h		;45b8
	ld hl,0fcc1h		;45ba   ; EXPTBL: expandido?
	add hl,bc			;45bd
	bit 7,(hl)		;45be   ; expandido?
	jr z,L_45CD		;45c0
	ld c,a			;45c2
	inc hl			;45c3   ; el subslot de SLTTBL
	inc hl			;45c4
	inc hl			;45c5
	inc hl			;45c6
	ld a,(hl)			;45c7   ; su subslot
	and 00ch		;45c8
	or c			;45ca
	or 080h		;45cb   ; slot expandido: bit 7
L_45CD:
	ld hl,08000h		;45cd   ; la pagina 2 (0x8000)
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
	in a,(0a8h)		;45e7   ; el registro de slots primario
	ld b,a			;45e9
	and 03fh		;45ea   ; la pagina 3 al slot 3 para leer su registro de subslots
	or 0c0h		;45ec
	out (0a8h),a		;45ee
	ld a,(0ffffh)		;45f0   ; el registro de subslots (se lee invertido)
	cpl			;45f3
	ld c,a			;45f4
	and 0fch		;45f5   ; subslot 0 en la pagina 0
	or 000h		;45f7
	ld (0ffffh),a		;45f9
	ld a,b			;45fc   ; vuelve la pagina 3
	out (0a8h),a		;45fd
	ld a,c			;45ff
	and 0fch		;4600
	or 000h		;4602
	ld (0fcc8h),a		;4604   ; la copia de la BIOS (SLTTBL del slot 3)
	in a,(0a8h)		;4607   ; la pagina 0 al slot 3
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
	ld h,(iy+002h)		;46a5   ; +0x02 periodo (alto)
	call psg_palabra		;46a8   ; psg_palabra: Registros A y A+1 del PSG = L y H
	ld d,(iy+007h)		;46ab   ; volumen
	ld a,(iy+000h)		;46ae   ; callado (0x3F): volumen 0
	cp 03fh		;46b1
	jr nz,L_46B7		;46b3
	ld d,000h		;46b5
L_46B7:
	ld a,c			;46b7   ; los registros 8-10: volumen
	add a,008h		;46b8
	call psg_registro		;46ba   ; psg_registro: Registro A del PSG = D
	inc c			;46bd   ; el siguiente canal
	ld de,00012h		;46be
	add iy,de		;46c1
	djnz L_4698		;46c3
	ld a,(0cfa4h)		;46c5   ; R6 = el periodo del ruido
	ld d,a			;46c8
	ld a,006h		;46c9
	call psg_registro		;46cb   ; psg_registro: Registro A del PSG = D
	ld a,(0cf5ch)		;46ce   ; R7: los bits de tono y ruido de cada canal
	and 009h		;46d1   ; los bits de tono y ruido del canal A
	ld c,a			;46d3
	ld a,(0cf6eh)		;46d4
	and 012h		;46d7   ; los del B
	or c			;46d9
	ld c,a			;46da
	call canal_c_activo		;46db   ; y los del C (o del efecto)
	ld a,(iy+000h)		;46de   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	and 024h		;46e1
	or c			;46e3
	or 080h		;46e4   ; bit 7: el puerto B del PSG de salida
	ld d,a			;46e6
	ld a,007h		;46e7   ; R7
	call psg_registro		;46e9   ; psg_registro: Registro A del PSG = D
	ret			;46ec
psg_palabra:		; Registros A y A+1 del PSG = L y H (puertos 0xA0/0xA1)
	push bc			;46ed
	ld c,0a1h		;46ee
	out (0a0h),a		;46f0   ; el registro A
	out (c),l		;46f2   ; = L
	inc a			;46f4
	out (0a0h),a		;46f5   ; el registro A + 1 = H
	out (c),h		;46f7
	pop bc			;46f9
	ret			;46fa
psg_registro:		; Registro A del PSG = D
	out (0a0h),a		;46fb
	ld a,d			;46fd
	out (0a1h),a		;46fe
	ret			;4700
avanza_pista:		; La cuenta de la nota (+1/+2) baja 16 cada cuadro; al acabar lee la siguiente de la pista (+3/+4)
	ld l,(ix+001h)		;4701   ; +0x01 cuenta de la nota (baja)
	ld h,(ix+002h)		;4704   ; +0x02 cuenta de la nota (alta)
	ld de,00010h		;4707
	or a			;470a   ; sin acarreo
	sbc hl,de		;470b   ; HL - DE
	ld (ix+001h),l		;470d   ; +0x01 cuenta de la nota (baja)
	ld (ix+002h),h		;4710   ; +0x02 cuenta de la nota (alta)
	or a			;4713   ; sin acarreo
	sbc hl,de		;4714   ; HL - DE
	jr z,L_471B		;4716
	jr c,L_471B		;4718
	ret			;471a
L_471B:
	ld l,(ix+003h)		;471b   ; +0x03 pista (baja)
	ld h,(ix+004h)		;471e   ; +0x04 pista (alta)
L_4721:
	ld a,(hl)			;4721   ; un byte de la pista: >= 0xEC es una orden
	inc hl			;4722
	cp 0ech		;4723
	jr nc,orden_de_pista		;4725
	push af			;4727
	call duracion_nota		;4728   ; la duracion de la nota
	ld (ix+001h),e		;472b   ; +0x01 cuenta de la nota (baja)
	ld (ix+002h),d		;472e   ; +0x02 cuenta de la nota (alta)
	ld (ix+003h),l		;4731   ; +0x03 pista (baja)
	ld (ix+004h),h		;4734   ; +0x04 pista (alta)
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
	ld (iy+001h),e		;474a   ; +0x01 periodo (bajo)
	ld (iy+002h),d		;474d   ; +0x02 periodo (alto)
	ld (iy+009h),e		;4750   ; +0x09 periodo de la nota (bajo)
	ld (iy+00ah),d		;4753   ; +0x0A periodo de la nota (alto)
	ld l,(ix+005h)		;4756   ; el canal toma la envolvente de volumen de la pista (+5/+6)
	ld h,(ix+006h)		;4759   ; +0x06 envolvente de volumen (alta)
	ld (iy+003h),l		;475c   ; +0x03 volumen: puntero (bajo)
	ld (iy+004h),h		;475f   ; +0x04 volumen: puntero (alto)
	ld l,(ix+007h)		;4762   ; y la de tono (+7/+8)
	ld h,(ix+008h)		;4765   ; +0x08 envolvente de tono (alta)
	ld (iy+005h),l		;4768   ; +0x05 tono: puntero (bajo)
	ld (iy+006h),h		;476b   ; +0x06 tono: puntero (alto)
	or a			;476e
	ld a,038h		;476f   ; sonando (tono) o callado (0x3F)
	jr nz,L_4775		;4771
	ld a,03fh		;4773
L_4775:
	ld (iy+000h),a		;4775   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	ld (iy+00bh),001h		;4778   ; +0x0B cuenta del tono
	ld (iy+008h),001h		;477c   ; +0x08 cuenta del volumen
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
	ld (ix+001h),010h		;47b8   ; +0x01 cuenta de la nota (baja)
	ld (ix+002h),000h		;47bc   ; +0x02 cuenta de la nota (alta)
	ret			;47c0
pista_subrutina:		; 0xFF nn: salta a nn y guarda la vuelta (+0C/+0D, bit 7 de +0B); dentro de otra, se salta la orden
	bit 7,(ix+00bh)		;47c1   ; +0x0B en subrutina (bit 7)
	jr nz,L_47D9		;47c5
	ld e,(hl)			;47c7   ; DE = la palabra de (HL)
	inc hl			;47c8
	ld d,(hl)			;47c9
	inc hl			;47ca
	ld (ix+00ch),l		;47cb   ; +0x0C vuelta (baja)
	ld (ix+00dh),h		;47ce   ; +0x0D vuelta (alta)
	set 7,(ix+00bh)		;47d1   ; +0x0B en subrutina (bit 7)
	ex de,hl			;47d5
	jp L_4721		;47d6
L_47D9:
	inc hl			;47d9
	inc hl			;47da
	jp L_4721		;47db
pista_vuelve:		; 0xEC: vuelve de la subrutina
	bit 7,(ix+00bh)		;47de   ; +0x0B en subrutina (bit 7)
	jr z,L_47EE		;47e2
	ld l,(ix+00ch)		;47e4   ; +0x0C vuelta (baja)
	ld h,(ix+00dh)		;47e7   ; +0x0D vuelta (alta)
	res 7,(ix+00bh)		;47ea   ; +0x0B en subrutina (bit 7)
L_47EE:
	jp L_4721		;47ee
pista_repite:		; 0xFE n nn: vuelve a nn n veces (cuenta en +0E)
	ld a,(ix+00eh)		;47f1   ; +0x0E cuenta de repeticion
	or a			;47f4
	jr z,L_4802		;47f5
	inc hl			;47f7
	dec (ix+00eh)		;47f8   ; +0x0E cuenta de repeticion
	jr nz,L_4807		;47fb
	inc hl			;47fd
	inc hl			;47fe
	jp L_4721		;47ff
L_4802:
	ld a,(hl)			;4802
	inc hl			;4803
	ld (ix+00eh),a		;4804   ; +0x0E cuenta de repeticion
L_4807:
	ld e,(hl)			;4807   ; DE = la palabra de (HL)
	inc hl			;4808
	ld d,(hl)			;4809
	ex de,hl			;480a
	jp L_4721		;480b
pista_duracion:		; 0xFB n: duracion de las notas que no la llevan
	ld a,(hl)			;480e
	inc hl			;480f
	ld (ix+009h),a		;4810   ; +0x09 duracion por defecto (baja)
	ld (ix+00ah),000h		;4813   ; +0x0A duracion por defecto (alta)
	jp L_4721		;4817
pista_volumen:		; 0xFD nn: envolvente de volumen
	ld e,(hl)			;481a   ; DE = la palabra de (HL)
	inc hl			;481b
	ld d,(hl)			;481c
	inc hl			;481d
	ld (ix+005h),e		;481e   ; +0x05 envolvente de volumen (baja)
	ld (ix+006h),d		;4821   ; +0x06 envolvente de volumen (alta)
	jp L_4721		;4824
pista_tono:		; 0xFC nn: envolvente de tono
	ld e,(hl)			;4827   ; DE = la palabra de (HL)
	inc hl			;4828
	ld d,(hl)			;4829
	inc hl			;482a
	ld (ix+007h),e		;482b   ; +0x07 envolvente de tono (baja)
	ld (ix+008h),d		;482e   ; +0x08 envolvente de tono (alta)
	jp L_4721		;4831
pista_tempo:		; 0xFA n: el tempo (multiplica las duraciones)
	ld a,(hl)			;4834
	inc hl			;4835
	ld (ix+000h),a		;4836   ; +0x00 tempo
	jp L_4721		;4839
pista_ruido:		; 0xF9 nn: secuencia de ruido nueva y la empieza
	ld e,(hl)			;483c   ; DE = la palabra de (HL)
	inc hl			;483d
	ld d,(hl)			;483e
	inc hl			;483f
	ld (iy+00fh),e		;4840   ; +0x0F ruido: principio (bajo)
	ld (iy+010h),d		;4843   ; +0x10 ruido: principio (alto)
	jr pista_ruido_otra		;4846
pista_ruido_otra:		; 0xF8: empieza otra vez la secuencia de ruido
	ld e,(iy+00fh)		;4848   ; vuelve al principio de la secuencia de ruido
	ld d,(iy+010h)		;484b   ; +0x10 ruido: principio (alto)
	ld (iy+00dh),e		;484e   ; +0x0D ruido: puntero (bajo)
	ld (iy+00eh),d		;4851   ; +0x0E ruido: puntero (alto)
	set 7,(iy+00ch)		;4854   ; en marcha
	jp L_4721		;4858
pista_atenua:		; 0xF7 n: atenuacion = 15 - n
	ld a,00fh		;485b
	sub (hl)			;485d
	ld (iy+011h),a		;485e   ; +0x11 atenuacion
	inc hl			;4861
	jp L_4721		;4862
pista_mas_fuerte:		; 0xF6: atenuacion + 1 (hasta 15)
	ld a,(iy+011h)		;4865   ; +0x11 atenuacion
	cp 00fh		;4868
	jr nc,L_486D		;486a
	inc a			;486c
L_486D:
	jr L_4876		;486d
pista_mas_flojo:		; 0xF5: atenuacion - 1 (hasta 0)
	ld a,(iy+011h)		;486f   ; +0x11 atenuacion
	or a			;4872
	jr z,L_4876		;4873
	dec a			;4875
L_4876:
	ld (iy+011h),a		;4876   ; +0x11 atenuacion
	jp L_4721		;4879
duracion_nota:		; DE = la duracion * tempo + lo que sobraba: nota con bit 7 = la de por defecto; si no, la lee (1 byte, o 2 con bit 7)
	or a			;487c
	jp p,L_4888		;487d
	ld e,(ix+009h)		;4880   ; +0x09 duracion por defecto (baja)
	ld d,(ix+00ah)		;4883   ; +0x0A duracion por defecto (alta)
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
	bit 7,(iy+00ch)		;48bf   ; +0x0C ruido en marcha (bit 7)
	ret z			;48c3
	ld l,(iy+00dh)		;48c4   ; el siguiente periodo de ruido
	ld h,(iy+00eh)		;48c7   ; +0x0E ruido: puntero (alto)
	ld a,(hl)			;48ca
	cp 0ffh		;48cb
	jr z,L_48EB		;48cd
	inc hl			;48cf
	ld (iy+00dh),l		;48d0   ; +0x0D ruido: puntero (bajo)
	ld (iy+00eh),h		;48d3   ; +0x0E ruido: puntero (alto)
	ld (0cfa4h),a		;48d6   ; va a R6 (0xCFA4)
	ld d,000h		;48d9
	cp 020h		;48db   ; 0x20: solo ruido
	jr nz,L_48E1		;48dd
	ld d,038h		;48df
L_48E1:
	ld a,(iy+000h)		;48e1   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	and 007h		;48e4
	or d			;48e6
	ld (iy+000h),a		;48e7   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	ret			;48ea
L_48EB:
	res 7,(iy+00ch)		;48eb   ; fin: solo tono
	ld a,(iy+000h)		;48ef   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	or 038h		;48f2
	ld (iy+000h),a		;48f4   ; +0x00 mezclador (0x38 tono, 0x3F callado)
	ret			;48f7
envolvente_tono:		; Cada +0B cuadros un paso de la envolvente de tono (+5/+6): desplazamiento con signo sobre el periodo
	dec (iy+00bh)		;48f8   ; +0x0B cuenta del tono
	ret nz			;48fb
	ld l,(iy+005h)		;48fc   ; +0x05 tono: puntero (bajo)
	ld h,(iy+006h)		;48ff   ; +0x06 tono: puntero (alto)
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
	ld (iy+00bh),a		;4911   ; +0x0B cuenta del tono
	ld (iy+005h),l		;4914   ; +0x05 tono: puntero (bajo)
	ld (iy+006h),h		;4917   ; +0x06 tono: puntero (alto)
	ret			;491a
L_491B:
	ld (iy+00bh),001h		;491b   ; +0x0B cuenta del tono
	ld (iy+005h),l		;491f   ; +0x05 tono: puntero (bajo)
	ld (iy+006h),h		;4922   ; +0x06 tono: puntero (alto)
	ld e,a			;4925   ; DE = A
	ld d,000h		;4926
	bit 7,a		;4928
	jr z,L_492E		;492a
	ld d,0ffh		;492c
L_492E:
	ld l,(iy+009h)		;492e   ; el periodo de la nota mas el desplazamiento
	ld h,(iy+00ah)		;4931   ; +0x0A periodo de la nota (alto)
	add hl,de			;4934
	ld (iy+001h),l		;4935   ; +0x01 periodo (bajo)
	ld (iy+002h),h		;4938   ; +0x02 periodo (alto)
	ret			;493b
L_493C:
	ld e,(hl)			;493c   ; DE = la palabra de (HL)
	inc hl			;493d
	ld d,(hl)			;493e
	ex de,hl			;493f
	jr L_4902		;4940
envolvente_volumen:		; Cada +8 cuadros un volumen de la envolvente (+3/+4) menos la atenuacion (+11)
	dec (iy+008h)		;4942   ; +0x08 cuenta del volumen
	ret nz			;4945
	ld l,(iy+003h)		;4946   ; +0x03 volumen: puntero (bajo)
	ld h,(iy+004h)		;4949   ; +0x04 volumen: puntero (alto)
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
	ld (iy+008h),e		;495a   ; los cuadros que dura este volumen
	ld (iy+003h),l		;495d   ; +0x03 volumen: puntero (bajo)
	ld (iy+004h),h		;4960   ; +0x04 volumen: puntero (alto)
	and 00fh		;4963   ; el volumen menos la atenuacion, sin bajar de 0
	sub (iy+011h)		;4965   ; +0x11 atenuacion
	jr nc,L_496B		;4968
	xor a			;496a
L_496B:
	ld (iy+007h),a		;496b   ; +0x07 volumen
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
	ld (iy+008h),0ffh		;4979   ; +0x08 cuenta del volumen
	ret			;497d
pon_cancion:		; Cancion A: sus 3 pistas desde la tabla de 0xC000 (6 bytes cada una)
	push ix		;497e   ; la cancion
	ld (0cd10h),a		;4980   ; 0xCD10 cancion
	di			;4983
	ld l,a			;4984   ; * 6
	ld h,000h		;4985
	add hl,hl			;4987   ; * 6
	ld d,h			;4988
	ld e,l			;4989
	add hl,hl			;498a
	add hl,de			;498b
	ld de,0c000h		;498c   ; + 0xC000
	add hl,de			;498f
	ld ix,0cf20h		;4990   ; las 3 pistas de la musica
	ld de,0000fh		;4994
	ld b,003h		;4997
	ld c,001h		;4999
L_499B:
	ld a,c			;499b   ; la pista se reinicia
	call reinicia_pista		;499c   ; reinicia_pista: La pista A
	ld a,(hl)			;499f   ; su puntero
	inc hl			;49a0
	ld (ix+003h),a		;49a1   ; +0x03 pista (baja)
	ld a,(hl)			;49a4
	inc hl			;49a5
	ld (ix+004h),a		;49a6   ; +0x04 pista (alta)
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
	ld a,(0cd11h)		;49bb   ; 0xCD11 efecto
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
	push bc			;49d0   ; el efecto pendiente se pone
	push de			;49d1
	push hl			;49d2
	ld a,e			;49d3   ; el efecto en 0xCD11
	ld (0cd11h),a		;49d4   ; 0xCD11 efecto
	add a,a			;49d7   ; su pista en la tabla de 0xC880
	ld e,a			;49d8   ; DE = A
	ld d,000h		;49d9
	ld hl,0c880h		;49db   ; su pista en 0xC880 + A * 2
	add hl,de			;49de
	ld e,(hl)			;49df   ; DE = la palabra de (HL)
	inc hl			;49e0
	ld d,(hl)			;49e1
	di			;49e2
	ld a,004h		;49e3   ; la cuarta pista
	call reinicia_pista		;49e5   ; reinicia_pista: La pista A
	ld (0cf50h),de		;49e8   ; su puntero
	ei			;49ec
	pop hl			;49ed
	pop de			;49ee
	pop bc			;49ef
	ret			;49f0
efecto_libre:		; NC si la cuarta pista calla; CF si suena un efecto
	ld a,(0cf92h)		;49f1   ; el canal del efecto callado?
	cp 03fh		;49f4
	scf			;49f6
	ret nz			;49f7
	ld a,(0cf9eh)		;49f8   ; y sin efecto pendiente?
	or a			;49fb
	scf			;49fc
	ret nz			;49fd
	xor a			;49fe   ; libre: sin prioridad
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
	push bc			;4a15   ; la pista A
	push de			;4a16
	push hl			;4a17
	ld hl,0cf20h		;4a18
	ld bc,0000fh		;4a1b
	call elemento_a		;4a1e   ; desde la plantilla
	ld hl,04a42h		;4a21
	ldir		;4a24
	ld hl,0cf5ch		;4a26   ; y su canal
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
	ld a,(0cc8dh)		;4b2a   ; 0xCC8D S#0 del cuadro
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
	ld hl,0cd80h		;4b62   ; 0xCD80 atributos de los sprites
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
	ld (0cd1fh),a		;4b7b   ; 0xCD1F juego de patrones altos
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
	rr c		;4bc3   ; el bit 0 de C pasa al 0 de A, 8 veces: A = C al reves
	rla			;4bc5
	rr c		;4bc6
	rla			;4bc8
	rr c		;4bc9
	rla			;4bcb
	rr c		;4bcc   ; el cuarto bit
	rla			;4bce
	rr c		;4bcf
	rla			;4bd1
	rr c		;4bd2
	rla			;4bd4
	rr c		;4bd5
	rla			;4bd7
	rr c		;4bd8   ; el ultimo
	rla			;4bda
	ret			;4bdb
direcciones_patron:		; Banco 4; HL = su patron C (32 bytes; desde 0x80, 0x8000/0x9000/0xA000 segun 0xCD1F), DE = VRAM 0x7800 + A * 32, BC = B * 32
	push af			;4bdc   ; banco 4
	ld a,004h		;4bdd
	call pon_banco		;4bdf   ; banco 4 en 0x8000
	pop af			;4be2
	ld l,c			;4be3   ; HL = C * 32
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
	ld a,(0cd1fh)		;4bf4   ; juego de 0xCD1F: 0x8000, 0x9000 o 0xA000
	or a			;4bf7
	jr z,L_4C04		;4bf8
	cp 001h		;4bfa
	ld de,09000h		;4bfc
	jr z,L_4C04		;4bff
	ld de,0a000h		;4c01
L_4C04:
	add hl,de			;4c04   ; HL = el patron en el banco 4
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
	ld a,(0ccc0h)		;4c20   ; 0xCCC0 sprites usados
	push af			;4c23
	add a,c			;4c24
	ld (0ccc0h),a		;4c25   ; 0xCCC0 sprites usados
	pop af			;4c28
	ld l,a			;4c29   ; HL = A
	ld h,000h		;4c2a
	add hl,hl			;4c2c   ; * 4
	add hl,hl			;4c2d
	ld de,0cd80h		;4c2e   ; 0xCD80 atributos de los sprites
	add hl,de			;4c31
	ret			;4c32
colores_sprites:		; Los colores de B sprites desde el C de 0xDB4B (16 bytes cada uno) al sprite A de la VRAM
	ld l,a			;4c33   ; DE = 0x7400 + A * 16: los colores del sprite A
	ld h,000h		;4c34
	add hl,hl			;4c36   ; * 16
	add hl,hl			;4c37
	add hl,hl			;4c38
	add hl,hl			;4c39
	ld de,07400h		;4c3a
	add hl,de			;4c3d
	push hl			;4c3e
	ld l,b			;4c3f   ; BC = B * 16 bytes
	ld h,000h		;4c40
	ld a,c			;4c42
	add hl,hl			;4c43   ; * 16
	add hl,hl			;4c44
	add hl,hl			;4c45
	add hl,hl			;4c46
	ld b,h			;4c47
	ld c,l			;4c48
	ld l,a			;4c49   ; HL = 0xDB4B + C * 16
	ld h,000h		;4c4a
	add hl,hl			;4c4c   ; * 16
	add hl,hl			;4c4d
	add hl,hl			;4c4e
	add hl,hl			;4c4f
	ld de,0db4bh		;4c50
	add hl,de			;4c53
	pop de			;4c54
	call escribe_vram_bc		;4c55   ; a la VRAM
	ei			;4c58
	ret			;4c59
sprites_a_vram:		; Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM (0x7600)
	ei			;4c5a
	call espera_cuadro		;4c5b   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd80h		;4c5e   ; 0xCD80 atributos de los sprites
	ld de,07600h		;4c61
	ld b,080h		;4c64
	call escribe_vram		;4c66   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;4c69
	ret			;4c6a
borra_atributos:		; Los 32 atributos con la plantilla de b0:4C7C (Y = 0xD8: aqui se acaban)
	ld de,0cd80h		;4c6b   ; 0xCD80 atributos de los sprites
	ld a,020h		;4c6e
L_4C70:
	ld hl,04c7ch		;4c70   ; la plantilla de 4 bytes, A veces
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
	ld (0cc84h),hl		;4ca6   ; 0xCC84 tamano de la orden del VDP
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
; DATOS salto_4CC1: `ld a,0`: los dos bytes que salta el `jr` de b0:4CBF; no
;   se ejecutan
;   0x4cc1..0x4cc3  (2 bytes)
DATA_salto_4CC1:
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
	call por_8_de		;4ccf   ; DE en puntos (* 8)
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
	call tecla_select		;4cf4   ; tecla_select: Fila 7 bit 6
	or a			;4cf7
	jr z,L_4D01		;4cf8
	ld a,0ffh		;4cfa
	ld (0ccdch),a		;4cfc
	jr L_4D4A		;4cff
L_4D01:
	call boton_salto		;4d01   ; disparo: elegida
	or a			;4d04
	jr nz,L_4D4A		;4d05
	call boton_accion		;4d07   ; boton_accion: A = la accion recien pulsada
	or a			;4d0a
	jr nz,L_4D4A		;4d0b
	call direccion		;4d0d   ; arriba o abajo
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
	ld a,(0ccdeh)		;4d60   ; 0x60 o 0x68 (flecha o hueco) de la fila 0xC8
	cpl			;4d63   ; 0xCCDE: pintada o borrada
	and 008h		;4d64
	add a,060h		;4d66
	ld h,a			;4d68
	ld l,0c8h		;4d69
	push iy		;4d6b   ; el sitio de la opcion 0xCCDC
	ld a,(0ccdch)		;4d6d   ; la casilla de la opcion: (X, Y) de IY * 8 desde DE
	add a,a			;4d70
	ld e,a			;4d71   ; DE = A
	ld d,000h		;4d72
	add iy,de		;4d74
	call tamano_8		;4d76   ; tamano_8: Ordenes de 8 x 8
	ld de,(0ccdah)		;4d79   ; la esquina del menu
	ld a,(iy+000h)		;4d7d   ; + X * 8
	rlca			;4d80
	rlca			;4d81
	rlca			;4d82
	add a,d			;4d83
	ld d,a			;4d84
	ld a,(iy+001h)		;4d85   ; + Y * 8
	rlca			;4d88
	rlca			;4d89
	rlca			;4d8a
	add a,e			;4d8b
	ld e,a			;4d8c
	call copia_hmmm		;4d8d   ; copia la flecha (o el hueco)
	ld a,01eh		;4d90   ; la siguiente vez dentro de 30 cuadros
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
	ld e,(iy+000h)		;4daa   ; el divisor
	ld d,(iy+001h)		;4dad
	bit 7,d		;4db0
	ret nz			;4db2
	bit 0,e		;4db3   ; el bit 0 de E: desde aqui se pintan los ceros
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
	ld (0cc86h),a		;4e1f   ; 0xCC86 pagina que se ve
muestra_pagina:		; Ensena la pagina de 0xCC86 (R#2 = 0x1F + pagina * 32)
	call espera_vdp		;4e22   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,(0cc86h)		;4e25   ; 0xCC86 pagina que se ve
	and 003h		;4e28
	rrca			;4e2a
	rrca			;4e2b
	rrca			;4e2c
	or 01fh		;4e2d
	ld d,a			;4e2f
	ld a,002h		;4e30   ; registro 2
	call pon_registro		;4e32   ; pon_registro: Registro A del VDP = D
	ret			;4e35
cambia_pagina:		; 0xCC86 pasa a la otra pagina
	ld a,(0cc86h)		;4e36   ; 0xCC86 pagina que se ve
	xor 001h		;4e39
	ld (0cc86h),a		;4e3b   ; 0xCC86 pagina que se ve
	ret			;4e3e

; ----------------------------------------------------------------------
; ===== Biblioteca de ordenes del V9938 (R#32-R#46) =====
; ----------------------------------------------------------------------
orden_tamano:		; NX/NY de la orden desde 0xCC84 (D = ancho, E = alto; ancho 0 = 256)
	ld de,(0cc84h)		;4e3f   ; 0xCC84 tamano de la orden del VDP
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
	ld (0cc84h),hl		;4e5e   ; 0xCC84 tamano de la orden del VDP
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
	di			;4e7f   ; guarda los registros
	push af			;4e80
	push bc			;4e81
	push de			;4e82
	ld e,a			;4e83
	ld a,(00007h)		;4e84   ; el puerto 0x99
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
	ld a,0c0h		;4e99   ; HMMV
	push hl			;4e9b
	ld h,000h		;4e9c   ; H = 0: la Y de 0xCC87 es L
	ld (0cc87h),hl		;4e9e   ; 0xCC87 Y de origen de la orden
	pop hl			;4ea1
L_4EA2:
	ld (0cc8bh),a		;4ea2   ; 0xCC8B orden del VDP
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
	ld a,000h		;4ebc   ; R#45 ARG = 0
	out (c),a		;4ebe
	ld a,(0cc8bh)		;4ec0   ; R#46 la orden
	out (c),a		;4ec3
	call estado_0		;4ec5   ; estado_0: R#15 = 0
	ei			;4ec8
	ret			;4ec9
mueve_lineas_ymmm:		; YMMM (0xE0): B lineas enteras desde la Y = HL a la Y = DE
	di			;4eca
	ld a,022h		;4ecb   ; empieza en R#34 (SY)
	call empieza_orden		;4ecd   ; R#34
	xor a			;4ed0
	out (c),l		;4ed1   ; SY = HL
	out (c),h		;4ed3   ; SY alta
	out (c),a		;4ed5   ; DX = 0
	out (c),a		;4ed7
	out (c),e		;4ed9   ; DY = DE
	out (c),d		;4edb   ; DY alta
	out (c),a		;4edd   ; NX = 0
	out (c),a		;4edf
	out (c),b		;4ee1   ; NY = B
	out (c),a		;4ee3
	out (c),a		;4ee5   ; NY alta = 0
	ld a,000h		;4ee7   ; R#45 ARG = 0
	out (c),a		;4ee9
	ld a,0e0h		;4eeb   ; R#46 = YMMM
	out (c),a		;4eed
	call estado_0		;4eef   ; estado_0: R#15 = 0
	ei			;4ef2
	ret			;4ef3
copia_hmmm_sigue:		; HMMM con las Y de antes (0xCC87/0xCC89)
	xor a			;4ef4   ; ARG 0
	ld (0cc8ch),a		;4ef5   ; 0xCC8C ARG de la orden
	ld a,0d0h		;4ef8   ; HMMM
	ld (0cc8bh),a		;4efa   ; 0xCC8B orden del VDP
	jr L_4F3C		;4efd
copia_lmmm_espejo:		; LMMM (0x90) de derecha a izquierda (ARG = 4: DIX)
	ld a,004h		;4eff   ; ARG = 4: de derecha a izquierda
	ld (0cc8ch),a		;4f01   ; 0xCC8C ARG de la orden
	ld a,090h		;4f04   ; LMMM
	jr L_4F2A		;4f06
copia_lmmm_tras:		; LMMM con TIMP (0x98): el color 0 no se copia
	xor a			;4f08   ; ARG 0
	ld (0cc8ch),a		;4f09   ; 0xCC8C ARG de la orden
	ld a,098h		;4f0c   ; LMMM con TIMP
	jr L_4F2A		;4f0e
copia_hmmm_misma_y:		; HMMM con la Y de origen de antes (0xCC87)
	xor a			;4f10
	ld (0cc8ch),a		;4f11   ; 0xCC8C ARG de la orden
	ld a,0d0h		;4f14   ; HMMM
	ld (0cc8bh),a		;4f16   ; 0xCC8B orden del VDP
	jr L_4F34		;4f19
copia_hmmm_espejo:		; HMMM (0xD0) con ARG = 4 (DIX)
	ld a,004h		;4f1b   ; ARG = 4
	ld (0cc8ch),a		;4f1d   ; 0xCC8C ARG de la orden
	ld a,0d0h		;4f20   ; HMMM
	jr L_4F2A		;4f22
copia_hmmm:		; HMMM (0xD0): de (H, L) a (D, E), del tamano de 0xCC84
	xor a			;4f24   ; ARG 0
	ld (0cc8ch),a		;4f25   ; 0xCC8C ARG de la orden
	ld a,0d0h		;4f28   ; HMMM
L_4F2A:
	ld (0cc8bh),a		;4f2a   ; la orden en 0xCC8B
	push hl			;4f2d
	ld h,000h		;4f2e   ; SY = L
	ld (0cc87h),hl		;4f30   ; 0xCC87 Y de origen de la orden
	pop hl			;4f33
L_4F34:
	push de			;4f34
	ld d,000h		;4f35   ; DY = E
	ld (0cc89h),de		;4f37   ; 0xCC89 Y de destino de la orden
	pop de			;4f3b
L_4F3C:
	di			;4f3c   ; la orden de 0xCC8B
	push bc			;4f3d   ; guarda los registros
	push de			;4f3e
	push hl			;4f3f
	ld a,020h		;4f40   ; desde R#32 (SX)
	call empieza_orden		;4f42   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4f45
	out (c),h		;4f46   ; SX = H
	out (c),a		;4f48   ; SX alta = 0
	ld hl,(0cc87h)		;4f4a   ; SY
	out (c),l		;4f4d   ; SY baja
	out (c),h		;4f4f   ; SY alta
	out (c),d		;4f51   ; DX = D
	out (c),a		;4f53   ; DX alta = 0
	ld hl,(0cc89h)		;4f55   ; DY
	out (c),l		;4f58   ; DY baja
	out (c),h		;4f5a   ; DY alta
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
	di			;4f73   ; HMMM con SY de 0x100 en adelante (la pagina 2)
	push bc			;4f74
	push de			;4f75
	ld a,020h		;4f76
	call empieza_orden		;4f78   ; desde R#32
	xor a			;4f7b
	out (c),h		;4f7c   ; SX = H
	out (c),a		;4f7e   ; SX alta
	out (c),l		;4f80   ; SY = 0x100 + L
	ld a,001h		;4f82   ; SY alta = 1: la pagina 1
	out (c),a		;4f84
	xor a			;4f86
	out (c),d		;4f87   ; DX = D
	out (c),a		;4f89
	out (c),e		;4f8b   ; DY = E
	out (c),a		;4f8d
	call orden_tamano		;4f8f   ; orden_tamano: NX/NY de la orden desde 0xCC84
	out (c),a		;4f92
	ld a,000h		;4f94   ; ARG = 0
	out (c),a		;4f96
	ld a,0d0h		;4f98   ; HMMM
	out (c),a		;4f9a
	call estado_0		;4f9c   ; estado_0: R#15 = 0
	pop de			;4f9f
	pop bc			;4fa0
	ei			;4fa1
	ret			;4fa2
L_4FA3:
	push hl			;4fa3
	ld l,e			;4fa4   ; L = la Y
	ld h,001h		;4fa5   ; H = 1: la Y alta (pagina 1)
	ld (0cc87h),hl		;4fa7   ; 0xCC87 Y de origen de la orden
	pop hl			;4faa
	call L_4FAF		;4fab
	ret			;4fae
L_4FAF:
	di			;4faf   ; HMMC con la orden escrita a mano
	push de			;4fb0
	ld a,024h		;4fb1   ; desde R#36
	call empieza_orden		;4fb3   ; empieza_orden: Espera a que acabe la orden de antes y pone R#17 = A con autoincrement
	xor a			;4fb6
	out (c),d		;4fb7   ; DX = D
	out (c),a		;4fb9   ; DX alta
	ld de,(0cc87h)		;4fbb   ; DY de 0xCC87
	out (c),e		;4fbf   ; DY baja
	out (c),d		;4fc1   ; DY alta
	call orden_tamano		;4fc3   ; orden_tamano: NX/NY de la orden desde 0xCC84
	outi		;4fc6   ; R#44: el primer byte
	ld a,000h		;4fc8   ; R#45 = 0
	out (c),a		;4fca
	ld a,0f0h		;4fcc   ; R#46 = HMMC
	out (c),a		;4fce
	dec c			;4fd0
	dec c			;4fd1
	ld a,0ach		;4fd2   ; R#17 = 44 sin autoincremento
	out (c),a		;4fd4
	ld a,091h		;4fd6
	out (c),a		;4fd8
	inc c			;4fda
	inc c			;4fdb
	otir		;4fdc   ; el resto a R#44
	call estado_0		;4fde   ; estado_0: R#15 = 0
	pop de			;4fe1
	ei			;4fe2
	ret			;4fe3
pinta_hmmc:		; HMMC (0xF0): pinta en (D, E) los bytes de HL, del tamano de 0xCC84
	call espera_vdp		;4fe4   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,0f0h		;4fe7   ; HMMC
	ld (0cc8bh),a		;4fe9   ; 0xCC8B orden del VDP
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
	ld a,0f0h		;4ffd   ; HMMC
	ld (0cc8bh),a		;4fff   ; 0xCC8B orden del VDP
	push de			;5002
	call prepara_cmc		;5003   ; prepara_cmc: R#36-R#43
	ld a,(0cc90h)		;5006   ; 0xCC90 color del texto
	ld d,a			;5009   ; D = la mascara de 0xCC90
	ld a,(hl)			;500a
	inc hl			;500b
	and d			;500c   ; el primer byte con la mascara
	out (c),a		;500d
	dec b			;500f
	call lanza_cmc		;5010   ; lanza_cmc: R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo
L_5013:
	ld a,(hl)			;5013   ; el resto de los bytes con la mascara
	inc hl			;5014
	and d			;5015
	out (c),a		;5016
	djnz L_5013		;5018
	pop de			;501a
	ei			;501b
	ret			;501c
pinta_lmmc_nibbles:		; LMMC con TIMP (0xB8): cada byte de HL son dos puntos (nibble alto y bajo), con la mascara de 0xCC90
	call espera_vdp		;501d   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	ld a,0b8h		;5020   ; LMMC con TIMP
	ld (0cc8bh),a		;5022   ; 0xCC8B orden del VDP
	push de			;5025
	call prepara_cmc		;5026   ; prepara_cmc: R#36-R#43
	ld a,(0cc90h)		;5029   ; 0xCC90 color del texto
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
	ld a,(hl)			;5046   ; el nibble alto del byte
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
	ld a,(hl)			;5052   ; el nibble bajo con la mascara
	and 00fh		;5053   ; el nibble bajo
	and d			;5055
	out (c),a		;5056
	inc hl			;5058
	dec b			;5059
	ret			;505a
prepara_cmc:		; R#36-R#43: destino (D, E) y tamano, para HMMC/LMMC
	di			;505b   ; la orden en curso acaba
	ld a,(00007h)		;505c   ; el puerto de escritura del VDP (0x98)
	ld c,a			;505f   ; en C
	inc c			;5060
	ld a,024h		;5061   ; R#17 = 36
	out (c),a		;5063
	ld a,091h		;5065   ; R#17 con el bit 7: autoincremento
	out (c),a		;5067
	inc c			;5069
	inc c			;506a
	xor a			;506b
	out (c),d		;506c   ; DX = D
	out (c),a		;506e
	out (c),e		;5070   ; DY = E
	out (c),a		;5072
	call orden_tamano		;5074   ; orden_tamano: NX/NY de la orden desde 0xCC84
	ret			;5077
lanza_cmc:		; R#44 = 0, R#46 = la orden de 0xCC8B y R#17 = 44 fijo: lo que siga va a R#44
	ld a,000h		;5078
	out (c),a		;507a
	ld a,(0cc8bh)		;507c   ; 0xCC8B orden del VDP
	out (c),a		;507f
	dec c			;5081
	dec c			;5082
	ld a,0ach		;5083   ; R#17 = 0xAC: R#44 sin autoincremento
	out (c),a		;5085
	ld a,091h		;5087   ; R#17 = 0xAC: R#44 fijo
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
	pop de			;50a0   ; DE avanza los B bytes escritos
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
	ld b,e			;50c0   ; los C sueltos
	otir		;50c1
L_50C3:
	ld a,d			;50c3   ; luego B bloques de 256
	or a			;50c4
	jr z,L_50CE		;50c5
L_50C7:
	ld b,000h		;50c7   ; cada bloque de 256
	otir		;50c9
	dec a			;50cb
	jr nz,L_50C7		;50cc
L_50CE:
	pop de			;50ce   ; DE avanza los BC bytes escritos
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
	out (c),a		;50da   ; A en la VRAM
	djnz L_50DA		;50dc
	ret			;50de
lee_vram:		; Lee B bytes de la VRAM HL a la RAM de HL
	di			;50df
	call vram_lee		;50e0   ; vram_lee: Direccion de lectura HL
	inir		;50e3   ; a la RAM de HL
	ret			;50e5
vram_escribe_alta:		; Direccion de escritura DE + 0x10000 (R#14 con el bit 16)
	ld a,(00007h)		;50e6   ; el puerto de escritura del VDP (0x98)
	ld c,a			;50e9   ; en C
	inc c			;50ea
	ld a,d			;50eb
	rlca			;50ec   ; A14-A15 de D
	rlca			;50ed
	and 003h		;50ee
	or 004h		;50f0   ; + A16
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
	and 03fh		;5107   ; los 6 bits altos de la direccion
	or 040h		;5109
	out (c),e		;510b
	out (c),a		;510d
	dec c			;510f
	ret			;5110
vram_lee:		; Direccion de lectura HL
	ld a,(00007h)		;5111   ; R#14: bits 14-15 de HL
	ld c,a			;5114   ; en C
	inc c			;5115
	ld a,h			;5116
	rlca			;5117   ; A14-A15 de H
	rlca			;5118
	and 003h		;5119
	out (c),a		;511b
	ld a,08eh		;511d   ; R#14 con el bit 7
	out (c),a		;511f
	ld a,h			;5121   ; los 14 bajos (bit 6 a 0: lectura)
	and 03fh		;5122
	out (c),l		;5124
	out (c),a		;5126
	dec c			;5128
	ret			;5129
estado_0:		; R#15 = 0 (vuelve a leer S#0, el de la BIOS)
	dec c			;512a   ; R#15 = 0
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
	in a,(c)		;5146   ; S#2
	and 001h		;5148   ; CE: orden en marcha
	jr nz,L_5146		;514a
	ret			;514c
estado_2:		; R#15 = 2
	ld a,(00007h)		;514d   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5150   ; en C
	inc c			;5151
	ld a,002h		;5152   ; R#15 = 2: leer S#2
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
	ld a,000h		;5168   ; R#15 = 0: leer S#0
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
	bit 0,b		;5180   ; orden en marcha?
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
	xor a			;518c   ; sin letras de dibujo, hiragana, sin sombra, sin cortar, sin repetir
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
	ld (0ccc2h),de		;51a9   ; la ventana
	ld a,c			;51ad   ; el color en los dos nibbles: la mascara de cada punto
	rlca			;51ae   ; los 4 bits bajos arriba (* 16)
	rlca			;51af
	rlca			;51b0
	rlca			;51b1
	or c			;51b2
	ld (0cc90h),a		;51b3   ; 0xCC90 color del texto
	ld de,(0ccc2h)		;51b6   ; la linea de las letras: 2 cuadros mas abajo
	inc e			;51ba
	inc e			;51bb
	ld (0ccc6h),de		;51bc
	ld de,(0ccc2h)		;51c0
	call por_8_de		;51c4   ; por_8_de: D y E * 8
	ld (0cd6ah),hl		;51c7   ; el cursor en puntos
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
; DATOS salto_51E4: Los dos bytes que salta el `jr` de b0:51E2; no se ejecutan
;   0x51e4..0x51e6  (2 bytes)
DATA_salto_51E4:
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
	cp 0ffh		;522d   ; 0xFF: entra o sale de las piezas de dibujo (0xCCE2)
	jp z,texto_letras_dibujo		;522f   ; texto_letras_dibujo: 0xFF
	cp 0fch		;5232   ; 0xFC n: la letra de detras n veces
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
	cp 0f7h		;5259   ; 0xF7: katakana / hiragana (empieza en hiragana)
	jp z,texto_kana		;525b   ; texto_kana: 0xF7
	cp 0f6h		;525e   ; 0xF6: guarda el cursor
	jp z,texto_guarda_cursor		;5260   ; texto_guarda_cursor: 0xF6
	cp 0f5h		;5263   ; 0xF5: vuelve al cursor guardado
	jp z,texto_vuelve_cursor		;5265   ; texto_vuelve_cursor: 0xF5
	cp 0f3h		;5268   ; 0xF3: letras con sombra
	jp z,texto_sombra		;526a   ; texto_sombra: 0xF3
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
	ld a,(0cce9h)		;529b   ; repitiendo: vuelve a la letra marcada (0xCD6A)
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
	ld a,(0cce7h)		;52b2   ; con ruido de maquina?
	or a			;52b5
	ret z			;52b6
	ld a,(0cce3h)		;52b7   ; y con espera?
	or a			;52ba
	ret z			;52bb
	push de			;52bc
	ld a,001h		;52bd   ; efecto 0x01
	call efecto_si_otro		;52bf   ; efecto_si_otro: Efecto A salvo que sea el mismo que suena
	pop de			;52c2
	ret			;52c3
cuadros_por_letra:		; B = la espera de cada letra (0xCCE6), 0 sin espera
	ld b,000h		;52c4
	ld a,(0cce3h)		;52c6   ; sin espera: 0 cuadros
	or a			;52c9
	ret z			;52ca
	ld a,(0cce6h)		;52cb
	ld b,a			;52ce
	ret			;52cf
corta_texto:		; CF si se puede cortar y se pulsa algo
	ld a,(0cce8h)		;52d0
	or a			;52d3
	ret z			;52d4
	call alguna_tecla		;52d5   ; alguna_tecla: A distinto de 0 si se pulsa el salto o la accion
	or a			;52d8
	ret z			;52d9
	scf			;52da   ; acarreo: si
	ret			;52db
texto_linea:		; 0x0D: vuelve a la X de la ventana, 16 puntos mas abajo
	ld a,(0ccc6h)		;52dc   ; 2 lineas de 8 mas abajo
	add a,002h		;52df
	ld (0ccc6h),a		;52e1
	ld a,(0ccc3h)		;52e4   ; la X de la ventana
	rlca			;52e7
	rlca			;52e8
	rlca			;52e9
	ld d,a			;52ea
	ld a,e			;52eb
	add a,010h		;52ec
	ld e,a			;52ee
	jp L_5226		;52ef
texto_repite:		; 0xFC n: marca la letra de detras para pintarla n veces
	ld a,(hl)			;52f2   ; cuantas veces se repite
	inc hl			;52f3
	dec a			;52f4
	ld (0cce9h),a		;52f5
	ld (0cd6ah),hl		;52f8
	jp L_5226		;52fb
texto_letras_dibujo:		; 0xFF
	ld bc,0cce2h		;52fe
	jp texto_cambia		;5301   ; texto_cambia: Cambia la bandera de BC y sigue
texto_guarda_ventana:		; 0xFB
	push hl			;5304   ; la ventana (0xCCC2/0xCCC4) en 0xCCC8/0xCCCA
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
	call por_8_hl		;5328   ; por_8_hl: H y L * 8
	sla l		;532b
	ld (0cc84h),hl		;532d   ; 0xCC84 tamano de la orden del VDP
	ld hl,(0ccc8h)		;5330
	call por_8_hl		;5333   ; por_8_hl: H y L * 8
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
	push hl			;5352   ; el cursor, la linea y la ventana a 0xCCCC-0xCCD1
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
	ld de,(0cccch)		;536e   ; los vuelve a poner
	ld hl,(0ccceh)		;5372
	ld (0ccc6h),hl		;5375
	ld hl,(0ccd0h)		;5378
	ld (0ccc2h),hl		;537b
	pop hl			;537e
	ret			;537f
texto_sombra:		; 0xF3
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
	ld de,01104h		;53ac   ; ventana de 0x11 x 4 en (2, 3)
	ld (0ccc4h),de		;53af
	ld de,00203h		;53b3
	ld (0ccc2h),de		;53b6
	push de			;53ba
	inc e			;53bb
	inc e			;53bc
	ld (0ccc6h),de		;53bd
	pop de			;53c1
	call por_8_de		;53c2   ; por_8_de: D y E * 8
	jr L_53E2		;53c5
texto_ventana:		; 0xFD x y w h
	ld d,(hl)			;53c7   ; X, Y de la ventana
	inc hl			;53c8
	ld e,(hl)			;53c9
	inc hl			;53ca
	ld (0ccc2h),de		;53cb
	push de			;53cf
	inc e			;53d0
	inc e			;53d1
	ld (0ccc6h),de		;53d2
	pop de			;53d6
	ld b,(hl)			;53d7   ; ancho y alto
	inc hl			;53d8
	ld c,(hl)			;53d9
	inc hl			;53da
	ld (0ccc4h),bc		;53db
	call por_8_de		;53df   ; por_8_de: D y E * 8
L_53E2:
	push de			;53e2
	push hl			;53e3
	call marco_de_ventana		;53e4   ; el marco de la ventana
	pop hl			;53e7
	pop de			;53e8
	jp L_5226		;53e9
byte_por_8:		; A = (HL) * 8; HL avanza (sin uso)
	ld a,(hl)			;53ec   ; A = (HL) * 8
	inc hl			;53ed
	rlca			;53ee
	rlca			;53ef
	rlca			;53f0
	ret			;53f1
pinta_letra:		; Pinta la letra de (HL) en DE y avanza 8 a la derecha
	ld a,(0cce2h)		;53f2
	or a			;53f5   ; letras de dibujo?
	jp z,L_5416		;53f6
	ld a,(hl)			;53f9   ; las de dibujo: su numero + 0x80, con HMMC
	push hl			;53fa
	add a,080h		;53fb
	call L_54A7		;53fd
	call tamano_8		;5400   ; 8 x 8
	push de			;5403
	ld b,020h		;5404   ; 32 bytes
	call pinta_hmmc_mascara		;5406   ; pinta_hmmc_mascara: HMMC con cada byte pasado por la mascara de 0xCC90
	pop de			;5409
	call x_mas_8		;540a   ; 8 a la derecha
	jr nz,L_5413		;540d
	ld a,e			;540f
	add a,008h		;5410
	ld e,a			;5412
L_5413:
	pop hl			;5413
	inc hl			;5414
	ret			;5415
L_5416:
	ld a,(0cce5h)		;5416   ; con sombra?
	or a			;5419
	jr nz,letra_con_sombra		;541a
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
letra_con_sombra:		; La letra con sombra: en (0xC9, 0xE1) con el color 1, encima en (0xC8, 0xE0) con su color, y el bloque a su sitio
	ld a,(hl)			;543f   ; la letra
	push de			;5440
	push de			;5441
	push af			;5442
	push hl			;5443
	ld hl,0e0c0h		;5444   ; borra 16 x 16 en (0xC0, 0xE0)
	ld de,01010h		;5447
	ld b,000h		;544a   ; con el byte 0x00
	call rellena_hmmv		;544c   ; rellena_hmmv: HMMV
	ld a,(0cc90h)		;544f   ; guarda el color
	ld (0ccebh),a		;5452
	ld a,011h		;5455   ; la sombra con el color 1
	ld (0cc90h),a		;5457   ; 0xCC90 color del texto
	pop hl			;545a
	pop af			;545b
	push af			;545c
	push hl			;545d
	ld de,0e1c9h		;545e   ; pinta la letra en (0xC9, 0xE1): un punto abajo a la derecha
	call L_541D		;5461
	ld a,(0ccebh)		;5464   ; el color de verdad
	ld (0cc90h),a		;5467   ; 0xCC90 color del texto
	pop hl			;546a
	pop af			;546b
	ld de,0e0c8h		;546c   ; y la letra en (0xC8, 0xE0) encima
	call L_541D		;546f
	ld (0ccech),hl		;5472   ; lo que sigue
	pop de			;5475
	ld hl,00a10h		;5476   ; 16 x 10
	ld (0cc84h),hl		;5479   ; 0xCC84 tamano de la orden del VDP
	ld a,e			;547c   ; 8 mas arriba
	sub 008h		;547d
	ld e,a			;547f
	ld hl,0e0c0h		;5480   ; la copia del dibujo a su sitio sin el color 0
	call copia_lmmm_tras		;5483   ; copia_lmmm_tras: LMMM con TIMP
	pop de			;5486
	ld hl,(0ccech)		;5487   ; lo que sigue y la X + 8
	ld a,(hl)			;548a
	call x_mas_8		;548b   ; x_mas_8: D + 8
	ret			;548e
x_mas_8:		; D + 8
	ld a,d			;548f
	add a,008h		;5490
	ld d,a			;5492
	ret			;5493
ajusta_tenten:		; 0x7E/0x7F (tenten, maru) suben un poco y vuelven 8 atras
	cp 07eh		;5494   ; 0x7E y 0x7F: tenten y maru
	ret c			;5496
	cp 080h		;5497
	ret nc			;5499
	ld a,e			;549a   ; 7 mas arriba
	sub 007h		;549b
	ld e,a			;549d
	ld a,d			;549e   ; y 8 a la izquierda: sobre la letra de antes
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
numero_de_letra:		; El codigo del texto -> la letra de la fuente: 0x20-0x5F -> 0-0x3F, 0xA0-0xDF -> 0x40-0x7F (hiragana; +0x60 en katakana)
	cp 020h		;54b5   ; menos de 0x20: codigo de control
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
	sub 020h		;54c6   ; 0x20-0x5F: las 64 primeras
	or a			;54c8
	ret			;54c9
L_54CA:
	sub 060h		;54ca   ; 0xA0-0xDF: los kana
	cp 07eh		;54cc
	jr nc,L_54DC		;54ce
	push bc			;54d0
	ld c,a			;54d1
	ld a,(0cce4h)		;54d2   ; katakana: 0x60 mas alla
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
	ld de,(0ccc2h)		;54de   ; la esquina de arriba a la izquierda del marco
	dec d			;54e2
	dec e			;54e3
	dec e			;54e4
	ld bc,(0ccc4h)		;54e5   ; el ancho del marco: 2 * ancho + 1
	sla c		;54e9
	inc c			;54eb
	call pinta_marco		;54ec   ; pinta_marco: El marco
	ld a,001h		;54ef   ; hay ventana pintada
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
	ld b,011h		;5509   ; con el byte 0x11
	call rellena_hmmv		;550b   ; rellena_hmmv: HMMV
	ret			;550e
rectangulo_ventana:		; HL = esquina, DE = tamano de la ventana en puntos
	ld hl,(0ccc2h)		;550f
	dec l			;5512
	call por_8_hl		;5513   ; por_8_hl: H y L * 8
	ld de,(0ccc4h)		;5516
	sla e		;551a
	inc e			;551c
	call por_8_de		;551d   ; por_8_de: D y E * 8
	ret			;5520
esconde_sprites_ventana:		; Esconde los sprites que caen dentro de la ventana (Y = 0xEE)
	push iy		;5521   ; los sprites dentro de la ventana
	push bc			;5523
	push de			;5524
	push hl			;5525
	call rectangulo_ventana		;5526   ; rectangulo_ventana: HL = esquina, DE = tamano de la ventana en puntos
	ld a,h			;5529   ; la esquina de abajo a la derecha
	add a,d			;552a
	ld d,a			;552b
	ld a,l			;552c
	add a,e			;552d
	ld e,a			;552e
	ld a,h			;552f   ; y 16 por encima y a la izquierda de la de arriba
	sub 010h		;5530
	ld h,a			;5532
	ld a,l			;5533
	sub 010h		;5534
	ld l,a			;5536
	ld iy,0cd80h		;5537   ; los 32 sprites
	ld b,020h		;553b
L_553D:
	ld a,(iy+000h)		;553d   ; la Y del sprite dentro de la ventana?
	cp l			;5540
	jr c,L_5553		;5541
	cp e			;5543
	jr nc,L_5553		;5544
	ld a,(iy+001h)		;5546   ; y la X?
	cp h			;5549
	jr c,L_5553		;554a
	cp d			;554c
	jr nc,L_5553		;554d
	ld (iy+000h),0eeh		;554f   ; escondido
L_5553:
	inc iy		;5553   ; el siguiente sprite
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
	call por_8_de		;556f   ; por_8_de: D y E * 8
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
	call 0ab21h		;55b8   ; b1 recuerda_pantalla: Al salir
	call pantalla_de_al_lado		;55bb   ; la de al lado (0xCC8E)
	ld hl,(0cc8eh)		;55be   ; 0xCC8E entrada del mapa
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
	ld a,(0cd06h)		;55db   ; 0xCD06 zona nueva
	cp c			;55de
	jr z,L_55EC		;55df
L_55E1:
	ld a,c			;55e1
	cp 0ffh		;55e2
	call nz,funde_a_negro_desde		;55e4   ; zona nueva: funde y pone su paleta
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
	call colores_disparos		;55f7   ; colores_disparos: Los colores de los sprites de los disparos
	call sprites_de_disparos		;55fa   ; sprites_de_disparos: Apaga la bomba y los 6 disparos y les da sus atributos
	call 0832ch		;55fd   ; b1 sin_golpe: Acaba el golpe y quita los empujones de los objetos
	call sin_sprites		;5600   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call pinta_pantalla		;5603   ; pinta las casillas
	call objetos_de_pantalla		;5606   ; objetos_de_pantalla: Vacia la lista de patrones
	call paleta_de_zona		;5609   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call colores_de_d258		;560c   ; colores_de_d258: Los 6 colores de 0xD258
	call pon_casa		;560f   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call dibuja_protagonista		;5612   ; los objetos de la pantalla
	call paleta_sin_fundido		;5615   ; paleta_sin_fundido: Pone la paleta sin oscurecer
	call sprites_a_vram		;5618   ; sprites_a_vram: Espera el cuadro y copia los 32 atributos de 0xCD80 a la VRAM
	xor a			;561b
	ld (0cceeh),a		;561c   ; 0xCCEE cambio de pantalla
	xor a			;561f
	ld (0cd09h),a		;5620
	call pon_casa		;5623   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;5626
pantalla_de_al_lado:		; Si el protagonista esta en un borde (X 0 / 0xF0, Y 0 / 0x70) mueve 0xCC8E a la de al lado y le pone en el borde de enfrente
	call pon_casa		;5627   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ld hl,(0cc8eh)		;562a   ; 0xCC8E entrada del mapa
	ld de,(0cca1h)		;562d   ; 0xCCA1 Y del protagonista
	ld a,(0cca2h)		;5631   ; 0xCCA2 X del protagonista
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
	ld (0cc8eh),hl		;5668   ; 0xCC8E entrada del mapa
	ld (0cca1h),de		;566b   ; 0xCCA1 Y del protagonista
	ret			;566f
entrada_siguiente:		; B entradas adelante en el mapa (saltando los separadores 0xF0-0xFE)
	inc hl			;5670   ; adelante hasta un separador (0xF0-0xFE; 0xFF no cuenta)
	ld a,(hl)			;5671
	cp 0f0h		;5672
	jr c,entrada_siguiente		;5674
	inc a			;5676
	jr z,entrada_siguiente		;5677
	djnz entrada_siguiente		;5679
	ret			;567b
entrada_anterior:		; B entradas atras en el mapa
	dec hl			;567c   ; atras hasta un separador
	ld a,(hl)			;567d
	cp 0f0h		;567e
	jr c,entrada_anterior		;5680
	inc a			;5682
	jr z,entrada_anterior		;5683
	djnz entrada_anterior		;5685
	ret			;5687
pinta_pantalla:		; Toma el juego de casillas (0xCD05) y la zona (0xCD06) nuevos y pinta las 144 casillas
	ld a,(0cc9eh)		;5688   ; 0xCC9E juego de casillas en el banco
	ld c,a			;568b
	ld a,(0cc9fh)		;568c   ; 0xCC9F zona
	ld b,a			;568f
	push bc			;5690
	ld a,(0cd05h)		;5691   ; 0xCD05 juego de casillas
	ld (0cc9eh),a		;5694   ; 0xCC9E juego de casillas en el banco
	ld a,(0cd06h)		;5697   ; 0xCD06 zona nueva
	ld (0cc9fh),a		;569a   ; 0xCC9F zona
	call banco_de_casillas		;569d   ; banco_de_casillas: Banco 2 o 3 segun el bit 1 del juego de casillas
	pop bc			;56a0
	call sin_sprites		;56a1   ; sin_sprites: Borra los atributos y los copia a la VRAM
	ld a,(0cc9fh)		;56a4   ; si cambia la zona, borra la zona de juego
	cp b			;56a7
	call nz,borra_zona_juego		;56a8   ; borra_zona_juego: Rellena con 0 las 0x90 lineas de arriba
	call pinta_casillas		;56ab   ; pinta_casillas: Pinta las 9 filas de 16 casillas de 0xCE00
	ret			;56ae
banco_de_casillas:		; Banco 2 o 3 segun el bit 1 del juego de casillas
	ld a,(0cc9eh)		;56af   ; 0xCC9E juego de casillas en el banco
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
	ld b,011h		;56c9   ; con el byte 0x11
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
	ld hl,0ce00h		;56dd   ; 0xCE00 casillas de la pantalla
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
	inc hl			;56f9   ; la siguiente casilla, 16 a la derecha
	ld a,d			;56fa
	add a,010h		;56fb
	ld d,a			;56fd
	jr nz,L_56E4		;56fe
	ld a,e			;5700   ; la siguiente fila, 16 mas abajo, hasta 0x90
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
	add hl,hl			;5712   ; * 128
	add hl,hl			;5713
	add hl,hl			;5714
	add hl,hl			;5715
	add hl,hl			;5716
	add hl,hl			;5717
	add hl,hl			;5718
	ld de,08000h		;5719   ; mitad baja o alta del banco
	ld a,(0cc9eh)		;571c   ; 0xCC9E juego de casillas en el banco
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
	ld hl,(0cc8eh)		;5733   ; 0xCC8E entrada del mapa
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
	ld ix,0ce00h		;5766   ; 0xCE00 casillas de la pantalla
	ld iy,0ce90h		;576a   ; 0xCE90 choque de las casillas
	ld a,(0cd05h)		;576e   ; 0xCD05 juego de casillas
	ld l,a			;5771   ; HL = A
	ld h,000h		;5772
	add hl,hl			;5774   ; * 64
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
	ld l,(ix+000h)		;5781   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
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
	ld de,0ce00h		;579f   ; 0xCE00 casillas de la pantalla
	ld a,(hl)			;57a2
	cp 0feh		;57a3
	jp z,pantalla_vacia		;57a5   ; pantalla_vacia: 0xFE
	ld a,(hl)			;57a8
	and 007h		;57a9
	ld (0cd05h),a		;57ab   ; 0xCD05 juego de casillas
	ld a,(hl)			;57ae
	rrca			;57af
	rrca			;57b0
	rrca			;57b1
	and 01fh		;57b2
	ld (0cd06h),a		;57b4   ; 0xCD06 zona nueva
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
	ld a,(hl)			;57d3   ; la casilla
	and 03fh		;57d4
	ld c,a			;57d6
	inc hl			;57d7
	ld a,(hl)			;57d8   ; cuantas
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
	ex af,af'			;57f0   ; alternando las dos casillas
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
	ld a,(hl)			;57fd   ; dos veces la casilla
	and 03fh		;57fe
	inc hl			;5800
	ld (de),a			;5801
	inc de			;5802
	ld (de),a			;5803
	inc de			;5804
	jr L_57B8		;5805
L_5807:
	ld a,(hl)			;5807   ; la casilla base y cuantas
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
	rlca			;5826   ; los 2 bits altos de A
	rlca			;5827
	push af			;5828
	and 003h		;5829
	add a,c			;582b   ; + la casilla base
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
	ld (0cd05h),a		;5839   ; 0xCD05 juego de casillas
	ld (0cd06h),a		;583c   ; 0xCD06 zona nueva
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
	ld b,003h		;5864   ; 3 bytes
	xor a			;5866
	call rellena		;5867   ; rellena: B bytes de A desde HL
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
	ld (0cd04h),a		;588a   ; 0xCD04 oscuridad
	call paleta_16		;588d   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ret			;5890
paleta_de_zona:		; La paleta de la zona 0xCC9F en 0xD002 (16 colores x R, B, V): los 6 primeros de b0:5A09 (o 5A1B en la zona 0x14) y 8 de b7:A400
	ld a,007h		;5891
	call pon_banco		;5893   ; banco 7 en 0x8000
	ld hl,0d002h		;5896
	xor a			;5899
	ld b,006h		;589a   ; 6 bytes
	call rellena		;589c   ; rellena: B bytes de A desde HL
	ld hl,05a09h		;589f
	ld a,(0cc9fh)		;58a2   ; zona 0x14: otros 6 primeros
	cp 014h		;58a5
	jr nz,L_58AC		;58a7
	ld hl,05a1bh		;58a9
L_58AC:
	ld de,0d020h		;58ac   ; 6 colores fijos a 0xD020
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
	call siguiente_nibble		;58d7   ; un nibble por color, cada 3 bytes
	ld (de),a			;58da   ; a su color (cada 3 bytes)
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
	ld (0cd04h),a		;5901   ; 0xCD04 oscuridad
	call paleta_16		;5904   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ret			;5907
empieza_fundido:		; Fundido de entrada: oscuridad 7 y cuenta 0xFF
	ld a,001h		;5908
	ld (0cd07h),a		;590a
	ld (0cd03h),a		;590d
	ld a,007h		;5910
	ld (0cd04h),a		;5912   ; 0xCD04 oscuridad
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
	ld (0cd04h),a		;592c   ; 0xCD04 oscuridad
	ret			;592f
funde_a_negro:		; Fundido de la paleta a negro: oscuridad de 0 a 7 (un paso cada 2 cuadros)
	xor a			;5930
	ld (0cd04h),a		;5931   ; 0xCD04 oscuridad
funde_a_negro_desde:		; Fundido a negro desde la oscuridad de 0xCD04
	ld a,(0cd04h)		;5934   ; 0xCD04 oscuridad
	and 007h		;5937
	ld (0cd04h),a		;5939   ; 0xCD04 oscuridad
L_593C:
	call espera_cuadro		;593c   ; espera_cuadro: Espera a la siguiente interrupcion
	call paleta_16		;593f   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	call espera_cuadro		;5942   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;5945   ; 0xCD04 oscuridad
	inc (hl)			;5948
	ld a,(hl)			;5949
	cp 008h		;594a
	jr c,L_593C		;594c
	ret			;594e
aparece:		; Fundido de negro a la paleta: oscuridad de 7 a 0
	ld a,007h		;594f
	ld (0cd04h),a		;5951   ; 0xCD04 oscuridad
L_5954:
	call espera_cuadro		;5954   ; espera_cuadro: Espera a la siguiente interrupcion
	call paleta_16		;5957   ; paleta_16: Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	call espera_cuadro		;595a   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;595d   ; 0xCD04 oscuridad
	dec (hl)			;5960
	jp p,L_5954		;5961
	ret			;5964
sigue_fundido:		; Un paso del fundido de entrada (cada 4 cuadros)
	ld a,(0cd07h)		;5965   ; fundiendo?
	or a			;5968
	ret z			;5969
	ld a,(0cd04h)		;596a   ; aun oscuro
	or a			;596d
	jr z,L_5982		;596e
	ld hl,0cd08h		;5970   ; la cuenta / 4: la oscuridad
	dec (hl)			;5973
	ld a,(hl)			;5974
	rrca			;5975
	rrca			;5976
	and 007h		;5977
	ld (0cd04h),a		;5979   ; 0xCD04 oscuridad
	ld a,0ffh		;597c
	ld (0cd12h),a		;597e
	ret			;5981
L_5982:
	xor a			;5982   ; acabado
	ld (0cd07h),a		;5983
	ld (0cd03h),a		;5986
	ret			;5989
paleta_12:		; Los 12 primeros colores con la oscuridad de 0xCD04
	ld b,00ch		;598a
	jr L_5990		;598c
paleta_16:		; Los 16 colores de 0xD002 con la oscuridad de 0xCD04
	ld b,010h		;598e
L_5990:
	ld a,(0cd04h)		;5990   ; 0xCD04 oscuridad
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
	ld a,(0cd04h)		;59a8   ; 0xCD04 oscuridad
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
	ld a,(iy+000h)		;59d0   ; el componente menos la oscuridad, sin bajar de 0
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
	ld (0cd04h),a		;59e7   ; 0xCD04 oscuridad
color_14:		; El color 14 desde 0xD02C con la oscuridad de 0xCD04
	ld iy,0d02ch		;59ea
	ld l,00eh		;59ee
	ld a,(0cd04h)		;59f0   ; 0xCD04 oscuridad
	ld c,a			;59f3
	call pon_color		;59f4   ; pon_color: El color L desde IY
	ret			;59f7
apaga_color_14:		; Fundido del color 14 a negro
	call espera_cuadro		;59f8   ; espera_cuadro: Espera a la siguiente interrupcion
	call color_14		;59fb   ; color_14: El color 14 desde 0xD02C con la oscuridad de 0xCD04
	call espera_cuadro		;59fe   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd04h		;5a01   ; 0xCD04 oscuridad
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
	ld (0ccb5h),a		;5a49   ; 0xCCB5 muelle
	ld a,020h		;5a4c   ; 32 patrones libres
	ld (0ccbfh),a		;5a4e   ; 0xCCBF patrones usados
	ld a,009h		;5a51   ; 9 sprites ya usados (protagonista y marcador)
	ld (0ccc0h),a		;5a53   ; 0xCCC0 sprites usados
	call lee_objetos		;5a56   ; lee_objetos: Crea hasta 12 objetos con la lista que sigue a la entrada del mapa
	call pon_casa		;5a59   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call huecos_iniciales		;5a5c   ; huecos_iniciales: Los 4 huecos libres y el 3 con el dibujo 0x32
	call quita_vencidos		;5a5f   ; quita los que ya se han llevado (b1:AB4A)
	call mueve_objetos		;5a62   ; mueve_objetos: Cada cuadro
	ret			;5a65
quita_vencidos:		; Libera los objetos con su bit a 0 en la palabra de b1:AB4A
	call 0ab4ah		;5a66   ; b1 objetos_recordados: DE = los objetos que quedaban en esta pantalla
	ex de,hl			;5a69
	ld ix,0d25bh		;5a6a   ; 0xD25B fichas de los objetos
	ld de,00034h		;5a6e
	ld b,00ch		;5a71
L_5A73:
	rl l		;5a73
	rl h		;5a75
	jr c,L_5A7D		;5a77
	res 7,(ix+000h)		;5a79   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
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
	ld a,(0ccf6h)		;5a95   ; 0xCCF6 modo de dibujos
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
	ld a,(0ccbfh)		;5aa5   ; caben sus patrones (hasta 0x40)?
	add a,b			;5aa8
	pop bc			;5aa9
	cp 041h		;5aaa
	ccf			;5aac
	ret c			;5aad
	ld (hl),c			;5aae   ; se apunta: juego de dibujos y primer patron
	inc hl			;5aaf
	ld a,(0cd1fh)		;5ab0   ; guarda 0xCD1F
	push af			;5ab3
	ld a,(0ccbfh)		;5ab4   ; 0xCCBF patrones usados
	push bc			;5ab7
	push hl			;5ab8
	call carga_patrones		;5ab9   ; los patrones del banco 4
	pop hl			;5abc
	pop bc			;5abd
	pop af			;5abe
	ld (0cd1fh),a		;5abf   ; 0xCD1F juego de patrones altos
	ld a,(0ccbfh)		;5ac2   ; el primer patron
	ld (hl),a			;5ac5
	inc hl			;5ac6   ; y la marca del final de la lista
	ld (hl),000h		;5ac7
	push af			;5ac9
	call patrones_usados		;5aca   ; patrones_usados: 0xCCBF + B
	ld a,(0ccf6h)		;5acd   ; y los volteados si el objeto mira a los dos lados (modo 1 o 2)
	or a			;5ad0
	jr z,L_5AE8		;5ad1
	cp 001h		;5ad3
	jr z,L_5ADB		;5ad5
	ld a,(0cd67h)		;5ad7   ; modo 2: los que diga 0xCD67
	ld b,a			;5ada
L_5ADB:
	ld a,(0ccbfh)		;5adb   ; 0xCCBF patrones usados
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
	ld a,(0ccbfh)		;5aeb   ; 0xCCBF patrones usados
	add a,b			;5aee
	ld (0ccbfh),a		;5aef   ; 0xCCBF patrones usados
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
	ld ix,0d25bh		;5afe   ; 0xD25B fichas de los objetos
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
	ld (ix+000h),000h		;5b1c   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ld (ix+001h),000h		;5b20   ; +0x01 tipo (b0:5E18)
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
	ld (ix+001h),a		;5b3c   ; +0x01 tipo (b0:5E18)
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
	ld (ix+010h),a		;5b69   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;5b6c
L_5B6D:
	cp 00eh		;5b6d   ; tipo 0x0E: marca 0xCD0E (no es un objeto)
	jr nz,L_5B79		;5b6f
	ld a,0ffh		;5b71
	ld (0cd0eh),a		;5b73
	jp lee_objeto		;5b76   ; lee_objeto: Un objeto de la lista
L_5B79:
	cp 002h		;5b79   ; tipos 2-5: puertas
	jr c,L_5BAE		;5b7b
	cp 006h		;5b7d
	jr nc,L_5BAE		;5b7f
	call posicion_8		;5b81   ; posicion_8: Y con 3 bits
	ld a,(hl)			;5b84   ; +15: el destino en la lista de b1:AC3F
	ld (ix+015h),a		;5b85   ; +0x15 recorrido elegido / vida pintada
	inc hl			;5b88
	ld a,(hl)			;5b89   ; +12/+13: la X y la Y de llegada
	and 00fh		;5b8a
	ld (ix+012h),a		;5b8c   ; +0x12 tabla de recorridos / destino (bajo)
	ld a,(hl)			;5b8f
	rrca			;5b90   ; los 4 bits altos abajo (/ 16)
	rrca			;5b91
	rrca			;5b92
	rrca			;5b93
	and 00fh		;5b94
	ld (ix+013h),a		;5b96   ; +0x13 tabla de recorridos / destino (alto)
	inc hl			;5b99
	ld (ix+010h),000h		;5b9a   ; sin bandera
	ld a,(ix+001h)		;5b9e   ; la 5 y la 2 llevan su bandera
	cp 005h		;5ba1
	jr z,L_5BA8		;5ba3
	cp 002h		;5ba5
	ret nz			;5ba7
L_5BA8:
	ld a,(hl)			;5ba8
	ld (ix+010h),a		;5ba9   ; +0x10 dato (mensaje, bandera o cuenta)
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
	ld d,(hl)			;5bc4   ; una pieza: el byte de la posicion
	inc hl			;5bc5
	ld a,d			;5bc6
	and 00fh		;5bc7
	cp 00fh		;5bc9   ; 0xF en el nibble bajo: intercambia los nibbles
	jr nz,L_5BD5		;5bcb
	rlc d		;5bcd
	rlc d		;5bcf
	rlc d		;5bd1
	rlc d		;5bd3
L_5BD5:
	ld a,d			;5bd5   ; X = nibble bajo * 16
	rlca			;5bd6   ; los 4 bits bajos arriba (* 16)
	rlca			;5bd7
	rlca			;5bd8
	rlca			;5bd9
	and 0f0h		;5bda
	ld (iy+000h),a		;5bdc
	ld a,d			;5bdf   ; Y = nibble alto
	and 0f0h		;5be0
	ld (iy+001h),a		;5be2
	ld a,(hl)			;5be5   ; la casilla (6 bits)
	and 03fh		;5be6
	ld (iy+002h),a		;5be8
	bit 7,(hl)		;5beb   ; bit 7: la ultima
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
	ld a,(0cd38h)		;5bfe   ; 0xCD38 vuelta actual
	ld (0cd19h),a		;5c01
	ld a,0ffh		;5c04
	ld (0cd18h),a		;5c06
	jp lee_objeto		;5c09   ; lee_objeto: Un objeto de la lista
L_5C0C:
	cp 006h		;5c0c   ; tipo 6 n: musica n si no suena ya
	jr nz,L_5C24		;5c0e
	ld c,(hl)			;5c10
	inc hl			;5c11
	ld a,(0cd10h)		;5c12   ; 0xCD10 cancion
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
	ld (ix+010h),a		;5c2d   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;5c30
L_5C31:
	cp 041h		;5c31   ; tipo 0x41: va y viene en X
	jr nz,L_5C57		;5c33
	call lee_va_y_viene		;5c35   ; lee_va_y_viene: Posicion, sentido
	ld (ix+008h),d		;5c38   ; +0x08 sentido en X (1 / -1)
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
	ld (ix+027h),a		;5c4b   ; +0x27 va y viene
	ld (ix+013h),a		;5c4e   ; +0x13 tabla de recorridos / destino (alto)
	ld a,(hl)			;5c51
	inc hl			;5c52
	ld (ix+012h),a		;5c53   ; +0x12 tabla de recorridos / destino (bajo)
	ret			;5c56
L_5C57:
	cp 033h		;5c57   ; tipo 0x33: va y viene en Y
	jr nz,L_5C62		;5c59
	call lee_va_y_viene		;5c5b   ; lee_va_y_viene: Posicion, sentido
	ld (ix+009h),d		;5c5e   ; +0x09 sentido en Y (1 / -1)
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
	ld hl,(0cc8eh)		;5c7d   ; 0xCC8E entrada del mapa
	ld (0cd1bh),hl		;5c80   ; 0xCD1B entrada del mapa de la vuelta
	ld a,(0cd38h)		;5c83   ; 0xCD38 vuelta actual
	ld (0cd1dh),a		;5c86   ; 0xCD1D vuelta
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
	ld (ix+02eh),a		;5ca2   ; +0x2E mascara del ritmo
	ld a,(hl)			;5ca5
	inc hl			;5ca6
	ld (ix+02ch),a		;5ca7   ; +0x2C cuenta del ritmo
	ld (ix+02dh),a		;5caa   ; +0x2D recarga del ritmo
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
	ld (ix+008h),a		;5cd1   ; +0x08 sentido en X (1 / -1)
	ld a,(hl)			;5cd4
	inc hl			;5cd5
	ld (ix+010h),a		;5cd6   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;5cd9
L_5CDA:
	cp 009h		;5cda   ; tipo 9: b1:A324
	jr nz,L_5CE4		;5cdc
	call 0a324h		;5cde   ; b1 cruza_al_otro_lado: El protagonista al otro borde
	jp lee_objeto		;5ce1   ; lee_objeto: Un objeto de la lista
L_5CE4:
	cp 050h		;5ce4   ; tipo 0x50: un dato
	jr nz,posicion_objeto		;5ce6
	ld a,(hl)			;5ce8
	inc hl			;5ce9
	ld (ix+010h),a		;5cea   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;5ced
posicion_objeto:		; El resto: la posicion; el bit 3 del byte dice que el siguiente es otra posicion del mismo tipo
	call posicion_8		;5cee   ; posicion_8: Y con 3 bits
	ld a,(0cd01h)		;5cf1
	or a			;5cf4
	jr z,L_5D01		;5cf5
	ld (ix+000h),081h		;5cf7   ; +0x00 banderas (7 activo, 6 fuera/vencido, 4 marca del recorrido, 0 nuevo)
	ld a,(0cd02h)		;5cfb
	ld (ix+001h),a		;5cfe   ; +0x01 tipo (b0:5E18)
L_5D01:
	ld a,d			;5d01
	and 008h		;5d02
	ld (0cd01h),a		;5d04
	ld a,(ix+001h)		;5d07   ; +0x01 tipo (b0:5E18)
	ld (0cd02h),a		;5d0a
	ld (ix+008h),001h		;5d0d   ; +0x08 sentido en X (1 / -1)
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
	ld hl,0d25bh		;5d2a   ; 0xD25B fichas de los objetos
	ld c,00ch		;5d2d
	xor a			;5d2f
L_5D30:
	ld b,034h		;5d30   ; 52 bytes
	call rellena		;5d32   ; rellena: B bytes de A desde HL
	dec c			;5d35
	jr nz,L_5D30		;5d36
	ret			;5d38
mueve_objetos:		; Cada cuadro: las rutinas de los 12 objetos
	xor a			;5d39   ; no hay movimiento nuevo de objetos
	ld (0cd22h),a		;5d3a
	ld hl,0cd20h		;5d3d   ; la espera de 0xCD20 baja
	ld a,(hl)			;5d40
	or a			;5d41
	jr z,L_5D45		;5d42
	dec (hl)			;5d44
L_5D45:
	ld ix,0d25bh		;5d45   ; los 12 objetos
	ld b,00ch		;5d49
L_5D4B:
	call pon_casa		;5d4b   ; el banco 1
	ld a,(ix+000h)		;5d4e   ; +0 bit 7: activo
	bit 7,a		;5d51   ; bit 7: activo
	jr z,L_5D9F		;5d53
	push bc			;5d55   ; guarda la cuenta
	ld c,(ix+001h)		;5d56   ; su rutina en la tabla de b0:5E18 por el tipo (+1)
	ld b,000h		;5d59
	ld hl,05e18h		;5d5b   ; la tabla de rutinas
	add hl,bc			;5d5e
	add hl,bc			;5d5f
	ld e,(hl)			;5d60   ; DE = su rutina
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
	ld (ix+00eh),001h		;5d71   ; +0x0E cuenta del paso
	ld (ix+00fh),a		;5d75
	ld (ix+00ah),a		;5d78   ; +0x0A ancho de la puerta
	ld (ix+00bh),001h		;5d7b
	ld (ix+01ah),a		;5d7f   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ld (ix+01bh),a		;5d82   ; +0x1B cuadros de parpadeo (tocado)
	ld (ix+028h),a		;5d85   ; +0x28 estado
	ld a,(ix+002h)		;5d88   ; +0x02 Y
	ld (ix+02ah),a		;5d8b   ; +0x2A Y de salida
	ld a,(ix+003h)		;5d8e   ; +0x03 X
	ld (ix+02bh),a		;5d91   ; +0x2B X de salida
	call azar		;5d94   ; azar: Un numero al azar
	and 003h		;5d97
	ld (ix+01fh),a		;5d99   ; +0x1F cuenta del dibujo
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
	ld (0ccf6h),a		;5dac   ; 0xCCF6 modo de dibujos
reserva_objeto:		; B sprites, los patrones del juego D y E colores: los apunta en la ficha (+4 sprite, +5 patron, +6/+7 atributos, +16-+19 colores); CF si no caben
	ld a,(0ccc0h)		;5daf   ; caben?
	add a,b			;5db2
	cp 01eh		;5db3   ; 30 sprites como mucho
	ccf			;5db5
	ret c			;5db6
	push bc			;5db7
	push de			;5db8
	ld c,b			;5db9   ; los sprites
	call reserva_sprites		;5dba   ; reserva_sprites: Reserva C sprites
	ld (ix+004h),a		;5dbd   ; +0x04 primer sprite
	ld (ix+006h),l		;5dc0   ; sus atributos en la RAM
	ld (ix+007h),h		;5dc3   ; +0x07 atributos (alta)
	pop de			;5dc6
	pop bc			;5dc7
	push bc			;5dc8
	push de			;5dc9
	ld c,d			;5dca   ; los patrones del juego de dibujos
	ld b,e			;5dcb
	call patrones_del_objeto		;5dcc   ; el primer patron
	ld (ix+005h),a		;5dcf   ; su primer patron
	pop de			;5dd2
	pop bc			;5dd3
	ret c			;5dd4
	push de			;5dd5
	ld a,d			;5dd6   ; los colores 0x80 en adelante son el 0x80
	cp 080h		;5dd7
	jr c,L_5DDD		;5dd9
	ld d,080h		;5ddb
L_5DDD:
	ld a,(ix+004h)		;5ddd   ; los colores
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
	ld (ix+016h),l		;5df4   ; +0x16 colores en la VRAM (bajo)
	ld (ix+017h),h		;5df7   ; +0x17 colores en la VRAM (alto)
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
	ld (ix+018h),l		;5e0d   ; +0x18 colores en la RAM (bajo)
	ld (ix+019h),h		;5e10   ; +0x19 colores en la RAM (alto)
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
	call en_casilla_2		;5efb   ; en_casilla_2: CF si la casilla de su
	ret nc			;5efe
	ld a,(0cca2h)		;5eff   ; 0xCCA2 X del protagonista
	and 0feh		;5f02
	cp (ix+003h)		;5f04   ; +0x03 X
	ret nz			;5f07
	ld a,(0ccb0h)		;5f08   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	or a			;5f0b
	ret nz			;5f0c
	ld (ix+010h),05ah		;5f0d   ; +0x10 dato (mensaje, bandera o cuenta)
	call su_mensaje		;5f11   ; su_mensaje: El mensaje del objeto
	jp 089afh		;5f14   ; b1 marca_bit6: Pone el bit 6 de +0
objeto_5F17:		; Espera 4 cuadros y, si el protagonista esta encima, el mensaje 0x59
	jr z,L_5F22		;5f17
	ld (ix+010h),059h		;5f19   ; +0x10 dato (mensaje, bandera o cuenta)
	ld (ix+015h),004h		;5f1d   ; +0x15 recorrido elegido / vida pintada
	ret			;5f21
L_5F22:
	call 089b4h		;5f22
	ret c			;5f25
	dec (ix+015h)		;5f26   ; +0x15 recorrido elegido / vida pintada
	ret nz			;5f29
	call en_casilla_2		;5f2a   ; en_casilla_2: CF si la casilla de su
	jp nc,089afh		;5f2d   ; b1 marca_bit6: Pone el bit 6 de +0
	call su_mensaje		;5f30   ; su_mensaje: El mensaje del objeto
	jp 089afh		;5f33   ; b1 marca_bit6: Pone el bit 6 de +0
pinta_marcador:		; Pinta las casillas del marcador (lista de b0:5F51: X, Y, casilla; acaba con X impar) del banco 2
	ld a,002h		;5f36
	call pon_banco		;5f38   ; banco 2 en 0x8000
	ld a,001h		;5f3b
	ld (0cc9eh),a		;5f3d   ; 0xCC9E juego de casillas en el banco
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
	ld a,(ix+028h)		;5fae   ; +0x28 estado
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
	ld hl,0ce90h		;5fd2   ; 0xCE90 choque de las casillas
	add hl,de			;5fd5
	ret			;5fd6
pregunta_si_no:		; El mensaje 0x39 (la pregunta) y un menu de dos opciones; A = la elegida
	ld de,(0ccc6h)		;5fd7
	inc d			;5fdb
	ld l,039h		;5fdc   ; mensaje 0x39
	call mensaje		;5fde   ; mensaje: Escribe el mensaje L en DE
	ld de,01603h		;5fe1
	ld c,002h		;5fe4   ; 2 opciones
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
	ld (ix+010h),009h		;5ffa   ; +0x10 dato (mensaje, bandera o cuenta)
	ret			;5ffe
L_5FFF:
	call vecino		;5fff   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;6002
	call recoge_bombas		;6003   ; recoge_bombas: 10 bombas mas
	ld a,005h		;6006   ; efecto 0x05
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
	ld l,01eh		;6022   ; mensaje 0x1E
	call habla_y_pregunta		;6024   ; habla_y_pregunta: Si se le habla
	ret nc			;6027
	ld l,01fh		;6028
	jp nz,dice_y_espera		;602a   ; dice_y_espera: Mensaje L y espera una tecla
	ld l,020h		;602d   ; mensaje 0x20
	call mensaje		;602f   ; mensaje: Escribe el mensaje L en DE
	call destello		;6032   ; destello: Efecto 0x15 y 30 cuadros alternando el color 1 entre dos
	ld a,01eh		;6035
	call quita_bandera		;6037   ; quita_bandera: Pone a 0 el bit A de 0xCFA6
	ld l,021h		;603a
	jp dice_y_espera		;603c   ; dice_y_espera: Mensaje L y espera una tecla
destello_12:		; El efecto 0x12 con destello
	ld a,012h		;603f
	jr L_6045		;6041
destello:		; Efecto 0x15 y 30 cuadros alternando el color 1 entre dos (b0:606A / 606D)
	ld a,015h		;6043   ; efecto 0x15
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
	call bandera		;609b   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	ld a,01bh		;609e
	jr nz,L_60A4		;60a0
	ld a,01dh		;60a2
L_60A4:
	ld (ix+010h),a		;60a4   ; +0x10 dato (mensaje, bandera o cuenta)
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
	ld l,022h		;60c2   ; mensaje 0x22
	call mensaje		;60c4   ; mensaje: Escribe el mensaje L en DE
	ld a,(0ccd2h)		;60c7   ; 0xCCD2 vida maxima
	ld (0ccd3h),a		;60ca   ; 0xCCD3 vida
	call 080bch		;60cd   ; b1 barra_de_vida: La barra entera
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
	ld l,024h		;60eb   ; mensaje 0x24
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
	ld l,028h		;611c   ; mensaje 0x28
	call habla_y_pregunta		;611e   ; habla_y_pregunta: Si se le habla
	ret nc			;6121
	ld l,02ah		;6122
	jp nz,dice_y_espera		;6124   ; dice_y_espera: Mensaje L y espera una tecla
	ld de,00014h		;6127
	call 0811fh		;612a   ; b1 hay_oro: CF si el oro es menos que DE
	ld l,036h		;612d
	jp c,dice_y_espera		;612f   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;6132   ; b1 paga: Resta DE al oro y lo pinta
	ld l,02dh		;6135   ; mensaje 0x2D
	call mensaje		;6137   ; mensaje: Escribe el mensaje L en DE
	call azar		;613a   ; azar: Un numero al azar
	push af			;613d
	call destello		;613e   ; destello: Efecto 0x15 y 30 cuadros alternando el color 1 entre dos
	pop af			;6141
	and 01fh		;6142
	ld l,02bh		;6144
	jp nz,dice_y_espera		;6146   ; dice_y_espera: Mensaje L y espera una tecla
	ld a,01eh		;6149
	call quita_bandera		;614b   ; quita_bandera: Pone a 0 el bit A de 0xCFA6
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
	ld l,02eh		;6166   ; mensaje 0x2E
	call habla_y_pregunta		;6168   ; habla_y_pregunta: Si se le habla
	ret nc			;616b
	jp nz,espera_y_quita		;616c   ; espera_y_quita: Espera una tecla y quita la ventana
	ld de,00014h		;616f
	call 0811fh		;6172   ; b1 hay_oro: CF si el oro es menos que DE
	ld l,02fh		;6175
	jp c,dice_y_espera		;6177   ; dice_y_espera: Mensaje L y espera una tecla
	ld a,(0cd76h)		;617a   ; 0xCD76 bombas
	cp 059h		;617d
	ld l,031h		;617f
	jp nc,dice_y_espera		;6181   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;6184   ; b1 paga: Resta DE al oro y lo pinta
	call recoge_bombas		;6187   ; recoge_bombas: 10 bombas mas
	ld a,005h		;618a   ; efecto 0x05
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
	ld l,032h		;61aa   ; mensaje 0x32
	call habla_y_pregunta		;61ac   ; habla_y_pregunta: Si se le habla
	ret nc			;61af
	jp nz,espera_y_quita		;61b0   ; espera_y_quita: Espera una tecla y quita la ventana
	ld de,0001eh		;61b3
	call 0811fh		;61b6   ; b1 hay_oro: CF si el oro es menos que DE
	ld l,033h		;61b9
	jp c,dice_y_espera		;61bb   ; dice_y_espera: Mensaje L y espera una tecla
	call 08126h		;61be   ; b1 paga: Resta DE al oro y lo pinta
	call recoge_llave		;61c1   ; recoge_llave: Una llave mas
	ld a,005h		;61c4   ; efecto 0x05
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
	ld l,035h		;61e4   ; mensaje 0x35
	call habla_y_pregunta		;61e6   ; habla_y_pregunta: Si se le habla
	ret nc			;61e9
	ld l,037h		;61ea
	jr nz,dice_y_espera		;61ec
	ld de,00028h		;61ee
	call 0811fh		;61f1   ; b1 hay_oro: CF si el oro es menos que DE
	ld l,036h		;61f4
	jr c,dice_y_espera		;61f6
	call 08126h		;61f8   ; b1 paga: Resta DE al oro y lo pinta
	ld a,(0ccd2h)		;61fb   ; 0xCCD2 vida maxima
	ld (0ccd3h),a		;61fe   ; 0xCCD3 vida
	call 080bch		;6201   ; b1 barra_de_vida: La barra entera
	call destello_12		;6204   ; destello_12: El efecto 0x12 con destello
	ld l,038h		;6207   ; mensaje 0x38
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


jefe_del_pueblo:		; El jefe del pueblo (tipo 0x24): la primera vez el mensaje 5 y da la espada magica (0xCCF8 = 0xFF); despues el 7
	ld a,001h		;62ad
	ld (0cd65h),a		;62af
	ld a,(0ccf8h)		;62b2   ; 0xCCF8 arma
	or a			;62b5
	ld a,005h		;62b6
	jr z,L_62BC		;62b8
	ld a,007h		;62ba
L_62BC:
	ld (ix+010h),a		;62bc   ; +0x10 dato (mensaje, bandera o cuenta)
	call vecino		;62bf   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;62c2
	ld a,0ffh		;62c3
	ld (0ccf8h),a		;62c5   ; 0xCCF8 arma
	ld a,(ix+010h)		;62c8   ; +0x10 dato (mensaje, bandera o cuenta)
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
	ld a,(0cd04h)		;62e2   ; 0xCD04 oscuridad
	cp 002h		;62e5
	ld a,015h		;62e7
	jr nz,L_62ED		;62e9
	ld a,01ah		;62eb
L_62ED:
	ld (ix+010h),a		;62ed   ; +0x10 dato (mensaje, bandera o cuenta)
	call vecino		;62f0   ; vecino: Cara al protagonista, dibujo, sprites y su mensaje
	ret nc			;62f3
	ld a,(ix+010h)		;62f4   ; +0x10 dato (mensaje, bandera o cuenta)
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
	ld l,(ix+010h)		;630d   ; +0x10 dato (mensaje, bandera o cuenta)
	call dice		;6310   ; dice: Mensaje L, espera una tecla y quita la ventana
	scf			;6313   ; acarreo: si
	ret			;6314
dice:		; Mensaje L, espera una tecla y quita la ventana
	call mensaje		;6315   ; mensaje: Escribe el mensaje L en DE
L_6318:
	call tecla_salto		;6318   ; espera el disparo o la otra tecla
	or a			;631b
	jr nz,L_6324		;631c
	call tecla_accion		;631e   ; tecla_accion: Boton 2 de la palanca, Z o N
	or a			;6321
	jr z,L_6318		;6322
L_6324:
	call quita_ventana		;6324   ; quita_ventana: Si hay ventana pintada
	ret			;6327
se_le_habla:		; CF si se ha pulsado hablar (0xCCAB) cerca del objeto y de frente
	ld a,(0ccabh)		;6328   ; hablar pulsado?
	or a			;632b
	ret z			;632c
	call 08460h		;632d   ; tocandolo (b1:8460)?
	jr nc,L_6356		;6330
	ld a,(0ccb0h)		;6332   ; y el protagonista no muerto
	or a			;6335
	jr nz,L_6356		;6336
	ld a,(ix+003h)		;6338   ; 0xCCA4 entre X - 0x18 y X + 0x10
	sub 018h		;633b
	ld c,a			;633d
	ld a,(0cca4h)		;633e   ; 0xCCA4 X que quiere tomar
	cp c			;6341
	jr c,L_6356		;6342
	ld a,(ix+003h)		;6344   ; +0x03 X
	add a,010h		;6347
	ld c,a			;6349
	ld a,(0cca4h)		;634a   ; 0xCCA4 X que quiere tomar
	cp c			;634d
	jr nc,L_6356		;634e
	xor a			;6350   ; se gasta la pulsacion
	ld (0ccabh),a		;6351   ; 0xCCAB accion pulsada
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
	ld a,(hl)			;6360   ; salta mensajes hasta su 0 (B veces)
	inc hl			;6361
	or a			;6362
	jr nz,L_6360		;6363
	djnz L_6360		;6365
	ld de,0d4cbh		;6367   ; lo copia a 0xD4CB
	ld bc,00180h		;636a
	ldir		;636d
	ld hl,0d4cbh		;636f
	ret			;6372
objeto_puerta_grande:		; Puerta grande (tipo 5): ancho 16; si su bandera (+10) esta a 0, se pinta abierta (b0:6419)
	jr z,$+25		;6373
	ld hl,06389h		;6375   ; los colores
	call copia_a_d258		;6378   ; copia_a_d258: Copia 3 bytes de HL a 0xD258
	ld (ix+00ah),010h		;637b   ; +0x0A ancho de la puerta
	ld a,(ix+010h)		;637f   ; +0x10 dato (mensaje, bandera o cuenta)
	call bandera		;6382   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	call z,pinta_puerta_abierta		;6385   ; pinta_puerta_abierta: Pinta las hojas a los lados y borra el centro
	ret			;6388

; ----------------------------------------------------------------------
; DATOS colores_puerta: Los 3 bytes de colores de la puerta (a 0xD258)
;   0x6389..0x638c  (3 bytes)
DATA_colores_puerta:
	defb 021h,023h,023h	; 6389

; ======================================================================
; CODIGO 0x638c..0x6476  (234 bytes)
; ======================================================================


puerta_grande:		; Puerta grande: si el protagonista entra, cruza; si esta cerrada y llega la senal (0xCD21), la abre con su musica
	call suelta_arriba		;638c   ; suelta_arriba: Mientras se mantenga arriba, no se vuelve a entrar
	call entra_por_la_puerta		;638f   ; entra_por_la_puerta: CF si el protagonista esta delante, en su Y, quieto y pulsando arriba
	ret nc			;6392
	ld a,(ix+010h)		;6393   ; cerrada?
	call bandera		;6396   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	jr z,L_63B9		;6399
	ld a,(0cd21h)		;639b   ; abierta por fuera (0xCD21)?
	or a			;639e
	ret z			;639f
	xor a			;63a0
	ld (0cd21h),a		;63a1
	ld a,(ix+010h)		;63a4   ; bandera de la puerta a 0
	call quita_bandera		;63a7   ; quita_bandera: Pone a 0 el bit A de 0xCFA6
	push ix		;63aa
	xor a			;63ac
	call pon_cancion		;63ad   ; pon_cancion: Cancion A
	pop ix		;63b0
	call 0a2fch		;63b2   ; b1 icono_senal: El icono de la senal
	call abre_puerta_grande		;63b5   ; se abre
	ret			;63b8
L_63B9:
	call pon_casa		;63b9   ; abierta: cruza al destino
	call 0ab21h		;63bc   ; b1 recuerda_pantalla: Al salir
	call destino_de_puerta		;63bf   ; destino_de_puerta: HL = la entrada del mapa
	ld (0cc8eh),hl		;63c2   ; 0xCC8E entrada del mapa
	ld sp,(0cc82h)		;63c5   ; la pila del bucle (0xCC82) y a la pantalla nueva
	jp fin_de_vida		;63c9   ; fin_de_vida: El marcador y la vuelta siguiente
abre_puerta_grande:		; El efecto 0x0E y 22 pasos de 3 cuadros abriendo las dos hojas
	ld a,00eh		;63cc   ; efecto 0x0E
	call efecto		;63ce   ; efecto: Efecto A en la cuarta pista si esta libre
	ld b,016h		;63d1
L_63D3:
	push bc			;63d3
	call paso_puerta_grande		;63d4   ; paso_puerta_grande: Un paso
	ld b,003h		;63d7   ; 3 cuadros
	call espera_cuadros		;63d9   ; espera_cuadros: Espera B cuadros
	pop bc			;63dc
	djnz L_63D3		;63dd
	ld a,000h		;63df   ; efecto 0x00
	call efecto		;63e1   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;63e4
paso_puerta_grande:		; Un paso: corre las dos hojas (HMMM y HMMM espejo) y borra el hueco
	ld hl,03640h		;63e5   ; 0x36 x 0x40
	ld (0cc84h),hl		;63e8   ; 0xCC84 tamano de la orden del VDP
	ld a,(ix+002h)		;63eb   ; 0x20 por encima de su Y
	sub 020h		;63ee
	ld l,a			;63f0
	ld e,a			;63f1
	ld a,(ix+003h)		;63f2   ; desde 0x30 a la izquierda, dos puntos
	sub 030h		;63f5
	ld d,a			;63f7
	add a,002h		;63f8
	ld h,a			;63fa
	call copia_hmmm		;63fb   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;63fe   ; la otra hoja, volteada
	add a,03eh		;6401
	ld d,a			;6403
	sub 002h		;6404
	ld h,a			;6406
	call copia_hmmm_espejo		;6407   ; copia_hmmm_espejo: HMMM
	ld a,(ix+003h)		;640a   ; el centro, en el color 0x11
	add a,006h		;640d
	ld h,a			;640f
	ld de,00440h		;6410
	ld b,011h		;6413   ; con el byte 0x11
	call rellena_hmmv		;6415   ; rellena_hmmv: HMMV
	ret			;6418
pinta_puerta_abierta:		; Pinta las hojas a los lados y borra el centro
	ld hl,00c40h		;6419   ; 12 x 0x40
	ld (0cc84h),hl		;641c   ; 0xCC84 tamano de la orden del VDP
	ld a,(ix+002h)		;641f   ; +0x02 Y
	sub 020h		;6422
	ld l,a			;6424
	ld e,a			;6425
	ld a,(ix+003h)		;6426   ; la hoja izquierda
	sub 004h		;6429
	ld h,a			;642b
	ld a,(ix+003h)		;642c   ; +0x03 X
	sub 030h		;642f
	ld d,a			;6431
	call copia_hmmm		;6432   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;6435   ; la hoja derecha
	add a,008h		;6438
	ld h,a			;643a
	ld a,(ix+003h)		;643b   ; +0x03 X
	add a,034h		;643e
	ld d,a			;6440
	call copia_hmmm		;6441   ; copia_hmmm: HMMM
	ld a,(ix+003h)		;6444   ; y el centro con 0x58
	sub 024h		;6447
	ld h,a			;6449
	ld de,05840h		;644a
	ld b,011h		;644d   ; con el byte 0x11
	call rellena_hmmv		;644f   ; rellena_hmmv: HMMV
	ret			;6452
objeto_puerta:		; Puertas (tipos 2-4 y 0x17): ancho 0x20 en el tipo 3, 0x10 en los demas
	jr z,$+42		;6453
	ld a,(ix+001h)		;6455   ; +0x01 tipo (b0:5E18)
	cp 002h		;6458
	ld hl,06476h		;645a
	call z,087c3h		;645d   ; b1 crea_objeto_0: Rellena la ficha desde el descriptor de HL
	ld hl,0647ah		;6460   ; los colores
	call copia_a_d258		;6463   ; copia_a_d258: Copia 3 bytes de HL a 0xD258
	ld (ix+00ah),020h		;6466   ; +0x0A ancho de la puerta
	ld a,(ix+001h)		;646a   ; +0x01 tipo (b0:5E18)
	cp 003h		;646d
	jr z,L_6475		;646f
	ld (ix+00ah),010h		;6471   ; +0x0A ancho de la puerta
L_6475:
	ret			;6475

; ----------------------------------------------------------------------
; DATOS desc_puerta: Descriptor y colores de las puertas
;   0x6476..0x647d  (7 bytes)
DATA_desc_puerta:
	defb 006h,00ah,006h,006h,001h,020h,034h	; 6476

; ======================================================================
; CODIGO 0x647d..0x66f2  (629 bytes)
; ======================================================================


puerta:		; Puerta: entra por ella si el protagonista se mete; la de llave (tipo 2) pide una
	call suelta_arriba		;647d   ; suelta_arriba: Mientras se mantenga arriba, no se vuelve a entrar
	ld a,(ix+001h)		;6480   ; +0x01 tipo (b0:5E18)
	cp 002h		;6483
	jr nz,L_6492		;6485
	ld a,(ix+010h)		;6487   ; +0x10 dato (mensaje, bandera o cuenta)
	call bandera		;648a   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	jr z,L_6492		;648d
	call pinta_candado		;648f   ; cerrada: pinta el candado
L_6492:
	call entra_por_la_puerta		;6492   ; entra_por_la_puerta: CF si el protagonista esta delante, en su Y, quieto y pulsando arriba
	ret nc			;6495
	ld a,(ix+001h)		;6496   ; +0x01 tipo (b0:5E18)
	cp 002h		;6499
	jr nz,L_64AD		;649b
	ld a,(ix+010h)		;649d   ; +0x10 dato (mensaje, bandera o cuenta)
	call bandera		;64a0   ; bandera: A = el bit A de las 64 banderas de 0xCFA6
	jr z,L_64AD		;64a3
	push ix		;64a5
	call usa_llave		;64a7   ; cerrada: la llave
	pop ix		;64aa
	ret			;64ac
L_64AD:
	ld a,(ix+001h)		;64ad   ; el tipo 0x17 vuelve a donde se entro; los demas guardan la vuelta
	cp 017h		;64b0
	jr z,cruza_puerta		;64b2
	ld hl,(0cc8eh)		;64b4   ; 0xCC8E entrada del mapa
	ld (0cd0ah),hl		;64b7
	ld hl,(0cca1h)		;64ba   ; 0xCCA1 Y del protagonista
	ld (0cd0ch),hl		;64bd
cruza_puerta:		; A la entrada del mapa de destino, con el efecto 0x0B, y vuelve al bucle
	call pon_casa		;64c0   ; pon_casa: Banco 1, el de las rutinas de los objetos
	call 0ab21h		;64c3   ; b1 recuerda_pantalla: Al salir
	call destino_de_puerta		;64c6   ; destino_de_puerta: HL = la entrada del mapa
	ld (0cc8eh),hl		;64c9   ; 0xCC8E entrada del mapa
	ld (0cca1h),de		;64cc   ; 0xCCA1 Y del protagonista
	ld a,001h		;64d0
	ld (0ccadh),a		;64d2   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld sp,(0cc82h)		;64d5   ; 0xCC82 pila del bucle
	ld a,001h		;64d9
	ld (0cd09h),a		;64db
	ld (0cd1eh),a		;64de
	ld a,00bh		;64e1   ; efecto 0x0B
	call efecto		;64e3   ; efecto: Efecto A en la cuarta pista si esta libre
	call entra_en_pantalla		;64e6   ; entra_en_pantalla: Monta la pantalla de 0xCC8E
	jp bucle		;64e9   ; bucle: Un cuadro de juego
destino_de_puerta:		; HL = la entrada del mapa (b1:AC3F con +15) y DE = la posicion (+12/+13 * 16); el tipo 0x17 la vuelta guardada
	ld a,(ix+001h)		;64ec   ; +0x01 tipo (b0:5E18)
	cp 017h		;64ef
	jr z,L_650A		;64f1
	ld c,(ix+015h)		;64f3   ; +0x15 recorrido elegido / vida pintada
	call busca_destino		;64f6   ; busca_destino: En b1
	ld a,(ix+012h)		;64f9   ; +0x12 tabla de recorridos / destino (bajo)
	rlca			;64fc   ; los 4 bits bajos arriba (* 16)
	rlca			;64fd
	rlca			;64fe
	rlca			;64ff
	ld e,a			;6500
	ld a,(ix+013h)		;6501   ; +0x13 tabla de recorridos / destino (alto)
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
suelta_arriba:		; Mientras se mantenga arriba, no se vuelve a entrar (0xCD1E)
	ld a,(0cd1eh)		;6512
	or a			;6515
	ret z			;6516
	ld a,(0cca6h)		;6517   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 008h		;651a
	ld (0cd1eh),a		;651c
	ret			;651f
pinta_candado:		; Los sprites del candado: 3 filas de dos sprites
	ld a,(ix+005h)		;6520   ; +0x05 primer patron (dibujo base)
	call 0877bh		;6523   ; b1 prepara_sprites: C = dibujo * 4
	ld a,(ix+002h)		;6526   ; +0x02 Y
	sub 010h		;6529
	ld e,a			;652b
	dec e			;652c
	ld a,(ix+003h)		;652d   ; +0x03 X
	sub 008h		;6530
	ld d,a			;6532
	ld b,003h		;6533
L_6535:
	call 08798h		;6535   ; dos sprites por fila
	call 08798h		;6538
	ld a,d			;653b   ; 32 a la izquierda y 16 mas abajo
	sub 020h		;653c
	ld d,a			;653e
	ld a,e			;653f
	add a,010h		;6540
	ld e,a			;6542
	djnz L_6535		;6543
	ret			;6545
usa_llave:		; Sin llaves (0xCD75): mensaje 0x3A; si hay, pregunta (0x3B) y abre: bandera a 0, una llave menos y el efecto 7
	ld a,(0cd75h)		;6546   ; 0xCD75 llaves
	or a			;6549
	jr nz,L_6552		;654a
	ld l,03ah		;654c   ; mensaje 0x3A
	call dice		;654e   ; dice: Mensaje L, espera una tecla y quita la ventana
	ret			;6551
L_6552:
	ld l,03bh		;6552   ; mensaje 0x3B
	call mensaje		;6554   ; mensaje: Escribe el mensaje L en DE
	call pregunta_si_no		;6557   ; pregunta_si_no: El mensaje 0x39
	call quita_ventana		;655a   ; quita_ventana: Si hay ventana pintada
	or a			;655d
	ret nz			;655e
	ld a,(ix+010h)		;655f   ; +0x10 dato (mensaje, bandera o cuenta)
	call quita_bandera		;6562   ; quita_bandera: Pone a 0 el bit A de 0xCFA6
	ld hl,0cd75h		;6565   ; 0xCD75 llaves
	dec (hl)			;6568
	call pinta_llaves		;6569   ; pinta_llaves: Las llaves
	ld a,007h		;656c   ; efecto 0x07
	call efecto		;656e   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;6571
busca_destino:		; En b1:AC3F, la entrada C (cada una acaba en 0); 0xFF: no esta (CF, la de ahora)
	push bc			;6572
	call pon_casa		;6573   ; pon_casa: Banco 1, el de las rutinas de los objetos
	pop bc			;6576
	ld hl,0ac3fh		;6577
L_657A:
	ld a,(hl)			;657a   ; salta hasta el 0
	inc hl			;657b
	or a			;657c
	jr nz,L_657A		;657d
	ld a,(hl)			;657f   ; el numero de la entrada
	inc hl			;6580
	cp 0ffh		;6581   ; 0xFF: fin de la lista
	jr z,L_658A		;6583
	cp c			;6585
	jr nz,L_657A		;6586
	or a			;6588
	ret			;6589
L_658A:
	ld hl,(0cc8eh)		;658a   ; 0xCC8E entrada del mapa
	scf			;658d   ; acarreo: si
	ret			;658e
entra_por_la_puerta:		; CF si el protagonista esta delante, en su Y, quieto y pulsando arriba (o en el borde de la pantalla)
	ld a,(ix+003h)		;658f   ; +0x03 X
	or a			;6592   ; la puerta en X 0?
	jr z,L_65CF		;6593
	cp 0f0h		;6595   ; en X >= 0xF0?
	jr nc,L_65D8		;6597
	ld a,(0cca1h)		;6599   ; en su misma Y
	cp (ix+002h)		;659c   ; +0x02 Y
	jr nz,L_65CD		;659f
	ld a,(0cca2h)		;65a1   ; su X + 8 dentro del ancho de la puerta
	add a,008h		;65a4
	cp (ix+003h)		;65a6   ; +0x03 X
	jr c,L_65CD		;65a9
	push af			;65ab
	ld a,(ix+003h)		;65ac   ; +0x03 X
	add a,(ix+00ah)		;65af   ; +0x0A ancho de la puerta
	ld c,a			;65b2
	pop af			;65b3
	cp c			;65b4
	jr nc,L_65CD		;65b5
	ld a,(0cca6h)		;65b7   ; sin moverse a los lados
	and 003h		;65ba
	jr nz,L_65CD		;65bc
	ld a,(0cca6h)		;65be   ; arriba (0xCCA6 bit 3)
	and 008h		;65c1
	jr z,L_65CD		;65c3
	ld a,(0cd1eh)		;65c5   ; aun soltando arriba de la ultima vez
	or a			;65c8
	jr nz,L_65CD		;65c9
L_65CB:
	scf			;65cb   ; acarreo: si
	ret			;65cc
L_65CD:
	or a			;65cd
	ret			;65ce
L_65CF:
	ld a,(0cca2h)		;65cf   ; puerta en X 0: el protagonista en el borde izquierdo
	cp 004h		;65d2
	jr c,L_65CB		;65d4
	or a			;65d6
	ret			;65d7
L_65D8:
	ld a,(0cca2h)		;65d8   ; puerta en X >= 0xF0: en el borde derecho
	cp 0ech		;65db
	jr c,L_65CD		;65dd
	scf			;65df   ; acarreo: si
	ret			;65e0
barra_de_vida:		; La barra de vida del jefe (+14) si ha cambiado (+15): borra lo que ha perdido
	ld a,(ix+014h)		;65e1   ; +0x14 vida
	cp (ix+015h)		;65e4   ; +0x15 recorrido elegido / vida pintada
	ret z			;65e7
	or a			;65e8
	jr z,L_6606		;65e9
	ld a,(ix+015h)		;65eb   ; +0x15 recorrido elegido / vida pintada
	sub (ix+014h)		;65ee   ; +0x14 vida
	add a,a			;65f1
	ld c,a			;65f2
	add a,a			;65f3
	add a,c			;65f4
	ld h,a			;65f5
	ld l,010h		;65f6
	ld (0cc84h),hl		;65f8   ; 0xCC84 tamano de la orden del VDP
	ld a,(ix+014h)		;65fb   ; +0x14 vida
	call x_de_barra		;65fe   ; x_de_barra: D = 0x32 + A * 6
	ld h,a			;6601
	ld l,070h		;6602
	jr L_6612		;6604
L_6606:
	ld hl,02a10h		;6606   ; sin vida: borra la barra entera
	ld (0cc84h),hl		;6609   ; 0xCC84 tamano de la orden del VDP
	ld hl,01070h		;660c
	ld de,01080h		;660f
L_6612:
	call copia_hmmm		;6612   ; copia_hmmm: HMMM
	ld a,(ix+014h)		;6615   ; +0x14 vida
	ld (ix+015h),a		;6618   ; +0x15 recorrido elegido / vida pintada
	ret			;661b
pinta_barra_de_vida:		; Los rotulos (mensajes 0x57, 0x58), el marco y un trozo por punto de vida
	ld a,(ix+014h)		;661c   ; +0x14 vida
	ld (ix+015h),a		;661f   ; +0x15 recorrido elegido / vida pintada
	call rotulo_jefe		;6622   ; rotulo_jefe: Los mensajes 0x57 y 0x58 en
	ld hl,02010h		;6625
	ld (0cc84h),hl		;6628   ; 0xCC84 tamano de la orden del VDP
	ld hl,0a0d0h		;662b
	ld de,01080h		;662e
	call copia_lmmm_tras		;6631   ; copia_lmmm_tras: LMMM con TIMP
	ld b,(ix+014h)		;6634   ; +0x14 vida
	ld c,000h		;6637
L_6639:
	push bc			;6639
	ld a,c			;663a
	call x_de_barra		;663b   ; x_de_barra: D = 0x32 + A * 6
	ld hl,00610h		;663e
	ld (0cc84h),hl		;6641   ; 0xCC84 tamano de la orden del VDP
	ld hl,0a0c0h		;6644
	call copia_lmmm_tras		;6647   ; copia_lmmm_tras: LMMM con TIMP
	pop bc			;664a
	inc c			;664b
	djnz L_6639		;664c
	ret			;664e
x_de_barra:		; D = 0x32 + A * 6 (el trozo A de la barra), E = 0x80
	add a,a			;664f   ; A * 6
	ld c,a			;6650
	add a,a			;6651
	add a,c			;6652
	add a,032h		;6653   ; desde la X 0x32
	ld d,a			;6655
	ld e,080h		;6656
	ret			;6658
rotulo_jefe:		; Los mensajes 0x57 y 0x58 en (0x14, 0x1A) y (0x14, 0x1B)
	ld de,0141ah		;6659   ; en la casilla (0x14, 0x1A)
	ld l,057h		;665c   ; mensaje 0x57
	call mensaje		;665e   ; mensaje: Escribe el mensaje L en DE
	ld de,0141bh		;6661   ; en la casilla (0x14, 0x1B)
	ld l,058h		;6664   ; mensaje 0x58
	call mensaje		;6666   ; mensaje: Escribe el mensaje L en DE
	ret			;6669
patrones_espejo_alta:		; Copia patrones del banco 4 (HL) volteados a la VRAM alta 0x7A00: B x C bloques de 32 x 32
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
	push bc			;667c   ; dos patrones de arriba y dos de abajo, volteados y cambiados de sitio
	push de			;667d
	push hl			;667e
	ld hl,00040h		;667f
	add hl,de			;6682
	ex de,hl			;6683
	pop hl			;6684
	call voltea_y_copia		;6685   ; voltea_y_copia: Voltea 32 bytes y los copia a la VRAM alta
	call voltea_y_copia		;6688   ; voltea_y_copia: Voltea 32 bytes y los copia a la VRAM alta
	pop de			;668b
	push de			;668c
	call voltea_y_copia		;668d   ; voltea_y_copia: Voltea 32 bytes y los copia a la VRAM alta
	call voltea_y_copia		;6690   ; voltea_y_copia: Voltea 32 bytes y los copia a la VRAM alta
	pop de			;6693
	push hl			;6694
	ld hl,00080h		;6695   ; la siguiente columna, 0x80 mas alla
	add hl,de			;6698
	ex de,hl			;6699
	pop hl			;669a
	pop bc			;669b
	dec c			;669c   ; C columnas
	jr nz,L_667C		;669d
	pop bc			;669f
	djnz L_667B		;66a0   ; B filas
	call pon_casa		;66a2   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;66a5
voltea_y_copia:		; Voltea 32 bytes y los copia a la VRAM alta
	call voltea_patron		;66a6   ; voltea_patron: Los 32 bytes de HL volteados en 0xD1B0
	push hl			;66a9
	ld hl,0d1b0h		;66aa
	ld bc,00020h		;66ad
	call escribe_vram_alta_bc		;66b0   ; escribe_vram_alta_bc: Escribe BC bytes de HL en la VRAM alta DE
	ei			;66b3
	pop hl			;66b4
	ret			;66b5
bandera:		; A = el bit A de las 64 banderas de 0xCFA6 (Z = a cero)
	ld c,a			;66b6   ; el byte A / 8
	srl c		;66b7
	srl c		;66b9
	srl c		;66bb
	ld b,000h		;66bd
	and 007h		;66bf   ; el bit A & 7
	ld hl,0cfa6h		;66c1   ; 0xCFA6 banderas de las puertas
	add hl,bc			;66c4
	ld d,(hl)			;66c5
	or a			;66c6
	jr z,L_66CE		;66c7
L_66C9:
	rlc d		;66c9   ; lo pasa al bit 0
	dec a			;66cb
	jr nz,L_66C9		;66cc
L_66CE:
	rlc d		;66ce
	ld a,d			;66d0
	and 001h		;66d1
	ret			;66d3
quita_bandera:		; Pone a 0 el bit A de 0xCFA6
	push af			;66d4   ; la mascara del bit A & 7
	and 007h		;66d5
	ld c,a			;66d7
	ld b,000h		;66d8
	ld hl,066f2h		;66da
	add hl,bc			;66dd
	ld d,(hl)			;66de
	pop af			;66df
	ld c,a			;66e0   ; el byte A / 8
	srl c		;66e1
	srl c		;66e3
	srl c		;66e5
	ld b,000h		;66e7
	ld hl,0cfa6h		;66e9   ; 0xCFA6 banderas de las puertas
	add hl,bc			;66ec
	ld a,(hl)			;66ed   ; lo pone a 1 y lo quita: queda a 0
	or d			;66ee
	sub d			;66ef
	ld (hl),a			;66f0
	ret			;66f1

; ----------------------------------------------------------------------
; DATOS bits: La mascara de cada bit: 0x80 ... 0x01
;   0x66f2..0x66fa  (8 bytes)
DATA_bits:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; 66f2  .@ .....

; ======================================================================
; CODIGO 0x66fa..0x6747  (77 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Choques con las casillas: el byte de cada casilla en 0xCE90 (bits por tipo de casilla) =====
; ----------------------------------------------------------------------
choca_delante_3:		; Choque (0x42) en la columna de delante (b0:67FC) del objeto, en toda su altura
	call columna_delante_3		;66fa   ; columna_delante_3: H = la X de delante, 3 por dentro
	jr L_6707		;66fd
choca_borde:		; Choque (0x42) en el borde de delante (b0:6841), en toda su altura
	call borde_delante		;66ff   ; borde_delante: H = el borde de delante
	jr L_6707		;6702
choca_delante:		; Choque (0x42) en la columna de delante (b0:680B), en toda su altura
	call columna_delante		;6704   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
L_6707:
	ld a,(ix+002h)		;6707   ; desde 4 por debajo de su Y
	add a,004h		;670a
	ld l,a			;670c
	call filas_de_alto		;670d   ; filas_de_alto: B = filas de 16 que ocupa el alto
	call casilla_de		;6710   ; baja una fila (16 bytes) cada vez
	ld de,00010h		;6713
L_6716:
	ld a,(hl)			;6716   ; choque 0x42 en esta fila?
	and 042h		;6717
	scf			;6719
	ret nz			;671a
	add hl,de			;671b   ; la fila de abajo
	djnz L_6716		;671c
	or a			;671e
	ret			;671f
pisa_suelo_3:		; Suelo (0x6A) bajo el pie, en la columna de b0:67FC
	call columna_delante_3		;6720   ; columna_delante_3: H = la X de delante, 3 por dentro
	jr L_672D		;6723
choque_en_l:		; Choque (0x6A) en la Y de L y la columna de delante
	call columna_delante		;6725   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
	jr L_6734		;6728
pisa_suelo:		; Suelo (0x6A) bajo el pie (Y + alto), en la columna de delante
	call columna_delante		;672a   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
L_672D:
	ld a,(ix+002h)		;672d   ; +0x02 Y
	add a,(ix+01dh)		;6730   ; +0x1D alto
	ld l,a			;6733
L_6734:
	call casilla_de		;6734   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6737
	and 06ah		;6738
	scf			;673a
	ret nz			;673b
	or a			;673c
	ret			;673d
puede_avanzar:		; NC si delante no hay pared y hay suelo debajo
	call choca_delante		;673e   ; choca_delante: Choque
	ret c			;6741
	call pisa_suelo		;6742   ; pisa_suelo: Suelo
	ccf			;6745
	ret			;6746

; ----------------------------------------------------------------------
; DATOS restos_6747: 4 bytes sin uso
;   0x6747..0x674b  (4 bytes)
DATA_restos_6747:
	defb 02eh,008h,018h,002h	; 6747

; ======================================================================
; CODIGO 0x674b..0x6b32  (999 bytes)
; ======================================================================


suelo_mas_abajo:		; Suelo 16 por debajo del pie (dentro de la zona de juego, Y < 0x90)
	ld l,010h		;674b
	ld a,(ix+002h)		;674d   ; +0x02 Y
	add a,(ix+01dh)		;6750   ; +0x1D alto
	add a,l			;6753
	ld l,a			;6754
	cp 090h		;6755
	jr c,$-50		;6757
	or a			;6759
	ret			;675a
techo:		; Choque (0x42) 14 por encima, en la columna de delante
	ld a,(ix+002h)		;675b   ; +0x02 Y
	sub 00eh		;675e
	ld l,a			;6760
	ret c			;6761
	call columna_delante		;6762   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
	call casilla_de		;6765   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6768
	and 042h		;6769
	scf			;676b
	ret nz			;676c
	or a			;676d
	ret			;676e
en_casilla_2:		; CF si la casilla de su (Y, X) tiene el bit 1
	ld l,(ix+002h)		;676f   ; +0x02 Y
	ld h,(ix+003h)		;6772   ; +0x03 X
	call casilla_de		;6775   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6778
	and 002h		;6779
	scf			;677b
	ret nz			;677c
	or a			;677d
	ret			;677e
choca_abajo_14:		; Choque (0x6A) en la fila Y + 14, todo su ancho
	ld a,(ix+002h)		;677f   ; +0x02 Y
	add a,00eh		;6782
	ld l,a			;6784
	jr L_6799		;6785
choca_pie_menos_8:		; Choque (0x6A) en la fila del pie - 8, todo su ancho
	ld a,(ix+002h)		;6787   ; +0x02 Y
	add a,(ix+01dh)		;678a   ; +0x1D alto
	sub 008h		;678d
	ld l,a			;678f
	jr L_6799		;6790
choca_pie:		; Choque (0x6A) en la fila del pie, todo su ancho
	ld a,(ix+002h)		;6792   ; +0x02 Y
	add a,(ix+01dh)		;6795   ; +0x1D alto
	ld l,a			;6798
L_6799:
	ld a,004h		;6799
	add a,(ix+003h)		;679b   ; +0x03 X
	ld h,a			;679e
	call columnas_de_ancho		;679f   ; columnas_de_ancho: B = columnas de 16 que ocupa el ancho
	call casilla_de		;67a2   ; casilla_de: HL = el byte de choque
L_67A5:
	ld a,(hl)			;67a5   ; una columna mas cada vez
	and 06ah		;67a6
	scf			;67a8
	ret nz			;67a9
	inc hl			;67aa
	djnz L_67A5		;67ab
	or a			;67ad
	ret			;67ae
choca_medio:		; Choque (0x6A) a media altura (Y + 8) delante
	call columna_delante		;67af   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
	ld a,(ix+002h)		;67b2   ; +0x02 Y
	add a,008h		;67b5
	ld l,a			;67b7
	call casilla_de		;67b8   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;67bb
	and 06ah		;67bc
	scf			;67be
	ret nz			;67bf
	or a			;67c0
	ret			;67c1
pisa_suelo_2:		; Suelo (0x6A) bajo el pie, 2 por dentro del borde de delante
	call columna_delante_2		;67c2   ; columna_delante_2: H = la X de delante, 2 por dentro
	ld a,(ix+002h)		;67c5   ; +0x02 Y
	add a,(ix+01dh)		;67c8   ; +0x1D alto
	ld l,a			;67cb
	call casilla_de		;67cc   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;67cf
	and 06ah		;67d0
	scf			;67d2
	ret nz			;67d3
	or a			;67d4
	ret			;67d5
choca_centro:		; Choque (0x42) en el centro (Y + 6, X + 8)
	ld a,(ix+002h)		;67d6   ; +0x02 Y
	add a,006h		;67d9
	ld l,a			;67db
	ld a,(ix+003h)		;67dc   ; +0x03 X
	add a,008h		;67df
	ld h,a			;67e1
	call casilla_de		;67e2   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;67e5
	and 042h		;67e6
	scf			;67e8
	ret nz			;67e9
	or a			;67ea
	ret			;67eb
choca_esquina:		; Choque (0x42) en la esquina de delante (en los dos sentidos)
	call columna_delante		;67ec   ; columna_delante: H = la X de delante, 4 por dentro, segun el sentido
	call fila_delante		;67ef   ; fila_delante: L = la Y de delante, 4 por dentro, segun el sentido en Y
	call casilla_de		;67f2   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;67f5
	and 042h		;67f6
	scf			;67f8
	ret nz			;67f9
	or a			;67fa
	ret			;67fb
columna_delante_3:		; H = la X de delante, 3 por dentro (ix+33 bit 3: el borde izquierdo)
	ld a,003h		;67fc
	bit 3,(ix+033h)		;67fe   ; +0x33 empuje
	jr nz,L_6818		;6802
	ld a,(ix+01ch)		;6804   ; +0x1C ancho
	sub 003h		;6807
	jr L_6818		;6809
columna_delante:		; H = la X de delante, 4 por dentro, segun el sentido (+8)
	ld a,004h		;680b
	bit 7,(ix+008h)		;680d   ; +0x08 sentido en X (1 / -1)
	jr nz,L_6818		;6811
	ld a,(ix+01ch)		;6813   ; +0x1C ancho
	sub 004h		;6816
L_6818:
	add a,(ix+003h)		;6818   ; +0x03 X
	ld h,a			;681b
	ret			;681c
fila_delante:		; L = la Y de delante, 4 por dentro, segun el sentido en Y (+9)
	ld a,004h		;681d
	bit 7,(ix+009h)		;681f   ; +0x09 sentido en Y (1 / -1)
	jr nz,L_682A		;6823
	ld a,(ix+01dh)		;6825   ; +0x1D alto
	sub 004h		;6828
L_682A:
	add a,(ix+002h)		;682a   ; +0x02 Y
	ld l,a			;682d
	ret			;682e
columna_delante_2:		; H = la X de delante, 2 por dentro
	bit 7,(ix+008h)		;682f   ; +0x08 sentido en X (1 / -1)
	ld a,002h		;6833
	jr z,L_683C		;6835
	ld a,(ix+01ch)		;6837   ; +0x1C ancho
	sub 002h		;683a
L_683C:
	add a,(ix+003h)		;683c   ; +0x03 X
	ld h,a			;683f
	ret			;6840
borde_delante:		; H = el borde de delante (X o X + ancho)
	ld h,(ix+003h)		;6841   ; +0x03 X
	bit 7,(ix+008h)		;6844   ; +0x08 sentido en X (1 / -1)
	ret nz			;6848
	ld a,h			;6849
	add a,(ix+01ch)		;684a   ; +0x1C ancho
	ld h,a			;684d
	ret			;684e
filas_de_alto:		; B = filas de 16 que ocupa el alto (+1D), una mas si no esta alineado
	ld b,(ix+01dh)		;684f   ; el alto / 16
	srl b		;6852
	srl b		;6854
	srl b		;6856
	srl b		;6858
	ld a,l			;685a   ; y una mas si la Y no esta alineada
	and 00fh		;685b
	cp 008h		;685d
	ret c			;685f
	inc b			;6860
	ret			;6861
columnas_de_ancho:		; B = columnas de 16 que ocupa el ancho (+1C), una mas si no esta alineado
	ld b,(ix+01ch)		;6862   ; el ancho / 16
	srl b		;6865
	srl b		;6867
	srl b		;6869
	srl b		;686b
	ld a,h			;686d   ; y una mas si la X no esta alineada
	and 00fh		;686e
	cp 008h		;6870
	ret c			;6872
	inc b			;6873
	ret			;6874

; ----------------------------------------------------------------------
; ===== Choques del protagonista: (0xCCA3 Y, 0xCCA4 X) la posicion que quiere tomar =====
; ----------------------------------------------------------------------
protagonista_choca_lado:		; CF si en la columna de delante (3 o 12 segun mire) hay una casilla con el bit 6
	ld hl,(0cca3h)		;6875   ; 0xCCA3 Y que quiere tomar
	ld a,l			;6878
	add a,004h		;6879
	ld l,a			;687b
	ld a,(0ccadh)		;687c   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 002h		;687f
	ld a,003h		;6881
	jr z,L_6887		;6883
	ld a,00ch		;6885
L_6887:
	add a,h			;6887
	ld h,a			;6888
	call casilla_de		;6889   ; casilla_de: HL = el byte de choque
	call filas_protagonista		;688c   ; filas_protagonista: B = 2 o 3 filas que ocupa
	ld de,00010h		;688f
L_6892:
	bit 6,(hl)		;6892   ; bit 6 en esta fila?
	jr nz,L_689B		;6894
	add hl,de			;6896
	djnz L_6892		;6897
	or a			;6899
	ret			;689a
L_689B:
	scf			;689b   ; acarreo: si
	ret			;689c
protagonista_toca_bit6:		; CF si en la fila Y + 4 alguna casilla tiene el bit 6
	ld hl,(0cca3h)		;689d   ; 0xCCA3 Y que quiere tomar
	ld a,h			;68a0
	add a,003h		;68a1
	ld h,a			;68a3
	ld a,l			;68a4
	add a,004h		;68a5
	ld l,a			;68a7
	call casilla_de		;68a8   ; casilla_de: HL = el byte de choque
	call columnas_protagonista		;68ab   ; columnas_protagonista: B = 1 o 2 columnas que ocupa
L_68AE:
	bit 6,(hl)		;68ae   ; bit 6 en esta columna?
	jr nz,L_68B7		;68b0
	inc hl			;68b2
	djnz L_68AE		;68b3
	or a			;68b5
	ret			;68b6
L_68B7:
	scf			;68b7   ; acarreo: si
	ret			;68b8
protagonista_en_el_suelo:		; CF si bajo los pies (Y + 0x20) hay suelo (0x48), o una plataforma (bit 5) que no sea la de su propia fila
	ld hl,(0cca3h)		;68b9   ; 0xCCA3 Y que quiere tomar
	ld a,l			;68bc
	cp 070h		;68bd
	jr nc,L_68E1		;68bf
	add a,020h		;68c1
	ld l,a			;68c3
	ld a,h			;68c4
	add a,003h		;68c5
	ld h,a			;68c7
	call casilla_de		;68c8   ; casilla_de: HL = el byte de choque
	call columnas_protagonista		;68cb   ; columnas_protagonista: B = 1 o 2 columnas que ocupa
	ld d,000h		;68ce
L_68D0:
	ld a,(hl)			;68d0
	bit 5,a		;68d1   ; bit 5: plataforma
	jr z,L_68D7		;68d3
	ld d,001h		;68d5
L_68D7:
	and 048h		;68d7   ; 0x48: suelo firme
	jr nz,L_68F7		;68d9
	inc hl			;68db
	djnz L_68D0		;68dc
	dec d			;68de
	jr z,L_68E3		;68df
L_68E1:
	or a			;68e1
	ret			;68e2
L_68E3:
	ld a,(0ccb0h)		;68e3   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	or a			;68e6
	jr z,L_68F7		;68e7
	ld a,(0cca3h)		;68e9   ; 0xCCA3 Y que quiere tomar
	and 0f0h		;68ec
	ld c,a			;68ee
	ld a,(0cca1h)		;68ef   ; 0xCCA1 Y del protagonista
	and 0f0h		;68f2
	cp c			;68f4
	jr z,L_68E1		;68f5
L_68F7:
	scf			;68f7   ; acarreo: si
	ret			;68f8
bajo_los_pies_bit4:		; CF si bajo los pies hay una casilla con el bit 4
	ld hl,(0cca3h)		;68f9   ; 0xCCA3 Y que quiere tomar
	ld a,l			;68fc
	cp 070h		;68fd
	jr nc,L_6916		;68ff
	add a,020h		;6901
	ld l,a			;6903
	jr L_690D		;6904
en_casilla_bit4:		; CF si en Y + 4 hay una casilla con el bit 4
	ld hl,(0cca3h)		;6906   ; 0xCCA3 Y que quiere tomar
	ld a,l			;6909
	add a,004h		;690a
	ld l,a			;690c
L_690D:
	call casilla_de		;690d   ; casilla_de: HL = el byte de choque
	bit 4,(hl)		;6910
	jr z,L_6916		;6912
	scf			;6914   ; acarreo: si
	ret			;6915
L_6916:
	or a			;6916
	ret			;6917
columna_bit4:		; CF si en toda su columna hay una casilla con el bit 4
	ld hl,(0cca3h)		;6918   ; 0xCCA3 Y que quiere tomar
	ld a,l			;691b
	add a,004h		;691c
	ld l,a			;691e
	call casilla_de		;691f   ; casilla_de: HL = el byte de choque
	call filas_protagonista		;6922   ; filas_protagonista: B = 2 o 3 filas que ocupa
	ld de,00010h		;6925
L_6928:
	bit 4,(hl)		;6928   ; bit 4 en esta fila?
	jr nz,L_6931		;692a
	add hl,de			;692c
	djnz L_6928		;692d
	or a			;692f
	ret			;6930
L_6931:
	scf			;6931   ; acarreo: si
	ret			;6932
bajo_los_pies_60:		; CF si bajo los pies hay una casilla con los bits 5 o 6
	ld hl,(0cca3h)		;6933   ; 0xCCA3 Y que quiere tomar
	ld a,l			;6936
	cp 070h		;6937
	jr nc,L_6946		;6939
	add a,020h		;693b
	ld l,a			;693d
	call casilla_de		;693e   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6941
	and 060h		;6942
	jr nz,L_6948		;6944
L_6946:
	or a			;6946
	ret			;6947
L_6948:
	scf			;6948   ; acarreo: si
	ret			;6949
choca_al_lado:		; CF si se sale (b0:6968) o hay pared (0x42) en su columna
	ld hl,(0cca3h)		;694a   ; 0xCCA3 Y que quiere tomar
	call casilla_de_al_lado		;694d   ; casilla_de_al_lado: H a la columna de al lado
	ret c			;6950
	ld a,l			;6951
	add a,004h		;6952
	ld l,a			;6954
	call casilla_de		;6955   ; casilla_de: HL = el byte de choque
	call filas_protagonista		;6958   ; filas_protagonista: B = 2 o 3 filas que ocupa
	ld de,00010h		;695b
L_695E:
	ld a,(hl)			;695e   ; pared (0x42) en esta fila?
	and 042h		;695f
	scf			;6961
	ret nz			;6962
	add hl,de			;6963
	djnz L_695E		;6964
	or a			;6966
	ret			;6967
casilla_de_al_lado:		; H a la columna de al lado (A = 1 derecha); CF si se sale
	cp 001h		;6968   ; 1: a la derecha
	jr z,L_6976		;696a
	ld a,h			;696c   ; a la izquierda: una columna menos
	sub 010h		;696d
	jr c,L_6980		;696f
	and 0f0h		;6971
	ld h,a			;6973
	or a			;6974
	ret			;6975
L_6976:
	ld a,h			;6976   ; a la derecha: una mas
	add a,010h		;6977
	jr c,L_6980		;6979
	and 0f0h		;697b
	ld h,a			;697d
	or a			;697e
	ret			;697f
L_6980:
	scf			;6980   ; acarreo: si
	ret			;6981
bajo_delante_18:		; Bits 3-4 (0x18) bajo los pies, delante
	ld hl,(0cca3h)		;6982   ; 0xCCA3 Y que quiere tomar
	ld a,l			;6985
	add a,020h		;6986
	ld l,a			;6988
	ld a,(0ccadh)		;6989   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 002h		;698c
	jr z,L_6994		;698e
	ld a,h			;6990
	add a,010h		;6991
	ld h,a			;6993
L_6994:
	call casilla_de		;6994   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6997
	and 018h		;6998
	ret z			;699a
	scf			;699b   ; acarreo: si
	ret			;699c
delante_18:		; CF si delante (arriba o debajo) hay una casilla con los bits 3-4
	ld hl,(0cca3h)		;699d   ; 0xCCA3 Y que quiere tomar
	ld a,(0ccadh)		;69a0   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 002h		;69a3
	jr z,L_69AB		;69a5
	ld a,h			;69a7
	add a,010h		;69a8
	ld h,a			;69aa
L_69AB:
	call casilla_de		;69ab   ; casilla_de: HL = el byte de choque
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
pies_84:		; CF si en Y + 0x18 hay una casilla con 0x84
	ld hl,(0cca3h)		;69bd   ; 0xCCA3 Y que quiere tomar
	ld a,l			;69c0
	add a,018h		;69c1
	ld l,a			;69c3
	ld a,h			;69c4
	add a,003h		;69c5
	ld h,a			;69c7
	call columnas_protagonista		;69c8   ; columnas_protagonista: B = 1 o 2 columnas que ocupa
	call casilla_de		;69cb   ; casilla_de: HL = el byte de choque
L_69CE:
	ld a,(hl)			;69ce   ; 0x84 en esta columna?
	and 084h		;69cf
	scf			;69d1
	ret nz			;69d2
	inc hl			;69d3
	djnz L_69CE		;69d4
	or a			;69d6
	ret			;69d7
suelo_actual:		; Suelo (0x6A) bajo los pies en la posicion de ahora (0xCCA1)
	ld hl,(0cca1h)		;69d8   ; 0xCCA1 Y del protagonista
	ld a,l			;69db
	add a,020h		;69dc
	ld l,a			;69de
	call casilla_de		;69df   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;69e2
	and 06ah		;69e3
	scf			;69e5
	ret nz			;69e6
	or a			;69e7
	ret			;69e8
columnas_protagonista:		; B = 1 o 2 columnas que ocupa (X + 3)
	ld a,(0cca4h)		;69e9   ; 0xCCA4 X que quiere tomar
	add a,003h		;69ec
	and 00fh		;69ee
	ld b,001h		;69f0
	cp 007h		;69f2
	ret c			;69f4
	inc b			;69f5
	ret			;69f6
filas_protagonista:		; B = 2 o 3 filas que ocupa (Y + 4)
	ld a,(0cca3h)		;69f7   ; 0xCCA3 Y que quiere tomar
	add a,004h		;69fa
	and 00fh		;69fc
	ld b,002h		;69fe
	cp 005h		;6a00
	ret c			;6a02
	inc b			;6a03
	ret			;6a04
casilla_de:		; HL = el byte de choque (0xCE90) de la casilla de (L = Y, H = X); bajo la zona de juego, la fila 0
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
	ld de,0ce90h		;6a19   ; 0xCE90 choque de las casillas
	add hl,de			;6a1c
	ret			;6a1d
toca_caja:		; CF si la caja del objeto (centro +/- +23/+24) toca la del protagonista
	ld d,(ix+023h)		;6a1e   ; la caja del objeto: centro +/- media caja
	ld e,(ix+024h)		;6a21   ; +0x24 media caja en Y
	ld a,(ix+01ch)		;6a24   ; el centro en X
	rrca			;6a27
	add a,(ix+003h)		;6a28   ; +0x03 X
	sub d			;6a2b
	ld h,a			;6a2c   ; H = izquierda, D = derecha
	add a,d			;6a2d
	add a,d			;6a2e
	ld d,a			;6a2f
	ld a,(ix+01dh)		;6a30   ; el centro en Y
	rrca			;6a33
	add a,(ix+002h)		;6a34   ; +0x02 Y
	sub e			;6a37
	ld l,a			;6a38   ; L = arriba, E = abajo
	add a,e			;6a39
	add a,e			;6a3a
	ld e,a			;6a3b
toca_caja_hl:		; CF si la caja H-D (X) / L-E (Y) toca la del protagonista (0xCD34-0xCD37)
	ld a,(0cd35h)		;6a3c   ; el borde derecho del protagonista contra el izquierdo de la caja
	cp d			;6a3f
	ret nc			;6a40
	ld a,(0cd34h)		;6a41   ; el de abajo contra el de arriba
	cp e			;6a44
	ret nc			;6a45
	ld de,(0cd36h)		;6a46   ; el izquierdo contra el derecho
	ld a,h			;6a4a
	cp d			;6a4b
	ret nc			;6a4c
	ld a,l			;6a4d   ; el de arriba contra el de abajo
	cp e			;6a4e
	ret			;6a4f
casilla_bit6_objeto:		; CF si la casilla del centro de (+4, +5) tiene el bit 6
	ld a,(ix+004h)		;6a50   ; +0x04 primer sprite
	add a,008h		;6a53
	ld l,a			;6a55
	ld a,(ix+005h)		;6a56   ; +0x05 primer patron (dibujo base)
	add a,008h		;6a59
	ld h,a			;6a5b
	call casilla_de		;6a5c   ; casilla_de: HL = el byte de choque
	bit 6,(hl)		;6a5f
	jr nz,L_6A65		;6a61
	xor a			;6a63
	ret			;6a64
L_6A65:
	scf			;6a65   ; acarreo: si
	ret			;6a66
casilla_bit6:		; CF si la casilla del centro de (L, H) tiene el bit 6
	ld a,h			;6a67
	add a,008h		;6a68
	ld h,a			;6a6a
	ld a,l			;6a6b
	add a,008h		;6a6c
	ld l,a			;6a6e
	call casilla_de		;6a6f   ; casilla_de: HL = el byte de choque
	ld a,(hl)			;6a72
	and 040h		;6a73
	ret z			;6a75
	scf			;6a76   ; acarreo: si
	ret			;6a77
caja_protagonista:		; La caja de choque del protagonista en 0xCD34-0xCD37: X + 6 a X + 10 y un alto segun su postura
	call alto_de_postura		;6a78   ; alto_de_postura: L = arriba, E = abajo de la caja segun la postura
	ld a,(0cca2h)		;6a7b   ; 0xCCA2 X del protagonista
	add a,006h		;6a7e   ; izquierda de la caja: X + 6
	ld h,a			;6a80
	ld a,(0cca2h)		;6a81   ; 0xCCA2 X del protagonista
	add a,00ah		;6a84   ; derecha: X + 10
	ld d,a			;6a86
	ld a,(0cca1h)		;6a87   ; 0xCCA1 Y del protagonista
	add a,l			;6a8a   ; arriba: Y + L
	ld l,a			;6a8b
	ld a,(0cca1h)		;6a8c   ; 0xCCA1 Y del protagonista
	add a,e			;6a8f   ; abajo: Y + E
	ld e,a			;6a90
	ld (0cd34h),hl		;6a91   ; 0xCD34/0xCD35: Y y X de arriba a la izquierda
	ld (0cd36h),de		;6a94   ; 0xCD36/0xCD37: las de abajo a la derecha
	ret			;6a98
alto_de_postura:		; L = arriba, E = abajo de la caja segun la postura (0xCCB8): agachado (1, 0x0B, 0x0C) 0x0E-0x20, la 2 6-0x18, las demas 6-0x20
	ld a,(0ccb8h)		;6a99   ; agachado: de 0x0E a 0x20
	ld l,00eh		;6a9c   ; agachado: de 0x0E a 0x20
	ld e,020h		;6a9e
	cp 001h		;6aa0   ; postura 1
	ret z			;6aa2
	cp 00bh		;6aa3   ; postura 0x0B
	ret z			;6aa5
	cp 00ch		;6aa6   ; postura 0x0C
	ret z			;6aa8
	ld l,006h		;6aa9   ; la postura 2: de 6 a 0x18
	ld e,018h		;6aab
	cp 002h		;6aad   ; postura 2: de 6 a 0x18
	ret z			;6aaf
	ld l,006h		;6ab0   ; las demas: de 6 a 0x20
	ld e,020h		;6ab2
	ret			;6ab4
baja_al_suelo:		; Pone la Y del protagonista en la primera fila con suelo (de 16 en 16); sin suelo, 0x50
	ld a,(0cca1h)		;6ab5   ; 0xCCA1 Y del protagonista
	and 0f0h		;6ab8   ; Y alineada a 16
	ld (0cca1h),a		;6aba   ; 0xCCA1 Y del protagonista
	ld b,00ch		;6abd   ; 12 filas como mucho
L_6ABF:
	push bc			;6abf
	call suelo_actual		;6ac0   ; suelo_actual: Suelo
	pop bc			;6ac3
	ret c			;6ac4
	ld a,(0cca1h)		;6ac5   ; 0xCCA1 Y del protagonista
	add a,010h		;6ac8   ; 16 mas abajo
	ld (0cca1h),a		;6aca   ; 0xCCA1 Y del protagonista
	djnz L_6ABF		;6acd
	ld a,050h		;6acf   ; sin suelo: 0x50
	ld (0cca1h),a		;6ad1   ; 0xCCA1 Y del protagonista
	ret			;6ad4
pinchos:		; Cuenta de la invulnerabilidad (0xCD14); si pisa 0x84: con el bit 7 muere, si no un golpe (una vez cada 60 cuadros)
	ld hl,0cd14h		;6ad5
	ld a,(hl)			;6ad8   ; la cuenta de los pinchos baja
	or a			;6ad9
	jr z,L_6ADD		;6ada
	dec (hl)			;6adc
L_6ADD:
	call pies_84		;6add   ; pies_84: CF si en Y + 0x18 hay una casilla con 0x84
	ret nc			;6ae0
	bit 7,a		;6ae1   ; bit 7 de la casilla: mata
	jr nz,L_6AFA		;6ae3
	ld a,0ffh		;6ae5   ; golpe: marca 0xCD15 y 0xCCBB
	ld (0cd15h),a		;6ae7   ; tocado por los pinchos
	ld a,(0cd14h)		;6aea   ; aun sin poder recibir otro?
	or a			;6aed
	ret nz			;6aee
	ld a,03ch		;6aef   ; 60 cuadros hasta el siguiente
	ld (0cd14h),a		;6af1
	ld a,0ffh		;6af4   ; el golpe
	ld (0ccbbh),a		;6af6   ; 0xCCBB golpe o cura pendiente
	ret			;6af9
L_6AFA:
	ld a,(0ccb0h)		;6afa   ; bit 7: muere (0xCCBB = 0xFE)
	cp 0ffh		;6afd   ; ya muriendo?
	ret z			;6aff
	ld a,0feh		;6b00   ; muere (0xFE) y salta
	ld (0ccbbh),a		;6b02   ; 0xCCBB golpe o cura pendiente
	ld (0ccb5h),a		;6b05   ; 0xCCB5 muelle
	call empujado		;6b08   ; empujado: Lanzado hacia arriba
	ret			;6b0b
muere:		; El protagonista muere: estado 0xFF, postura 0x0D, la caida de b0:6B32 y la cancion 0x0A
	ld a,(0ccb0h)		;6b0c   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 0ffh		;6b0f   ; ya muriendo?
	ret z			;6b11
	ld a,0ffh		;6b12   ; estado: muerte
	ld (0ccb0h),a		;6b14   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ld a,00dh		;6b17   ; postura 0x0D
	ld (0ccb8h),a		;6b19   ; 0xCCB8 postura
	xor a			;6b1c   ; sin parpadeo, sin cuenta, sin golpe
	ld (0ccbdh),a		;6b1d   ; 0xCCBD cuadros sin golpes
	ld (0ccf2h),a		;6b20
	ld (0ccf5h),a		;6b23
	ld hl,06b32h		;6b26   ; los pasos de la caida
	ld (0ccf3h),hl		;6b29
	ld a,00ah		;6b2c   ; cancion 0x0A
	call pon_cancion		;6b2e   ; pon_cancion: Cancion A
	ret			;6b31

; ----------------------------------------------------------------------
; DATOS caida_muerte: Los pasos en Y de la caida al morir (0x80 repite el
;   ultimo)
;   0x6b32..0x6b5b  (41 bytes)
DATA_caida_muerte:
	defb 0fch,0fch,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6b32  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,000h,001h,000h,001h,000h,001h,001h,001h,001h	; 6b42  ................
	defb 001h,001h,001h,002h,001h,002h,001h,002h,080h	; 6b52  .........

; ======================================================================
; CODIGO 0x6b5b..0x6d1a  (447 bytes)
; ======================================================================


muriendo:		; Cae con los pasos de 0xCCF3; al tocar suelo o salir, 150 cuadros quieto y b0:436C (una vida menos)
	ld a,(0ccf2h)		;6b5b   ; en el suelo ya?
	or a			;6b5e
	jr z,L_6B69		;6b5f
	ld hl,0ccf1h		;6b61   ; ya en el suelo: cuenta y se acaba
	dec (hl)			;6b64   ; cuenta los 150 cuadros
	ret nz			;6b65
	jp pierde_vida		;6b66   ; pierde_vida: Una vida menos
L_6B69:
	ld hl,(0ccf3h)		;6b69   ; el siguiente paso de la caida
	ld a,(hl)			;6b6c
	cp 080h		;6b6d   ; 0x80: repite el de antes
	jr nz,L_6B72		;6b6f
	dec hl			;6b71
L_6B72:
	ld c,(hl)			;6b72   ; C = el paso
	inc hl			;6b73
	ld (0ccf3h),hl		;6b74
	ld a,(0cca3h)		;6b77   ; 0xCCA3 Y que quiere tomar
	add a,c			;6b7a   ; la Y + el paso
	ld (0cca3h),a		;6b7b   ; 0xCCA3 Y que quiere tomar
	bit 7,c		;6b7e   ; subiendo: sin mirar el suelo
	jr nz,L_6B92		;6b80
	call protagonista_en_el_suelo		;6b82   ; bajando: hay suelo?
	jr c,L_6B9A		;6b85   ; toca suelo: tumbado
	ld a,(0cca3h)		;6b87   ; 0xCCA3 Y que quiere tomar
	cp 090h		;6b8a   ; fuera por abajo (Y >= 0x90)
	jr nc,L_6B92		;6b8c
	cp 071h		;6b8e   ; por debajo de 0x71: ya no se ve
	jr nc,L_6B93		;6b90
L_6B92:
	ret			;6b92
L_6B93:
	ld a,0ffh		;6b93   ; por debajo de la pantalla: sin dibujo
	ld (0ccb8h),a		;6b95   ; 0xCCB8 postura
	jr L_6BAD		;6b98   ; a contar
L_6B9A:
	ld hl,(0cca3h)		;6b9a   ; en el suelo: tumbado (postura 7)
	ld a,h			;6b9d   ; tumbado: 8 a la izquierda
	sub 008h		;6b9e
	ld h,a			;6ba0
	ld a,l			;6ba1   ; y 16 mas abajo
	add a,010h		;6ba2
	ld l,a			;6ba4
	ld (0cca3h),hl		;6ba5   ; 0xCCA3 Y que quiere tomar
	ld a,007h		;6ba8   ; postura 7: tumbado
	ld (0ccb8h),a		;6baa   ; 0xCCB8 postura
L_6BAD:
	ld a,001h		;6bad   ; en el suelo
	ld (0ccf2h),a		;6baf
	ld a,096h		;6bb2   ; 150 cuadros
	ld (0ccf1h),a		;6bb4
	ret			;6bb7
mueve_protagonista:		; Cada cuadro: lee los mandos, segun el estado (0xCCB0: 0 suelo, 1 salto, 2 caida, 0xFF muerte) se mueve y se dibuja
	ld hl,(0cca1h)		;6bb8   ; 0xCCA1 Y del protagonista
	ld (0cca3h),hl		;6bbb   ; 0xCCA3 Y que quiere tomar
	call lee_mandos		;6bbe   ; los mandos (0xCCA6)
	call sube_o_baja		;6bc1   ; sube_o_baja: Arriba o abajo sin lados
	ld hl,protagonista_hecho		;6bc4   ; todo vuelve a b0:6BE7
	push hl			;6bc7
	ld a,(0ccb0h)		;6bc8   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 0ffh		;6bcb   ; muriendo
	jp z,muriendo		;6bcd   ; muriendo: Cae con los pasos de 0xCCF3
	ld a,(0cd22h)		;6bd0   ; empujado por algo (0xCD22): como en el suelo
	or a			;6bd3
	jp nz,en_el_suelo		;6bd4   ; en_el_suelo: Estado 0
	ld a,(0ccb0h)		;6bd7   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	or a			;6bda   ; 0: en el suelo
	jp z,en_el_suelo		;6bdb   ; en_el_suelo: Estado 0
	dec a			;6bde   ; 1: en el aire
	jp z,en_el_aire		;6bdf   ; en_el_aire: Estado 1
	dec a			;6be2   ; 2: en la escalera
	jp z,en_la_escalera		;6be3   ; en_la_escalera: Estado 2
	ret			;6be6
protagonista_hecho:		; Toma la posicion nueva (0xCCA3 -> 0xCCA1), la postura del arma y lo dibuja
	ld hl,(0cca3h)		;6be7   ; 0xCCA3 Y que quiere tomar
	ld (0cca1h),hl		;6bea   ; 0xCCA1 Y del protagonista
	ld a,(0ccf9h)		;6bed   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	or a			;6bf0   ; golpeando?
	jr z,L_6BFF		;6bf1
	cp 003h		;6bf3   ; el golpe 3 usa la postura 4
	jr nz,L_6BF8		;6bf5
	dec a			;6bf7
L_6BF8:
	sub 001h		;6bf8   ; golpe 1 -> postura 3, golpe 2 -> postura 4
	add a,003h		;6bfa
	ld (0ccb8h),a		;6bfc   ; 0xCCB8 postura
L_6BFF:
	call agacharse		;6bff   ; agacharse: Con abajo
	call dibuja_protagonista		;6c02   ; dibuja_protagonista: Copia sus 4 patrones de la linea 0x280 + postura
	ret			;6c05
agacharse:		; Con abajo (0xCCA6 bit 2) desde las posturas 0, 3 y 4 se agacha (1, 0x0B, 0x0C)
	xor a			;6c06   ; sin agacharse
	ld (0cca5h),a		;6c07   ; 0xCCA5 agachado
	ld a,(0ccb8h)		;6c0a   ; 0xCCB8 postura
	cp 000h		;6c0d   ; de pie (0) -> agachado (1)
	ld c,001h		;6c0f
	jr z,L_6C20		;6c11
	cp 003h		;6c13   ; golpe (3) -> agachado golpeando (0x0B)
	ld c,00bh		;6c15
	jr z,L_6C20		;6c17
	cp 004h		;6c19   ; golpe (4) -> 0x0C
	ld c,00ch		;6c1b
	jr z,L_6C20		;6c1d
	ret			;6c1f
L_6C20:
	ld a,(0cca6h)		;6c20   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 004h		;6c23   ; abajo pulsado?
	ret z			;6c25
	ld a,0ffh		;6c26   ; agachado
	ld (0cca5h),a		;6c28   ; 0xCCA5 agachado
	ld a,c			;6c2b   ; la postura de agachado
	ld (0ccb8h),a		;6c2c   ; 0xCCB8 postura
	ret			;6c2f
sube_o_baja:		; Arriba o abajo sin lados: si hay escalera (bits 3-4) se mete en ella
	ld a,(0ccb0h)		;6c30   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 000h		;6c33   ; solo en el suelo
	ret nz			;6c35
	ld a,(0cca6h)		;6c36   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	ld c,a			;6c39   ; sin lados
	and 003h		;6c3a
	ret nz			;6c3c
	ld a,c			;6c3d   ; y con algo
	or a			;6c3e
	ret z			;6c3f
	and 008h		;6c40   ; arriba?
	jr nz,L_6C4A		;6c42
	call bajo_delante_18		;6c44   ; bajo_delante_18: Bits 3-4
	ret nc			;6c47
	jr L_6C4E		;6c48   ; hay escalera bajo los pies
L_6C4A:
	call delante_18		;6c4a   ; delante_18: CF si delante
	ret nc			;6c4d
L_6C4E:
	ld hl,0cca6h		;6c4e   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	ld a,(0ccadh)		;6c51   ; 0xCCAD a donde mira (1 der, 2 izq)
	or (hl)			;6c54   ; mantiene a donde mira
	ld (hl),a			;6c55
	ret			;6c56
dibuja_protagonista:		; Copia sus 4 patrones de la linea 0x280 + postura (+0x20 mirando a la izquierda; VRAM 0x14000) a la linea 0xF0 (los patrones 0-3, 0x7800) y pone sus sprites
	ld a,(0cd17h)		;6c57   ; parpadea si tiene cuadros sin golpes (y no se pidio verle, 0xCD17)
	or a			;6c5a
	jr nz,L_6C63		;6c5b
	ld a,(0ccbdh)		;6c5d   ; parpadea: un cuadro de cada dos no se ve
	and 001h		;6c60   ; cuadros impares: no se dibuja
	ret nz			;6c62
L_6C63:
	ld hl,00001h		;6c63   ; una linea entera
	ld (0cc84h),hl		;6c66   ; 0xCC84 tamano de la orden del VDP
	ld a,(0ccb8h)		;6c69   ; 0xCCB8 postura
	ld l,a			;6c6c   ; la postura
	cp 0ffh		;6c6d   ; 0xFF: sin dibujo
	ret z			;6c6f
	ld a,(0ccadh)		;6c70   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;6c73   ; mirando a la derecha?
	jr z,L_6C7B		;6c75
	ld a,l			;6c77   ; a la izquierda, 0x20 lineas mas alla
	add a,020h		;6c78
	ld l,a			;6c7a
L_6C7B:
	ld h,000h		;6c7b   ; HL = 0x280 + postura: la linea de la VRAM con sus patrones
	ld de,00280h		;6c7d
	add hl,de			;6c80
	ld de,000f0h		;6c81   ; a la linea 0xF0 (los patrones 0-3)
	ld b,001h		;6c84
	call mueve_lineas_ymmm		;6c86   ; YMMM: 128 bytes, los 4 patrones
	call dibuja_arma		;6c89   ; dibuja_arma: El arma
	ld de,(0cca1h)		;6c8c   ; sus atributos desde 0xCD88
	ld hl,0cd88h		;6c90   ; sus atributos (sprites 2 y 3)
	ld a,(0ccb8h)		;6c93   ; 0xCCB8 postura
	cp 007h		;6c96   ; tumbado (7): los dos sprites en horizontal
	jr z,L_6CA7		;6c98   ; tumbado aparte
	ld c,000h		;6c9a   ; dos sprites (color y contorno) arriba
	call dos_sprites		;6c9c   ; dos_sprites: Dos atributos seguidos
	ld a,e			;6c9f   ; y dos abajo, 16 mas abajo
	add a,010h		;6ca0
	ld e,a			;6ca2
	call dos_sprites		;6ca3   ; dos_sprites: Dos atributos seguidos
	ret			;6ca6
L_6CA7:
	ld a,(0ccadh)		;6ca7   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;6caa   ; tumbado: los dos en horizontal
	jr nz,L_6CBB		;6cac
	ld c,000h		;6cae   ; mirando a la derecha: el primero y 16 a la derecha el segundo
	call dos_sprites		;6cb0   ; dos_sprites: Dos atributos seguidos
	ld a,d			;6cb3
	add a,010h		;6cb4
	ld d,a			;6cb6
	call dos_sprites		;6cb7   ; dos_sprites: Dos atributos seguidos
	ret			;6cba
L_6CBB:
	ld c,008h		;6cbb   ; mirando a la izquierda: el patron 8 delante
	call dos_sprites		;6cbd   ; dos_sprites: Dos atributos seguidos
	ld a,d			;6cc0
	add a,010h		;6cc1
	ld d,a			;6cc3
	ld c,000h		;6cc4   ; y el 0 detras
	call dos_sprites		;6cc6   ; dos_sprites: Dos atributos seguidos
	ret			;6cc9
dibuja_arma:		; El arma (0xCCF8) en la mano segun la postura (tabla de b0:6D1A / 6D44)
	ld a,(0ccf8h)		;6cca   ; 0xCCF8 arma
	or a			;6ccd   ; sin arma, nada
	ret z			;6cce
	call arma_de_postura		;6ccf   ; arma_de_postura: HL = la entrada
	push hl			;6cd2   ; IX = HL
	pop ix		;6cd3
	ld a,(ix+000h)		;6cd5   ; 0xFF: esta postura no la ensena
	cp 0ffh		;6cd8
	ret z			;6cda
	ld hl,0cd80h		;6cdb   ; 0xCD80 atributos de los sprites
	ld de,(0cca1h)		;6cde   ; 0xCCA1 Y del protagonista
	call mas_desplazamiento		;6ce2   ; mas_desplazamiento: D += +1, E += +2 de IX
	ld c,(ix+000h)		;6ce5   ; su patron
	ld b,001h		;6ce8   ; un sprite
	call L_6D14		;6cea
	ret			;6ced
mas_desplazamiento:		; D += +1, E += +2 de IX
	ld a,(ix+001h)		;6cee   ; D + desplazamiento en X
	add a,d			;6cf1   ; X + dX
	ld d,a			;6cf2
	ld a,(ix+002h)		;6cf3   ; E + desplazamiento en Y
	add a,e			;6cf6   ; Y + dY
	ld e,a			;6cf7
	ret			;6cf8
arma_de_postura:		; HL = la entrada (3 bytes: patron, dX, dY) de la postura en la tabla de su lado
	ld a,(0ccb8h)		;6cf9   ; 0xCCB8 postura
	ld l,a			;6cfc   ; HL = A
	ld h,000h		;6cfd   ; la postura * 3
	ld d,h			;6cff
	ld e,l			;6d00
	add hl,hl			;6d01
	add hl,de			;6d02
	ld de,06d1ah		;6d03   ; la tabla de mirar a la derecha
	ld a,(0ccadh)		;6d06   ; 0xCCAD a donde mira (1 der, 2 izq)
	cp 001h		;6d09   ; 1: derecha
	jr z,L_6D10		;6d0b
	ld de,06d44h		;6d0d   ; la de la izquierda
L_6D10:
	add hl,de			;6d10
	ret			;6d11
dos_sprites:		; Dos atributos seguidos (b1:87B0)
	ld b,002h		;6d12   ; dos sprites
L_6D14:
	call 087b0h		;6d14   ; b1 sprite_uno_mas: Un atributo y el patron siguiente
	djnz L_6D14		;6d17
	ret			;6d19

; ----------------------------------------------------------------------
; DATOS arma_por_postura: El arma de cada postura (patron, dX, dY): mirando a
;   la izquierda (6D1A) y a la derecha (6D44)
;   0x6d1a..0x6d6e  (84 bytes)
DATA_arma_por_postura:
	defb 010h,00ch,002h	; 6d1a
	defb 010h,00ch,006h	; 6d1d
	defb 010h,00dh,000h	; 6d20
	defb 020h,0fah,0fah	; 6d23
	defb 018h,010h,001h	; 6d26
	defb 0ffh,000h,000h	; 6d29
	defb 0ffh,000h,000h	; 6d2c
	defb 0ffh,000h,000h	; 6d2f
	defb 010h,00ch,002h	; 6d32
	defb 010h,008h,005h	; 6d35
	defb 010h,004h,006h	; 6d38
	defb 020h,0fah,0ffh	; 6d3b
	defb 018h,010h,006h	; 6d3e
	defb 0ffh,000h,000h	; 6d41
	defb 028h,0f4h,002h	; 6d44
	defb 028h,0f4h,006h	; 6d47
	defb 028h,0f3h,000h	; 6d4a
	defb 038h,006h,0fah	; 6d4d
	defb 030h,0f0h,001h	; 6d50
	defb 0ffh,000h,000h	; 6d53
	defb 0ffh,000h,000h	; 6d56
	defb 0ffh,000h,000h	; 6d59
	defb 028h,0f4h,002h	; 6d5c
	defb 028h,0f8h,005h	; 6d5f
	defb 028h,0fch,006h	; 6d62
	defb 038h,006h,0ffh	; 6d65
	defb 030h,0f0h,006h	; 6d68
	defb 0ffh,000h,000h	; 6d6b

; ======================================================================
; CODIGO 0x6d6e..0x6df3  (133 bytes)
; ======================================================================


en_el_suelo:		; Estado 0: andar, saltar, agacharse, escaleras
	xor a			;6d6e   ; en el suelo
	ld (0ccb0h),a		;6d6f   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ld a,(0cca9h)		;6d72   ; empujado?
	or a			;6d75   ; empujado hacia arriba: salto
	jp nz,empujado		;6d76   ; empujado: Lanzado hacia arriba
	call agarra_escalera		;6d79   ; empieza un salto?
	jp c,sube_escalera		;6d7c   ; sube_escalera: Estado 2
	ld a,(0ccf9h)		;6d7f   ; 0xCCF9 golpe (1 prepara, 2 golpea)
	or a			;6d82   ; golpeando: quieto
	ret nz			;6d83
	call impulso_al_andar		;6d84   ; impulso_al_andar: 0xCCAF
	ld a,(0cca6h)		;6d87   ; a los lados
	and 003h		;6d8a   ; a los lados?
	ld d,000h		;6d8c   ; sin paso
	jr z,L_6D93		;6d8e
	call paso_lateral		;6d90   ; el paso de la tabla
L_6D93:
	call paso_a_los_lados		;6d93   ; paso_a_los_lados: Mueve la X que quiere
	ld a,(0cd22h)		;6d96   ; sin suelo: cae
	or a			;6d99   ; empujado: no cae
	jr nz,L_6DA2		;6d9a
	call protagonista_en_el_suelo		;6d9c   ; protagonista_en_el_suelo: CF si bajo los pies
	jp nc,empieza_caida		;6d9f   ; empieza_caida: Estado 1 sin impulso
L_6DA2:
	call postura_andando		;6da2   ; postura_andando: Andando
	ret			;6da5
postura_andando:		; Andando: cada 10 cuadros el paso siguiente (posturas 8-...); quieto, la 0
	ld a,(0cca6h)		;6da6   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;6da9   ; a los lados?
	ld a,000h		;6dab   ; quieto: postura 0
	jr z,L_6DC5		;6dad
	ld hl,0ccbah		;6daf   ; cuenta los cuadros del paso
	inc (hl)			;6db2
	ld a,(hl)			;6db3
	cp 00ah		;6db4   ; cada 10
	jr c,L_6DBD		;6db6
	ld (hl),000h		;6db8   ; el paso siguiente
	call paso_siguiente		;6dba   ; paso_siguiente: 0xCCB9 + 1
L_6DBD:
	ld a,(0ccb9h)		;6dbd   ; 0xCCB9 paso de andar
	call ciclo_de_3		;6dc0   ; ciclo_de_3: A & 3, con el 3 convertido en 1
	add a,008h		;6dc3   ; posturas 8-10
L_6DC5:
	ld (0ccb8h),a		;6dc5   ; 0xCCB8 postura
	ret			;6dc8
paso_siguiente:		; 0xCCB9 + 1
	ld hl,0ccb9h		;6dc9   ; 0xCCB9 paso de andar
	inc (hl)			;6dcc   ; uno mas
	ld a,(hl)			;6dcd
	ret			;6dce
paso_lateral:		; D = el siguiente desplazamiento de la tabla de 0xCCB6 (0xFF vuelve a empezar)
	ld hl,(0ccb6h)		;6dcf   ; el desplazamiento
	ld d,(hl)			;6dd2
	inc hl			;6dd3
	ld a,(hl)			;6dd4   ; 0xFF: vuelve a empezar
	cp 0ffh		;6dd5
	call z,tabla_de_pasos		;6dd7   ; tabla_de_pasos: La tabla de pasos
	ld (0ccb6h),hl		;6dda   ; guarda el puntero
	ret			;6ddd
tabla_de_pasos:		; La tabla de pasos: en el aire (6DF3), tocado (6DFA) o normal (6DF6)
	ld hl,06df3h		;6dde   ; en el aire
	ld a,(0ccb0h)		;6de1   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	cp 001h		;6de4
	ret z			;6de6
	ld hl,06dfah		;6de7   ; tocado por pinchos: mas lento
	ld a,(0cd15h)		;6dea
	or a			;6ded
	ret nz			;6dee
	ld hl,06df6h		;6def   ; normal
	ret			;6df2

; ----------------------------------------------------------------------
; DATOS pasos: Las tablas de desplazamientos a los lados (acaban en 0xFF)
;   0x6df3..0x6dfe  (11 bytes)
DATA_pasos:
	defb 001h,002h,0ffh,001h,001h,002h,0ffh,000h,000h,001h,0ffh	; 6df3  ...........

; ======================================================================
; CODIGO 0x6dfe..0x6ebf  (193 bytes)
; ======================================================================


paso_a_los_lados:		; Mueve la X que quiere (0xCCA3/4) D puntos hacia donde mira; en el borde marca el cambio de pantalla (0xCCEE); con pared, no se mueve
	ld hl,(0cca3h)		;6dfe   ; 0xCCA3 Y que quiere tomar
	ld a,(0ccadh)		;6e01   ; 0xCCAD a donde mira (1 der, 2 izq)
	and 003h		;6e04   ; a donde mira
	jr z,L_6E27		;6e06   ; a ninguno: no se mueve
	cp 002h		;6e08   ; 2: izquierda
	jr nz,L_6E17		;6e0a   ; 1: derecha
	ld a,h			;6e0c   ; izquierda: en el borde (X < 2) cambia de pantalla
	ld h,000h		;6e0d
	cp 002h		;6e0f
	jr c,L_6E22		;6e11
	sub d			;6e13   ; X - paso
	ld h,a			;6e14
	jr L_6E27		;6e15
L_6E17:
	ld a,h			;6e17   ; 1: derecha
	ld h,0f0h		;6e18   ; derecha: en el borde (X >= 0xEE) cambia de pantalla
	cp 0eeh		;6e1a
	jr nc,L_6E22		;6e1c
	add a,d			;6e1e   ; X + paso
	ld h,a			;6e1f
	jr L_6E27		;6e20
L_6E22:
	ld a,001h		;6e22   ; cambio de pantalla
	ld (0cceeh),a		;6e24   ; 0xCCEE cambio de pantalla
L_6E27:
	ld (0cca3h),hl		;6e27   ; 0xCCA3 Y que quiere tomar
	call protagonista_choca_lado		;6e2a   ; pared?
	jr nc,L_6E35		;6e2d   ; pared: se queda en la X de antes
	ld a,(0cca2h)		;6e2f   ; 0xCCA2 X del protagonista
	ld (0cca4h),a		;6e32   ; 0xCCA4 X que quiere tomar
L_6E35:
	ret			;6e35
impulso_al_andar:		; 0xCCAF: 0x0D si sigue en el mismo sentido, 0 si cambia
	ld a,(0ccadh)		;6e36   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld c,a			;6e39   ; a donde mira
	ld a,(0cca6h)		;6e3a   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;6e3d   ; a los lados?
	jr z,L_6E4B		;6e3f
	cp c			;6e41   ; el mismo sentido: impulso maximo
	jr nz,L_6E48		;6e42
	ld a,00dh		;6e44
	jr L_6E4C		;6e46
L_6E48:
	ld (0ccadh),a		;6e48   ; 0xCCAD a donde mira (1 der, 2 izq)
L_6E4B:
	xor a			;6e4b   ; quieto: sin impulso
L_6E4C:
	ld (0ccafh),a		;6e4c   ; 0xCCAF impulso
	ret			;6e4f
impulso_en_el_aire:		; En el aire: mismo sentido sube el impulso (hasta 0x0D); el contrario lo frena de 2 en 2 y al acabar se da la vuelta
	ld a,(0ccadh)		;6e50   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld c,a			;6e53   ; a donde mira
	ld hl,0ccafh		;6e54   ; 0xCCAF impulso
	ld a,(0cca6h)		;6e57   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;6e5a   ; a los lados?
	jr z,L_6E7D		;6e5c
	cp c			;6e5e   ; el mismo sentido: el impulso sube
	jr nz,L_6E69		;6e5f
	inc (hl)			;6e61
	ld a,(hl)			;6e62
	cp 00dh		;6e63   ; hasta 0x0D
	ret c			;6e65
	ld (hl),00dh		;6e66
	ret			;6e68
L_6E69:
	ld c,a			;6e69   ; sentido contrario
	xor a			;6e6a   ; frenando, sin 0xCD68
	ld (0cd68h),a		;6e6b
	ld a,(hl)			;6e6e   ; frena 2
	cp 002h		;6e6f   ; aun con impulso?
	jr c,L_6E76		;6e71
	dec (hl)			;6e73
	dec (hl)			;6e74
	ret			;6e75
L_6E76:
	ld (hl),000h		;6e76   ; frenado: se da la vuelta
	ld a,c			;6e78   ; da la vuelta
	ld (0ccadh),a		;6e79   ; 0xCCAD a donde mira (1 der, 2 izq)
	ret			;6e7c
L_6E7D:
	ld hl,0ccafh		;6e7d   ; 0xCCAF impulso
	dec (hl)			;6e80   ; sin tocar: el impulso baja
	ret p			;6e81
	ld (hl),000h		;6e82
	ret			;6e84
empujado:		; Lanzado hacia arriba (tocado): salto corto
	call empieza_salto		;6e85   ; empieza_salto: Estado 1
	jp salto		;6e88   ; salto: Un cuadro de salto
empieza_salto:		; Estado 1 (salto); altura 0x0C si viene de un muelle (0xCCB5), 9 con las botas (0xCD78), 5 sin ellas
	ld a,(0ccb5h)		;6e8b   ; 0xCCB5 muelle
	or a			;6e8e   ; de un muelle: 0x0C
	ld a,00ch		;6e8f
	jr nz,L_6E9D		;6e91
	ld a,(0cd78h)		;6e93   ; 0xCD78 botas
	or a			;6e96   ; con botas: 9
	ld a,005h		;6e97   ; sin botas: 5
	jr z,L_6E9D		;6e99
	ld a,009h		;6e9b
L_6E9D:
	ld (0ccb4h),a		;6e9d   ; 0xCCB4 subida que queda
	xor a			;6ea0   ; subiendo
	ld (0ccb1h),a		;6ea1
	ld a,001h		;6ea4   ; en el aire
	ld (0ccb0h),a		;6ea6   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ret			;6ea9
empieza_caida:		; Estado 1 sin impulso: cae por la tabla de b0:6EC6
	ld hl,06ec6h		;6eaa   ; los pasos de la caida
	ld (0ccb2h),hl		;6ead   ; 0xCCB2 paso del salto
	ld a,001h		;6eb0   ; cayendo
	ld (0ccb1h),a		;6eb2
	ld (0ccb0h),a		;6eb5   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	xor a			;6eb8   ; sin subida
	ld (0ccb4h),a		;6eb9   ; 0xCCB4 subida que queda
	jp salto		;6ebc   ; salto: Un cuadro de salto

; ----------------------------------------------------------------------
; DATOS tablas_salto: Los pasos en Y del salto (subida 6EC1, caida 6EC6) y el
;   impulso a los lados (6ED1)
;   0x6ebf..0x6ee0  (33 bytes)
DATA_tablas_salto:
	defb 0ffh,004h,003h,003h,002h,002h,001h,001h,001h,001h,000h,001h,000h,000h,001h,000h	; 6ebf  ................
	defb 000h,0ffh,000h,001h,000h,001h,001h,001h,001h,001h,001h,002h,001h,001h,002h,001h	; 6ecf  ................
	defb 001h	; 6edf

; ======================================================================
; CODIGO 0x6ee0..0x718c  (684 bytes)
; ======================================================================


en_el_aire:		; Estado 1: se agarra a una escalera, o sigue el salto
	call agarra_escalera		;6ee0   ; agarra_escalera: CF si esta en una columna justa
	jp c,sube_escalera		;6ee3   ; sube_escalera: Estado 2
salto:		; Un cuadro de salto: postura 2, impulso a los lados y los pasos en Y
	call impulso_en_el_aire		;6ee6   ; impulso_en_el_aire: En el aire
	ld a,002h		;6ee9   ; postura 2: en el aire
	ld (0ccb8h),a		;6eeb   ; 0xCCB8 postura
	call impulso_lateral		;6eee   ; impulso_lateral: D = el desplazamiento a los lados segun el impulso
	call paso_a_los_lados		;6ef1   ; paso_a_los_lados: Mueve la X que quiere
	ld a,(0ccb1h)		;6ef4   ; subiendo o cayendo?
	or a			;6ef7
	jr nz,L_6F28		;6ef8
	call paso_de_salto		;6efa   ; subiendo
	jr c,L_6F17		;6efd   ; se acabo la subida
	ld hl,(0cca3h)		;6eff   ; 0xCCA3 Y que quiere tomar
	ld a,l			;6f02   ; Y - el paso
	sub d			;6f03
	ld l,a			;6f04
	jr nc,L_6F0F		;6f05
	ld a,(0cd66h)		;6f07   ; por arriba de la pantalla: si 0xCD66 no deja, se queda en 0
	or a			;6f0a   ; se puede salir por arriba?
	jr z,L_6F0F		;6f0b
	ld l,000h		;6f0d   ; no: se queda en 0
L_6F0F:
	ld (0cca3h),hl		;6f0f   ; 0xCCA3 Y que quiere tomar
	call protagonista_toca_bit6		;6f12   ; techo: empieza a caer
	jr nc,L_6F27		;6f15   ; sin techo: sigue
L_6F17:
	ld hl,(0ccb2h)		;6f17   ; 0xCCB2 paso del salto
	dec hl			;6f1a   ; empieza a caer
	ld (0ccb2h),hl		;6f1b   ; 0xCCB2 paso del salto
	ld a,001h		;6f1e
	ld (0ccb1h),a		;6f20
	xor a			;6f23
	ld (0ccb4h),a		;6f24   ; 0xCCB4 subida que queda
L_6F27:
	ret			;6f27
L_6F28:
	ld hl,(0ccb2h)		;6f28   ; bajando: el paso de la tabla (0xFF repite)
	ld a,(hl)			;6f2b   ; el paso de bajada
	cp 0ffh		;6f2c   ; 0xFF: repite el de antes
	jr nz,L_6F32		;6f2e
	inc hl			;6f30
	ld a,(hl)			;6f31
L_6F32:
	dec hl			;6f32
	ld (0ccb2h),hl		;6f33   ; 0xCCB2 paso del salto
	ld hl,(0cca3h)		;6f36   ; 0xCCA3 Y que quiere tomar
	add a,l			;6f39   ; Y + el paso
	cp 090h		;6f3a   ; por abajo de la zona de juego
	jr nc,L_6F44		;6f3c
	ld l,070h		;6f3e   ; se queda en 0x70 (abajo del todo)
	cp 070h		;6f40
	jr nc,L_6F47		;6f42
L_6F44:
	ld l,a			;6f44   ; la Y nueva
	jr L_6F5B		;6f45
L_6F47:
	ld a,(0cd0eh)		;6f47   ; 0xCD0E: caer por abajo le hace dano (0xE2)
	or a			;6f4a   ; caer por abajo hace dano?
	jr z,L_6F56		;6f4b
	ld (0cca3h),hl		;6f4d   ; 0xCCA3 Y que quiere tomar
	ld a,0e2h		;6f50   ; el golpe 0xE2
	ld (0ccbbh),a		;6f52   ; 0xCCBB golpe o cura pendiente
	ret			;6f55
L_6F56:
	ld a,001h		;6f56   ; si no, cambia de pantalla
	ld (0cceeh),a		;6f58   ; 0xCCEE cambio de pantalla
L_6F5B:
	ld (0cca3h),hl		;6f5b   ; 0xCCA3 Y que quiere tomar
	call protagonista_en_el_suelo		;6f5e   ; aterriza?
	jr nc,L_6F89		;6f61   ; sin suelo: sigue cayendo
	ld a,(0cca3h)		;6f63   ; 0xCCA3 Y que quiere tomar
	and 0f0h		;6f66   ; en el suelo: alineado a 16
	ld (0cca3h),a		;6f68   ; 0xCCA3 Y que quiere tomar
	xor a			;6f6b   ; estado: suelo
	ld (0ccb0h),a		;6f6c   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ld (0ccb5h),a		;6f6f   ; 0xCCB5 muelle
	ld a,00ah		;6f72   ; el efecto 0x0A
	call efecto_si_otro		;6f74   ; efecto_si_otro: Efecto A salvo que sea el mismo que suena
	ld a,(0cca6h)		;6f77   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 004h		;6f7a   ; agachado al caer?
	jr z,L_6F86		;6f7c
	ld a,(0ccach)		;6f7e   ; 0xCCAC accion mantenida
	or a			;6f81
	jr z,L_6F86		;6f82
	jr L_6F89		;6f84   ; sin efecto del arma
L_6F86:
	call 0832ch		;6f86   ; b1:832C al aterrizar
L_6F89:
	ret			;6f89
impulso_lateral:		; D = el desplazamiento a los lados segun el impulso (tabla de b0:6ED1); con el maximo, el de andar
	ld a,(0ccafh)		;6f8a   ; 0xCCAF impulso
	cp 00dh		;6f8d   ; impulso maximo?
	jr nc,L_6F9A		;6f8f
	ld l,a			;6f91   ; HL = A
	ld h,000h		;6f92   ; el desplazamiento de este impulso
	ld de,06ed1h		;6f94
	add hl,de			;6f97
	ld d,(hl)			;6f98
	ret			;6f99
L_6F9A:
	call paso_lateral		;6f9a   ; paso_lateral: D = el siguiente desplazamiento de la tabla de 0xCCB6
	ret			;6f9d
paso_de_salto:		; D = el siguiente paso de subida; CF al acabar. Mantener el salto (0xCCAA) o el muelle alargan la subida
	ld a,(0ccb4h)		;6f9e   ; 0xCCB4 subida que queda
	or a			;6fa1   ; con subida extra?
	jr z,L_6FC4		;6fa2
	ld hl,06ec1h		;6fa4   ; la tabla de la subida
	ld (0ccb2h),hl		;6fa7   ; 0xCCB2 paso del salto
	ld a,(0ccb5h)		;6faa   ; 0xCCB5 muelle
	or a			;6fad   ; de un muelle: sigue
	jr nz,L_6FBC		;6fae
	ld a,(0ccaah)		;6fb0   ; 0xCCAA salto mantenido
	or a			;6fb3   ; mantiene el salto: sigue
	jr nz,L_6FBC		;6fb4
	xor a			;6fb6   ; suelta: se acaba la subida extra
	ld (0ccb4h),a		;6fb7   ; 0xCCB4 subida que queda
	jr L_6FC4		;6fba
L_6FBC:
	ld hl,0ccb4h		;6fbc   ; 0xCCB4 subida que queda
	dec (hl)			;6fbf   ; un paso de 4 hacia arriba
	ld d,004h		;6fc0
	or a			;6fc2
	ret			;6fc3
L_6FC4:
	ld hl,(0ccb2h)		;6fc4   ; 0xCCB2 paso del salto
	ld a,(hl)			;6fc7   ; el siguiente paso
	cp 0ffh		;6fc8   ; 0xFF: se acabo
	scf			;6fca
	ret z			;6fcb
	ld d,a			;6fcc   ; D = el paso
	inc hl			;6fcd
	ld (0ccb2h),hl		;6fce   ; 0xCCB2 paso del salto
	or a			;6fd1
	ret			;6fd2
agarra_escalera:		; CF si esta en una columna justa (X & 0x0E = 0), pulsa arriba o abajo y hay escalera (bit 4)
	ld a,(0cca4h)		;6fd3   ; 0xCCA4 X que quiere tomar
	and 00eh		;6fd6   ; la X en una columna justa?
	jr nz,L_6FED		;6fd8
	ld a,(0cca6h)		;6fda   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 00ch		;6fdd   ; arriba o abajo?
	jr z,L_6FED		;6fdf
	cp 008h		;6fe1   ; arriba: la escalera a su altura
	jr z,L_6FE9		;6fe3
	call bajo_los_pies_bit4		;6fe5   ; bajo_los_pies_bit4: CF si bajo los pies hay una casilla con el bit 4
	ret			;6fe8
L_6FE9:
	call en_casilla_bit4		;6fe9   ; en_casilla_bit4: CF si en Y + 4 hay una casilla con el bit 4
	ret			;6fec
L_6FED:
	or a			;6fed   ; no
	ret			;6fee
sube_escalera:		; Estado 2 (escalera)
	ld a,002h		;6fef   ; estado 2: escalera
	ld (0ccb0h),a		;6ff1   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	xor a			;6ff4   ; sin impulso
	ld (0ccafh),a		;6ff5   ; 0xCCAF impulso
	ld a,(0ccadh)		;6ff8   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld (0ccaeh),a		;6ffb   ; guarda a donde miraba
	jp en_la_escalera		;6ffe   ; en_la_escalera: Estado 2
en_la_escalera:		; Estado 2: sube, baja o se suelta a un lado saltando
	ld a,(0cca6h)		;7001   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;7004   ; a los lados?
	jr z,L_700D		;7006
	call sale_de_escalera		;7008   ; a un lado: puede salir?
	jr nc,suelta_escalera		;700b   ; sale saltando
L_700D:
	ld a,(0cca6h)		;700d   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 00ch		;7010   ; arriba o abajo?
	ld d,000h		;7012   ; quieto: sin paso
	jr z,L_7018		;7014
	ld d,001h		;7016   ; un paso
L_7018:
	call sube_o_baja_y		;7018   ; sube_o_baja_y: Mueve la Y D puntos arriba
	call choca_en_escalera		;701b   ; choca_en_escalera: Si choca arriba
	call columna_bit4		;701e   ; sigue habiendo escalera?
	jr nc,L_7037		;7021   ; sin escalera: se baja
	ld a,(0ccb9h)		;7023   ; la postura 5 alternando el lado cada 8 pasos
	and 008h		;7026   ; cada 8 pasos cambia la mano
	ld a,001h		;7028
	jr z,L_702E		;702a
	ld a,002h		;702c
L_702E:
	ld (0ccadh),a		;702e   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld a,005h		;7031   ; postura 5: en la escalera
	ld (0ccb8h),a		;7033   ; 0xCCB8 postura
	ret			;7036
L_7037:
	xor a			;7037   ; se acaba la escalera: al suelo
	ld (0ccb0h),a		;7038   ; 0xCCB0 estado (0 suelo, 1 aire, 2 escalera, FF muerte)
	ld (0ccb8h),a		;703b   ; 0xCCB8 postura
	ld a,(0ccaeh)		;703e   ; vuelve a mirar como antes
	ld (0ccadh),a		;7041   ; 0xCCAD a donde mira (1 der, 2 izq)
	ret			;7044
suelta_escalera:		; Sale de la escalera saltando hacia el lado pulsado
	ld a,(0cca6h)		;7045   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;7048   ; hacia el lado pulsado
	ld (0ccadh),a		;704a   ; 0xCCAD a donde mira (1 der, 2 izq)
	ld a,00dh		;704d   ; con el impulso maximo
	ld (0ccafh),a		;704f   ; 0xCCAF impulso
	jp empieza_caida		;7052   ; empieza_caida: Estado 1 sin impulso
sale_de_escalera:		; CF si no puede: pulsa arriba/abajo, o al lado hay pared
	ld a,(0cca6h)		;7055   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 00ch		;7058   ; arriba o abajo pulsados: sigue en la escalera
	scf			;705a
	ret nz			;705b
	ld a,(0cca6h)		;705c   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 003h		;705f   ; a un lado: hay pared?
	call choca_al_lado		;7061   ; choca_al_lado: CF si se sale
	ret			;7064
sube_o_baja_y:		; Mueve la Y D puntos arriba (bit 3) o abajo (bit 2); en el borde marca el cambio de pantalla
	ld hl,(0cca3h)		;7065   ; 0xCCA3 Y que quiere tomar
	ld a,(0cca6h)		;7068   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 00ch		;706b   ; arriba o abajo?
	jr z,L_7091		;706d
	cp 004h		;706f   ; abajo
	jr z,L_707E		;7071
	ld a,l			;7073   ; arriba: en el borde (Y < 2) cambia de pantalla
	ld l,000h		;7074
	cp 002h		;7076
	jr c,L_7089		;7078
	sub d			;707a   ; Y - paso
	ld l,a			;707b
	jr L_708E		;707c
L_707E:
	ld a,l			;707e   ; abajo
	ld l,070h		;707f
	cp 06eh		;7081   ; en el borde de abajo cambia de pantalla
	jr nc,L_7089		;7083
	add a,d			;7085   ; Y + paso
	ld l,a			;7086
	jr L_708E		;7087
L_7089:
	ld a,001h		;7089   ; cambio de pantalla
	ld (0cceeh),a		;708b   ; 0xCCEE cambio de pantalla
L_708E:
	ld (0cca3h),hl		;708e   ; 0xCCA3 Y que quiere tomar
L_7091:
	ret			;7091
choca_en_escalera:		; Si choca arriba (b0:689D) o abajo (b0:6933) no se mueve; si no, un paso
	ld a,(0cca6h)		;7092   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	and 00ch		;7095   ; arriba o abajo?
	jr z,L_70AC		;7097
	cp 004h		;7099   ; abajo
	jr z,L_70A4		;709b
	call protagonista_toca_bit6		;709d   ; protagonista_toca_bit6: CF si en la fila Y + 4 alguna casilla tiene el bit 6
	jr c,L_70AD		;70a0   ; techo
	jr L_70A9		;70a2
L_70A4:
	call bajo_los_pies_60		;70a4   ; bajo_los_pies_60: CF si bajo los pies hay una casilla con los bits 5 o 6
	jr c,L_70AD		;70a7   ; suelo
L_70A9:
	call paso_siguiente		;70a9   ; paso_siguiente: 0xCCB9 + 1
L_70AC:
	ret			;70ac
L_70AD:
	ld a,(0cca1h)		;70ad   ; 0xCCA1 Y del protagonista
	ld (0cca3h),a		;70b0   ; 0xCCA3 Y que quiere tomar
	ret			;70b3

; ----------------------------------------------------------------------
; ===== Las bombas: el objeto de 0xD1E8 =====
; ----------------------------------------------------------------------
lanza_bomba:		; Con arriba solo y el boton de hablar (0xCCAB), si hay bombas (0xCD76) y no esta en la escalera: lanza una
	ld a,(0d1e8h)		;70b4   ; ya hay una bomba?
	bit 6,a		;70b7   ; en marcha?
	ret nz			;70b9
	ld a,(0cca6h)		;70ba   ; arriba solo
	and 00bh		;70bd   ; sin lados ni abajo, con arriba
	cp 008h		;70bf
	ret nz			;70c1
	ld a,(0ccabh)		;70c2   ; con la accion
	or a			;70c5   ; accion
	ret z			;70c6
	ld a,(0cd76h)		;70c7   ; quedan bombas?
	or a			;70ca
	ret z			;70cb
	ld a,(0ccb8h)		;70cc   ; no en la escalera (5, 6) ni tumbado (7)
	cp 005h		;70cf   ; escalera
	ret z			;70d1
	cp 006h		;70d2   ; escalera
	ret z			;70d4
	cp 007h		;70d5   ; tumbado
	ret z			;70d7
	ld a,041h		;70d8   ; activa y con su recorrido (b0:718C)
	ld (0d1e8h),a		;70da   ; 0xD1E8 bomba
	ld a,004h		;70dd   ; que hace: 4
	ld (0d1ebh),a		;70df   ; 0xD1EB = 4
	ld hl,(0cca1h)		;70e2   ; 0xCCA1 Y del protagonista
	ld a,l			;70e5   ; Y + 12
	add a,00ch		;70e6
	ld l,a			;70e8
	ld (0d1ech),hl		;70e9   ; desde 12 por debajo de su Y
	ld a,(0ccadh)		;70ec   ; hacia donde mira
	and 002h		;70ef   ; 2: izquierda
	ld a,0ffh		;70f1   ; sentido -1
	jr nz,L_70F7		;70f3
	ld a,001h		;70f5   ; sentido 1
L_70F7:
	ld (0d1eeh),a		;70f7   ; su sentido
	ld hl,0718ch		;70fa   ; su recorrido
	ld (0d1f4h),hl		;70fd
	ld hl,0cd76h		;7100   ; una bomba menos
	dec (hl)			;7103   ; una bomba menos
	call pinta_bombas		;7104   ; pinta_bombas: Las bombas
	ld hl,0de6bh		;7107   ; sus colores
	ld de,075e0h		;710a   ; los colores del sprite de la bomba (0x75E0)
	ld b,020h		;710d
	call escribe_vram		;710f   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;7112
	ld a,009h		;7113   ; el efecto 9
	call efecto		;7115   ; efecto: Efecto A en la cuarta pista si esta libre
	ret			;7118
mueve_bomba:		; Un cuadro de la bomba: el recorrido en Y, el sentido en X; al chocar (bit 6) o salir, explota
	ld a,(0d1e8h)		;7119   ; 0xD1E8 bomba
	bit 6,a		;711c   ; en marcha?
	ret z			;711e
	ld hl,(0d1f4h)		;711f   ; el siguiente paso en Y
	ld a,(hl)			;7122
	cp 080h		;7123   ; 0x80: repite el de antes
	jr nz,L_7128		;7125
	dec hl			;7127
L_7128:
	ld c,(hl)			;7128   ; el paso en Y del recorrido
	inc hl			;7129
	ld (0d1f4h),hl		;712a   ; guarda el puntero
	ld hl,(0d1ech)		;712d   ; la Y nueva
	ld a,l			;7130   ; Y + paso
	add a,c			;7131
	ld l,a			;7132
	cp 080h		;7133   ; por debajo de 0x80: se acaba
	jr nc,explota_bomba		;7135
	ld a,(0d1eeh)		;7137   ; la X con el sentido
	add a,h			;713a   ; X + sentido
	ld h,a			;713b
	cp 0f1h		;713c   ; por la derecha: se acaba
	jr nc,explota_bomba		;713e
	ld (0d1ech),hl		;7140   ; la posicion nueva
	ld hl,0d1e8h		;7143   ; el primer cuadro (bit 0) no mira el choque
	ld a,(hl)			;7146   ; el bit 0: el primer cuadro
	res 0,(hl)		;7147
	bit 0,a		;7149   ; el primer cuadro sin choque
	jr nz,L_7155		;714b
	ld hl,(0d1ech)		;714d   ; el primer cuadro no choca
	call casilla_bit6		;7150   ; casilla_bit6: CF si la casilla del centro de
	jr c,explota_bomba		;7153   ; choca: explota
L_7155:
	ld de,(0d1ech)		;7155   ; la caja de la bomba
	ld a,d			;7159
	add a,002h		;715a   ; desde 2
	ld h,a			;715c
	ld a,e			;715d
	add a,002h		;715e
	ld l,a			;7160
	ld (0d1e9h),hl		;7161   ; la esquina de arriba de la caja
	ld a,d			;7164   ; hasta 14
	add a,00eh		;7165
	ld h,a			;7167
	ld a,e			;7168
	add a,00eh		;7169
	ld l,a			;716b
	ld (0d1f6h),hl		;716c   ; la de abajo
	ld hl,(0d1ech)		;716f   ; sus dos sprites (patrones 0x78 y 0x7C)
	dec l			;7172   ; una linea mas arriba
	ld (0cdf8h),hl		;7173   ; los dos sprites en la misma posicion
	ld (0cdfch),hl		;7176
	ld a,078h		;7179   ; sus dos patrones
	ld (0cdfah),a		;717b   ; patron 0x78
	ld a,07ch		;717e   ; y 0x7C
	ld (0cdfeh),a		;7180
	ret			;7183
explota_bomba:		; Se acaba la bomba (b0:735B)
	xor a			;7184   ; sin bomba
	ld (0d1e8h),a		;7185   ; 0xD1E8 bomba
	call colores_bomba		;7188   ; colores_bomba: Los de la bomba
	ret			;718b

; ----------------------------------------------------------------------
; DATOS recorrido_bomba: Los pasos en Y de la bomba (sube y cae; 0x80 repite)
;   0x718c..0x71ab  (31 bytes)
DATA_recorrido_bomba:
	defb 0fdh,0fdh,0fdh,0feh,0feh,0feh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,001h	; 718c  ................
	defb 000h,001h,000h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,005h,080h	; 719c  ...............

; ======================================================================
; CODIGO 0x71ab..0x729c  (241 bytes)
; ======================================================================


sube_arma:		; El arma un nivel mas (0xCD25, hasta 9)
	ld hl,0cd25h		;71ab   ; 0xCD25 nivel del arma
	ld a,(hl)			;71ae   ; nivel 9: el maximo
	cp 009h		;71af
	ret nc			;71b1
	inc (hl)			;71b2   ; un nivel mas
	jr L_71BC		;71b3
baja_arma:		; El arma un nivel menos
	ld hl,0cd25h		;71b5   ; 0xCD25 nivel del arma
	ld a,(hl)			;71b8   ; nivel 0: el minimo
	or a			;71b9
	ret z			;71ba
	dec (hl)			;71bb   ; un nivel menos
L_71BC:
	call pinta_barra_fuego		;71bc   ; pinta_barra_fuego: La barra FIRE del marcador
	call dibujo_del_arma		;71bf   ; dibujo_del_arma: Los patrones del arma
	ret			;71c2
dibujo_del_arma:		; Los patrones del arma (0xD64B hasta el nivel 4, 0xD6CB desde el 5) a la VRAM 0x7A80
	ld a,(0cd25h)		;71c3   ; 0xCD25 nivel del arma
	cp 005h		;71c6   ; hasta el 4: pequeno; desde el 5: grande
	ld a,001h		;71c8
	jr c,L_71CE		;71ca
	ld a,002h		;71cc
L_71CE:
	ld (0cd2ah),a		;71ce   ; el tamano de los disparos
	ld hl,0d64bh		;71d1   ; los patrones pequenos
	cp 001h		;71d4
	jr z,L_71DB		;71d6
	ld hl,0d6cbh		;71d8   ; los grandes
L_71DB:
	ld de,07a80h		;71db   ; al patron 0x54 (0x7A80): 4 patrones
	ld bc,00080h		;71de
	call escribe_vram_bc		;71e1   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;71e4
	ret			;71e5

; ----------------------------------------------------------------------
; ===== Los disparos de magia: hasta 6 en 0xD1F8 (16 bytes cada uno) =====
; ----------------------------------------------------------------------
coge_magia:		; Coge la magia C: si es otra, empieza en el nivel 0; sube un nivel (hasta 4) y rehace los disparos
	call nivel_de_magia		;71e6   ; nivel_de_magia: La magia de 0xCD23 y su nivel
	call prepara_disparos		;71e9   ; prepara_disparos: Los recorridos de la magia y nivel, cuantos salen a la vez
	ret			;71ec
nivel_de_magia:		; La magia de 0xCD23 y su nivel (0xCD24, 0-4)
	ld a,(0cd23h)		;71ed   ; 0xCD23 magia
	cp c			;71f0   ; la misma magia?
	jr z,L_71FB		;71f1
	ld a,c			;71f3   ; otra: la nueva
	ld (0cd23h),a		;71f4   ; 0xCD23 magia
	xor a			;71f7   ; desde el nivel 0
	ld (0cd24h),a		;71f8   ; 0xCD24 nivel de magia
L_71FB:
	ld a,(0cd24h)		;71fb   ; 0xCD24 nivel de magia
	cp 004h		;71fe   ; nivel 4: el maximo
	ret nc			;7200
	inc a			;7201   ; un nivel mas
	ld (0cd24h),a		;7202   ; 0xCD24 nivel de magia
	ret			;7205
magia_inicial:		; Sin magia, arma a 0, 0xCD28 = 0, 0xCD29 = 2 y dibujos pequenos
	ld a,000h		;7206   ; sin magia
	ld (0cd23h),a		;7208   ; 0xCD23 magia
	ld a,000h		;720b   ; nivel 0
	ld (0cd24h),a		;720d   ; 0xCD24 nivel de magia
	ld a,000h		;7210   ; arma 0
	ld (0cd25h),a		;7212   ; 0xCD25 nivel del arma
	ld a,000h		;7215   ; 0xCD28 = 0
	ld (0cd28h),a		;7217
	ld a,002h		;721a   ; 0xCD29 = 2
	ld (0cd29h),a		;721c
	ld a,001h		;721f   ; disparos pequenos
	ld (0cd2ah),a		;7221
	call prepara_disparos		;7224   ; prepara_disparos: Los recorridos de la magia y nivel, cuantos salen a la vez
	call dibujo_del_arma		;7227   ; dibujo_del_arma: Los patrones del arma
	ret			;722a
prepara_disparos:		; Los recorridos de la magia y nivel, cuantos salen a la vez (0xCD26) y cuantos caben (0xCD27, hasta 6)
	call recorridos_magia		;722b   ; recorridos_magia: HL = los 4 recorridos de la magia y nivel en b0
	call copia_recorridos		;722e   ; copia_recorridos: Los 4 recorridos
	ld (0cd26h),a		;7231   ; cuantos salen a la vez
	call disparos_totales		;7234   ; disparos_totales: A = disparos por tanda *
	cp 007h		;7237   ; caben 6 como mucho
	jr c,L_723D		;7239
	ld a,006h		;723b
L_723D:
	ld (0cd27h),a		;723d   ; cuantos caben
	call sprites_de_disparos		;7240   ; sprites_de_disparos: Apaga la bomba y los 6 disparos y les da sus atributos
	ret			;7243
disparos_totales:		; A = disparos por tanda * (0xCD29 + 1)
	ld a,(0cd29h)		;7244   ; cuantas tandas: 0xCD29 + 1
	ld b,a			;7247   ; B = tandas + 1
	inc b			;7248
	ld a,(0cd26h)		;7249
	ld c,a			;724c
	xor a			;724d   ; A = B * C
L_724E:
	dec b			;724e   ; por los disparos de cada tanda
	ret z			;724f
	add a,c			;7250
	jr L_724E		;7251
recorridos_magia:		; HL = los 4 recorridos de la magia y nivel en b0:72A0 (4 x 4 por magia); sin magia, b0:729C
	ld hl,0729ch		;7253   ; sin magia
	ld a,(0cd23h)		;7256   ; 0xCD23 magia
	or a			;7259   ; sin magia: la tabla vacia
	ret z			;725a
	dec a			;725b   ; (magia - 1) * 4
	add a,a			;725c   ; * 4
	add a,a			;725d   ; * 4
	ld e,a			;725e
	ld a,(0cd24h)		;725f   ; + nivel - 1
	or a			;7262   ; sin nivel: la tabla vacia
	ret z			;7263
	dec a			;7264
	add a,e			;7265
	ld l,a			;7266   ; * 4 bytes
	ld h,000h		;7267
	add hl,hl			;7269   ; * 4
	add hl,hl			;726a
	ld de,072a0h		;726b   ; la tabla de las magias
	add hl,de			;726e
	ret			;726f
copia_recorridos:		; Los 4 recorridos (numeros de la tabla de b0:72D0) a 0xCD2B; C = cuantos hay
	ld iy,0cd2bh		;7270   ; los 4 recorridos a 0xCD2B
	ld b,004h		;7274
	ld c,000h		;7276
L_7278:
	push hl			;7278
	ld de,00000h		;7279
	ld a,(hl)			;727c   ; el numero del recorrido (0 = no hay)
	or a			;727d
	jr z,L_728C		;727e
	ld l,a			;7280   ; HL = A
	ld h,000h		;7281
	add hl,hl			;7283
	ld de,072d0h		;7284   ; su direccion en la tabla de b0:72D0
	add hl,de			;7287
	ld e,(hl)			;7288   ; DE = la palabra de (HL)
	inc hl			;7289
	ld d,(hl)			;728a
	inc c			;728b   ; uno mas
L_728C:
	ld (iy+000h),e		;728c   ; el recorrido (0 si no hay)
	ld (iy+001h),d		;728f
	pop hl			;7292
	inc iy		;7293
	inc iy		;7295
	inc hl			;7297   ; el siguiente
	djnz L_7278		;7298
	ld a,c			;729a   ; A = cuantos hay
	ret			;729b

; ----------------------------------------------------------------------
; DATOS magias: Sin magia (729C), los recorridos por magia y nivel (72A0) y la
;   tabla de recorridos (72D0)
;   0x729c..0x7351  (181 bytes)
DATA_magias:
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


colores_disparos:		; Los colores de los sprites de los disparos (0x7460) y de la bomba (0x75D0) a 0x0E
	ld de,07460h		;7351   ; los de los disparos (0x7460): 48 bytes
	ld b,030h		;7354   ; 48 bytes
	ld a,00eh		;7356   ; con 0x0E
	call rellena_vram		;7358   ; rellena_vram: Escribe B veces A en la VRAM DE
colores_bomba:		; Los de la bomba
	ld de,L_75D0		;735b   ; los de la bomba (0x75D0): 48 bytes
	ld b,030h		;735e   ; 48 bytes
	ld a,00eh		;7360   ; con 0x0E
	call rellena_vram		;7362   ; rellena_vram: Escribe B veces A en la VRAM DE
	ei			;7365
	ret			;7366
dispara_magia:		; Con arma, magia (0xCD74) y el golpe en su punto (0xCCF9 = 2): una tanda de disparos si caben
	ld a,(0ccf8h)		;7367   ; sin arma no hay magia
	or a			;736a
	ret z			;736b
	ld a,(0cd74h)		;736c   ; 0xCD74 magia (cuenta)
	or a			;736f
	ret z			;7370
	ld a,(0ccf9h)		;7371   ; solo al golpear
	cp 002h		;7374
	ret nz			;7376
	ld a,(0ccfeh)		;7377   ; una tanda por golpe
	or a			;737a
	ret nz			;737b
	ld a,(0cd25h)		;737c   ; ni sin nivel
	or a			;737f
	ret z			;7380
	ld a,(0cd26h)		;7381   ; salen a la vez
	or a			;7384
	ret z			;7385
	ld a,(0cd27h)		;7386   ; caben
	or a			;7389
	ret z			;738a
	call disparos_libres		;738b   ; cuantos libres
	ld a,(0cd26h)		;738e
	inc c			;7391   ; mas libres de los que salen?
	cp c			;7392
	ret nc			;7393
	ld a,(0cd26h)		;7394   ; cuantos salen
	ld b,a			;7397
	ld iy,0cd2bh		;7398   ; sus recorridos
	call salida_del_disparo		;739c   ; salida_del_disparo: HL = de donde sale
L_739F:
	push bc			;739f   ; uno por recorrido
	push bc			;73a0
	push hl			;73a1
	call disparo_libre		;73a2   ; disparo_libre: IX = el primero libre
	pop hl			;73a5
	pop bc			;73a6
	ld a,(ix+000h)		;73a7   ; activo, en marcha, y alterna el sprite (bit 1)
	and 002h		;73aa   ; del sprite: el bit 1
	or 0c0h		;73ac   ; activo y en marcha
	ld (ix+000h),a		;73ae   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ld (ix+003h),001h		;73b1   ; +0x03 lo que hace (0 magia, 1 bomba, 2 punto)
	ld (ix+004h),l		;73b5   ; +0x04 Y
	ld (ix+005h),h		;73b8   ; +0x05 X
	ld (ix+006h),c		;73bb   ; +0x06 sentido / fuerza
	ld a,050h		;73be   ; el patron: 0x50, o 0x58 hacia la izquierda
	bit 7,c		;73c0   ; hacia la izquierda: el patron 0x58
	jr z,L_73C6		;73c2
	add a,008h		;73c4
L_73C6:
	ld (ix+009h),a		;73c6   ; +0x09 patron
	call azar		;73c9   ; su fase al azar
	ld (ix+00ah),a		;73cc   ; +0x0A cuadros
	ld a,(iy+000h)		;73cf   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ld (ix+00ch),a		;73d2   ; +0x0C recorrido (bajo)
	ld a,(iy+001h)		;73d5   ; +0x01 caja: Y
	ld (ix+00dh),a		;73d8   ; +0x0D recorrido (alto)
	inc iy		;73db
	inc iy		;73dd
	call magia_3_3		;73df   ; magia_3_3: Con la magia 3 en el nivel 3 el disparo lleva el bit 2
	pop bc			;73e2
	djnz L_739F		;73e3   ; el siguiente
	ld a,001h		;73e5   ; una magia menos
	ld (0ccfeh),a		;73e7   ; ya ha salido la tanda de este golpe
	ld hl,0cd74h		;73ea   ; 0xCD74 magia (cuenta)
	dec (hl)			;73ed   ; una magia menos
	call pinta_magia		;73ee   ; pinta_magia: La magia
	ret			;73f1
magia_3_3:		; Con la magia 3 en el nivel 3 el disparo lleva el bit 2
	ld a,(0cd23h)		;73f2   ; 0xCD23 magia
	cp 003h		;73f5   ; la magia 3...
	ret nz			;73f7
	ld a,(0cd24h)		;73f8   ; 0xCD24 nivel de magia
	cp 003h		;73fb   ; ... en el nivel 3
	ret nz			;73fd
	set 2,(ix+000h)		;73fe   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ret			;7402
salida_del_disparo:		; HL = de donde sale (la mano: 0xCCFC + 7) y C = el sentido
	ld hl,(0ccfch)		;7403   ; la mano: 7 mas abajo
	ld a,l			;7406   ; Y + 7
	add a,007h		;7407
	ld l,a			;7409
	ld a,(0ccfbh)		;740a   ; a donde mira el golpe
	cp 002h		;740d   ; mirando a la izquierda: sentido -1 y 0x18 antes
	ld c,0ffh		;740f
	ld a,0e8h		;7411
	jr z,L_741B		;7413
	ld c,001h		;7415   ; a la derecha: sentido 1 y 8 despues
	ld a,008h		;7417
	add a,h			;7419
	ld h,a			;741a
L_741B:
	ret			;741b
disparos_libres:		; C = cuantos de los 0xCD27 estan libres
	call tabla_disparos		;741c   ; tabla_disparos: HL = 0xD1F8, DE = 16, B = cuantos caben
	ret z			;741f
	ld c,000h		;7420   ; cuenta los libres
L_7422:
	bit 7,(hl)		;7422   ; activo?
	jr nz,L_7427		;7424
	inc c			;7426   ; libre
L_7427:
	add hl,de			;7427   ; el siguiente
	djnz L_7422		;7428
	ret			;742a
disparo_libre:		; IX = el primero libre
	call tabla_disparos		;742b   ; tabla_disparos: HL = 0xD1F8, DE = 16, B = cuantos caben
	ret z			;742e
L_742F:
	bit 7,(hl)		;742f   ; el primero libre
	jr z,L_7436		;7431
	add hl,de			;7433
	djnz L_742F		;7434
L_7436:
	push hl			;7436   ; IX = HL
	pop ix		;7437
	ret			;7439
tabla_disparos:		; HL = 0xD1F8, DE = 16, B = cuantos caben (Z si ninguno)
	ld hl,0d1f8h		;743a   ; los disparos
	ld de,00010h		;743d
	ld a,(0cd27h)		;7440   ; caben
	or a			;7443
	ld b,a			;7444
	ret			;7445
mueve_disparos:		; Cada cuadro, los disparos activos (alternando su sprite)
	ld ix,0d1f8h		;7446
	ld a,(0cd27h)		;744a   ; cuantos
	or a			;744d
	ret z			;744e
	ld b,a			;744f
L_7450:
	push bc			;7450
	ld a,(ix+000h)		;7451   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	xor 002h		;7454   ; alterna el sprite
	ld (ix+000h),a		;7456   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	bit 7,a		;7459   ; activo?
	call nz,mueve_disparo		;745b   ; mueve_disparo: Un paso del recorrido en Y y 5 * sentido en X
	pop bc			;745e
	ld de,00010h		;745f   ; el siguiente (16 bytes)
	add ix,de		;7462
	djnz L_7450		;7464
	ret			;7466
mueve_disparo:		; Un paso del recorrido en Y y 5 * sentido en X; se apaga al salir o al chocar (bit 6)
	inc (ix+00ah)		;7467   ; +0x0A cuadros
	call paso_de_disparo		;746a   ; paso_de_disparo: El siguiente byte del recorrido
	add a,(ix+004h)		;746d   ; +0x04 Y
	ld (ix+004h),a		;7470   ; +0x04 Y
	ld a,(ix+006h)		;7473   ; +0x06 sentido / fuerza
	add a,a			;7476   ; * 4
	add a,a			;7477   ; X + 5 * sentido
	add a,(ix+006h)		;7478   ; +0x06 sentido / fuerza
	add a,(ix+005h)		;747b   ; +0x05 X
	ld (ix+005h),a		;747e   ; +0x05 X
	cp 0f8h		;7481   ; se sale por la derecha?
	jr nc,L_7491		;7483
	call casilla_bit6_objeto		;7485   ; casilla_bit6_objeto: CF si la casilla del centro de
	jr c,L_7491		;7488
	call caja_disparo		;748a   ; caja_disparo: La caja del disparo
	call sprite_disparo		;748d   ; sprite_disparo: Su atributo
	ret			;7490
L_7491:
	res 7,(ix+000h)		;7491   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	res 6,(ix+000h)		;7495   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ret			;7499
caja_disparo:		; La caja del disparo (+1/+2 a +0E/+0F) segun el tamano
	call tamano_disparo		;749a   ; tamano_disparo: Los bordes de la caja
	ld a,(ix+004h)		;749d   ; +0x04 Y
	add a,l			;74a0   ; caja: Y + L
	ld (ix+001h),a		;74a1   ; +0x01 caja: Y
	ld a,(ix+005h)		;74a4   ; +0x05 X
	add a,h			;74a7   ; X + H
	ld (ix+002h),a		;74a8   ; +0x02 caja: X
	ld a,(ix+004h)		;74ab   ; +0x04 Y
	add a,e			;74ae   ; abajo: Y + E
	ld (ix+00eh),a		;74af   ; +0x0E caja: Y de abajo
	ld a,(ix+005h)		;74b2   ; +0x05 X
	add a,d			;74b5   ; derecha: X + D
	ld (ix+00fh),a		;74b6   ; +0x0F caja: X de la derecha
	ret			;74b9
tamano_disparo:		; Los bordes de la caja: pequeno (nivel 1) o grande
	ld a,(0cd2ah)		;74ba   ; pequenos?
	cp 001h		;74bd
	jr nz,L_74D1		;74bf
	ld hl,00606h		;74c1   ; pequeno: 6..0x0B en Y
	ld de,00b09h		;74c4
	bit 7,(ix+005h)		;74c7   ; +0x05 X
	ret z			;74cb
	ld h,004h		;74cc   ; hacia la izquierda: 4..9 en X
	ld d,009h		;74ce
	ret			;74d0
L_74D1:
	ld hl,00302h		;74d1   ; grande: 2..0x0E en Y y 3..0x0E en X
	ld de,00e0eh		;74d4
	bit 7,(ix+005h)		;74d7   ; +0x05 X
	ret z			;74db
	ld h,001h		;74dc   ; hacia la izquierda: 1..0x0C en X
	ld d,00ch		;74de
	ret			;74e0
paso_de_disparo:		; El siguiente byte del recorrido (+0C/+0D; 0x80 repite, 0x81 salta)
	ld l,(ix+00ch)		;74e1   ; +0x0C recorrido (bajo)
	ld h,(ix+00dh)		;74e4   ; +0x0D recorrido (alto)
	ld a,(hl)			;74e7
	cp 080h		;74e8   ; 0x80: repite el de antes
	jr nz,L_74EE		;74ea
	dec hl			;74ec
	ld a,(hl)			;74ed
L_74EE:
	cp 081h		;74ee   ; 0x81 nn: salta
	jr nz,L_74F8		;74f0
	inc hl			;74f2
	ld e,(hl)			;74f3   ; DE = la palabra de (HL)
	inc hl			;74f4
	ld d,(hl)			;74f5
	ex de,hl			;74f6
	ld a,(hl)			;74f7
L_74F8:
	inc hl			;74f8
	ld (ix+00ch),l		;74f9   ; +0x0C recorrido (bajo)
	ld (ix+00dh),h		;74fc   ; +0x0D recorrido (alto)
	ret			;74ff
sprite_disparo:		; Su atributo: Y - 1, X, patron (+9, +4 cada 4 cuadros)
	ld l,(ix+007h)		;7500   ; +0x07 atributo (bajo)
	ld h,(ix+008h)		;7503   ; +0x08 atributo (alto)
	bit 1,(ix+000h)		;7506   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	jr z,L_7510		;750a   ; con el bit 1 usa el otro sprite (0x5C bytes mas alla)
	ld de,0005ch		;750c
	add hl,de			;750f
L_7510:
	ld a,(ix+004h)		;7510   ; +0x04 Y
	dec a			;7513   ; Y - 1
	ld (hl),a			;7514
	inc hl			;7515
	ld a,(ix+005h)		;7516   ; +0x05 X
	ld (hl),a			;7519   ; X
	inc hl			;751a
	ld a,(ix+00ah)		;751b   ; +0x0A cuadros
	and 004h		;751e   ; patron: +4 cada 4 cuadros
	add a,(ix+009h)		;7520   ; +0x09 patron
	ld (hl),a			;7523
	ret			;7524
pinta_barra_fuego:		; La barra FIRE del marcador: 5 trozos segun el arma (0xCD25: hasta 4 uno, desde 5 el otro)
	ld hl,00810h		;7525   ; 8 x 16
	ld (0cc84h),hl		;7528   ; 0xCC84 tamano de la orden del VDP
	ld hl,090c0h		;752b   ; trozo lleno (0x90, 0xC0)
	ld de,058a9h		;752e   ; en (0xA9, 0x58)
	ld a,(0cd25h)		;7531   ; 0xCD25 nivel del arma
	cp 005h		;7534   ; del 5 en adelante, el otro color
	jr c,L_753C		;7536
	ld h,098h		;7538
	sub 004h		;753a
L_753C:
	or a			;753c   ; nivel 0: vacio
	jr nz,L_7541		;753d
	ld h,0a8h		;753f
L_7541:
	ld c,a			;7541   ; C = trozos llenos
	ld b,005h		;7542   ; 5 trozos
L_7544:
	ld a,b			;7544
	call copia_hmmm		;7545   ; copia_hmmm: HMMM
	dec c			;7548   ; se acaban los llenos
	jr nz,L_754D		;7549
	ld h,0a8h		;754b   ; el resto vacios (0xA8)
L_754D:
	ld a,d			;754d   ; 8 a la derecha
	add a,008h		;754e
	ld d,a			;7550
	djnz L_7544		;7551
	ret			;7553
sprites_de_disparos:		; Apaga la bomba y los 6 disparos y les da sus atributos (0xCD98 en adelante, de 4 en 4)
	push ix		;7554
	xor a			;7556   ; sin golpe ni bomba
	ld (0d1d8h),a		;7557   ; 0xD1D8 caja del golpe
	ld (0d1e8h),a		;755a   ; 0xD1E8 bomba
	ld ix,0d1f8h		;755d   ; los 6 disparos
	ld de,00010h		;7561
	ld a,000h		;7564
	call tres_disparos		;7566   ; tres_disparos: Tres disparos con el estado A y sus atributos
	ld a,002h		;7569
	call tres_disparos		;756b   ; tres_disparos: Tres disparos con el estado A y sus atributos
	pop ix		;756e
	ret			;7570
tres_disparos:		; Tres disparos con el estado A y sus atributos
	ld hl,0cd98h		;7571
	ld b,003h		;7574
L_7576:
	ld (ix+000h),a		;7576   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ld (ix+007h),l		;7579   ; +0x07 atributo (bajo)
	ld (ix+008h),h		;757c   ; +0x08 atributo (alto)
	add ix,de		;757f
	inc hl			;7581
	inc hl			;7582
	inc hl			;7583
	inc hl			;7584
	djnz L_7576		;7585
	ret			;7587
tocado_por_disparos:		; CF si la caja del objeto toca algun disparo o la bomba; en 0xCD13 la fuerza del golpe
	ld a,(ix+01ch)		;7588   ; la caja del objeto
	rrca			;758b
	add a,(ix+003h)		;758c   ; +0x03 lo que hace (0 magia, 1 bomba, 2 punto)
	sub d			;758f
	ld h,a			;7590
	ld a,(ix+01dh)		;7591
	rrca			;7594
	add a,(ix+002h)		;7595   ; +0x02 caja: X
	sub e			;7598
	ld l,a			;7599
	sla d		;759a
	sla e		;759c
	xor a			;759e   ; sin golpe aun
	ld (0cd13h),a		;759f   ; 0xCD13 fuerza del golpe recibido
	ld iy,0d1d8h		;75a2   ; la caja del golpe, la bomba y los disparos
	ld a,(0cd27h)		;75a6
	add a,002h		;75a9
	ld b,a			;75ab
L_75AC:
	push bc			;75ac
	bit 6,(iy+000h)		;75ad   ; activo (bit 6)?
	jr z,L_75D0		;75b1
	ld a,h			;75b3   ; se tocan en X
	cp (iy+00fh)		;75b4   ; +0x0F caja: X de la derecha
	jr nc,L_75D0		;75b7
	add a,d			;75b9
	dec a			;75ba
	cp (iy+002h)		;75bb   ; +0x02 caja: X
	jr c,L_75D0		;75be
	ld a,l			;75c0   ; y en Y
	cp (iy+00eh)		;75c1   ; +0x0E caja: Y de abajo
	jr nc,L_75D0		;75c4
	add a,e			;75c6
	dec a			;75c7
	cp (iy+001h)		;75c8   ; +0x01 caja: Y
	jr c,L_75D0		;75cb
	call golpe_de_disparo		;75cd   ; golpe_de_disparo: Lo que hace el disparo segun lo que el objeto deja
L_75D0:
	ld bc,00010h		;75d0
	add iy,bc		;75d3
	pop bc			;75d5
	djnz L_75AC		;75d6
	ld a,(0cd13h)		;75d8   ; 0xCD13 fuerza del golpe recibido
	or a			;75db
	ret z			;75dc
	scf			;75dd   ; acarreo: si
	ret			;75de
golpe_de_disparo:		; Lo que hace el disparo segun lo que el objeto deja (C) y lo que es el disparo (+3)
	bit 0,(iy+003h)		;75df   ; bit 0: magia, quita 0xCD2A (y el disparo se acaba salvo el de la magia 3-3)
	jr z,L_7602		;75e3
	bit 0,c		;75e5
	jr z,L_7602		;75e7
	ld a,(0cd2ah)		;75e9
	ld b,a			;75ec
	ld a,(0cd13h)		;75ed   ; 0xCD13 fuerza del golpe recibido
	add a,b			;75f0
	ld (0cd13h),a		;75f1   ; 0xCD13 fuerza del golpe recibido
	bit 2,(iy+000h)		;75f4   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ret nz			;75f8
	res 7,(iy+000h)		;75f9   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	res 6,(iy+000h)		;75fd   ; +0x00 estado (7 activo, 6 en marcha, 2 atraviesa, 1 sprite)
	ret			;7601
L_7602:
	bit 1,(iy+003h)		;7602   ; bit 1: la bomba, empuja una vez (+1A bit 7) con su fuerza (+6) en +33
	jr z,L_7626		;7606
	bit 1,c		;7608
	jr z,L_7626		;760a
	bit 7,(ix+01ah)		;760c   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ret nz			;7610
	set 7,(ix+01ah)		;7611   ; +0x1A golpes (7 empujado, 6 no muere, 5 marcado)
	ld a,(iy+006h)		;7615   ; +0x06 sentido / fuerza
	ld (ix+033h),a		;7618   ; +0x33 empuje
	call L_762E		;761b
	ld a,(0ccffh)		;761e   ; 0xCCFF arma fuerte
	or a			;7621
	call nz,L_762E		;7622
	ret			;7625
L_7626:
	bit 2,(iy+003h)		;7626   ; bit 2: un punto
	ret z			;762a
	bit 2,c		;762b
	ret z			;762d
L_762E:
	ld a,(0cd13h)		;762e   ; 0xCD13 fuerza del golpe recibido
	inc a			;7631
	ld (0cd13h),a		;7632   ; 0xCD13 fuerza del golpe recibido
	ret			;7635
objeto_a_recoger:		; HL = la rutina y C = el dato de lo que se recoge (+11, 0x13-0x24; si no, el 0x13)
	ld a,(ix+011h)		;7636   ; +0x11 lo que deja (b0:7636)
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
	sub 013h		;764b   ; 0-17
	ld l,a			;764d   ; HL = A
	ld h,000h		;764e
	ld d,h			;7650
	ld e,l			;7651
	add hl,hl			;7652   ; * 3
	add hl,de			;7653
	ld de,0765fh		;7654
	add hl,de			;7657
	ld c,(hl)			;7658   ; C = el dato
	inc hl			;7659
	ld e,(hl)			;765a   ; HL = la rutina
	inc hl			;765b
	ld d,(hl)			;765c
	ex de,hl			;765d
	ret			;765e

; ----------------------------------------------------------------------
; DATOS lo_que_se_recoge: Por cada cosa (0x13-0x24): un byte y la rutina (3
;   bytes)
;   0x765f..0x7695  (54 bytes)
DATA_lo_que_se_recoge:
	defb 02ch,099h,076h	; 765f
	defb 02eh,0a5h,076h	; 7662
	defb 032h,0a9h,076h	; 7665
	defb 034h,0bbh,076h	; 7668
	defb 036h,0c7h,076h	; 766b
	defb 038h,0d3h,076h	; 766e
	defb 03ah,0eeh,076h	; 7671
	defb 03ch,000h,077h	; 7674
	defb 030h,00ch,077h	; 7677
	defb 03eh,01fh,077h	; 767a
	defb 05ah,027h,077h	; 767d
	defb 05ah,02bh,077h	; 7680
	defb 05ah,02fh,077h	; 7683
	defb 05ch,039h,077h	; 7686
	defb 05eh,04ah,077h	; 7689
	defb 062h,053h,077h	; 768c
	defb 040h,054h,077h	; 768f
	defb 042h,05dh,077h	; 7692

; ======================================================================
; CODIGO 0x7695..0x7965  (720 bytes)
; ======================================================================


recoge:		; Hace lo de la cosa recogida (b0:7636 y salta)
	call objeto_a_recoger		;7695   ; objeto_a_recoger: HL = la rutina y C = el dato de lo que se recoge
	jp (hl)			;7698
recoge_oro:		; Oro: lo de +11 (bits 0-6)
	ld a,(ix+011h)		;7699   ; +0x11 lo que deja (b0:7636)
	and 07fh		;769c
	ld l,a			;769e   ; HL = A
	ld h,000h		;769f
	call 0810ch		;76a1   ; b1 oro_pendiente: Suma HL al oro pendiente
	ret			;76a4
recoge_arma:		; El arma un nivel mas
	call sube_arma		;76a5   ; sube_arma: El arma un nivel mas
	ret			;76a8
recoge_bombas:		; 10 bombas mas (hasta 99)
	ld a,(0cd76h)		;76a9   ; 0xCD76 bombas
	add a,00ah		;76ac
	cp 063h		;76ae
	jr c,L_76B4		;76b0
	ld a,063h		;76b2
L_76B4:
	ld (0cd76h),a		;76b4   ; 0xCD76 bombas
	call pinta_bombas		;76b7   ; pinta_bombas: Las bombas
	ret			;76ba
recoge_llave:		; Una llave mas (hasta 15)
	ld hl,0cd75h		;76bb   ; 0xCD75 llaves
	ld c,00fh		;76be
	call sube_hasta		;76c0   ; sube_hasta
	call pinta_llaves		;76c3   ; pinta_llaves: Las llaves
	ret			;76c6
recoge_frasco:		; Un frasco mas (0xCD77, hasta 7)
	ld hl,0cd77h		;76c7   ; 0xCD77 frascos
	ld c,007h		;76ca
	call sube_hasta		;76cc   ; sube_hasta
	call pinta_frascos		;76cf   ; pinta_frascos: Los frascos
	ret			;76d2
recoge_vida_maxima:		; La vida maxima + 1 (hasta 15) y 3 de vida
	ld hl,0ccd2h		;76d3   ; 0xCCD2 vida maxima
	ld c,00fh		;76d6
	call sube_hasta		;76d8   ; sube_hasta
	jp cura_3		;76db   ; cura_3: 3 de vida sin pasar del maximo
vida_entera:		; La vida (0xCCD3) al maximo (0xCCD2) y la barra
	ld a,(0ccd2h)		;76de   ; 0xCCD2 vida maxima
pon_vida:		; Vida = A y la barra (b1:80BC)
	ld (0ccd3h),a		;76e1   ; 0xCCD3 vida
	call 080bch		;76e4   ; b1 barra_de_vida: La barra entera
	ret			;76e7
sube_hasta:		; (HL) + 1 sin pasar de C
	inc (hl)			;76e8   ; uno mas
	ld a,(hl)			;76e9
	cp c			;76ea   ; sin pasar de C
	ret c			;76eb
	ld (hl),c			;76ec
	ret			;76ed
recoge_mala:		; El efecto 6 y un golpe (0xCCBB) al protagonista
	ld a,006h		;76ee   ; efecto 0x06
	call efecto		;76f0   ; efecto: Efecto A en la cuarta pista si esta libre
	ld a,0ffh		;76f3
	ld (0ccbbh),a		;76f5   ; 0xCCBB golpe o cura pendiente
	xor a			;76f8
	ld (0ccbdh),a		;76f9   ; 0xCCBD cuadros sin golpes
	call 08000h		;76fc   ; b1 aplica_golpe: El golpe o la cura pendiente
	ret			;76ff
recoge_vida:		; Una vida mas (0xCCBC, hasta 15)
	ld hl,0ccbch		;7700   ; 0xCCBC vidas
	ld c,00fh		;7703
	call sube_hasta		;7705   ; sube_hasta
	call 08133h		;7708   ; b1 pinta_vidas_marcador: Las vidas
	ret			;770b
recoge_magia_10:		; 10 de magia (0xCD74, hasta 99)
	ld c,00ah		;770c
suma_magia:		; Magia + C (hasta 99)
	ld a,(0cd74h)		;770e   ; 0xCD74 magia (cuenta)
	add a,c			;7711
	cp 063h		;7712
	jr c,L_7718		;7714
	ld a,063h		;7716
L_7718:
	ld (0cd74h),a		;7718   ; 0xCD74 magia (cuenta)
	call pinta_magia		;771b   ; pinta_magia: La magia
	ret			;771e
recoge_843F:		; b1:843F
	push ix		;771f
	call 0843fh		;7721   ; b1 arma_fuerte: El arma fuerte
	pop ix		;7724
	ret			;7726
recoge_magia_1:		; La magia 1
	ld c,001h		;7727
	jr recoge_magia_c		;7729
recoge_magia_2:		; La magia 2
	ld c,002h		;772b
	jr recoge_magia_c		;772d
recoge_magia_3:		; La magia 3
	ld c,003h		;772f
recoge_magia_c:		; La magia C
	push ix		;7731
	call coge_magia		;7733   ; coge_magia: Coge la magia C
	pop ix		;7736
	ret			;7738
cura_3:		; 3 de vida sin pasar del maximo
	ld a,(0ccd2h)		;7739   ; 0xCCD2 vida maxima
	ld c,a			;773c
	ld a,(0ccd3h)		;773d   ; 0xCCD3 vida
	add a,003h		;7740
	cp c			;7742
	jr c,L_7746		;7743
	ld a,c			;7745
L_7746:
	call pon_vida		;7746   ; pon_vida: Vida = A y la barra
	ret			;7749
recoge_botas:		; Las botas (0xCD78): saltan mas
	ld a,0ffh		;774a
	ld (0cd78h),a		;774c   ; 0xCD78 botas
	call 0a307h		;774f   ; b1 icono_botas: El icono de las botas
	ret			;7752
recoge_nada:		; Nada
	ret			;7753
recoge_senal:		; Abre la puerta grande (0xCD21 = 1)
	ld a,001h		;7754
	ld (0cd21h),a		;7756
	call 0a2fch		;7759   ; b1 icono_senal: El icono de la senal
	ret			;775c
recoge_tres_magias:		; 3 de magia
	ld c,003h		;775d
	call suma_magia		;775f   ; suma_magia: Magia + C
	ret			;7762
pinta_cosas:		; Las 4 cosas del marcador (casillas 0x17, 5, 6, 7) y sus cuentas
	ld a,002h		;7763
	call pon_banco		;7765   ; banco 2 en 0x8000
	ld a,001h		;7768
	ld (0cc9eh),a		;776a   ; 0xCC9E juego de casillas en el banco
	ld de,08a9ch		;776d
	ld a,017h		;7770
	call casilla_y_avanza		;7772   ; casilla_y_avanza: La casilla A en DE y 0x16 a la derecha
	ld a,005h		;7775
	call casilla_y_avanza		;7777   ; casilla_y_avanza: La casilla A en DE y 0x16 a la derecha
	ld a,006h		;777a
	call casilla_y_avanza		;777c   ; casilla_y_avanza: La casilla A en DE y 0x16 a la derecha
	ld a,007h		;777f
	call casilla_y_avanza		;7781   ; casilla_y_avanza: La casilla A en DE y 0x16 a la derecha
	call pinta_cuentas		;7784   ; pinta_cuentas: Las 4 cuentas del marcador
	ld a,0ffh		;7787
	ld (0cc9eh),a		;7789   ; 0xCC9E juego de casillas en el banco
	ei			;778c
	ret			;778d
casilla_y_avanza:		; La casilla A en DE y 0x16 a la derecha
	push de			;778e
	call pinta_casilla		;778f   ; pinta_casilla: La casilla A en DE
	pop de			;7792
	ld a,d			;7793
	add a,016h		;7794
	ld d,a			;7796
	ret			;7797
pinta_cuentas:		; Las 4 cuentas del marcador
	call pinta_magia		;7798   ; pinta_magia: La magia
	call pinta_llaves		;779b   ; pinta_llaves: Las llaves
	call pinta_bombas		;779e   ; pinta_bombas: Las bombas
	call pinta_frascos		;77a1   ; pinta_frascos: Los frascos
	ret			;77a4
pinta_magia:		; La magia (0xCD74) en (0x8A, 0xAF)
	ld d,08ah		;77a5
	ld a,(0cd74h)		;77a7   ; 0xCD74 magia (cuenta)
	jr pinta_cuenta		;77aa
pinta_llaves:		; Las llaves (0xCD75) en (0xA0, 0xAF)
	ld d,0a0h		;77ac
	ld a,(0cd75h)		;77ae   ; 0xCD75 llaves
	jr pinta_cuenta		;77b1
pinta_bombas:		; Las bombas (0xCD76) en (0xB6, 0xAF)
	ld d,0b6h		;77b3
	ld a,(0cd76h)		;77b5   ; 0xCD76 bombas
	jr pinta_cuenta		;77b8
pinta_frascos:		; Los frascos (0xCD77) en (0xCC, 0xAF)
	ld d,0cch		;77ba
	ld a,(0cd77h)		;77bc   ; 0xCD77 frascos
pinta_cuenta:		; El numero A en (D, 0xAF)
	ld e,0afh		;77bf   ; en la Y 0xAF
	call pinta_numero_2		;77c1   ; pinta_numero_2: A
	ret			;77c4
carga_dibujo_compartido:		; Carga los patrones del dibujo C en uno de los 4 huecos (0xD1D0) si no esta; CF sin sitio
	call hueco_de_dibujo		;77c5   ; hueco_de_dibujo: Busca el dibujo C en los huecos o uno libre
	ret c			;77c8
copia_64:		; 64 bytes de HL a la VRAM DE
	push af			;77c9
	push bc			;77ca
	ld b,040h		;77cb
	call escribe_vram		;77cd   ; escribe_vram: Escribe B bytes de HL en la VRAM DE
	ei			;77d0
	pop bc			;77d1
	pop af			;77d2
	or a			;77d3
	ret			;77d4
hueco_de_dibujo:		; Busca el dibujo C en los huecos o uno libre
	call busca_hueco		;77d5   ; busca_hueco: D = el hueco que ya tiene C, o el primero libre
	ret c			;77d8
ocupa_hueco:		; Apunta C en el hueco y cuenta un uso; DE = su sitio en la VRAM (0x7B00 + n * 64), HL = sus patrones (0xD74B)
	ld (hl),c			;77d9   ; el dibujo en el hueco
	set 7,(hl)		;77da   ; ocupado
	inc hl			;77dc
	inc (hl)			;77dd   ; un uso mas
	push af			;77de
	push bc			;77df
	ld l,a			;77e0   ; el hueco * 64
	ld h,000h		;77e1
	add hl,hl			;77e3   ; * 64
	add hl,hl			;77e4
	add hl,hl			;77e5
	add hl,hl			;77e6
	add hl,hl			;77e7
	add hl,hl			;77e8
	ld de,07b00h		;77e9   ; + 0x7B00: su sitio en la VRAM
	add hl,de			;77ec
	ex de,hl			;77ed
	call dibujo_compartido		;77ee   ; dibujo_compartido: El numero del dibujo segun C
	ld l,a			;77f1   ; el dibujo * 64
	ld h,000h		;77f2
	add hl,hl			;77f4   ; * 64
	add hl,hl			;77f5
	add hl,hl			;77f6
	add hl,hl			;77f7
	add hl,hl			;77f8
	add hl,hl			;77f9
	ld bc,0d74bh		;77fa   ; + 0xD74B: sus patrones en la RAM
	add hl,bc			;77fd
	pop bc			;77fe
	pop af			;77ff
	push af			;7800
	add a,a			;7801   ; C = el patron: 0x18 + hueco * 2
	add a,018h		;7802
	ld c,a			;7804
	pop af			;7805
	or a			;7806
	ret			;7807
dibujo_compartido:		; El numero del dibujo segun C (0x2C-0x42, 0x5A-0x5E, 0x60...)
	ld a,c			;7808   ; 0x2C-0x42: 0-0x0B
	cp 043h		;7809
	jr nc,L_7812		;780b
	sub 02ch		;780d
	srl a		;780f
	ret			;7811
L_7812:
	cp 05fh		;7812   ; 0x5A-0x5E: 0x0C-0x0E
	jr nc,L_781D		;7814
	sub 05ah		;7816
	srl a		;7818
	add a,00ch		;781a
	ret			;781c
L_781D:
	sub 060h		;781d   ; 0x60 en adelante: 0x0F...
	srl a		;781f
	add a,00fh		;7821
	ret			;7823
busca_hueco:		; D = el hueco que ya tiene C, o el primero libre; CF si no hay
	ld hl,0d1d0h		;7824
	ld b,004h		;7827
	ld d,000h		;7829
L_782B:
	bit 7,(hl)		;782b   ; ocupado con el mismo dibujo?
	jr z,L_7835		;782d
	ld a,(hl)			;782f
	and 07fh		;7830
	cp c			;7832
	jr z,L_784C		;7833
L_7835:
	inc hl			;7835   ; el siguiente hueco
	inc hl			;7836
	inc d			;7837
	djnz L_782B		;7838
	ld hl,0d1d0h		;783a
	ld b,004h		;783d
	ld d,000h		;783f
L_7841:
	bit 7,(hl)		;7841   ; libre?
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
suelta_hueco:		; Un uso menos del hueco A; al llegar a 0 queda libre
	cp 003h		;784f   ; el hueco 3 no se suelta nunca
	ret z			;7851
	add a,a			;7852
	ld l,a			;7853   ; HL = A
	ld h,000h		;7854
	ld de,0d1d0h		;7856
	add hl,de			;7859
	inc hl			;785a
	dec (hl)			;785b   ; un uso menos
	ret nz			;785c
	dec hl			;785d
	res 7,(hl)		;785e   ; sin usos: libre
	ret			;7860
huecos_iniciales:		; Los 4 huecos libres y el 3 con el dibujo 0x32
	ld hl,0d1d0h		;7861
	ld b,008h		;7864   ; 8 bytes
	xor a			;7866
	call rellena		;7867   ; rellena: B bytes de A desde HL
	ld hl,0d1d6h		;786a
	ld c,032h		;786d
	ld a,003h		;786f
	call ocupa_hueco		;7871   ; ocupa_hueco: Apunta C en el hueco y cuenta un uso
	call copia_64		;7874   ; copia_64: 64 bytes de HL a la VRAM DE
	ret			;7877
patrones_protagonista_extra:		; Los patrones del banco 4 (0x8200, o 0x8480 con 0xCCFF) y sus volteados a la VRAM 0x7880
	ld a,004h		;7878
	call pon_banco		;787a   ; banco 4 en 0x8000
	ld de,0d4cbh		;787d
L_7880:
	ld hl,08200h		;7880
	ld a,(0ccffh)		;7883   ; 0xCCFF arma fuerte
	or a			;7886
	jr z,L_788C		;7887
	ld hl,08480h		;7889
L_788C:
	call copia_3_patrones		;788c   ; copia_3_patrones: 3 patrones, dejando un hueco de 32 bytes entre cada uno
	ld hl,0d4cbh		;788f
	call voltea_6		;7892   ; voltea_6: 6 patrones volteados de HL a HL + 0xC0
	ld hl,0d4cbh		;7895
	ld de,l7880h		;7898
	ld bc,00180h		;789b
	call escribe_vram_bc		;789e   ; escribe_vram_bc: Escribe BC bytes de HL en la VRAM DE
	ei			;78a1
	call pon_casa		;78a2   ; pon_casa: Banco 1, el de las rutinas de los objetos
	ret			;78a5
voltea_6:		; 6 patrones volteados de HL a HL + 0xC0
	push hl			;78a6   ; los volteados 0xC0 mas alla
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
copia_3_patrones:		; 3 patrones, dejando un hueco de 32 bytes entre cada uno
	ld b,003h		;78c1
L_78C3:
	push bc			;78c3   ; un patron de 32 bytes
	ld bc,00020h		;78c4
	ldir		;78c7
	push hl			;78c9   ; y salta 32 en el destino
	ld hl,00020h		;78ca
	add hl,de			;78cd
	ex de,hl			;78ce
	pop hl			;78cf
	pop bc			;78d0
	djnz L_78C3		;78d1
	ret			;78d3
patrones_arma:		; Los patrones del arma (b4:8500 y 8540) y sus volteados a 0xD64B
	ld de,0d64bh		;78d4
	ld hl,08500h		;78d7
	ld b,002h		;78da
	call patrones_y_volteados		;78dc   ; patrones_y_volteados: B patrones de HL a DE y luego los mismos volteados
	ld hl,08540h		;78df
	ld b,002h		;78e2
	call patrones_y_volteados		;78e4   ; patrones_y_volteados: B patrones de HL a DE y luego los mismos volteados
	ret			;78e7
patrones_y_volteados:		; B patrones de HL a DE y luego los mismos volteados
	push bc			;78e8
	push hl			;78e9
L_78EA:
	push bc			;78ea   ; B patrones seguidos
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
ciclo_de_3:		; A & 3, con el 3 convertido en 1 (0, 1, 2, 1)
	and 003h		;7907
	cp 003h		;7909
	ret nz			;790b
	ld a,001h		;790c
	ret			;790e
azar:		; Un numero al azar: R y la semilla de 0xCD39
	push hl			;790f
	ld hl,(0cd39h)		;7910   ; 0xCD39 semilla del azar
	ld a,r		;7913
	add a,h			;7915
	add a,l			;7916
	ld h,a			;7917
	ld a,r		;7918
	add a,l			;791a
	ld l,a			;791b
	adc a,000h		;791c
	ld (0cd39h),hl		;791e   ; 0xCD39 semilla del azar
	xor h			;7921
	pop hl			;7922
	ret			;7923
lee_mandos:		; Los mandos de este cuadro: salto (0xCCA9 / mantenido 0xCCAA), accion (0xCCAB / 0xCCAC) y direccion (0xCCA6); en la demostracion (0xCD44), la de 0xCD45
	ld a,(0cd44h)		;7924   ; 0xCD44 mandos automaticos
	or a			;7927
	jr nz,L_7945		;7928
	call boton_salto		;792a   ; boton_salto: A = el salto recien pulsado
	ld (0cca9h),a		;792d   ; 0xCCA9 salto pulsado
	ld a,c			;7930
	ld (0ccaah),a		;7931   ; 0xCCAA salto mantenido
	call boton_accion		;7934   ; boton_accion: A = la accion recien pulsada
	ld (0ccabh),a		;7937   ; 0xCCAB accion pulsada
	ld a,c			;793a
	ld (0ccach),a		;793b   ; 0xCCAC accion mantenida
	call direccion		;793e   ; direccion: Las direcciones de la palanca o los cursores en bits
	ld (0cca6h),a		;7941   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	ret			;7944
L_7945:
	ld hl,0cca9h		;7945   ; 0xCCA9 salto pulsado
	xor a			;7948
	ld b,004h		;7949   ; 4 bytes
	call rellena		;794b   ; rellena: B bytes de A desde HL
	ld a,(0cd45h)		;794e   ; 0xCD45 direccion automatica
	ld (0cca6h),a		;7951   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
	ret			;7954
direccion:		; Las direcciones de la palanca o los cursores en bits: 0 derecha, 1 izquierda, 2 abajo, 3 arriba
	push de			;7955
	push hl			;7956
	call palanca		;7957   ; palanca: GTSTCK de los cursores
	ld e,a			;795a   ; DE = A
	ld d,000h		;795b
	ld hl,07965h		;795d
	add hl,de			;7960
	ld a,(hl)			;7961
	pop hl			;7962
	pop de			;7963
	ret			;7964

; ----------------------------------------------------------------------
; DATOS direcciones: Los bits de cada posicion de GTSTCK (0-8)
;   0x7965..0x796e  (9 bytes)
DATA_direcciones:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; 7965  .........

; ======================================================================
; CODIGO 0x796e..0x7a0b  (157 bytes)
; ======================================================================


espera_salto:		; Espera a que se pulse el salto
	call boton_salto		;796e   ; boton_salto: A = el salto recien pulsado
	or a			;7971
	jr z,espera_salto		;7972
	ret			;7974
espera_accion:		; Espera a que se pulse la accion
	call boton_accion		;7975   ; boton_accion: A = la accion recien pulsada
	or a			;7978
	jr z,espera_accion		;7979
	ret			;797b
boton_salto:		; A = el salto recien pulsado (no vale mantenerlo); C = como esta
	ld a,(0cca7h)		;797c   ; 0xCCA7 salto el cuadro de antes
	or a			;797f
	jr nz,L_798A		;7980
	call tecla_salto		;7982   ; tecla_salto: Boton 1 de la palanca, SHIFT o espacio
	ld c,a			;7985
	ld (0cca7h),a		;7986   ; 0xCCA7 salto el cuadro de antes
	ret			;7989
L_798A:
	call tecla_salto		;798a   ; tecla_salto: Boton 1 de la palanca, SHIFT o espacio
	ld c,a			;798d
	or a			;798e
	jr nz,L_7994		;798f
	ld (0cca7h),a		;7991   ; 0xCCA7 salto el cuadro de antes
L_7994:
	xor a			;7994
	ret			;7995
boton_accion:		; A = la accion recien pulsada; C = como esta
	ld a,(0cca8h)		;7996   ; 0xCCA8 accion el cuadro de antes
	or a			;7999
	jr nz,L_79A4		;799a
	call tecla_accion		;799c   ; tecla_accion: Boton 2 de la palanca, Z o N
	ld c,a			;799f
	ld (0cca8h),a		;79a0   ; 0xCCA8 accion el cuadro de antes
	ret			;79a3
L_79A4:
	call tecla_accion		;79a4   ; tecla_accion: Boton 2 de la palanca, Z o N
	ld c,a			;79a7
	or a			;79a8
	jr nz,L_79AE		;79a9
	ld (0cca8h),a		;79ab   ; 0xCCA8 accion el cuadro de antes
L_79AE:
	xor a			;79ae
	ret			;79af
palanca:		; GTSTCK de los cursores; si no, la palanca 1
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
tecla_salto:		; Boton 1 de la palanca, SHIFT o espacio
	ld a,001h		;79c3
	call 000d8h		;79c5   ; BIOS GTTRIG - Returns current trigger status
	or a			;79c8
	ret nz			;79c9
	call tecla_shift		;79ca   ; tecla_shift: Fila 6 bit 0
	ret c			;79cd
	ld a,000h		;79ce
	call 000d8h		;79d0   ; BIOS GTTRIG - Returns current trigger status
	ret			;79d3
tecla_accion:		; Boton 2 de la palanca, Z o N
	ld a,003h		;79d4
	call 000d8h		;79d6   ; BIOS GTTRIG - Returns current trigger status
	or a			;79d9
	ret nz			;79da
	call tecla_z		;79db   ; tecla_z: Fila 5 bit 7
	ret c			;79de
	call tecla_graph		;79df   ; tecla_graph: Fila 6 bit 2
	ret			;79e2
alguna_tecla:		; A distinto de 0 si se pulsa el salto o la accion
	call tecla_salto		;79e3   ; tecla_salto: Boton 1 de la palanca, SHIFT o espacio
	or a			;79e6
	ret nz			;79e7
	call tecla_accion		;79e8   ; tecla_accion: Boton 2 de la palanca, Z o N
	or a			;79eb
	ret			;79ec
tecla_esc:		; Fila 7 bit 2 (ESC)
	ld a,007h		;79ed
	ld c,004h		;79ef
	jr $+38		;79f1
tecla_shift:		; Fila 6 bit 0 (SHIFT)
	ld a,006h		;79f3
	ld c,001h		;79f5
	jr $+32		;79f7
tecla_z:		; Fila 5 bit 7 (Z)
	ld a,005h		;79f9
	ld c,080h		;79fb
	jr $+26		;79fd
tecla_graph:		; Fila 6 bit 2 (GRAPH)
	ld a,006h		;79ff
	ld c,004h		;7a01
	jr $+20		;7a03
tecla_select:		; Fila 7 bit 6 (SELECT)
	ld a,007h		;7a05
	ld c,040h		;7a07
	jr $+14		;7a09

; ----------------------------------------------------------------------
; DATOS teclas_sin_uso: Tres entradas de teclas (fila y mascara, `jr` a
;   b0:7A17) que nadie llama
;   0x7a0b..0x7a17  (12 bytes)
DATA_teclas_sin_uso:
	defb 03eh,008h,00eh,008h,018h,006h,03eh,008h,00eh,004h,018h,000h	; 7a0b  >.....>.....

; ======================================================================
; CODIGO 0x7a17..0x7c50  (569 bytes)
; ======================================================================


lee_tecla:		; La fila A del teclado (SNSMAT) con la mascara C: A = 0xFF y CF si esta pulsada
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

; ----------------------------------------------------------------------
; ===== El final =====
; ----------------------------------------------------------------------
final:		; El final: el dibujo de b7:9000, el texto de b7:A600 (en 0xDB4B) con la cancion 9 y las escenas, y se queda ahi
	ld hl,07ca5h		;7a25   ; la lista de colores del color 9 (b0:7CA5) cada 5 cuadros; funde a negro
	ld (0cd3dh),hl		;7a28
	ld a,005h		;7a2b
	ld (0cd3fh),a		;7a2d
	call funde_a_negro		;7a30   ; funde_a_negro: Fundido de la paleta a negro
	ld a,007h		;7a33
	call pon_banco		;7a35   ; banco 7 en 0x8000
	ld hl,0a600h		;7a38   ; el texto del final a 0xDB4B
	ld de,0db4bh		;7a3b
	ld bc,00400h		;7a3e
	ldir		;7a41
	call sin_sprites		;7a43   ; sin_sprites: Borra los atributos y los copia a la VRAM
	call borra_pantalla		;7a46   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	ld a,014h		;7a49   ; la paleta de la zona 0x14
	ld (0cc9fh),a		;7a4b   ; 0xCC9F zona
	call paleta_de_zona		;7a4e   ; paleta_de_zona: La paleta de la zona 0xCC9F en 0xD002
	call pinta_b7_9000		;7a51   ; el dibujo de b7:9000
	call marco_final		;7a54   ; el marco
	ld hl,000c0h		;7a57   ; copia la pantalla a la pagina 1 (0x100)
	ld (0cc84h),hl		;7a5a   ; 0xCC84 tamano de la orden del VDP
	ld hl,00000h		;7a5d
	ld (0cc87h),hl		;7a60   ; 0xCC87 Y de origen de la orden
	ld hl,00100h		;7a63
	ld (0cc89h),hl		;7a66   ; 0xCC89 Y de destino de la orden
	ld h,000h		;7a69
	ld d,000h		;7a6b
	call copia_hmmm_sigue		;7a6d   ; copia_hmmm_sigue: HMMM con las Y de antes
	call aparece		;7a70   ; aparece: Fundido de negro a la paleta
	ld a,0ffh		;7a73   ; algo en la interrupcion (b0:7C72)
	ld (0cd3ch),a		;7a75
	ld a,009h		;7a78   ; cancion 0x09
	call pon_cancion		;7a7a   ; pon_cancion: Cancion A
	ld hl,0db4bh		;7a7d   ; el texto empieza en 0xDB4B
	ld (0cd6eh),hl		;7a80
	xor a			;7a83
	ld (0cd70h),a		;7a84
	ld (0cd71h),a		;7a87
	call borra_franja		;7a8a   ; borra_franja: Rellena con 0 la franja de abajo
	call espera_cuadro		;7a8d   ; espera_cuadro: Espera a la siguiente interrupcion
L_7A90:
	call pon_reloj_a_0		;7a90   ; cada 6 cuadros: el agua y el texto que sube, cambiando de pagina
	ld hl,0cd70h		;7a93
	inc (hl)			;7a96
	call espera_vdp		;7a97   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call sube_texto		;7a9a   ; sube_texto: Sube el texto una linea
	call espera_vdp		;7a9d   ; espera_vdp: Espera a que acabe la orden del VDP en marcha
	call agua_final		;7aa0   ; agua_final: La franja de agua
	call texto_que_sube		;7aa3   ; texto_que_sube: Cada 16 cuadros, el siguiente texto en
	ld c,006h		;7aa6   ; hasta 6 cuadros
	call espera_reloj		;7aa8   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7aab   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7aae   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld a,(0cd71h)		;7ab1
	or a			;7ab4
	jr z,L_7A90		;7ab5
	ld b,03ch		;7ab7   ; 60 cuadros
	call espera_cuadros		;7ab9   ; espera_cuadros: Espera B cuadros
L_7ABC:
	call color_14_oscuro		;7abc   ; el color 14 apagado
	ld c,00eh		;7abf
	ld de,0040fh		;7ac1
	call texto_final		;7ac4   ; texto_final: Escribe el siguiente texto del final
	ld hl,0d008h		;7ac7   ; copia el dibujo de 0xD0 x 8 al centro
	ld (0cc84h),hl		;7aca   ; 0xCC84 tamano de la orden del VDP
	ld h,001h		;7acd
	ld l,078h		;7acf
	ld (0cc89h),hl		;7ad1   ; 0xCC89 Y de destino de la orden
	ld h,000h		;7ad4
	ld (0cc87h),hl		;7ad6   ; 0xCC87 Y de origen de la orden
	ld h,020h		;7ad9   ; desde (0x20, 0x00) en la otra pagina
	ld d,020h		;7adb
	call copia_hmmm_sigue		;7add   ; copia_hmmm_sigue: HMMM con las Y de antes
	call borra_franja		;7ae0   ; borra_franja: Rellena con 0 la franja de abajo
	ld c,00fh		;7ae3   ; dos lineas mas en (6, 0x19) y (6, 0x1B)
	ld de,00619h		;7ae5
	call texto_final		;7ae8   ; texto_final: Escribe el siguiente texto del final
	ld c,00fh		;7aeb
	ld de,0061bh		;7aed
	call texto_final		;7af0   ; texto_final: Escribe el siguiente texto del final
	call apaga_color_14		;7af3   ; apaga_color_14: Fundido del color 14 a negro
	ld b,03ch		;7af6   ; 60 cuadros
	call espera_cuadros		;7af8   ; espera_cuadros: Espera B cuadros
	xor a			;7afb
	ld (0cd72h),a		;7afc
L_7AFF:
	call pon_reloj_a_0		;7aff   ; 10 pasos de 5 cuadros
	call escena_final_paso		;7b02   ; escena_final_paso: Copia dos trozos de 0x18 x 8 segun el paso
	ld c,005h		;7b05   ; hasta 5 cuadros
	call espera_reloj		;7b07   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7b0a   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7b0d   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld hl,0cd72h		;7b10
	inc (hl)			;7b13
	ld a,(hl)			;7b14
	cp 00ah		;7b15
	jr c,L_7AFF		;7b17
	ld b,0b4h		;7b19   ; 180 cuadros
	call espera_cuadros		;7b1b   ; espera_cuadros: Espera B cuadros
	xor a			;7b1e
	ld (0cd73h),a		;7b1f
L_7B22:
	call pon_reloj_a_0		;7b22   ; 8 pasos de 3 cuadros
	call oscurece_final		;7b25   ; oscurece_final: Rellena 26 franjas con el color del paso
	ld c,003h		;7b28   ; hasta 3 cuadros
	call espera_reloj		;7b2a   ; espera_reloj: Espera a que 0xCC9D llegue a C cuadros
	call cambia_pagina		;7b2d   ; cambia_pagina: 0xCC86 pasa a la otra pagina
	call muestra_pagina		;7b30   ; muestra_pagina: Ensena la pagina de 0xCC86
	ld hl,0cd73h		;7b33
	inc (hl)			;7b36
	ld a,(hl)			;7b37
	cp 008h		;7b38
	jr c,L_7B22		;7b3a
	ld b,03ch		;7b3c   ; 60 cuadros
	call espera_cuadros		;7b3e   ; espera_cuadros: Espera B cuadros
	ld hl,(0cd6eh)		;7b41   ; 0xEF: se acaba
	ld a,(hl)			;7b44
	cp 0efh		;7b45
	jp nz,L_7ABC		;7b47
	call color_14_oscuro		;7b4a   ; color_14_oscuro: El color 14 con oscuridad 7
	call muestra_pagina_0		;7b4d   ; muestra_pagina_0: Ensena la pagina 0
	ld hl,07c50h		;7b50   ; el ultimo texto (b0:7C50)
	ld c,00eh		;7b53
	ld de,00911h		;7b55
	call escribe_texto		;7b58   ; escribe_texto: Escribe el texto
	ld c,00eh		;7b5b
	ld de,00912h		;7b5d
	call escribe_texto		;7b60   ; escribe_texto: Escribe el texto
	ld b,01eh		;7b63   ; 30 cuadros
	call espera_cuadros		;7b65   ; espera_cuadros: Espera B cuadros
	call apaga_color_14		;7b68   ; apaga_color_14: Fundido del color 14 a negro
fin_del_juego:		; Se queda aqui para siempre
	jr fin_del_juego		;7b6b
texto_final:		; Escribe el siguiente texto del final (0xCD6E) en DE
	ld hl,(0cd6eh)		;7b6d
	call escribe_texto_sin_casa		;7b70   ; escribe_texto_sin_casa: Escribe el texto de 0xD4CB sin volver al banco 1 al acabar
	ld (0cd6eh),hl		;7b73
	ret			;7b76
escena_final_paso:		; Copia dos trozos de 0x18 x 8 segun el paso (0xCD72)
	ld l,0c0h		;7b77
	ld e,088h		;7b79
	call trozo_final		;7b7b   ; trozo_final: Un trozo
	ld l,0d0h		;7b7e
	ld e,098h		;7b80
	call trozo_final		;7b82   ; trozo_final: Un trozo
	ret			;7b85
trozo_final:		; Un trozo: de la fila L + paso a la E, entre las dos paginas
	call paginas		;7b86   ; paginas: H = la pagina que se ve, D = la otra
	ld a,(0cd72h)		;7b89
	cp 009h		;7b8c
	jr c,L_7B92		;7b8e
	ld a,008h		;7b90
L_7B92:
	add a,l			;7b92
	ld l,a			;7b93   ; HL = A
	ld h,000h		;7b94
	ld (0cc87h),hl		;7b96   ; 0xCC87 Y de origen de la orden
	ld (0cc89h),de		;7b99   ; 0xCC89 Y de destino de la orden
	ld hl,0d008h		;7b9d
	ld (0cc84h),hl		;7ba0   ; 0xCC84 tamano de la orden del VDP
	ld h,018h		;7ba3
	ld d,018h		;7ba5
	call copia_hmmm_sigue		;7ba7   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7baa
oscurece_final:		; Rellena 26 franjas con el color del paso (0xCD73)
	call paginas		;7bab   ; paginas: H = la pagina que se ve, D = la otra
	ld e,070h		;7bae
	ld (0cc87h),de		;7bb0   ; 0xCC87 Y de origen de la orden
	ld h,018h		;7bb4
	ld b,01ah		;7bb6
L_7BB8:
	push bc			;7bb8   ; una franja de 8
	push hl			;7bb9
	ld a,(0cd73h)		;7bba   ; del color del paso + 1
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
texto_que_sube:		; Cada 16 cuadros, el siguiente texto en (3, 0x19); 0xEF lo acaba
	ld a,(0cd70h)		;7bcf   ; cada 16 cuadros
	and 00fh		;7bd2
	cp 00fh		;7bd4
	ret nz			;7bd6
	call borra_franja		;7bd7   ; borra la franja
	ld a,(0cd71h)		;7bda   ; ya se acabo?
	or a			;7bdd
	ret nz			;7bde
	ld hl,(0cd6eh)		;7bdf   ; el texto siguiente
	ld c,00fh		;7be2
	ld de,00319h		;7be4
	call escribe_texto_sin_casa		;7be7   ; escribe_texto_sin_casa: Escribe el texto de 0xD4CB sin volver al banco 1 al acabar
	ld (0cd6eh),hl		;7bea
	inc hl			;7bed   ; detras 0xEF: el ultimo
	ld a,(hl)			;7bee
	cp 0efh		;7bef
	ret nz			;7bf1
	inc hl			;7bf2
	ld (0cd6eh),hl		;7bf3
	ld a,0ffh		;7bf6   ; se acabo
	ld (0cd71h),a		;7bf8
	ret			;7bfb
sube_texto:		; Sube el texto una linea (HMMM entre paginas)
	ld hl,0d03fh		;7bfc
	ld (0cc84h),hl		;7bff   ; 0xCC84 tamano de la orden del VDP
	call paginas		;7c02   ; paginas: H = la pagina que se ve, D = la otra
	ld l,071h		;7c05
	ld (0cc87h),hl		;7c07   ; 0xCC87 Y de origen de la orden
	ld e,070h		;7c0a
	ld (0cc89h),de		;7c0c   ; 0xCC89 Y de destino de la orden
	ld h,018h		;7c10
	ld d,018h		;7c12
	call copia_hmmm_sigue		;7c14   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7c17
agua_final:		; La franja de agua: una linea distinta cada cuadro (16)
	ld hl,0c001h		;7c18
	ld (0cc84h),hl		;7c1b   ; 0xCC84 tamano de la orden del VDP
	call paginas		;7c1e   ; paginas: H = la pagina que se ve, D = la otra
	ld a,(0cd70h)		;7c21
	and 00fh		;7c24
	add a,0c0h		;7c26
	ld l,a			;7c28   ; HL = A
	ld h,000h		;7c29
	ld (0cc87h),hl		;7c2b   ; 0xCC87 Y de origen de la orden
	ld e,0afh		;7c2e
	ld (0cc89h),de		;7c30   ; 0xCC89 Y de destino de la orden
	ld h,018h		;7c34
	ld d,020h		;7c36
	call copia_hmmm_sigue		;7c38   ; copia_hmmm_sigue: HMMM con las Y de antes
	ret			;7c3b
paginas:		; H = la pagina que se ve, D = la otra
	ld a,(0cc86h)		;7c3c   ; 0xCC86 pagina que se ve
	ld h,a			;7c3f
	xor 001h		;7c40
	ld d,a			;7c42
	ret			;7c43
borra_franja:		; Rellena con 0 la franja de abajo (Y 0xC0, 0x20 lineas)
	ld hl,000c0h		;7c44
	ld de,00020h		;7c47
	ld b,011h		;7c4a   ; con el byte 0x11
	call rellena_hmmv		;7c4c   ; rellena_hmmv: HMMV
	ret			;7c4f

; ----------------------------------------------------------------------
; DATOS texto_final_ultimo: El ultimo texto del final
;   0x7c50..0x7c72  (34 bytes)
DATA_texto_final_ultimo:
	defb 0eeh,0ffh,020h,021h,024h,025h,028h,029h,012h,012h,028h,029h,048h,049h,04ch,04dh	; 7c50  .. !$%()..()HILM
	defb 000h,0eeh,0ffh,022h,023h,026h,027h,02ah,02bh,012h,012h,02ah,02bh,04ah,04bh,04eh	; 7c60  ..."#&'*+..*+JKN
	defb 04fh,000h	; 7c70

; ======================================================================
; CODIGO 0x7c72..0x7c93  (33 bytes)
; ======================================================================


parpadeo_color_9:		; Desde la interrupcion: cada 5 cuadros el color 9 toma los 3 componentes siguientes de la lista de 0xCD3D (0xFF vuelve a b0:7C93)
	ld hl,0cd3fh		;7c72   ; cada 5 cuadros
	dec (hl)			;7c75
	ret nz			;7c76
	ld (hl),005h		;7c77
	ld hl,(0cd3dh)		;7c79   ; el siguiente color de la lista
	ld a,(hl)			;7c7c
	cp 0ffh		;7c7d
	jr nz,L_7C84		;7c7f
	ld hl,07c93h		;7c81   ; 0xFF: vuelve al principio
L_7C84:
	ld de,0d01dh		;7c84
	ld bc,00003h		;7c87
	ldir		;7c8a
	ld (0cd3dh),hl		;7c8c
	call color_9		;7c8f   ; color_9: El color 9 desde 0xD01D sin oscurecer
	ret			;7c92

; ----------------------------------------------------------------------
; DATOS colores_9: La lista de colores del color 9 (R, B, V), acabada en 0xFF
;   0x7c93..0x7cc1  (46 bytes)
DATA_colores_9:
	defb 000h,003h,003h,000h,004h,004h,000h,005h,005h,000h,005h,005h,000h,006h,006h,000h	; 7c93  ................
	defb 006h,006h,000h,007h,007h,002h,007h,007h,000h,007h,007h,000h,006h,006h,000h,006h	; 7ca3  ................
	defb 006h,000h,005h,005h,000h,005h,005h,000h,004h,004h,000h,003h,003h,0ffh	; 7cb3  ..............

; ======================================================================
; CODIGO 0x7cc1..0x7cdf  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La contrasena: 13 letras en 0xCD53 =====
; ----------------------------------------------------------------------
cifra_contrasena:		; Pasa los 13 valores de 0xCD53 a letras: la letra n es la de la tabla de b0:7CDF en (valor + n) & 31
	ld hl,0cd53h		;7cc1   ; 0xCD53 contrasena
	ld c,000h		;7cc4
L_7CC6:
	push bc			;7cc6   ; el valor n + n
	push hl			;7cc7
	ld a,(hl)			;7cc8
	add a,c			;7cc9
	and 01fh		;7cca
	ld e,a			;7ccc   ; DE = A
	ld d,000h		;7ccd
	ld hl,07cdfh		;7ccf   ; su letra en la tabla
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
; DATOS letras_contrasena: Las 32 letras que puede tener la contrasena
;   0x7cdf..0x7cff  (32 bytes)
DATA_letras_contrasena:
	defb 01dh,00fh,000h,004h,012h,01fh,002h,001h,011h,019h,01ah,014h,00eh,01eh,003h,008h	; 7cdf  ................
	defb 007h,00dh,00ah,016h,005h,017h,01bh,01ch,00bh,010h,006h,009h,00ch,013h,015h,018h	; 7cef  ................

; ======================================================================
; CODIGO 0x7cff..0x7dcf  (208 bytes)
; ======================================================================


descifra_contrasena:		; Pasa las 13 letras de 0xCD53 a valores (al reves que b0:7CC1)
	ld hl,0cd53h		;7cff   ; 0xCD53 contrasena
	ld c,000h		;7d02
L_7D04:
	push bc			;7d04   ; la letra n
	push hl			;7d05
	ld a,(hl)			;7d06
	call valor_de_letra		;7d07   ; su valor
	pop hl			;7d0a
	pop bc			;7d0b
	ld (hl),a			;7d0c
	inc hl			;7d0d
	inc c			;7d0e
	ld a,c			;7d0f
	cp 00dh		;7d10
	jr c,L_7D04		;7d12
	ret			;7d14
valor_de_letra:		; A = la posicion de la letra A en la tabla, menos C, & 31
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
contrasena_valida:		; NC si las dos sumas de control cuadran: la de los 12 primeros con el 13 (0xCD5F) y la de los 11 del medio con el primero
	call descifra_contrasena		;7d26   ; descifra_contrasena: Pasa las 13 letras de 0xCD53 a valores
	call suma_12		;7d29   ; suma_12: La suma de los 12 primeros & 31
	ld c,a			;7d2c
	ld a,(0cd5fh)		;7d2d
	cp c			;7d30
	scf			;7d31
	ret nz			;7d32
	call suma_11		;7d33   ; suma_11: La suma de los 11 del medio
	ld c,a			;7d36
	ld a,(0cd53h)		;7d37   ; 0xCD53 contrasena
	cp c			;7d3a
	scf			;7d3b
	ret nz			;7d3c
	xor a			;7d3d
	ret			;7d3e
lee_contrasena:		; Reparte los bits de la contrasena por las variables de la partida (lista de b0:7DCF)
	ld ix,07dcfh		;7d3f
L_7D43:
	call siguiente_variable		;7d43   ; siguiente_variable: La siguiente entrada de la lista
	jr z,L_7D4D		;7d46
	call bits_a_variable		;7d48   ; bits_a_variable: Junta B bits
	jr L_7D43		;7d4b
L_7D4D:
	xor a			;7d4d
	ret			;7d4e
bits_a_variable:		; Junta B bits (de C en cada uno de los bytes de HL) en un byte y lo guarda en DE
	push de			;7d4f
	ld d,000h		;7d50
L_7D52:
	rlc d		;7d52   ; un bit de cada byte de HL
	ld a,(hl)			;7d54
	and c			;7d55
	jr z,L_7D5A		;7d56
	set 0,d		;7d58
L_7D5A:
	inc hl			;7d5a
	djnz L_7D52		;7d5b
	ld a,d			;7d5d   ; el byte montado a DE
	pop de			;7d5e
	ld (de),a			;7d5f
	ret			;7d60
hace_contrasena:		; Monta la contrasena de la partida: los bits de cada variable de la lista de b0:7DCF, las dos sumas y la cifra
	ld hl,0cd53h		;7d61   ; 0xCD53 contrasena
	xor a			;7d64
	ld b,00dh		;7d65   ; 13 bytes
	call rellena		;7d67   ; rellena: B bytes de A desde HL
	ld ix,07dcfh		;7d6a
L_7D6E:
	call siguiente_variable		;7d6e   ; siguiente_variable: La siguiente entrada de la lista
	jr z,L_7D78		;7d71
	call variable_a_bits		;7d73   ; variable_a_bits: Reparte los B bits altos de
	jr L_7D6E		;7d76
L_7D78:
	call suma_11		;7d78   ; suma_11: La suma de los 11 del medio
	ld (0cd53h),a		;7d7b   ; 0xCD53 contrasena
	call suma_12		;7d7e   ; suma_12: La suma de los 12 primeros & 31
	ld (0cd5fh),a		;7d81
	call cifra_contrasena		;7d84   ; cifra_contrasena: Pasa los 13 valores de 0xCD53 a letras
	ret			;7d87
suma_11:		; La suma de los 11 del medio (0xCD54...) & 31
	ld hl,0cd54h		;7d88
	ld b,00bh		;7d8b
	jr L_7D94		;7d8d
suma_12:		; La suma de los 12 primeros & 31
	ld hl,0cd53h		;7d8f   ; 0xCD53 contrasena
	ld b,00ch		;7d92
L_7D94:
	xor a			;7d94
L_7D95:
	add a,(hl)			;7d95
	inc hl			;7d96
	djnz L_7D95		;7d97
	and 01fh		;7d99
	ret			;7d9b
variable_a_bits:		; Reparte los B bits altos de (DE) por los bytes de HL (con la mascara C)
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
siguiente_variable:		; La siguiente entrada de la lista (6 bytes: variable DE, sitio HL, bits B, mascara C); Z al acabar
	ld e,(ix+000h)		;7db3   ; la variable
	ld d,(ix+001h)		;7db6
	ld l,(ix+002h)		;7db9   ; el primer valor de la contrasena
	ld h,(ix+003h)		;7dbc
	ld b,(ix+004h)		;7dbf   ; cuantos bits y su mascara
	ld c,(ix+005h)		;7dc2
	push de			;7dc5
	ld de,00006h		;7dc6
	add ix,de		;7dc9
	pop de			;7dcb
	ld a,d			;7dcc   ; DE = 0: fin de la lista
	or e			;7dcd
	ret			;7dce

; ----------------------------------------------------------------------
; DATOS variables_contrasena: La lista de lo que guarda la contrasena: la
;   variable, el primer valor, cuantos bits y el bit que usa
;   0x7dcf..0x7e25  (86 bytes)
DATA_variables_contrasena:
	defb 074h,0cdh,056h,0cdh,007h,004h	; 7dcf
	defb 076h,0cdh,058h,0cdh,007h,008h	; 7dd5
	defb 075h,0cdh,059h,0cdh,004h,002h	; 7ddb
	defb 077h,0cdh,05ch,0cdh,003h,010h	; 7de1
	defb 0bch,0cch,054h,0cdh,004h,008h	; 7de7
	defb 038h,0cdh,054h,0cdh,003h,001h	; 7ded
	defb 023h,0cdh,05dh,0cdh,002h,004h	; 7df3
	defb 024h,0cdh,054h,0cdh,002h,004h	; 7df9
	defb 025h,0cdh,057h,0cdh,004h,001h	; 7dff
	defb 0f8h,0cch,05dh,0cdh,001h,002h	; 7e05
	defb 028h,0cdh,05eh,0cdh,001h,002h	; 7e0b
	defb 0d2h,0cch,05bh,0cdh,004h,001h	; 7e11
	defb 0d4h,0cch,054h,0cdh,008h,010h	; 7e17
	defb 0d5h,0cch,054h,0cdh,005h,002h	; 7e1d
	defb 000h,000h	; 7e23

; ======================================================================
; CODIGO 0x7e25..0x7e95  (112 bytes)
; ======================================================================


pantalla_contrasena:		; La pantalla de la contrasena: 3 intentos; la de b0:7E95 pone musicas (prueba de sonido)
	call borra_pantalla		;7e25   ; borra_pantalla: Rellena con 0 las 0xBF lineas
	ld hl,0cd53h		;7e28   ; 0xCD53 contrasena
	xor a			;7e2b
	ld b,00dh		;7e2c   ; 13 bytes
	call rellena		;7e2e   ; rellena: B bytes de A desde HL
	ld a,003h		;7e31
	ld (0cd64h),a		;7e33
	call rotulo_contrasena		;7e36   ; rotulo_contrasena: Borra la franja y los mensajes 0x49 y 0x4A
	ld l,04bh		;7e39   ; el mensaje 0x4B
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
	call escribe_contrasena		;7e4d   ; escribe las 13 letras
	ld hl,07e95h		;7e50
	ld b,006h		;7e53
	call compara_contrasena		;7e55   ; es la de las musicas?
	jr z,L_7E7F		;7e58
	call contrasena_valida		;7e5a   ; vale?
	ret nc			;7e5d
L_7E5E:
	call calla_todo		;7e5e   ; calla_todo: Cancion 0 y efecto 0
	ld de,0070dh		;7e61   ; no vale: mensaje 0x4D
	ld l,04dh		;7e64   ; mensaje 0x4D
	call mensaje		;7e66   ; mensaje: Escribe el mensaje L en DE
	ld de,0b868h		;7e69
	call espera_con_rotulo		;7e6c   ; espera_con_rotulo: Espera una tecla con el rotulo parpadeando
	call cifra_contrasena		;7e6f   ; cifra_contrasena: Pasa los 13 valores de 0xCD53 a letras
	ld hl,0cd64h		;7e72   ; un intento menos
	dec (hl)			;7e75
	ld l,04ch		;7e76
	jr nz,L_7E3B		;7e78
	call funde_a_negro		;7e7a   ; funde_a_negro: Fundido de la paleta a negro
	scf			;7e7d   ; acarreo: si
	ret			;7e7e
L_7E7F:
	ld a,001h		;7e7f   ; la de las musicas: la cancion de la 7a letra (1-10)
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
; DATOS contrasena_musicas: Los 6 primeros valores de la contrasena que abre
;   la prueba de musicas
;   0x7e95..0x7e9b  (6 bytes)
DATA_contrasena_musicas:
	defb 00eh,00fh,00ch,01fh,011h,000h	; 7e95

; ======================================================================
; CODIGO 0x7e9b..0x7ffb  (352 bytes)
; ======================================================================


compara_contrasena:		; Z si los B primeros valores de 0xCD53 son los de HL
	ld de,0cd53h		;7e9b   ; 0xCD53 contrasena
L_7E9E:
	ld a,(de)			;7e9e   ; compara uno a uno
	cp (hl)			;7e9f
	ret nz			;7ea0
	inc hl			;7ea1
	inc de			;7ea2
	djnz L_7E9E		;7ea3
	xor a			;7ea5
	ret			;7ea6
escribe_contrasena:		; Bucle de la pantalla: cursor que parpadea, mandos y las letras
	call espera_cuadro		;7ea7   ; espera_cuadro: Espera a la siguiente interrupcion
	ld hl,0cd61h		;7eaa
	inc (hl)			;7ead
	call pinta_cursor		;7eae   ; pinta_cursor: El cursor bajo la letra 0xCD60
	call lee_mandos		;7eb1   ; lee_mandos: Los mandos de este cuadro
	call letra_contrasena		;7eb4   ; letra_contrasena: Accion
	ret c			;7eb7
	ld e,00ah		;7eb8
	call pinta_contrasena		;7eba   ; pinta_contrasena: Las 13 letras desde la fila E
	jr escribe_contrasena		;7ebd
letra_contrasena:		; Accion: la siguiente letra (efecto 0x14), CF tras la 13; salto: la de antes; los lados cambian la letra
	ld a,(0ccabh)		;7ebf   ; 0xCCAB accion pulsada
	or a			;7ec2
	jr z,L_7ED6		;7ec3
	call cursor_a_0		;7ec5   ; cursor_a_0: Reinicia el parpadeo
	ld a,014h		;7ec8   ; efecto 0x14
	call efecto		;7eca   ; efecto: Efecto A en la cuarta pista si esta libre
	ld hl,0cd60h		;7ecd
	inc (hl)			;7ed0
	ld a,(hl)			;7ed1
	cp 00dh		;7ed2
	ccf			;7ed4
	ret			;7ed5
L_7ED6:
	ld a,(0cca9h)		;7ed6   ; 0xCCA9 salto pulsado
	or a			;7ed9
	jr z,L_7EE8		;7eda
	call cursor_a_0		;7edc   ; cursor_a_0: Reinicia el parpadeo
	ld hl,0cd60h		;7edf
	ld a,(hl)			;7ee2
	or a			;7ee3
	ret z			;7ee4
	dec (hl)			;7ee5
	jr L_7EF7		;7ee6
L_7EE8:
	ld a,(0cca6h)		;7ee8   ; 0xCCA6 direccion (0 der, 1 izq, 2 abajo, 3 arriba)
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
	ld hl,0cd63h		;7ef9   ; la cuenta de la repeticion
	dec (hl)			;7efc
	jr nz,L_7EF7		;7efd
	ld hl,0cd62h		;7eff   ; la segunda vez y las siguientes, mas rapido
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
	ld hl,0cd53h		;7f16   ; 0xCD53 contrasena
	add hl,de			;7f19
	ld a,(0cca6h)		;7f1a   ; derecha +1, izquierda -1 (de 0 a 31)
	and 001h		;7f1d
	ld a,0ffh		;7f1f
	jr z,L_7F25		;7f21
	ld a,001h		;7f23
L_7F25:
	add a,(hl)			;7f25   ; la letra + 1 o - 1
	ld (hl),a			;7f26
	jp m,L_7F32		;7f27   ; de 0 a 31 dando la vuelta
	cp 020h		;7f2a
	jr c,L_7EF7		;7f2c
	ld (hl),000h		;7f2e
	jr L_7EF7		;7f30
L_7F32:
	ld (hl),01fh		;7f32
	jr L_7EF7		;7f34
cursor_a_0:		; Reinicia el parpadeo
	xor a			;7f36
	ld (0cd61h),a		;7f37
pinta_cursor:		; El cursor bajo la letra 0xCD60: visible 8 cuadros de cada 16
	ld a,(0cd60h)		;7f3a
	call x_de_letra		;7f3d   ; x_de_letra: D = 0x46 + A * 8 +
	ld h,d			;7f40
	ld l,05bh		;7f41
	ld de,00802h		;7f43
	ld a,(0cd61h)		;7f46
	ld b,0eeh		;7f49
	bit 3,a		;7f4b
	jr nz,L_7F51		;7f4d
	ld b,011h		;7f4f   ; con el byte 0x11
L_7F51:
	call rellena_hmmv		;7f51   ; rellena_hmmv: HMMV
	ret			;7f54
pinta_contrasena:		; Las 13 letras desde la fila E: la letra (de la fila 0xD0) y su raya (de la 0xD8)
	ld hl,0cd53h		;7f55   ; 0xCD53 contrasena
	ld d,000h		;7f58
	call por_8_e		;7f5a   ; por_8_e: E * 8
L_7F5D:
	push de			;7f5d   ; la letra n
	push hl			;7f5e
	ld a,d			;7f5f
	call x_de_letra		;7f60   ; x_de_letra: D = 0x46 + A * 8 +
	call tamano_8		;7f63   ; tamano_8: Ordenes de 8 x 8
	ld a,(hl)			;7f66   ; su dibujo en (valor * 8, 0xD0)
	rlca			;7f67
	rlca			;7f68
	rlca			;7f69
	ld h,a			;7f6a
	ld l,0d0h		;7f6b
	call copia_hmmm		;7f6d   ; copia_hmmm: HMMM
	ld a,002h		;7f70   ; la raya: 2 lineas
	ld (0cc84h),a		;7f72   ; 0xCC84 tamano de la orden del VDP
	ld a,e			;7f75
	add a,008h		;7f76
	ld e,a			;7f78
	ld hl,000d8h		;7f79   ; de (0, 0xD8)
	call copia_hmmm		;7f7c   ; copia_hmmm: HMMM
	pop hl			;7f7f
	pop de			;7f80
	inc hl			;7f81
	inc d			;7f82   ; la siguiente, hasta 13
	ld a,d			;7f83
	cp 00dh		;7f84
	jr c,L_7F5D		;7f86
	ret			;7f88
x_de_letra:		; D = 0x46 + A * 8 + (A & 0xFC): las letras de 4 en 4 con un hueco
	ld c,a			;7f89   ; A * 8
	rlca			;7f8a
	rlca			;7f8b
	rlca			;7f8c
	ld d,a			;7f8d
	ld a,c			;7f8e   ; + (A & 0xFC): un hueco cada 4
	and 0fch		;7f8f
	add a,d			;7f91
	add a,046h		;7f92   ; desde la X 0x46
	ld d,a			;7f94
	ret			;7f95
rotulo_contrasena:		; Borra la franja y los mensajes 0x49 y 0x4A
	ld hl,000d0h		;7f96
	ld de,00010h		;7f99
	ld b,011h		;7f9c   ; con el byte 0x11
	call rellena_hmmv		;7f9e   ; rellena_hmmv: HMMV
	ld l,049h		;7fa1   ; mensaje 0x49
	ld de,0001ah		;7fa3   ; en la casilla (0x00, 0x1A)
	call mensaje		;7fa6   ; mensaje: Escribe el mensaje L en DE
	ld de,0001bh		;7fa9   ; en la casilla (0x00, 0x1B)
	call mensaje		;7fac   ; mensaje: Escribe el mensaje L en DE
	ret			;7faf
menu_principal:		; Los textos del menu: 0x4E y 0x4F (cuatro veces)
	ld de,00012h		;7fb0   ; en la casilla (0x00, 0x12)
	ld l,04eh		;7fb3   ; mensaje 0x4E
	call mensaje		;7fb5   ; mensaje: Escribe el mensaje L en DE
	ld l,04fh		;7fb8
	ld de,00212h		;7fba
	call mensaje_14		;7fbd   ; mensaje_14: El mensaje L en DE con el color 14
	ld de,00115h		;7fc0
	call mensaje_14		;7fc3   ; mensaje_14: El mensaje L en DE con el color 14
	ld de,01512h		;7fc6
	call mensaje_14		;7fc9   ; mensaje_14: El mensaje L en DE con el color 14
	ld de,00b14h		;7fcc   ; en la casilla (0x0B, 0x14)
mensaje_14:		; El mensaje L en DE con el color 14
	ld c,00eh		;7fcf   ; color 14
	call mensaje_color		;7fd1   ; mensaje_color: El mensaje L en DE con el color C
	ret			;7fd4
marco_final:		; El marco del final: los mensajes 0x53, 0x54/0x55 cuatro veces y 0x56
	ld e,00dh		;7fd5
	ld l,053h		;7fd7
	call mensaje_fila		;7fd9   ; mensaje_fila: El mensaje L en
	ld b,004h		;7fdc
L_7FDE:
	push bc			;7fde
	ld l,054h		;7fdf
	call mensaje_fila		;7fe1   ; mensaje_fila: El mensaje L en
	ld l,055h		;7fe4
	call mensaje_fila		;7fe6   ; mensaje_fila: El mensaje L en
	pop bc			;7fe9
	djnz L_7FDE		;7fea
	ld l,056h		;7fec
	call mensaje_fila		;7fee   ; mensaje_fila: El mensaje L en
	ret			;7ff1
mensaje_fila:		; El mensaje L en (2, E) y E + 1
	push de			;7ff2
	ld d,002h		;7ff3
	call mensaje		;7ff5   ; mensaje: Escribe el mensaje L en DE
	pop de			;7ff8
	inc e			;7ff9
	ret			;7ffa

; ----------------------------------------------------------------------
; DATOS relleno_b0: Relleno del final del banco 0
;   0x7ffb..0x8000  (5 bytes)
DATA_relleno_b0:
	defb 000h,000h,000h,000h,0ffh	; 7ffb
