use vstd::prelude::*;

verus! {

// `vstd::seq::Seq` is a persistent immutable sequence in Verus specs and proofs.
pub proof fn lemma_persistent_seq() {
    let base: Seq<i32> = seq![1, 2, 3];
    let next: Seq<i32> = base.push(4);
    assert(base =~= seq![1, 2, 3]);
    assert(next =~= seq![1, 2, 3, 4]);
}

pub fn derive_version(base: &Vec<i32>, item: i32) -> (pair: (Vec<i32>, Vec<i32>))
    ensures
        pair.0@ == base@,
        pair.1@ == base@.push(item),
{
    let original = base.clone();
    let mut next = base.clone();
    next.push(item);
    (original, next)
}

} // verus!

fn main() {
    let base = vec![1, 2, 3];
    let (kept, next) = derive_version(&base, 4);
    assert_eq!(kept, vec![1, 2, 3]);
    assert_eq!(next, vec![1, 2, 3, 4]);
}
