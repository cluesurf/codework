Dim As Integer Ptr buf = Allocate(4 * SizeOf(Integer))
buf[0] = 5: buf[1] = 10: buf[2] = 15: buf[3] = 20
Dim As Integer total = 0
For i As Integer = 0 To 3
    total += buf[i]
Next i
Deallocate(buf)
buf = 0
Print total
