package main

import "core:fmt"

Verified :: struct {}

Token :: struct {
	id:    int,
	proof: Verified,
}

verify_token :: proc(token: Token) -> int {
	return token.id
}

main :: proc() {
	token := Token{id = 7, proof = Verified{}}
	fmt.println("size_of(Verified):", size_of(Verified), "id:", verify_token(token))
}
