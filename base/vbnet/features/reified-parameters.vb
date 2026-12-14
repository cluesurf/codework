Imports System
Imports System.Collections.Generic

Module Program
    Function FilterByType(Of T)(items As IEnumerable(Of Object)) As List(Of T)
        Dim matches As New List(Of T)()
        For Each item As Object In items
            If TypeOf item Is T Then
                matches.Add(DirectCast(item, T))
            End If
        Next
        Return matches
    End Function

    Sub Main()
        Dim mixed As Object() = {1, "red", 2, "blue"}
        Console.WriteLine(String.Join(", ", FilterByType(Of String)(mixed)))
        Console.WriteLine(String.Join(", ", FilterByType(Of Integer)(mixed)))
    End Sub
End Module
