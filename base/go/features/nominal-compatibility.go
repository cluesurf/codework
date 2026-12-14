package main

import "fmt"

type Account struct{ ID int }
type Customer struct{ ID int }

func closeAccount(account Account) string {
	return fmt.Sprintf("closed-%d", account.ID)
}

func main() {
	account := Account{ID: 1}
	customer := Customer{ID: 1}
	fmt.Println(closeAccount(account))
	// closeAccount(customer) fails at compile time: Customer is not Account.
	_ = customer
}
