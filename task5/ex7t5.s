%include "st_io.inc"

global _start

section .data
    a       db 7
    b       db -4
    c       db 6
    d       dw 21
    ten     dw 10

    term1   dd 0
    nl      db 10

section .bss
    z       resd 1

section .text
_start:
    ; ---------- term1 = 10*a / (a+b) ----------
    movsx ax, byte [a]
    imul word [ten]          ; DX:AX = 10*a

    movsx bx, byte [a]
    movsx cx, byte [b]
    add bx, cx               ; BX = a+b

    idiv bx                  ; AX = term1
    cwde
    mov [term1], eax

    ; ---------- term2 = 10*b / (c+d) ----------
    movsx ax, byte [b]
    imul word [ten]          ; DX:AX = 10*b

    movsx bx, byte [c]
    add bx, [d]              ; BX = c+d

    idiv bx                  ; AX = term2
    cwde

    add eax, [term1]
    mov [z], eax

    PRINT "z = "
    SIGNINT [z]
    PUTCHAR [nl]

    FINISH