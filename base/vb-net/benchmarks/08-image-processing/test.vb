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
        Dim outputPath As String = positional(1)
        Dim outW As Integer = Integer.Parse(positional(2), CultureInfo.InvariantCulture)
        Dim outH As Integer = Integer.Parse(positional(3), CultureInfo.InvariantCulture)
        Dim workers As Integer = If(positional.Count > 4, Math.Max(1, Integer.Parse(positional(4), CultureInfo.InvariantCulture)), 1)

        Dim raw As Byte() = File.ReadAllBytes(inputPath)
        Dim result As ImageOutput = Nothing
        For i As Integer = 1 To iterations
            result = Code.ProcessImage(raw, outW, outH, workers)
        Next

        File.WriteAllBytes(outputPath, result.PgmBytes)
        Dim inv As CultureInfo = CultureInfo.InvariantCulture
        Console.WriteLine($"dimensions {outW}x{outH} min {result.MinByte} max {result.MaxByte} mean {result.Mean.ToString("F4", inv)} sum {result.PixelSum}")
    End Sub
End Module
