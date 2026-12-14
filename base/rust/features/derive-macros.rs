#[derive(Debug, PartialEq, Eq)]
struct User {
    name: &'static str,
}

fn main() {
    let a = User { name: "Ada" };
    let b = User { name: "Ada" };
    println!("{a:?} equal={}", a == b);
}
