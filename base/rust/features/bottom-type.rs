fn fail(message: &str) -> ! {
    panic!("{message}");
}

fn require_positive(n: i32) -> i32 {
    if n > 0 {
        n
    } else {
        fail("expected positive integer")
    }
}

fn main() {
    println!("{}", require_positive(8));
}
