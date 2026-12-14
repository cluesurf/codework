fn firstOrDefault<T>(items: T[:], fallback: T) -> T {
    if items.len == 0 {
        return fallback;
    }
    return items[0];
}

fn main() {
    let nums = [10, 20];
    let empty: u8[:][:] = [];
    let a = firstOrDefault(nums, 0);
    let b = firstOrDefault(empty, "none");
    print(a, " ", b); // 10 none
}
