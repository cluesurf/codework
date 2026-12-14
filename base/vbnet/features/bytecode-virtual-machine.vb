' Compiled by Roslyn vbc into portable CIL bytecode (hello.dll) and run on the .NET CLR:
' dotnet build -c Release && dotnet bin/Release/net9.0/hello.dll
Imports System

Module Program
    Function Hello(name As String) As String
        Return $"Hello, {name}!"
    End Function

    Sub Main()
        Console.WriteLine(Hello("Ada"))
    End Sub
End Module
