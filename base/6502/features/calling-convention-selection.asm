; Export C-ABI __fastcall__ routine adding two 16-bit integers
        .export _add_integers
        .import popax
TMP = $00
_add_integers:
        sta TMP         ; right low byte
        stx TMP+1       ; right high byte
        jsr popax       ; pop left into A/X
        clc
        adc TMP
        pha
        txa
        adc TMP+1
        tax
        pla             ; return 16-bit sum in A/X (19 + 23 = 42)
        rts
