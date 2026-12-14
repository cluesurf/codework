// Compile to WebAssembly with the .NET wasm-tools workload:
// dotnet publish -c Release -r browser-wasm
using System.Runtime.InteropServices.JavaScript;

public partial class MathExports
{
    [JSExport]
    internal static int Add(int a, int b) => a + b;
}
