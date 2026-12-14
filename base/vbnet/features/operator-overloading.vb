Imports System

Public Structure Vec2
    Public ReadOnly X As Integer
    Public ReadOnly Y As Integer

    Public Sub New(x As Integer, y As Integer)
        Me.X = x
        Me.Y = y
    End Sub

    Public Shared Operator +(left As Vec2, right As Vec2) As Vec2
        Return New Vec2(left.X + right.X, left.Y + right.Y)
    End Operator
End Structure

Module Program
    Sub Main()
        Dim sum As Vec2 = New Vec2(1, 2) + New Vec2(3, 4)
        Console.WriteLine($"Vec2({sum.X}, {sum.Y})")
    End Sub
End Module
