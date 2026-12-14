; Shl = left shift, Sar = arithmetic right, Shr = logical right
Local leftShift% = 3 Shl 2
Local arithRight% = (-16) Sar 2
Local logicRight% = (-16) Shr 2
Print leftShift%  ; 12
Print arithRight% ; -4
Print logicRight% ; 1073741820
