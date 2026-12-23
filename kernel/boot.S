.section ".text.boot"

.global _start
_start:
    mov x2, #64
    b Halt

Halt:
    wfe
    b Halt            