// Build for WebAssembly with BeefBuild targeting Wasm32
using System;

namespace WasmDemo;

class Exports
{
    [Export, CLink]
    public static int32 Add(int32 a, int32 b)
    {
        return a + b;
    }
}
