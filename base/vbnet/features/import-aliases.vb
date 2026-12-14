Imports System
Imports JsonParser = Formats.Json.Parser
Imports TomlParser = Formats.Toml.Parser

Namespace Formats.Json
    Public Module Parser
        Public Function Parse(input As String) As String
            Return "json_ok"
        End Function
    End Module
End Namespace

Namespace Formats.Toml
    Public Module Parser
        Public Function Parse(input As String) As String
            Return "toml_ok"
        End Function
    End Module
End Namespace

Module Program
    Sub Main()
        Console.WriteLine(JsonParser.Parse("{}"))
        Console.WriteLine(TomlParser.Parse("a = 1"))
    End Sub
End Module
