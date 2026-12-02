# Malaya no Hihou (Pony Canyon, 1988, MSX2) - desensamblado
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que
# vuelve a dar la ROM byte a byte -> las comprobaciones que el reensamblado NO
# cubre.
#
# Es un MegaROM de 128 KB con mapper ASCII de 16 KB: 8 bancos. El 0 se queda fijo
# en 0x4000 y los 1-7 se turnan en 0x8000 (tools/cartucho.py). Cada banco es un
# modulo (b0..b7) con su org, su trazado, sus notas y su listado.
# tools/bancos.py traza los ocho a la vez porque las llamadas del banco 0 a la
# ventana de 0x8000 van al banco que se puso antes (b0:453C, o el 1 con b0:45D4).
#
# La ROM no se distribuye. Hace falta en la raiz como malaya.rom, y
# `make comprueba` verifica el sha256.

ROM      = malaya.rom
SHA      = c43f5cfc180393a15063655855cbf81b2fdc4c0b6b14a51b592979b0f3c084e4
SRC      = src
WORK     = work
TITULO   = MALAYA NO HIHOU - Pony Canyon (1988) - MSX2 - MegaROM de 128 KB (ASCII 16 KB)
BANCOS   = 0 1 2 3 4 5 6 7
ORG_0 = 0x4000
ORG_1 = 0x8000
ORG_2 = 0x8000
ORG_3 = 0x8000
ORG_4 = 0x8000
ORG_5 = 0x8000
ORG_6 = 0x8000
ORG_7 = 0x8000
ORG    = $(ORG_$(1))

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Malaya no Hihou (Pony Canyon, 1988) para MSX2, 131072 bytes exactos."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b0.bin: $(ROM)
	@mkdir -p $(WORK)
	python3 -c "d=open('$(ROM)','rb').read(); [open('$(WORK)/b%d.bin'%b,'wb').write(d[b*0x4000:(b+1)*0x4000]) for b in range(8)]"

# El trazado de los ocho bancos (y las llamadas que cruzan el mapper).
trace: $(WORK)/b0.bin
	python3 tools/bancos.py

define REGLA_LISTADO
$(SRC)/malaya_b$(1).asm: $(SRC)/b$(1).notes tools/mkasm.py
	python3 tools/mkasm.py $(WORK)/b$(1).bin $(call ORG,$(1)) $(WORK)/b$(1).trace.json \
	        $(SRC)/b$(1).notes $(WORK)/msx.sym $(SRC)/malaya_b$(1).asm \
	        "$(TITULO) - banco $(1) (se ejecuta en $(call ORG,$(1)))"
endef
$(foreach b,$(BANCOS),$(eval $(call REGLA_LISTADO,$(b))))

listado: trace
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 -c "print('0x4000' if $$b == 0 else '0x8000')"` \
	        $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes $(WORK)/msx.sym $(SRC)/malaya_b$$b.asm \
	        "$(TITULO) - banco $$b" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a
# sus 16384 bytes, y los ocho concatenados dan la ROM entera.
verify: $(WORK)/b0.bin
	@for b in $(BANCOS); do \
	  sh tools/verify_build.sh $(SRC)/malaya_b$$b.asm $(WORK)/b$$b.bin \
	     `python3 -c "print('0x4000' if $$b == 0 else '0x8000')"` $(WORK)/b$$b.out.bin || exit 1; \
	done
	@cat $(foreach b,$(BANCOS),$(WORK)/b$(b).out.bin) > $(WORK)/reensamblada.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado de cartucho entero se haya quedado viejo frente a lo
# declarado (src/bN.entries, tools/cartucho.py). Se vuelve a trazar y los listados tienen que salir iguales.
sanity: $(WORK)/b0.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py | tail -1

densidad:
	@for b in $(BANCOS); do \
	  echo "-- b$$b"; python3 tools/densidad.py $(SRC)/malaya_b$$b.asm | tail -2; \
	done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@python3 -m unittest discover -s tests -v

# ---------------------------------------------------------------------------
# La web: las paginas en markdown las escribe tools/paginas_web.py desde lo medido; GitHub Pages las convierte con
# Jekyll (tools/jekyll.py escribe su configuracion y plantillas); la portada la monta make_web.py.
# Necesitan PIL y lameenc: el python de Programs. Los GIF los graba tools/gif_juego.py y los MP3 tools/musica.py.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
imagenes: $(ROM)
	$(PYIMG) tools/paginas_web.py imagenes

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	$(PYIMG) tools/paginas_web.py paginas
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

clean:
	rm -f $(WORK)/b*.trace.json $(WORK)/b*.blocks $(WORK)/b*.out.bin $(WORK)/reensamblada.rom

.PHONY: all comprueba trace listado verify sanity densidad test clean imagenes web
