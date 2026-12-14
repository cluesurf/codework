// Compile and execute on the browser/Node WebAssembly Q# runtime (qsharp-lang WASM):
namespace Example {
    function Add(a : Int, b : Int) : Int {
        return a + b;
    }

    @EntryPoint()
    function Main() : Int {
        return Add(20, 22);
    }
}
