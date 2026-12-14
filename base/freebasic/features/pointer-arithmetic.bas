Dim As Integer values(0 To 3) = {10, 20, 30, 40}
Dim As Integer Ptr p = @values(0)
Dim As Integer third = *(p + 2)
Dim As Integer span = (p + 3) - p
Print third, span
