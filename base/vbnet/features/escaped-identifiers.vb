Imports System

Module Program
    Function ReadEscaped() As String
        Dim [Class] As String = "widget"
        Return [Class]
    End Function

    Sub Main()
        Console.WriteLine(ReadEscaped())
    End Sub
End Module
