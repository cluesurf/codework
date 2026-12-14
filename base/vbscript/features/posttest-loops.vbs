Function CountDigits(n)
    Dim digits
    digits = 0
    Do
        n = n \ 10
        digits = digits + 1
    Loop While n > 0
    CountDigits = digits
End Function

WScript.Echo CountDigits(0)   ' 1
WScript.Echo CountDigits(345) ' 3
