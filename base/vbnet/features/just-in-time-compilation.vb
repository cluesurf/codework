' RyuJIT tiers hot loops from Tier-0 to optimized native machine code at runtime.
Imports System

Module Program
    Function SumStep(limit As Integer) As Long
        Dim total As Long = 0
        For value As Integer = 1 To limit
            total += value
        Next
        Return total
    End Function

    Sub Main()
        Console.WriteLine(SumStep(100_000))
    End Sub
End Module
