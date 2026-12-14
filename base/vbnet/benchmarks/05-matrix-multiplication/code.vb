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
        Dim c00 As Double = product(0)
        Dim cmid As Double = product(mid * size + mid)
        Dim clast As Double = product(count - 1)

        Dim inv As CultureInfo = CultureInfo.InvariantCulture
        Return New List(Of String) From {
            $"size {size}",
            $"trace {trace.ToString("F6", inv)}",
            $"sum {totalSum.ToString("F6", inv)}",
            $"corners {c00.ToString("F6", inv)} {cmid.ToString("F6", inv)} {clast.ToString("F6", inv)}"
        }
    End Function
End Module
