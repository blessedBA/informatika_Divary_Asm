%include "st_io.inc"


section .text

global _start


_start:         

            movzx eax, byte [a]
            mov [b], eax

            FINISH            




section .data

a db 'a'
b dq  0x543