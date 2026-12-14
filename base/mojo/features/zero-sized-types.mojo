from std.sys import size_of


@fieldwise_init
struct Verified(Copyable, Movable):
    pass


@fieldwise_init
struct Token(Copyable, Movable):
    var id: Int
    var proof: Verified


fn verify_token(token: Token) -> Int:
    return token.id


fn main():
    print(size_of[Verified]())
    print(verify_token(Token(7, Verified())))
