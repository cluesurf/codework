use std::mem::size_of;

struct Verified;

struct Token {
    id: u32,
    _marker: Verified,
}

fn verify_token(token: Token) -> u32 {
    token.id
}

fn main() {
    assert_eq!(size_of::<Verified>(), 0);
    let token = Token { id: 7, _marker: Verified };
    assert_eq!(verify_token(token), 7);
}
