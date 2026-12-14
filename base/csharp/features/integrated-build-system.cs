// Executable target manifest (greet-cli.csproj) built by MSBuild via dotnet:
// <PropertyGroup><OutputType>Exe</OutputType><AssemblyName>greet-cli</AssemblyName></PropertyGroup>
// Build and run: dotnet build -c Release && ./bin/Release/net9.0/greet-cli Ada
using System;

string name = args.Length > 0 ? args[0] : "Ada";
Console.WriteLine($"Hello, {name}!");
