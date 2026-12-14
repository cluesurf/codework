// Compile to WebAssembly using the .NET wasm-tools workload:
// dotnet publish -c Release -r browser-wasm
open System.Runtime.InteropServices.JavaScript
open System.Runtime.Versioning

[<SupportedOSPlatform("browser")>]
type MathExports =
    [<JSExport>]
    static member Add(left: int, right: int) = left + right

printfn "%d" (MathExports.Add(20, 22))
