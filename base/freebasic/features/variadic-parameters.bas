Function sumAll Cdecl (ByVal count As Integer, ...) As Integer
    Dim As cva_list args
    cva_start(args, count)
    Dim As Integer total = 0
    For i As Integer = 1 To count
        total += cva_arg(args, Integer)
    Next
    cva_end(args)
    Return total
End Function

Print sumAll(4, 1, 2, 3, 4)
