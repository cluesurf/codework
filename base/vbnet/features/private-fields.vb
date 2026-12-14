Imports System

Public Class SecretCounter
    Private count As Integer = 0

    Public Function [Next]() As Integer
        count += 1
        Return count
    End Function
End Class

Module Program
    Sub Main()
        Dim counter As New SecretCounter()
        Console.WriteLine(counter.[Next]())
        Console.WriteLine(counter.[Next]())
        ' Console.WriteLine(counter.count) ' BC30389: 'SecretCounter.count' is not accessible because it is 'Private'.
    End Sub
End Module
