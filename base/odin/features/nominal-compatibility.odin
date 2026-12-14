package main

import "core:fmt"

Account :: struct {
	id: int,
}

Customer :: struct {
	id: int,
}

close_account :: proc(account: Account) -> string {
	return fmt.tprintf("closed-%d", account.id)
}

main :: proc() {
	account := Account{id = 1}
	customer := Customer{id = 1}
	_ = customer // Passing customer to close_account is a compile-time type error.
	fmt.println(close_account(account))
}
