    .data
input:      .word  0x80          
output:     .word  0x84

    .text
    .org    0x88

_start:
    movea.l 0x1000,     A7
    movea.l input,      A6
    movea.l (A6),       A6
    movea.l output,     A5
    movea.l (A5),       A5
    clr.l   D7    
    clr.l   D6    
    clr.l   D5    
    clr.l   D4
    jsr function
    halt


function:
    link A1, -64
cycle:
    move.l  (A6),       D7

    cmp.l   0xA,      D7
    beq     stop
    add.l   1,          D4
    cmp.l   0x40,       D4
    beq     overflow

    cmp.l   0x28,       D7
    beq     round_br1
    cmp.l   0x29,       D7
    beq     round_br2
    cmp.l   0x5B,       D7
    beq     squere_br1
    cmp.l   0x5D,       D7
    beq     squere_br2
    cmp.l   0x7B,       D7
    beq     curly_br1
    cmp.l   0x7D,       D7
    beq     curly_br2
    cmp.l   0x0,        D7
    jmp     cycle


check:
    bmi cl_err
    move.l (A7)+,   D6
    cmp.l   D7,     D6
    beq cycle

cl_err:
    move.b  1,  D5
    jmp cycle


round_br1:
    add.l   1,  D0
    move.l  D7, -(A7)
    jmp cycle
round_br2:
    sub.l   1,  D7
    sub.l   1,  D0
    jmp check

squere_br1: 
    add.l   1,  D1
    move.l  D7, -(A7)         
    jmp cycle
squere_br2: 
    sub.l   2,  D7
    sub.l   1,  D1
    jmp check

curly_br1:  
    add.l   1,  D2
    move.l  D7, -(A7)      
    jmp cycle
curly_br2:  
    sub.l   2,  D7
    sub.l   1,  D2
    jmp check


overflow:
    unlk A1
    move.l  0xCCCCCCCC, (A5)
    rts

err:
    move.l  -1,         (A5)
    rts    

stop:
    unlk A1

    cmp.l   0x0,    D0
    bne     err
    cmp.l   0x0,    D1
    bne     err
    cmp.l   0x0,    D2
    bne     err

    cmp.l   1,          D5
    beq     err
    move.l  1,         (A5)

    rts