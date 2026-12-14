fn block_scope_demo() -> (i32, i32) {
    let total = 10;
    let inner_total = {
        let total = 25;
        total
    };
    (inner_total, total)
}

fn main() {
    println!("{:?}", block_scope_demo());
}
