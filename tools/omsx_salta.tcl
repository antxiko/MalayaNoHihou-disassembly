# omsx_salta.tcl - en openMSX: empieza una partida, y en el cuadro 2600 salta a la entrada del mundo $MALAYA_SALTA
# (hex) como el selector secreto (b1:BF2F: HL = la entrada) desde el principio del bucle (b0:41BA). Despues cuenta
# cuantas veces pasa el bucle en 300 cuadros, apunta el PC y hace la captura. Salida en $MALAYA_DIR/salta.txt.
# sin ventana, sin limite de velocidad y en silencio
set renderer none
set throttle off
set mute on
set ::dir $::env(MALAYA_DIR)
set ::dest [expr "0x$::env(MALAYA_SALTA)"]
set ::cuadro 0
set ::empezado 0
set ::armado 0
set ::saltado 0
set ::bucles 0
debug set_bp 0x4026 {} { set ::empezado 1 }
set ::donde {}
proc cada_cuadro {} {
    if {!$::empezado} return
    incr ::cuadro
    if {$::saltado && $::cuadro > $::saltado + 280} {
        set sp [reg sp]
        lappend ::donde [format %04X [expr {[debug read memory $sp] | ([debug read memory [expr {$sp + 1}]] << 8)}]]
    }
    if {$::cuadro == 300} { keymatrixdown 8 1; after time 0.1 "keymatrixup 8 1" }
    if {$::cuadro == 2600} { set ::armado 1 }
    if {$::saltado && $::cuadro == $::saltado + 300} {
        set f [open "$::dir/salta.txt" a]
        puts $f "entrada [format %04X $::dest] bucles $::bucles cuadro $::cuadro interrumpido en [lsort -unique $::donde]"
        close $f
        exit
    }
    if {$::cuadro > 4000} { exit }
}
debug set_bp 0x0038 {} cada_cuadro
debug set_bp 0x41BA {} {
    if {$::saltado} { incr ::bucles; return }
    if {$::armado} {
        reg hl $::dest
        reg pc 0xBF2F
        set ::saltado $::cuadro
        set f [open "$::dir/salta.txt" w]
        puts $f "salto a [format %04X $::dest] en el cuadro $::cuadro"
        close $f
    }
}
# por tiempo emulado: si el juego se para (sin interrupciones), se apunta como esta
after time 120 {
    set f [open "$::dir/salta.txt" a]
    puts $f "a los 120 s: cuadros $::cuadro, bucles tras el salto $::bucles, pc [format %04X [reg pc]], iff [debug read {CPU regs} 26]"
    close $f
    exit
}
