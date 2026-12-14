Imports System
Imports System.Threading.Tasks

Module Program
    Async Function FetchGreetingAsync(name As String) As Task(Of String)
        Await Task.Delay(1)
        Return $"Hello, {name}!"
    End Function

    Sub Main()
        Dim message As String = FetchGreetingAsync("Ada").GetAwaiter().GetResult()
        Console.WriteLine(message)
    End Sub
End Module
