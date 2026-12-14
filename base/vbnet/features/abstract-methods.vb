Imports System
Imports System.Globalization

Public MustInherit Class Shape
    Public MustOverride Function Area() As Double

    Public Function Summary() As String
        Return FormattableString.Invariant($"area={Area():F1}")
    End Function
End Class

Public Class Rectangle
    Inherits Shape
    Private ReadOnly width As Double
    Private ReadOnly height As Double

    Public Sub New(width As Double, height As Double)
        Me.width = width
        Me.height = height
    End Sub

    Public Overrides Function Area() As Double
        Return width * height
    End Function
End Class

Module Program
    Sub Main()
        Dim rect As Shape = New Rectangle(4.0, 5.0)
        Console.WriteLine(rect.Summary())
        ' Dim invalid As New Shape() ' BC30375: 'New' cannot be used on a MustInherit class.
    End Sub
End Module
