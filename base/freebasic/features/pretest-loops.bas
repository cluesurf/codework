Function halvings(ByVal n As Integer) As Integer
    Dim As Integer steps = 0
    While n > 1
        n = n \ 2
        steps += 1
    Wend
    Return steps
End Function

Print halvings(1), halvings(16)
