Imports System
Imports System.Collections.Generic

Module Program
    Function AddOne(value As Integer) As Integer
        Return value + 1
    End Function

    Function Square(value As Integer) As Integer
        Return value * value
    End Function

    Function ApplyAll(operations As IEnumerable(Of Func(Of Integer, Integer)), initial As Integer) As Integer
        Dim current As Integer = initial
        For Each operation As Func(Of Integer, Integer) In operations
            current = operation(current)
        Next
        Return current
    End Function

    Sub Main()
        Dim pipeline As New List(Of Func(Of Integer, Integer)) From {AddressOf AddOne, AddressOf Square}
        Console.WriteLine(ApplyAll(pipeline, 3))
    End Sub
End Module
