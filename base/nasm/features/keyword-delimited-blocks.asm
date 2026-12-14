section .rodata
%macro CLASSIFY_SIGN 1
    %if (%1) > 0
        db "positive", 0
    %elif (%1) < 0
        db "negative", 0
    %else
        db "zero", 0
    %endif
%endmacro

res_pos:  CLASSIFY_SIGN 7
res_neg:  CLASSIFY_SIGN -2
res_zero: CLASSIFY_SIGN 0
