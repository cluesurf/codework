Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic
Imports System.Globalization

Public NotInheritable Class EvalException
    Inherits Exception
    Public ReadOnly Kind As String

    Public Sub New(errorKind As String)
        MyBase.New(errorKind)
        Kind = errorKind
    End Sub
End Class

Public MustInherit Class ExprNode
End Class

Public NotInheritable Class NumberNode
    Inherits ExprNode
    Public ReadOnly Value As Double
    Public Sub New(v As Double)
        Value = v
    End Sub
End Class

Public NotInheritable Class VarNode
    Inherits ExprNode
    Public ReadOnly Name As String
    Public Sub New(n As String)
        Name = n
    End Sub
End Class

Public NotInheritable Class NegNode
    Inherits ExprNode
    Public ReadOnly Inner As ExprNode
    Public Sub New(child As ExprNode)
        Inner = child
    End Sub
End Class

Public NotInheritable Class BinaryNode
    Inherits ExprNode
    Public ReadOnly Op As Char
    Public ReadOnly Left As ExprNode
    Public ReadOnly Right As ExprNode
    Public Sub New(operatorChar As Char, leftExpr As ExprNode, rightExpr As ExprNode)
        Op = operatorChar
        Left = leftExpr
        Right = rightExpr
    End Sub
End Class

Public NotInheritable Class LetNode
    Inherits ExprNode
    Public ReadOnly Name As String
    Public ReadOnly Value As ExprNode
    Public ReadOnly Body As ExprNode
    Public Sub New(ident As String, valueExpr As ExprNode, bodyExpr As ExprNode)
        Name = ident
        Value = valueExpr
        Body = bodyExpr
    End Sub
End Class

Public NotInheritable Class CallNode
    Inherits ExprNode
    Public ReadOnly Name As String
    Public ReadOnly Arguments As List(Of ExprNode)
    Public Sub New(fnName As String, args As List(Of ExprNode))
        Name = fnName
        Arguments = args
    End Sub
End Class

