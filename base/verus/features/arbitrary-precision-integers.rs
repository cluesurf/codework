use vstd::prelude::*;

verus! {

// Verus provides built-in arbitrary-precision `nat` and `int` in specification mode.
pub open spec fn pow2(exp: nat) -> nat
    decreases exp,
{
    if exp == 0 {
        1
    } else {
        2 * pow2((exp - 1) as nat)
    }
}

pub open spec fn factorial(n: nat) -> nat
    decreases n,
{
    if n == 0 {
        1
    } else {
        n * factorial((n - 1) as nat)
    }
}

pub proof fn lemma_exact_big_integers()
    ensures
        pow2(100) == 1267650600228229401496703205376nat,
        factorial(30) == 265252859812191058636308480000000nat,
{
    assert(pow2(100) == 1267650600228229401496703205376nat) by (compute);
    assert(factorial(30) == 265252859812191058636308480000000nat) by (compute);
}

fn main() {
    proof {
        lemma_exact_big_integers();
    }
}

} // verus!
