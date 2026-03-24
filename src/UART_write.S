.section .text
.align 2
.globl UART_write

#include "memoryMap.inc"
#include "UART.inc"

UART_write:
    addi sp, sp, -16
    # allocate a stack frame, moves the stack up by 16 bits
    sw ra, 12(sp)

    li t0, UART_CTRL_ADDR # load UART base address
    tx_wait:
    lw t1, UART_txdata(t0) # load txdata register
    li t2, 0x80000000 # create mask to isolate full bit (bit 31)
    and t3, t1, t2
    # AND the txdata value and mask to check if TX FIFO is full
    bnez t3, tx_wait # if full bit is set, wait and try again
    # TX FIFO has space, write the character
    sw a0, UART_txdata(t0) # store the character into txdata register

    lw ra, 12(sp) # load the return address
    addi sp, sp, 16 # deallocate the stack
    ret
