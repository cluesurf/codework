struct LinearScale {
    factor: i32,
    offset: i32,
}

impl LinearScale {
    fn new(factor: i32, offset: i32) -> Self {
        Self { factor, offset }
    }

    // Stable Rust creates callable objects via `Fn` closures capturing struct state
    // (direct `impl Fn` on custom structs requires nightly `fn_traits`).
    fn into_callable(self) -> impl Fn(i32) -> i32 {
        move |input| self.factor * input + self.offset
    }
}

fn main() {
    let scale = LinearScale::new(3, 2).into_callable();
    assert_eq!(scale(5), 17);
    assert_eq!(scale(0), 2);
    println!("{} {}", scale(5), scale(0));
}
