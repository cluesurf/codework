fn first_or_default<T>(items: &[T], fallback: T) -> T {
    if items.len() > 0 {
        return items[0];
    }
    return fallback;
}

fn main() {
    let first_num = first_or_default(&[10, 20], 0);
    let empty: [str] = [];
    let first_str = first_or_default(&empty, "none");
}
