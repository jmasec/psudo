SECTIONS{
    . = 0x40200000;
    .text : { 
        *(.text.boot)
        *(.text*)
    }
}