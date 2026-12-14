Imports System
Imports System.Collections.Generic

Module Program
    Function FirstOrDefault(Of T)(items As IReadOnlyList(Of T), fallback As T) As T
        If items.Count > 0 Then Return items(0)
        Return fallback
    End Function

    Sub Main()
        Console.WriteLine(FirstOrDefault({10, 20}, 0))
        Console.WriteLine(FirstOrDefault(Array.Empty(Of String)(), "none"))
    End Sub
End Module
