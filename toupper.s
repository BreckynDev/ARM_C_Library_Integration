        .data
letter: .byte   'g'
str:    .asciz  "Orginal: %c, Uppercase: %c\n"
        .align  2

        .text
        .globl main

main:   stmfd   sp!, {lr}

        ldr     r0, =letter
        ldrb    r0, [r0]
        bl      toupper

        mov     r2, r0
        ldr     r1, =letter
        ldrb    r1, [r1]
        ldr     r0, =str
        bl printf

        ldmfd   sp!, {lr}
        mov     r0, #0
        mov     pc, lr
        .end