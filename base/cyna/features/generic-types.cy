fn first_or_default<T>(items: &List<T>, fallback: T): T {
    if items.len() > 0 {
        return items[0];
    }
    return fallback;
}

fn main(): i32 {
    const nums: List<i32> = [10, 20];
    const empty: List<string> = List<string>.new();
    const first_num = first_or_default<i32>(&nums, 0);
    const first_text = first_or_default<string>(&empty, "none");
    return if first_num == 10 && first_text == "none" { 0 } else { 1 };
}
