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

        Dim baseUrl As String = positional(0)
        Dim jobsFile As String = positional(1)
        Dim concurrency As Integer = Math.Max(1, Integer.Parse(positional(2), CultureInfo.InvariantCulture))

        Dim jobs As New List(Of JobInput)()
        For Each rawLine As String In File.ReadAllLines(jobsFile)
            Dim line As String = rawLine.Trim()
            If line.Length = 0 OrElse line.StartsWith("#", StringComparison.Ordinal) Then Continue For
            Dim parts As String() = line.Split(New Char() {" "c, ChrW(9)}, StringSplitOptions.RemoveEmptyEntries)
            If parts.Length >= 2 Then
                jobs.Add(New JobInput With {.Id = parts(0), .TimeoutMs = Long.Parse(parts(1), CultureInfo.InvariantCulture)})
            End If
        Next

        Dim output As String = String.Empty
        For i As Integer = 1 To iterations
            output = Code.RunConcurrentJobsAsync(baseUrl, jobs, concurrency).GetAwaiter().GetResult()
        Next
        Console.WriteLine(output)
    End Sub
End Module
