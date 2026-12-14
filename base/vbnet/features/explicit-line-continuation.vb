Imports System

Module Program
    Function ComputeContinuedTotal() As Integer
        Dim total As Integer = 10 _
            + 20 _
            + 30
        Return total
    End Function

    Sub Main()
        Console.WriteLine(ComputeContinuedTotal())
    End Sub
End Module
