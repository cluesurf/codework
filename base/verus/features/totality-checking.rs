use vstd::prelude::*;

verus! {

pub enum List<T> {
    Nil,
    Cons(T, Box<List<T>>),
}

// Verus enforces both exhaustive coverage and structural termination (`decreases xs`).
pub open spec fn length<T>(xs: List<T>) -> nat
    decreases xs,
{
    match xs {
        List::Nil => 0,
        List::Cons(_, tail) => 1 + length(*tail),
    }
}

pub proof fn lemma_three_elements() {
    let xs = List::Cons(
        1int,
        Box::new(List::Cons(2int, Box::new(List::Cons(3int, Box::new(List::Nil))))),
    );
    assert(length(xs) == 3);
}

fn main() {
    proof {
        lemma_three_elements();
    }
}

} // verus!
