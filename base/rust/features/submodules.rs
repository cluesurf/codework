mod math {
    pub fn square(x: i32) -> i32 {
        x * x
    }

    pub mod test {
        pub fn run() {
            assert_eq!(super::square(5), 25);
        }
    }
}

fn main() {
    println!("{}", math::square(5));
    math::test::run();
}
