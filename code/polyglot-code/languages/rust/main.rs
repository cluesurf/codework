fn fact(n: u64) -> u64 {
    if n <= 1 { 1 } else { n * fact(n - 1) }
}

fn main() {
    println!("Hello, World! - Rayyan Anwar");
    let (mut a, mut b) = (0u64, 1u64);
    let mut out: Vec<String> = Vec::new();
    for _ in 0..10 {
        out.push(a.to_string());
        let t = a + b;
        a = b;
        b = t;
    }
    println!("Fibonacci(10): {}", out.join(" "));
    println!("Factorial(5): {}", fact(5));
}
