// Compile and run on Cyna's portable bytecode VM:
//   cyna build --target=bytecode hello.cy -o hello.cyb
//   cyna run --vm hello.cyb
import std.io;

fn main(): i32 {
    std.io.println("Hello, Ada!");
    return 0;
}
