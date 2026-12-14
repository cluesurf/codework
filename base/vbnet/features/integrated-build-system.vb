' Built-in MSBuild / dotnet project file (greet-cli.vbproj):
' <Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType>
' <AssemblyName>greet-cli</AssemblyName><TargetFramework>net9.0</TargetFramework></PropertyGroup></Project>
' Build with: dotnet build greet-cli.vbproj -c Release
Imports System

Module Program
    Sub Main()
        Console.WriteLine("Hello from greet-cli")
    End Sub
End Module
