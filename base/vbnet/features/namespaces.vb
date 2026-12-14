Imports System
Imports Microsoft.VisualBasic

Namespace Csv
    Public Module Formatter
        Public Function Format(values As String()) As String
            Return String.Join(",", values)
        End Function
    End Module
End Namespace

Namespace Tsv
    Public Module Formatter
        Public Function Format(values As String()) As String
            Return String.Join(vbTab, values)
        End Function
    End Module
End Namespace

Module Program
    Sub Main()
        Dim row As String() = {"a", "b"}
        Console.WriteLine(Csv.Format(row))
        Console.WriteLine(Tsv.Format(row))
    End Sub
End Module
