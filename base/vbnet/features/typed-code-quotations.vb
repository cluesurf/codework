Imports System
Imports System.Linq.Expressions

Module Program
    Sub Main()
        Dim left As Integer = 2
        Dim middle As Integer = 3
        Dim right As Integer = 4
        Dim quotation As Expression(Of Func(Of Integer)) = Function() left + middle * right
        Dim binary As BinaryExpression = TryCast(quotation.Body, BinaryExpression)
        Dim topOperator As String = If(binary IsNot Nothing, binary.NodeType.ToString(), "unknown")
        Dim evaluated As Integer = quotation.Compile()()
        Console.WriteLine($"{topOperator} -> {evaluated}")
    End Sub
End Module
