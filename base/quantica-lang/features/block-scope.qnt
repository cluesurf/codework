fn block_scope_demo() -> (int, int) {
    let total: int = 10;
    let mut inner_total: int = 0;
    {
        let total: int = 25;
        inner_total = total;
    }
    return (inner_total, total);
}

fn main() {
    let pair = block_scope_demo();
    print(pair);
}
