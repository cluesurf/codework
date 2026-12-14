fn compare_pair(pair: (i32, i32)) -> &'static str {
    match pair {
        (x, y) if x == y => "equal",
        (x, y) if x > y => "greater",
        _ => "less",
    }
}

fn main() {
    assert_eq!(compare_pair((3, 3)), "equal");
    assert_eq!(compare_pair((5, 2)), "greater");
    assert_eq!(compare_pair((1, 4)), "less");
}
