%include "st_io.inc"

global _start

section .text

_start:
    GETSIG eax        
    xor ebx, ebx        
    mov ecx, 10         

sumDigits:
    xor edx, edx        
    div ecx             
    add ebx, edx        

    test eax, eax
    jnz sumDigits

    SIGNINT ebx
    PUTCHAR 0xa

    FINISH