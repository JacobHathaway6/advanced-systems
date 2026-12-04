%include "asm_io.inc"

segment .data
    ; Array
    array dd 1,2,3,4,5,6,7,8,9,10
          dd 11,12,13,14,15,16,17,18,19,20
          dd 21,22,23,24,25,26,27,28,29,30
          dd 31,32,33,34,35,36,37,38,39,40
          dd 41,42,43,44,45,46,47,48,49,50
          dd 51,52,53,54,55,56,57,58,59,60
          dd 61,62,63,64,65,66,67,68,69,70
          dd 71,72,73,74,75,76,77,78,79,80
          dd 81,82,83,84,85,86,87,88,89,90
          dd 91,92,93,94,95,96,97,98,99,100

    message db "The sum of the array is: ", 0

segment .text
    global asm_main

asm_main:
    pusha

    ; EAX will hold total
    mov eax, 0

    ; ESI points to first array element
    mov esi, array

    ; ECX counts how many elements remain
    mov ecx, 100

sum_loop:
    ; Add current array element to total
    add eax, [esi]

    ; Move to next integer (4 bytes)
    add esi, 4

    ; Decrease ECX, repeat if not zero
    loop sum_loop

    ; Print message
    mov ebx, eax
    mov eax, message
    call print_string

    ; Print total
    mov eax, ebx
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret
