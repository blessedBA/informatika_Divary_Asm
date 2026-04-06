%include "st_io.inc"

global _start

section .data
    x   dd 0
    y   dd 25
    t   dd 19
    xp  dd 0
    nl  db 10

section .text
_start:
    mov eax, t
    mov [xp], eax

    mov ebx, [xp]
    mov eax, [ebx]
    mov [x], eax

    mov eax, [y]
    mov [ebx], eax

    SIGNINT [x]
    PUTCHAR ' '
    PUTCHAR ' '
    PUTCHAR ' '
    mov eax, [ebx]
    SIGNINT eax
    PUTCHAR [nl]

    FINISH