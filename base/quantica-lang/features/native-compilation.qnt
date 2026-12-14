// Compile directly to a standalone native binary via the LLVM backend:
// $ quantica build --native native-compilation.qnt -o hello
// $ ./hello
fn main() -> int {
    let message: string = "Hello, Ada!";
    print(message);
    return 0;
}
