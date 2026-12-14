BITS 64
%macro CLASSIFY_SIGN 1
%if %1 > 0
    db "positive", 0
%elif %1 < 0
    db "negative", 0
%else
    db "zero", 0
%endif
%endmacro

section .rodata
label_pos:  CLASSIFY_SIGN 7
label_zero: CLASSIFY_SIGN 0
label_neg:  CLASSIFY_SIGN -3
