Local maskA% = %1100
Local maskB% = %1010
Print maskA% And maskB%           ; 8  (%1000)
Print maskA% Or maskB%            ; 14 (%1110)
Print maskA% Xor maskB%           ; 6  (%0110)
Print (Not maskA%) And %1111      ; 3  (%0011)
