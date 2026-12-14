Imports System
Imports System.Collections.Generic

Module Program
    Sub Main()
        Dim scores As New Dictionary(Of String, Integer) From {
            {"ada", 95},
            {"lin", 88},
            {"sam", 91}
        }
        scores("lin") = 92
        Console.WriteLine(scores("lin"))
        Console.WriteLine(scores("ada"))
    End Sub
End Module
