    .data

buf:             .byte  '________________________________'
input:           .word  0x80
output:          .word  0x84

    .text
    .org 0x100

_start:
    @p input b!
    1 a!

    read_line
    if continue

    -858993460
    @p output a! !
    halt

read_line:
    30 >r
read_loop:
    @b
    dup 10 xor
    if line_end
    store
    next read_loop
    @b 10 xor
    ;
line_end:
    drop
    r> drop
    0
    ;

store:
    @
    dup 0xFF and xor
    xor
    !+
    ;

continue:
    reverse
    print
    halt

reverse:
    a -1 +
    dup 0 a!
    store
    dup 2/
    dup if skip
    -1 + >r
    1 a!
reverse_loop:
    dup b!
    @b @
    over over xor 0xFF and
    dup >r
    xor
    !+
    r> xor
    !b
    -1 +
    next reverse_loop
    drop
    ;

skip:
    drop drop
    ;

print:
    @p output b!
    0 a! @ 0xFF and
    dup if end
    -1 + >r
    1 a!
print_loop:
    @+ 0xFF and
    !b
    next print_loop
    ;
end:
    drop
    ;