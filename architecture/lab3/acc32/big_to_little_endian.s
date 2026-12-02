    .data

input_addr:      .word  0x80
output_addr:     .word  0x84

x:               .word  0
y:               .word  0

mask:            .word  0x000000ff
pointer:         .word  0x01000000
const_100:       .word  0x00000100


    .text

_start:
    load         input_addr
    load_acc
    store        x

loop:
    and          mask
    mul          pointer
    add          y
    store        y

    load         x
    div          const_100
    store        x

    beqz         done

    load         pointer
    div          const_100
    beqz         done
    store        pointer

    load         x
    jmp          loop

done:
    load         y
    store_ind    output_addr
    halt