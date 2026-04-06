%include "st_io.inc"

section .bss
    label resd 1

section .text
global _start

_start:
            mov eax, if1
            jmp eax

if1:
            mov ebx, 0x01
            SIGNINT ebx
            
            mov [label], dword if2
            ;jmp [label]

            mov ebx, label
            jmp [ebx]

if2:
            mov ebx, 0x02
            SIGNINT ebx
            FINISH