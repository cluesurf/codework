Option _Explicit

Print CountDigits&(0)
Print CountDigits&(12345)
End

Function CountDigits& (n As Long)
    Dim current As Long, digits As Long
    current = Abs(n)
    digits = 0
    Do
        digits = digits + 1
        current = current \ 10
    Loop While current > 0
    CountDigits& = digits
End Function
