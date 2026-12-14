// Compile to portable QIR bitcode and execute on the Q# managed simulator runtime:
//   qsharp run --project .
namespace Example {
    @EntryPoint()
    operation Main() : Unit {
        Message("Hello, Ada!");
    }
}
