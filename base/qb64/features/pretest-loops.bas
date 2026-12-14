Option _Explicit

Print Halvings&(16)
Print Halvings&(1)
End

Function Halvings& (n As Long)
    Dim current As Long, steps As Long
    current = n
    steps = 0
    While current > 1
        current = current \ 2
        steps = steps + 1
    Wend
    Halvings& = steps
End Function
