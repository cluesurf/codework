fn sum_span(values: Span<u32>) -> u32 {
    let mut total: u32 = 0;
    for value in values {
        total += *value;
    };
    total
}

fn main() {
    let items = array![10_u32, 20, 30, 40, 50];
    // `Span::slice(start, length)` borrows [20, 30, 40] (indices 1..4) without copying.
    let middle = items.span().slice(1, 3);
    assert_eq!(sum_span(middle), 90);
}
