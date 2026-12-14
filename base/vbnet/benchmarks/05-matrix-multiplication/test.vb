Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.IO

Public Module TestHarness
    Public Sub Main(args As String())
        Dim positional As New List(Of String)()
        Dim iterations As Integer = 1
        Dim index As Integer = 0
        While index < args.Length
            If args(index) = "--iterations" AndAlso index + 1 < args.Length Then
                Dim parsed As Integer
                If Integer.TryParse(args(index + 1), NumberStyles.Integer, CultureInfo.InvariantCulture, parsed) AndAlso parsed > 0 Then
                    iterations = parsed
                End If
                index += 2
            Else
                positional.Add(args(index))
                index += 1
            End If
        End While

        Dim content As String = File.ReadAllText(positional(0))
        Dim data As MatrixData = Code.ParseMatrices(content)
        Dim lines As List(Of String) = Nothing
        For i As Integer = 1 To iterations
            lines = Code.MultiplyMatrices(data)
        Next
        For Each line As String In lines
            Console.WriteLine(line)
        Next
    End Sub
End Module
