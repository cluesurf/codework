use prusti_contracts::*;

#[pure]
#[requires(a <= 1_000_000 && b <= 1_000_000)]
#[ensures(result == a + b)]
pub fn add_nat(a: u64, b: u64) -> u64 {
    if a == 0 {
        b
    } else {
        1 + add_nat(a - 1, b)
    }
}

#[requires(a <= 1_000_000)]
#[ensures(add_nat(0, a) == a)]
pub fn lemma_add_zero_left(a: u64) {
    let _ = a;
}

#[requires(a <= 1_000_000)]
#[ensures(add_nat(a, 0) == a)]
pub fn lemma_add_zero_right(a: u64) {
    if a > 0 {
        lemma_add_zero_right(a - 1);
    }
}

#[requires(a <= 1_000_000 && b <= 1_000_000)]
#[ensures(add_nat(a, b) == add_nat(b, a))]
pub fn lemma_add_commutativity(a: u64, b: u64) {
    if a > 0 {
        lemma_add_commutativity(a - 1, b);
    }
}
