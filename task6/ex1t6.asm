%include "st_io.inc"
global _start
section .text

_start:

m:      mov eax, 10
        jmp l
        mov eax, 0
        mov ebx, 0
l:      mov cx, 3
        jmp m