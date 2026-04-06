%include "st_io.inc"

global _start

section .data
    n      dd 0     
    day    dd 0
    month  dd 0

section .text
_start:
    GETSIG [n]
    mov eax, [n]
    xor edx, edx
    mov ebx, 12
    div ebx            

    cmp edx, 0
    jne month_not_12
    mov dword [month], 12
    jmp calc_day

month_not_12:
    mov [month], edx

calc_day:
    mov eax, [n]
    sub eax, [month]
    xor edx, edx
    mov ebx, 12
    div ebx
    mov [day], eax

finish:
    SIGNINT [day]
    PUTCHAR ':'
    SIGNINT [month]
    FINISH