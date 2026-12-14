Imports System
Imports System.Runtime
Imports System.Threading

Public NotInheritable Class Session
    Public ReadOnly Id As Integer
    Public ReadOnly Buffer As Byte()

    Public Sub New(id As Integer, buffer As Byte())
        Me.Id = id
        Me.Buffer = buffer
    End Sub
End Class

Module Program
    Sub Main()
        Dim workerTicks As Long = 0
        Dim running As Integer = 1
        Dim worker As New Thread(Sub()
                                     While Volatile.Read(running) = 1
                                         Interlocked.Increment(workerTicks)
                                     End While
                                 End Sub)
        worker.Start()
        Dim checksum As Long = 0
        For index As Integer = 0 To 99_999
            Dim session As New Session(index, New Byte(63) {})
            checksum += session.Id
        Next
        Volatile.Write(running, 0)
        worker.Join()
        Console.WriteLine($"mode={GCSettings.LatencyMode}, ticks={workerTicks}, checksum={checksum}")
    End Sub
End Module
