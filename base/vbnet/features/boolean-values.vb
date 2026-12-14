Option Strict On
Imports System

Module Program
    Sub Main()
        Dim isReady As Boolean = True
        Dim hasError As Boolean = False
        Console.WriteLine(isReady AndAlso Not hasError)
        Console.WriteLine(Not isReady OrElse hasError)
        Console.WriteLine(isReady.GetType() Is GetType(Boolean))
        ' If 1 Then ' BC30512: Option Strict On disallows implicit conversions from 'Integer' to 'Boolean'.
    End Sub
End Module
