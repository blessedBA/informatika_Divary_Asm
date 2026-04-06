%include "st_io.inc"
global _start

section .data
    x dd -7
    y dd 0

section .text
_start:

    GETSIG [x]
    mov eax, [x]

    cmp eax, 0
    jl  less_zero

    cmp eax, 100
    jle in_range

    ; x > 100
    mov [y], eax
    jmp finish

less_zero:
    neg eax
    mov [y], eax
    jmp finish

in_range:
    imul eax, eax       ; eax = x*x
    mov [y], eax

finish:
    SIGNINT [y]
    FINISH 