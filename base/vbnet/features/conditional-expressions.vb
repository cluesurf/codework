Imports System

Module Program
    Function Classify(temperature As Integer) As String
        Dim tier As String = If(temperature >= 30, "hot", If(temperature >= 15, "mild", "cold"))
        Return tier
    End Function

    Sub Main()
        Console.WriteLine(Classify(32))
        Console.WriteLine(Classify(20))
        Console.WriteLine(Classify(5))
    End Sub
End Module
