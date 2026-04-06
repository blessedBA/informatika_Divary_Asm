%include "st_io.inc"

section .data
    x dd 0
    found dd 0

section .text
global _start

_start:
            GETUN [x]
            mov eax, [x]

check_again:
            xor edx, edx
            mov ebx, 10
            div ebx

            cmp edx, 5
            je founded
            
            test eax, eax
            jnz check_again
            PUTCHAR 'N'
            FINISH
            


founded:
            PUTCHAR 'Y'
            FINISH