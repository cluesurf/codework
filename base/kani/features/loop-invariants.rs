// Verify with: kani -Z loop-contracts loop-invariants.rs
#![feature(stmt_expr_attributes)]
#![feature(proc_macro_hygiene)]

fn sum_up_to(limit: i64) -> i64 {
    let mut index: i64 = 0;
    let mut total: i64 = 0;
    #[kani::loop_invariant(0 <= index && index <= limit && total == index * (index - 1) / 2)]
    while index < limit {
        total += index;
        index += 1;
    }
    total
}

#[kani::proof]
fn verify_sum_up_to() {
    assert_eq!(sum_up_to(5), 10);

    let limit: i64 = kani::any();
    kani::assume((0..=10_000).contains(&limit));
    assert_eq!(sum_up_to(limit), limit * (limit - 1) / 2);
}
