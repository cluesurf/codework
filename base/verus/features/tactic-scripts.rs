use vstd::prelude::*;

verus! {

// Verus replaces interactive tactic scripts with structured proof blocks
// and Z3 solver directives such as `by (compute)` and `by (nonlinear_arith)`.
pub enum Unary {
    Zero,
    Succ(Box<Unary>),
}

pub open spec fn add_unary(a: Unary, b: Unary) -> Unary
    decreases a,
{
    match a {
        Unary::Zero => b,
        Unary::Succ(prev) => Unary::Succ(Box::new(add_unary(*prev, b))),
    }
}

pub proof fn lemma_add_zero(n: Unary)
    ensures
        add_unary(n, Unary::Zero) == n,
    decreases n,
{
    match n {
        Unary::Zero => {},
        Unary::Succ(prev) => {
            lemma_add_zero(*prev);
        },
    }
}

pub proof fn lemma_add_zero_nat(n: nat)
    ensures
        n + 0 == n,
{
    assert(n + 0 == n) by (nonlinear_arith);
}

fn main() {
    proof {
        lemma_add_zero_nat(42);
    }
}

} // verus!
