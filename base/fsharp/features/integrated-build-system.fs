// Standard .fsproj target for executable greet-cli:
// <PropertyGroup><OutputType>Exe</OutputType><AssemblyName>greet-cli</AssemblyName></PropertyGroup>
// Build and run with: dotnet build -c Release && dotnet run
let greet name = $"Hello, {name}!"

printfn "%s" (greet "Ada")
