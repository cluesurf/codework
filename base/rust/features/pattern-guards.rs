fn compare_pair(pair: (i32, i32)) -> &'static str {
    match pair {
        (x, y) if x == y => "equal",
        (x, y) if x > y => "greater",
        _ => "less",
    }
}

fn main() {
    println!("{} {} {}", compare_pair((3, 3)), compare_pair((5, 2)), compare_pair((1, 4)));
}
