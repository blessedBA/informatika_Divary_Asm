%include "st_io.inc"

global _start

section .data
    ain dd 0
    bin dd 0

    a   dw 0
    b   dw 0
    t   dw 0
    r   dd 0

    nl  db 10

section .text
_start:
    PRINT "a = "
    GETSIG [ain]
    PUTCHAR [nl]

    PRINT "b = "
    GETSIG [bin]
    PUTCHAR [nl]

    mov ax, [ain]
    mov [a], ax

    mov ax, [bin]
    mov [b], ax

    mov ax, [a]
    sub ax, [b]
    mov [t], ax

    mov ax, [a]
    add ax, [b]

    imul word [t]

    mov [r], ax
    mov [r+2], dx

    PRINT "r = "
    SIGNINT [r]
    PUTCHAR [nl]

    FINISH