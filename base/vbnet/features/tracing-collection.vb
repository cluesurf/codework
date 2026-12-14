Imports System

Public NotInheritable Class GraphNode
    Public ReadOnly Value As String
    Public NextNode As GraphNode

    Public Sub New(value As String)
        Me.Value = value
    End Sub
End Class

Module Program
    Function CreateOrphanCycle() As WeakReference(Of GraphNode)
        Dim orphanA As New GraphNode("a")
        Dim orphanB As New GraphNode("b") With {.NextNode = orphanA}
        orphanA.NextNode = orphanB
        Return New WeakReference(Of GraphNode)(orphanA)
    End Function

    Sub Main()
        Dim head As New GraphNode("head") With {
            .NextNode = New GraphNode("middle") With {.NextNode = New GraphNode("tail")}
        }
        Dim weakOrphan As WeakReference(Of GraphNode) = CreateOrphanCycle()
        GC.Collect()
        GC.WaitForPendingFinalizers()
        Dim target As GraphNode = Nothing
        Console.WriteLine($"tail={head.NextNode.NextNode.Value}, orphanAlive={weakOrphan.TryGetTarget(target)}")
    End Sub
End Module
