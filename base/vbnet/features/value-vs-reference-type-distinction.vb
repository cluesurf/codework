Imports System

Public Structure PointStruct
    Public X As Integer
    Public Sub New(x As Integer)
        Me.X = x
    End Sub
End Structure

Public Class PointClass
    Public X As Integer
    Public Sub New(x As Integer)
        Me.X = x
    End Sub
End Class

Module Program
    Sub Main()
        Dim originalStruct As New PointStruct(1)
        Dim copyStruct As PointStruct = originalStruct
        copyStruct.X = 99

        Dim originalClass As New PointClass(1)
        Dim copyClass As PointClass = originalClass
        copyClass.X = 99

        Console.WriteLine($"struct: original={originalStruct.X}, copy={copyStruct.X}")
        Console.WriteLine($"class: original={originalClass.X}, copy={copyClass.X}")
    End Sub
End Module
