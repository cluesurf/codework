Imports System
Imports Microsoft.VisualBasic

Module Program
    Sub Main()
        Dim address As String = "Line 1
Line 2"
        Dim lines As String() = address.Split(New String() {vbCrLf, vbLf}, StringSplitOptions.None)
        Console.WriteLine(lines.Length)
    End Sub
End Module
