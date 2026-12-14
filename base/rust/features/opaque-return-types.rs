fn make_counter() -> impl Iterator<Item = i32> {
    1..=3
}

fn main() {
    let items: Vec<i32> = make_counter().collect();
    // Callers rely only on Iterator<Item = i32>; the concrete RangeInclusive stays hidden.
    println!("{items:?}");
}
