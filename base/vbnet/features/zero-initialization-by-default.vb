Imports System

Public Structure Metrics
    Public Count As Integer
    Public Ratio As Double
    Public Active As Boolean
    Public Label As String
End Structure

Module Program
    Sub Main()
        Dim metrics As New Metrics()
        Dim labelText As String = If(metrics.Label, "")
        Console.WriteLine($"count={metrics.Count}, ratio={metrics.Ratio:F1}, active={metrics.Active}, label=""{labelText}""")
    End Sub
End Module
