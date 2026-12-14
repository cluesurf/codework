Function Halvings(n)
    Dim steps
    steps = 0
    Do While n > 1
        n = n \ 2
        steps = steps + 1
    Loop
    Halvings = steps
End Function

WScript.Echo Halvings(1)  ' 0
WScript.Echo Halvings(16) ' 4
