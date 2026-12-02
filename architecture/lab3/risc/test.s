    .text
    .org 0x88

_start:
    addi t0, zero, 10
    addi t1, zero, 0x80
    lw   a0, 0(t1)

    slti a4, a0, 0
    beqz a4, loop

    sub a0, zero, a0

loop:
    rem  a1, a0, t0
    div  a0, a0, t0
    add  a2, a1, a2

    bnez a0, loop

done:
    addi t0, zero, 0x84
    sw   a2, 0(t0)
    halt