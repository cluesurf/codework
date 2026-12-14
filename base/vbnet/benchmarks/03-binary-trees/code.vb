Option Strict On
Option Explicit On

Imports System
Imports System.Collections.Generic

Public NotInheritable Class TreeNode
    Public ReadOnly Left As TreeNode
    Public ReadOnly Right As TreeNode

    Public Sub New(leftChild As TreeNode, rightChild As TreeNode)
        Left = leftChild
        Right = rightChild
    End Sub
End Class

Public Module Code
    Public Function MakeTree(depth As Integer) As TreeNode
        If depth <= 0 Then
            Return New TreeNode(Nothing, Nothing)
        End If
        Return New TreeNode(MakeTree(depth - 1), MakeTree(depth - 1))
    End Function

    Public Function CheckTree(node As TreeNode) As Long
        If node.Left Is Nothing Then
            Return 1L
        End If
        Return 1L + CheckTree(node.Left) + CheckTree(node.Right)
    End Function

    Public Function RunBinaryTrees(maxDepth As Integer) As List(Of String)
        Dim minDepth As Integer = 4
        Dim effectiveMax As Integer = Math.Max(minDepth + 2, maxDepth)
        Dim stretchDepth As Integer = effectiveMax + 1
        Dim lines As New List(Of String)()

        Dim stretchTree As TreeNode = MakeTree(stretchDepth)
        lines.Add($"stretch tree of depth {stretchDepth}{vbTab} check: {CheckTree(stretchTree)}")
        stretchTree = Nothing

        Dim longLivedTree As TreeNode = MakeTree(effectiveMax)
        For depth As Integer = minDepth To effectiveMax Step 2
            Dim count As Integer = 1 << (effectiveMax - depth + minDepth)
            Dim total As Long = 0L
            For i As Integer = 1 To count
                total += CheckTree(MakeTree(depth))
            Next
            lines.Add($"{count}{vbTab} trees of depth {depth}{vbTab} check: {total}")
        Next

        lines.Add($"long lived tree of depth {effectiveMax}{vbTab} check: {CheckTree(longLivedTree)}")
        Return lines
    End Function
End Module
