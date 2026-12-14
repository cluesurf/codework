struct Account {
	id int
}

struct Customer {
	id int
}

fn close_account(account Account) string {
	return 'closed-${account.id}'
}

fn main() {
	println(close_account(Account{ id: 1 }))
	// close_account(Customer{ id: 1 }) // compile error: cannot use Customer as Account
}
