%include "asm_io.inc"

segment .data
    name_prompt db "Enter your name: ", 0
    number_prompt db "How many times should I welcome you? ", 0

    welcome_msg db "Welcome, ", 0
    error_msg db "Error: number must be greater than 50 and less than 100.", 0

segment .bss
    name_buffer resb 64
    name_length resd 1
    repeat_count resd 1

segment .text
    global asm_main

asm_main:
    pusha

    ; Name input
    mov eax, name_prompt
    call print_string

    ; EBX will count the characters in the name maybe
    mov ebx, 0

read_name:
    ; Read one character from the keyboard
    call read_char

    ; Enter is character 10
    cmp eax, 10
    je name_finished

    ; Only store the first 63 characters
    cmp ebx, 63
    jge read_name

    ; Store the character in the name buffer
    mov [name_buffer + ebx], al

    ; Move to the next position
    inc ebx
    jmp read_name

name_finished:
    ; Add a zero byte at end of string
    mov byte [name_buffer + ebx], 0

    ; Ask how many times to print the welcome message
    mov eax, number_prompt
    call print_string
    call read_int

    ; number is greater than 50
    cmp eax, 50
    jle invalid_number

    ; number is less than 100
    cmp eax, 100
    jge invalid_number

    mov [repeat_count], eax

welcome_loop:
    mov eax, welcome_msg
    call print_string

    mov eax, name_buffer
    call print_string

    call print_nl

    dec dword [repeat_count]

    cmp dword [repeat_count], 0
    jne welcome_loop

    jmp program_finished

invalid_number:
    mov eax, error_msg
    call print_string
    call print_nl

program_finished:
    popa
    mov eax, 0
    ret
