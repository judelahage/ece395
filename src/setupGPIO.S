.section .text
.align 2
.globl setupGPIO

#include "memoryMap.inc"
#include "GPIO.inc"


setupGPIO:
addi sp, sp, -16
# allocate a stack frame, moves the stack up by 16 bits
sw ra, 12(sp)

li t0, GPIO_CTRL_ADDR # load GPIO base address
li t1, GPIO_RGB_PINS # get RGB pins offset
li t2, PIN_2 # load pin 2 offset
or t1, t1, t2 # combine RGB pins + pin 2
sw t1, GPIO_OUTPUT_EN(t0) # enable output on RGB pins and pin 2
sw t1, GPIO_OUTPUT_XOR(t0) # set XOR so pins are active high
sw x0, GPIO_OUTPUT_VAL(t0) # clear all output values

lw ra, 12(sp) # return the return address
addi sp, sp, 16 # deallocate the stack
ret