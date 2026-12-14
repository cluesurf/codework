// Capture a CPU profile or execution trace with built-in toolchain flags:
//   cyna run --profile fib.cy
//   cyna run --trace fib.cy
fn fib(n: i64): i64 {
    if n <= 1 {
        return n;
    }
    return fib(n - 1) + fib(n - 2);
}

fn main(): i32 {
    return if fib(30) == 832040 { 0 } else { 1 };
}
