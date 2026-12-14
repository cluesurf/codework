fn scoped_totals(): (i32, i32) {
    const total: i32 = 10;
    var inner_total: i32 = 0;
    {
        const total: i32 = 25;
        inner_total = total;
    }
    return (inner_total, total);
}

fn main(): i32 {
    const pair = scoped_totals();
    return if pair.0 == 25 && pair.1 == 10 { 0 } else { 1 };
}
