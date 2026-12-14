Imports System
Imports System.Collections

Module Program
    Sub Main()
        ' Directly instantiate a C#-authored .NET BCL collection on the shared CLR heap.
        Dim items As New ArrayList()
        items.Add("alpha")
        items.Add("beta")
        Console.WriteLine(items.Count)
    End Sub
End Module
