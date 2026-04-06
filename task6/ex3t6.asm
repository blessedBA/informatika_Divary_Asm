%include "st_io.inc"

section .data
    x dd 0
    y dd 0

section .bss
    l1 resd 1
    l2 resd 1
    l3 resd 1
    l4 resd 1
    
section .text
global _start

_start:
            mov eax, label1
            mov [l1], eax       
            mov eax, label2
            mov [l2], eax
            mov eax, label3
            mov [l3], eax
            mov eax, label4
            mov [l4], eax

            GETSIG [x]
            mov eax, [x]
            jmp dword [l1 + eax*4]

label1:
            mov [y],dword 10
            jmp end

label2:
            mov [y],dword 20
            jmp end

label3:
            mov [y],dword 30
            jmp end

label4:
            mov [y],dword 40
            jmp end


end:
            SIGNINT [y]
            FINISH