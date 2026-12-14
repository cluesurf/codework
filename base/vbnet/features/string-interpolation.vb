Imports System

Module Program
    Function FormatStatus(name As String, unreadCount As Integer) As String
        Return $"Hello, {name} ({unreadCount} unread)"
    End Function

    Sub Main()
        Console.WriteLine(FormatStatus("Ada", 3))
    End Sub
End Module
