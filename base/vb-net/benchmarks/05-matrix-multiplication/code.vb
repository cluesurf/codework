Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Globalization

Public Structure MatrixData
    Public Size As Integer
    Public Left As Double()
    Public Right As Double()
End Structure

Public Module Code
    Private Function FormatFixed6(value As Double) As String
        Dim clean As Double = If(Math.Abs(value) < 0.000000000001, 0.0, value)
        Dim formatted As String = clean.ToString("F6", CultureInfo.InvariantCulture)
        Return If(formatted = "-0.000000", "0.000000", formatted)
    End Function

    Public Function ParseMatrices(content As String) As MatrixData
        Dim separators As Char() = {ChrW(32), ChrW(9), ChrW(10), ChrW(13)}
        Dim tokens As String() = content.Split(separators, StringSplitOptions.RemoveEmptyEntries)
        Dim size As Integer = Integer.Parse(tokens(0), CultureInfo.InvariantCulture)
        Dim count As Integer = size * size
        Dim left(count - 1) As Double
        Dim right(count - 1) As Double
        For i As Integer = 0 To count - 1
            left(i) = Double.Parse(tokens(1 + i), CultureInfo.InvariantCulture)
            right(i) = Double.Parse(tokens(1 + count + i), CultureInfo.InvariantCulture)
        Next
        Dim data As MatrixData
        data.Size = size
        data.Left = left
        data.Right = right
        Return data
    End Function

    Public Function MultiplyMatrices(data As MatrixData) As List(Of String)
        Dim size As Integer = data.Size
        Dim count As Integer = size * size
        Dim product(count - 1) As Double
        Dim left As Double() = data.Left
        Dim right As Double() = data.Right

        For row As Integer = 0 To size - 1
            Dim rowOffset As Integer = row * size
            For pivot As Integer = 0 To size - 1
                Dim factor As Double = left(rowOffset + pivot)
                Dim pivotOffset As Integer = pivot * size
                For col As Integer = 0 To size - 1
                    product(rowOffset + col) += factor * right(pivotOffset + col)
                Next
            Next
        Next

        Dim trace As Double = 0.0
        For i As Integer = 0 To size - 1
            trace += product(i * size + i)
        Next

        Dim totalSum As Double = 0.0
        For i As Integer = 0 To count - 1
            totalSum += product(i)
        Next

        Dim mid As Integer = size \ 2
        Return New List(Of String) From {
            $"size {size}",
            $"trace {FormatFixed6(trace)}",
            $"sum {FormatFixed6(totalSum)}",
            $"corners {FormatFixed6(product(0))} {FormatFixed6(product(mid * size + mid))} {FormatFixed6(product(count - 1))}"
        }
    End Function
End Module
