Imports System

Public Structure Book
    Public ReadOnly Property Title As String
    Public ReadOnly Property Pages As Integer

    Public Sub New(title As String, pages As Integer)
        Me.Title = title
        Me.Pages = pages
    End Sub

    Public Function Summary() As String
        Return $"{Title} ({Pages} pages)"
    End Function
End Structure

Module Program
    Sub Main()
        Dim book As New Book("SICP", 657)
        Console.WriteLine(book.Summary())
    End Sub
End Module
