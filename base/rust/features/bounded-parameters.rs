fn largest<T: Ord>(first: T, second: T) -> T {
    if first >= second { first } else { second }
}

fn main() {
    println!("{} {}", largest(7, 12), largest("apple", "pear"));
}
