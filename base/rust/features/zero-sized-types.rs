use std::mem::size_of;

struct Verified;
struct Token(u32, Verified);

fn verify_token(token: Token) -> u32 {
    token.0
}

fn main() {
    let value = verify_token(Token(7, Verified));
    println!("size={} value={value}", size_of::<Verified>());
}
