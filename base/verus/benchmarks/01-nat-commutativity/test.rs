mod code;

use code::*;
use vstd::prelude::*;

verus! {

proof fn verify_nat_commutativity() {
    let two = Unary::Succ(Box::new(Unary::Succ(Box::new(Unary::Zero))));
    let three = Unary::Succ(Box::new(Unary::Succ(Box::new(Unary::Succ(Box::new(Unary::Zero))))));

    lemma_add_zero_left(three);
    assert(add_unary(Unary::Zero, three) == three);

    lemma_add_zero_right(three);
    assert(add_unary(three, Unary::Zero) == three);

    lemma_add_commutativity(two, three);
    assert(add_unary(two, three) == add_unary(three, two));
}

fn main() {
    proof {
        verify_nat_commutativity();
    }
}

} // verus!
