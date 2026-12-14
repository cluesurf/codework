use std::mem::size_of;
use vstd::prelude::*;

verus! {

pub struct Verified;

pub struct Token {
    pub id: u64,
    pub proof_tag: Verified,
}

pub fn verify_token(token: Token) -> (id: u64)
    ensures
        id == token.id,
{
    token.id
}

} // verus!

fn main() {
    assert_eq!(size_of::<Verified>(), 0);
    assert_eq!(verify_token(Token { id: 7, proof_tag: Verified }), 7);
}
