' Project manifest (hello-demo.vbproj) managed by NuGet and the dotnet CLI:
' <Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><PackageId>hello-demo</PackageId>
' <TargetFramework>net9.0</TargetFramework></PropertyGroup></Project>
' Build with: dotnet restore && dotnet build
Imports System

Module Program
    Sub Main()
        Console.WriteLine("hello-demo built")
    End Sub
End Module
