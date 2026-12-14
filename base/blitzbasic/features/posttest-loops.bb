Function CountDigits%(n%)
    Local digits% = 0
    Repeat
        digits% = digits% + 1
        n% = n% / 10
    Until n% = 0
    Return digits%
End Function

Print CountDigits%(0)   ; 1
Print CountDigits%(409) ; 3
