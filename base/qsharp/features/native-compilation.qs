// Workaround: lower Q# to QIR LLVM IR via qsharp/qsc and compile with clang
// against the QIR native runtime into a standalone native executable.
namespace Example {
    @EntryPoint()
    operation Main() : Unit {
        Message("Hello, Ada!");
    }
}
