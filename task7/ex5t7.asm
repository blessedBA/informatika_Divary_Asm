%include "st_io.inc"

section .data
    arr dd  5, -2, 7, -9, 1, -4, 8, 3, -6, 2
        dd -1, 10, -11, 12, -13, 14, 15, -16, 17, +18

global _start

section .text

_start:
    GETSIG ebx
    cmp ebx, 20
    jae done              

    lea esi, [arr + 4 * ebx] 
    mov ecx, 20
    sub ecx, ebx           

    xor eax, eax           

loop:
    mov edx, [esi]
    test edx, edx
    jns next               
    add eax, edx           

next:
    lea esi, [esi + 4]     
    loop loop

done:
    SIGNINT eax
    PUTCHAR 0xa

    FINISH