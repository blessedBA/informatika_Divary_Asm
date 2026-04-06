%include "st_io.inc"

section .data
a dd 1
b dd 1
c dd 3

global _start

section .text

_start:
            GETSIG [a]
            GETSIG [b]

            mov eax, [a]
            mov ebx, [b]

            ;lea edx, [ebx + eax * 8 + 14]       
            ;lea esi, [edx + eax * 2]
            ;mov [c], esi
;
            ;SIGNINT [c]
            ;PUTCHAR 0xa

            ; b)

            lea edx, [eax + eax * 2]
            lea esi, [ebx + edx * 8 - 15]
            mov [c], esi

            SIGNINT [c]
            PUTCHAR 0xa


            FINISH