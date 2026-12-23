MEMORY{
    RAM (rwx) : ORIGIN = 0x40000000, LENGTH = 128M
}

STACK_SIZE = 0x10000;       /* 64 KB */

SECTIONS{
    . = 0x40200000;
    .text : { 
        *(.text.boot)
        *(.text*)
    } > RAM

    .stack (NOLOAD) : {
        . = ALIGN(16);
        _stack_bottom = .;
        . = . + STACK_SIZE;
        . = ALIGN(16);
        _stack_top = .;
    } > RAM
}