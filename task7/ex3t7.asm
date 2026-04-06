%include "st_io.inc"

section .data
        a dd 12, 24, 36, 48, 60, 72

global _start

section .text

_start:
        GETSIG ecx
        lea esi, [a + ecx * 4]
        mov eax, [a + ecx * 4]
        SIGNINT eax
        PUTCHAR 0xa
        
        mov ebx, [a + ecx * 4 + 4]
        SIGNINT ebx 
        PUTCHAR 0xa

        sub eax, ebx
        mov edx, eax
        
        SIGNINT edx
        PUTCHAR 0xa
        SIGNINT esi 
        PUTCHAR 0xa

        FINISH

        