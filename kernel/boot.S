.section ".text.boot"

.global _start
_start:
    // need to check if in EL1, if not change there, QEMU should be in EL1 to start 
    // if in EL1 lets stop interrupts using msr daif, x0 , x0 = 0x3c0
    // then check SPSel to see which stack ptr its using SP_EL1 not SP_EL0
    // then we can set the stack pointer to the top of the stack of reserved space
    ldr x0, =_stack_top
    mov sp, x0
    mov x2, #64
    bl kmain
    b Halt

Halt:
    wfe
    b Halt            