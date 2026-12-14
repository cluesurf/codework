fn scoped_totals() -> (i64, i64) {
    let total = 10;
    let inner_total = {
        let total = 25;
        total
    };
    (inner_total, total)
}

fn main() {
    assert_eq!(scoped_totals(), (25, 10));
}
