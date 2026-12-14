Imports System

Public Structure Meters
    Public ReadOnly Value As Integer

    Public Sub New(value As Integer)
        Me.Value = value
    End Sub

    Public Shared Widening Operator CType(value As Integer) As Meters
        Return New Meters(value)
    End Operator
End Structure

Module Program
    Function WalkDistance(distance As Meters) As String
        Return $"{distance.Value}m"
    End Function

    Sub Main()
        Console.WriteLine(WalkDistance(5))
        Console.WriteLine(WalkDistance(New Meters(12)))
    End Sub
End Module
