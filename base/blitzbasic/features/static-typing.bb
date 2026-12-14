Function LineTotal%(unitPrice%, quantity%)
    Return unitPrice% * quantity%
End Function

Local total% = LineTotal%(15, 3)
Print total% ; 45
