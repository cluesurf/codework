Imports System
Imports System.Collections.Generic

Module Program
    Sub RecordSign(number As Integer, log As List(Of String))
        If number > 0 Then
            log.Add("pos")
        ElseIf number = 0 Then
            log.Add("zero")
        Else
            log.Add("neg")
        End If
    End Sub

    Sub Main()
        Dim log As New List(Of String)()
        RecordSign(4, log)
        RecordSign(0, log)
        RecordSign(-9, log)
        Console.WriteLine(String.Join(", ", log))
    End Sub
End Module