Public Module Code
    Private Function IsIdentifier(token As String) As Boolean
        If String.IsNullOrEmpty(token) Then Return False
        Dim first As Char = token(0)
        If Not ((first >= "A"c AndAlso first <= "Z"c) OrElse (first >= "a"c AndAlso first <= "z"c) OrElse first = "_"c) Then
            Return False
        End If
        For i As Integer = 1 To token.Length - 1
            Dim ch As Char = token(i)
            If Not ((ch >= "A"c AndAlso ch <= "Z"c) OrElse (ch >= "a"c AndAlso ch <= "z"c) OrElse (ch >= "0"c AndAlso ch <= "9"c) OrElse ch = "_"c) Then
                Return False
            End If
        Next
        Return True
    End Function

    Private Function IsDigits(text As String) As Boolean
        If String.IsNullOrEmpty(text) Then Return False
        For i As Integer = 0 To text.Length - 1
            Dim ch As Char = text(i)
            If ch < "0"c OrElse ch > "9"c Then Return False
        Next
        Return True
    End Function

    Private Function IsNumberToken(token As String) As Boolean
        Dim body As String = If(token.StartsWith("-", StringComparison.Ordinal), token.Substring(1), token)
        Dim dotIndex As Integer = body.IndexOf("."c)
        If dotIndex < 0 Then Return IsDigits(body)
        Dim whole As String = body.Substring(0, dotIndex)
        Dim frac As String = body.Substring(dotIndex + 1)
        If frac.IndexOf("."c) >= 0 Then Return False
        Return IsDigits(whole) AndAlso IsDigits(frac)
    End Function

    Private Function Tokenize(line As String) As List(Of String)
        Dim tokens As New List(Of String)()
        Dim i As Integer = 0
        Dim n As Integer = line.Length
        While i < n
            Dim ch As Char = line(i)
            If Char.IsWhiteSpace(ch) Then
                i += 1
            ElseIf ch = "("c OrElse ch = ")"c Then
                tokens.Add(ch.ToString())
                i += 1
            Else
                Dim start As Integer = i
                While i < n AndAlso Not Char.IsWhiteSpace(line(i)) AndAlso line(i) <> "("c AndAlso line(i) <> ")"c
                    i += 1
                End While
                tokens.Add(line.Substring(start, i - start))
            End If
        End While
        Return tokens
    End Function

    Private Function ParseExpr(tokens As List(Of String), ByRef position As Integer) As ExprNode
        If position >= tokens.Count Then Throw New EvalException("syntax_error")
        Dim token As String = tokens(position)
        position += 1
        If token = ")" Then Throw New EvalException("syntax_error")
        If token <> "(" Then
            If IsNumberToken(token) Then
                Dim val As Double
                If Not Double.TryParse(token, NumberStyles.Float, CultureInfo.InvariantCulture, val) Then
                    Throw New EvalException("syntax_error")
                End If
                Return New NumberNode(val)
            End If
            If IsIdentifier(token) Then Return New VarNode(token)
            Throw New EvalException("syntax_error")
        End If

        If position >= tokens.Count OrElse tokens(position) = ")" Then Throw New EvalException("syntax_error")
        Dim head As String = tokens(position)
        position += 1

        If head = "let" Then
            If position >= tokens.Count Then Throw New EvalException("syntax_error")
            Dim ident As String = tokens(position)
            position += 1
            If Not IsIdentifier(ident) Then Throw New EvalException("syntax_error")
            Dim valueExpr As ExprNode = ParseExpr(tokens, position)
            Dim bodyExpr As ExprNode = ParseExpr(tokens, position)
            If position >= tokens.Count OrElse tokens(position) <> ")" Then Throw New EvalException("syntax_error")
            position += 1
            Return New LetNode(ident, valueExpr, bodyExpr)
        End If

        If head = "call" Then
            If position >= tokens.Count Then Throw New EvalException("syntax_error")
            Dim fnName As String = tokens(position)
            position += 1
            If Not IsIdentifier(fnName) Then Throw New EvalException("syntax_error")
            Dim arguments As New List(Of ExprNode)()
            While position < tokens.Count AndAlso tokens(position) <> ")"
                arguments.Add(ParseExpr(tokens, position))
            End While
            If position >= tokens.Count OrElse tokens(position) <> ")" Then Throw New EvalException("syntax_error")
            position += 1
            Return New CallNode(fnName, arguments)
        End If

        If head = "neg" OrElse head = "+" OrElse head = "-" OrElse head = "*" OrElse head = "/" Then
            Dim arguments As New List(Of ExprNode)()
            While position < tokens.Count AndAlso tokens(position) <> ")"
                arguments.Add(ParseExpr(tokens, position))
            End While
            If position >= tokens.Count OrElse tokens(position) <> ")" Then Throw New EvalException("syntax_error")
            position += 1
            If head = "neg" Then
                If arguments.Count <> 1 Then Throw New EvalException("arity_mismatch")
                Return New NegNode(arguments(0))
            End If
            If arguments.Count <> 2 Then Throw New EvalException("arity_mismatch")
            Return New BinaryNode(head(0), arguments(0), arguments(1))
        End If

        Throw New EvalException("syntax_error")
    End Function

    Private Function Evaluate(node As ExprNode, env As Dictionary(Of String, Double)) As Double
        If TypeOf node Is NumberNode Then
            Return DirectCast(node, NumberNode).Value
        End If
        If TypeOf node Is VarNode Then
            Dim name As String = DirectCast(node, VarNode).Name
            Dim found As Double
            If Not env.TryGetValue(name, found) Then Throw New EvalException("unbound_variable")
            Return found
        End If
        If TypeOf node Is NegNode Then
            Return -Evaluate(DirectCast(node, NegNode).Inner, env)
        End If
        If TypeOf node Is BinaryNode Then
            Dim bin As BinaryNode = DirectCast(node, BinaryNode)
            Dim lhs As Double = Evaluate(bin.Left, env)
            Dim rhs As Double = Evaluate(bin.Right, env)
            Dim output As Double
            Select Case bin.Op
                Case "+"c : output = lhs + rhs
                Case "-"c : output = lhs - rhs
                Case "*"c : output = lhs * rhs
                Case "/"c
                    If rhs = 0.0 Then Throw New EvalException("division_by_zero")
                    output = lhs / rhs
                Case Else
                    Throw New EvalException("syntax_error")
            End Select
            If Double.IsNaN(output) OrElse Double.IsInfinity(output) Then Throw New EvalException("division_by_zero")
            Return output
        End If
        If TypeOf node Is LetNode Then
            Dim ln As LetNode = DirectCast(node, LetNode)
            Dim bound As Double = Evaluate(ln.Value, env)
            Dim child As New Dictionary(Of String, Double)(env, StringComparer.Ordinal)
            child(ln.Name) = bound
            Return Evaluate(ln.Body, child)
        End If
        If TypeOf node Is CallNode Then
            Dim cn As CallNode = DirectCast(node, CallNode)
            Dim expected As Integer
            Select Case cn.Name
                Case "abs" : expected = 1
                Case "min", "max", "pow" : expected = 2
                Case "clamp" : expected = 3
                Case Else : Throw New EvalException("unknown_function")
            End Select
            If cn.Arguments.Count <> expected Then Throw New EvalException("arity_mismatch")
            Dim values(expected - 1) As Double
            For i As Integer = 0 To expected - 1
                values(i) = Evaluate(cn.Arguments(i), env)
            Next
            Dim output As Double
            Select Case cn.Name
                Case "abs" : output = Math.Abs(values(0))
                Case "min" : output = Math.Min(values(0), values(1))
                Case "max" : output = Math.Max(values(0), values(1))
                Case "pow" : output = Math.Pow(values(0), values(1))
                Case "clamp" : output = Math.Min(Math.Max(values(0), values(1)), values(2))
                Case Else : Throw New EvalException("unknown_function")
            End Select
            If Double.IsNaN(output) OrElse Double.IsInfinity(output) Then Throw New EvalException("division_by_zero")
            Return output
        End If
        Throw New EvalException("syntax_error")
    End Function

    Public Function EvaluateLines(content As String) As List(Of String)
        Dim output As New List(Of String)()
        Dim emptyEnv As New Dictionary(Of String, Double)(StringComparer.Ordinal)
        Dim inv As CultureInfo = CultureInfo.InvariantCulture

        For Each rawLine As String In content.Split(New String() {vbCrLf, vbLf}, StringSplitOptions.None)
            Dim line As String = rawLine.Trim()
            If line.Length = 0 OrElse line.StartsWith("#", StringComparison.Ordinal) Then Continue For
            Try
                Dim tokens As List(Of String) = Tokenize(line)
                Dim position As Integer = 0
                Dim expr As ExprNode = ParseExpr(tokens, position)
                If position <> tokens.Count Then Throw New EvalException("syntax_error")
                Dim val As Double = Evaluate(expr, emptyEnv)
                If Math.Abs(val) < 0.000000000001 Then val = 0.0
                Dim formatted As String = val.ToString("F6", inv)
                If formatted = "-0.000000" Then formatted = "0.000000"
                output.Add($"ok {formatted}")
            Catch ex As EvalException
                output.Add($"error {ex.Kind}")
            End Try
        Next
        Return output
    End Function
End Module
