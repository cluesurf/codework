Imports System

Module Program
    Sub BumpSlot(counts As Integer(), getIndex As Func(Of Integer))
        counts(getIndex()) += 5
    End Sub

    Sub Main()
        Dim counts As Integer() = {10, 20}
        Dim callCounter As Integer = 0
        BumpSlot(counts, Function()
                             callCounter += 1
                             Return 1
                         End Function)
        Console.WriteLine($"[{counts(0)}, {counts(1)}], calls={callCounter}")
    End Sub
End Module
