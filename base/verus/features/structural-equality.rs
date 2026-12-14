use vstd::prelude::*;

verus! {

#[derive(Debug, PartialEq, Eq)]
pub struct Node {
    pub label: &'static str,
    pub values: Vec<i32>,
}

pub proof fn lemma_seq_structural_eq() {
    let left: Seq<i32> = seq![1, 2];
    let right: Seq<i32> = seq![1, 2];
    assert(left =~= right);
}

} // verus!

fn main() {
    let first = Node { label: "a", values: vec![1, 2] };
    let second = Node { label: "a", values: vec![1, 2] };
    let other = Node { label: "a", values: vec![1, 3] };
    assert_eq!(first, second);
    assert_ne!(first, other);
}
