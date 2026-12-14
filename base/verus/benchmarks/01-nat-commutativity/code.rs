use vstd::prelude::*;

verus! {

pub enum Unary {
    Zero,
    Succ(Box<Unary>),
}

pub open spec fn add_unary(a: Unary, b: Unary) -> Unary
    decreases a,
{
    match a {
        Unary::Zero => b,
        Unary::Succ(p) => Unary::Succ(Box::new(add_unary(*p, b))),
    }
}

pub proof fn lemma_add_zero_left(a: Unary)
    ensures
        add_unary(Unary::Zero, a) == a,
{
}

pub proof fn lemma_add_zero_right(a: Unary)
    ensures
        add_unary(a, Unary::Zero) == a,
    decreases a,
{
    match a {
        Unary::Zero => {},
        Unary::Succ(p) => lemma_add_zero_right(*p),
    }
}

pub proof fn lemma_add_succ_right(a: Unary, b: Unary)
    ensures
        add_unary(a, Unary::Succ(Box::new(b))) == Unary::Succ(Box::new(add_unary(a, b))),
    decreases a,
{
    match a {
        Unary::Zero => {},
        Unary::Succ(p) => lemma_add_succ_right(*p, b),
    }
}

pub proof fn lemma_add_commutativity(a: Unary, b: Unary)
    ensures
        add_unary(a, b) == add_unary(b, a),
    decreases a,
{
    match a {
        Unary::Zero => {
            lemma_add_zero_right(b);
        },
        Unary::Succ(p) => {
            lemma_add_commutativity(*p, b);
            lemma_add_succ_right(b, *p);
        },
    }
}

} // verus!
