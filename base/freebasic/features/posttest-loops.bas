Function count_digits(ByVal n As Integer) As Integer
    Dim As Integer digits = 0
    Do
        n = n \ 10
        digits += 1
    Loop While n > 0
    Return digits
End Function

Print count_digits(0), count_digits(4096)
