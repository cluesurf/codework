// Static build: manitc compile --target llvm --static hello.mt -o hello && ldd hello
use std::io;

fn main() {
    io::println("Hello, Ada!");
}
