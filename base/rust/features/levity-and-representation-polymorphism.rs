fn pick_first<T>(a: T, _b: T) -> T {
    a
}

fn main() {
    let boxed: Box<str> = pick_first(Box::from("left"), Box::from("right"));
    let unboxed: i64 = pick_first(10_i64, 20_i64);
    println!("{boxed} {unboxed}");
}
