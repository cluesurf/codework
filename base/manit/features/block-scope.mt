fn shadow_total() -> (int, int) {
    let total = 10;
    let inner_total = {
        let total = 25;
        total
    };
    return (inner_total, total);
}
