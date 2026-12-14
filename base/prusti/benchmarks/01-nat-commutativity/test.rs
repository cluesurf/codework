mod code;

use code::*;
use prusti_contracts::*;

#[ensures(add_nat(3, 0) == 3)]
#[ensures(add_nat(2, 3) == add_nat(3, 2))]
fn verify_nat_commutativity() {
    lemma_add_zero_left(3);
    lemma_add_zero_right(3);
    lemma_add_commutativity(2, 3);
}

fn main() {
    verify_nat_commutativity();
}
