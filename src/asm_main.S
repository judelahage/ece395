.text
    .globl asm_main

asm_main:
    li   a1, 0x80000000
    li   t2, 7
    li   t1, 0

loop:
    li   t3, 5
    beq  t1, t3, done
    slli t4, t1, 2
    add  t5, a1, t4
    sw   t2, 0(t5)
    addi t1, t1, 1
    j    loop

done:
    ret