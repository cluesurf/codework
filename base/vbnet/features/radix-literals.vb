Imports System

Module Program
    Sub Main()
        Dim binary As Integer = &B101010
        Dim octal As Integer = &O52
        Dim hex As Integer = &H2A
        Console.WriteLine($"{binary}, {octal}, {hex}, equal={binary = octal AndAlso octal = hex}")
    End Sub
End Module
