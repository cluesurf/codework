use stats::{min, max};

fn bounded(value: int) -> int {
    let low = min(value, 7);
    // abs(-3); // compile error: abs is not imported
    return max(low, 3);
}
