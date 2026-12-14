Option Explicit

Public Function CountDigits(ByVal n As Long) As Long
    Dim digits As Long
    Do
        n = n \ 10
        digits = digits + 1
    Loop While n > 0
    CountDigits = digits
End Function
