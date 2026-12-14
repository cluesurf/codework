Imports System

Public Class Node
    Public ReadOnly Value As Integer

    Public Sub New(value As Integer)
        Me.Value = value
    End Sub

    Public Overrides Function Equals(other As Object) As Boolean
        Dim node As Node = TryCast(other, Node)
        Return node IsNot Nothing AndAlso node.Value = Value
    End Function

    Public Overrides Function GetHashCode() As Integer
        Return Value.GetHashCode()
    End Function
End Class

Module Program
    Sub Main()
        Dim first As New Node(1)
        Dim second As New Node(1)
        Dim same As Node = first
        Console.WriteLine($"sameIdentity={first Is same}, distinctIdentity={first Is second}")
        Console.WriteLine($"sameEqual={first.Equals(same)}, distinctEqual={first.Equals(second)}")
    End Sub
End Module
