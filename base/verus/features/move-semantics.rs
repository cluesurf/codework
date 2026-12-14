use vstd::prelude::*;

verus! {

pub fn consume(text: Vec<u8>) -> (len: usize)
    ensures
        len == text@.len(),
{
    text.len()
}

} // verus!

fn main() {
    let owned_text = b"verus".to_vec();
    let len = consume(owned_text);
    assert_eq!(len, 5);
    // Reading `owned_text` after move is rejected statically (E0382).
}
