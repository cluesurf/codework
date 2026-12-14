module call_by_value;

import std::io;

fn int add_ten_locally(int amount)
{
	amount = amount + 10;
	return amount;
}

fn void main()
{
	int price = 50;
	int adjusted = add_ten_locally(price);
	io::printfn("returned=%d price=%d", adjusted, price);
}
