%include "asm_io.inc"

segment .data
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

    start_prompt db "Enter the starting position (1-100): ", 0
    end_prompt db "Enter the ending position (1-100): ", 0
    result_message db "The sum of that range is: ", 0
    error_message db "Error: invalid range. Use positions 1 to 100, with start <= end.", 0

segment .bss
    start_pos resd 1
    end_pos   resd 1
    total     resd 1

segment .text
    global asm_main

asm_main:
    pusha

    ; Ask for starting position
    mov eax, start_prompt
    call print_string
    call read_int

    ; Save position
    mov [start_pos], eax

    ; Ask for ending position
    mov eax, end_prompt
    call print_string
    call read_int

    ; Save position
    mov [end_pos], eax

    ; Check start is min 1
    mov eax, [start_pos]
    cmp eax, 1
    jl invalid_range

    ; Check start is max 100
    cmp eax, 100
    jg invalid_range

    ; Check end is min 1
    mov eax, [end_pos]
    cmp eax, 1
    jl invalid_range

    ; Check end is max 100
    cmp eax, 100
    jg invalid_range

    ; Check start is not greater than end
    mov eax, [start_pos]
    cmp eax, [end_pos]
    jg invalid_range

    ; Set pointer to starting array element
    mov esi, [start_pos]
    dec esi
    shl esi, 2
    add esi, array

    ; Calculate how many elements to add
    mov ecx, [end_pos]
    sub ecx, [start_pos]
    inc ecx

    ; Set total 0
    mov dword [total], 0

range_loop:
    ; Add current array element
    mov eax, [esi]
    add [total], eax

    ; Move to next element
    add esi, 4

    ; Repeat for remaining
    loop range_loop

    ; Display result
    mov eax, result_message
    call print_string

    mov eax, [total]
    call print_int
    call print_nl

    jmp program_finished

invalid_range:
    mov eax, error_message
    call print_string
    call print_nl

program_finished:
    popa
    mov eax, 0
    ret
