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

        Dim inputPath As String = positional(0)
        Dim topN As Integer = If(positional.Count > 1, Integer.Parse(positional(1), CultureInfo.InvariantCulture), 10)
        Dim raw As Byte() = File.ReadAllBytes(inputPath)

        Dim lines As List(Of String) = Nothing
        For i As Integer = 1 To iterations
            lines = Code.CountWords(raw, topN)
        Next
        For Each line As String In lines
            Console.WriteLine(line)
        Next
    End Sub
End Module
