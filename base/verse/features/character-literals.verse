# char holds a UTF-8 code unit; char32 holds a Unicode scalar value.
CodePointChar(Ch : char) : int =
    if (Ch = 'A') then 65 else 0

CodePointScalar(Ch : char32) : int =
    if (Ch = 'Ω') then 937 else 0

InspectCharacters() : tuple(int, int) =
    Letter : char = 'A'
    Omega : char32 = 'Ω'
    (CodePointChar(Letter), CodePointScalar(Omega))
