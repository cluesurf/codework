use std::io;

fn main() {
    io::println("Hello from maniT!");
    let t: trit = +;
    tif t {
        + => io::println("Trit is positive (+1)"),
        0 => io::println("Trit is zero     ( 0)"),
        - => io::println("Trit is negative (-1)"),
    }
    let n: tryte = 0t+0-;
    let r1: Result<int, str> = Ok(42);
    match r1 {
        Ok(v)      => { io::print_int(v); }
        Unknown(m) => { io::println(m); }
        Err(e)     => { io::println(e); }
    }
}
