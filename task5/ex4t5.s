%include "st_io.inc"

global _start

section .data
    x   dd -2147483645
    nl db 10

section .text

_start:
    add byte [x],   1
    adc byte [x+1], 0
    adc byte [x+2], 0
    adc byte [x+3], 0

    SIGNINT [x]
    PUTCHAR [nl]

    FINISH
    
    ; для пункта б все то же самое, отличается только интерпретация вывода