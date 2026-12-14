// Build for native LLVM: manitc compile --target llvm greet.mt -o greet
// Build for T3ISA emulator: manitc compile --target t3 greet.mt -o greet.t3
use std::io;

fn greet(name: str) -> str {
    return "Hello, " + name + "!";
}

fn main() {
    io::println(greet("Ada"));
}
