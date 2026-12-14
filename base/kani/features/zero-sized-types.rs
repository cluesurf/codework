use std::mem::size_of;

struct Verified;

struct Token {
    identifier: u32,
    _proof: Verified,
}

fn verify_token(token: Token) -> u32 {
    token.identifier
}

#[kani::proof]
fn verify_zero_sized_types() {
    assert_eq!(size_of::<Verified>(), 0);
    assert_eq!(size_of::<Token>(), size_of::<u32>());
    assert_eq!(verify_token(Token { identifier: 7, _proof: Verified }), 7);
}
