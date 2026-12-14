use vstd::prelude::*;

verus! {

pub fn total_chars(words: &[&str]) -> (total: usize)
    requires
        words@.len() <= 100,
        forall|k: int| 0 <= k < words@.len() ==> words@[k]@.len() <= 1000,
    ensures
        total <= words@.len() * 1000,
{
    let mut total: usize = 0;
    for idx in 0..words.len()
        invariant
            0 <= idx <= words.len(),
            total <= idx * 1000,
    {
        total = total + words[idx].len();
    }
    total
}

} // verus!

pub fn total_chars_iter(words: &[&str]) -> usize {
    let mut total = 0usize;
    for word in words {
        total += word.len();
    }
    total
}

fn main() {
    assert_eq!(total_chars_iter(&["ant", "bear", "cat"]), 10);
    assert_eq!(total_chars_iter(&[]), 0);
}
