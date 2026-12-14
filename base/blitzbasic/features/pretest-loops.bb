Function Halvings%(n%)
    Local count% = 0
    While n% > 1
        n% = n% / 2
        count% = count% + 1
    Wend
    Return count%
End Function

Print Halvings%(1)  ; 0
Print Halvings%(16) ; 4
