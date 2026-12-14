fn first_or_default<T: Copy>(items: &[T], fallback: T) -> T {
    items.first().copied().unwrap_or(fallback)
}

fn main() {
    let first_number = first_or_default(&[10, 20], 0);
    let first_label = first_or_default::<&str>(&[], "none");
    println!("{first_number} {first_label}");
}
