use fmt;

export type account = struct {
	id: int,
};

export type customer = struct {
	id: int,
};

export fn close_account(target: account) str = {
	return fmt::asprintf("closed-{}", target.id)!;
};

export fn main() void = {
	const acc = account { id = 1 };
	const cust = customer { id = 1 };
	cust: void;
	const status = close_account(acc);
	defer free(status);
	// close_account(cust); // compile-time type error: customer is not account
	assert(status == "closed-1");
	fmt::println(status)!;
};
