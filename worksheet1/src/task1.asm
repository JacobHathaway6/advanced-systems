%include "asm_io.inc"

section .data
    ; My Stored Values
    number1 dd 10
    number2 dd 20

section .text
    global asm_main

asm_main:
    ; Function
    enter 0, 0
    pusha

    ; Load the first number into EAX
    mov eax, [number1]

    ; Add the second number to EAX
    add eax, [number2]

    call print_int
    call print_nl

    ; Restore the registers
    popa

    mov eax, 0
    leave
    ret
