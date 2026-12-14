Imports System
Imports System.Threading

Public NotInheritable Class BoundedSlot
    Private ReadOnly gate As New Object()
    Private storedValue As Integer?

    Public Sub Put(value As Integer)
        SyncLock gate
            While storedValue.HasValue
                Monitor.Wait(gate)
            End While
            storedValue = value
            Monitor.PulseAll(gate)
        End SyncLock
    End Sub

    Public Function Take() As Integer
        SyncLock gate
            While Not storedValue.HasValue
                Monitor.Wait(gate)
            End While
            Dim value As Integer = storedValue.Value
            storedValue = Nothing
            Monitor.PulseAll(gate)
            Return value
        End SyncLock
    End Function
End Class

Module Program
    Sub Main()
        Dim slot As New BoundedSlot()
        Dim producer As New Thread(Sub() slot.Put(99))
        producer.Start()
        Dim received As Integer = slot.Take()
        producer.Join()
        Console.WriteLine(received)
    End Sub
End Module
