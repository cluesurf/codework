module nominal_compatibility;

import std::io;
import std::core::string;

struct Account
{
	int id;
}

struct Customer
{
	int id;
}

fn String close_account(Account account)
{
	return string::tformat("closed-%d", account.id);
}

fn void main()
{
	@pool()
	{
		Account account = { .id = 1 };
		Customer customer = { .id = 1 };
		// Calling close_account(customer) is rejected by nominal typing.
		io::printfn("%s (customer=%d)", close_account(account), customer.id);
	};
}
