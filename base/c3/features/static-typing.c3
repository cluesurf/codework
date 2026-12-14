module static_typing;

import std::io;

fn int line_total(int unit_price, int quantity)
{
	return unit_price * quantity;
}

fn void main()
{
	int total = line_total(15, 3);
	io::printfn("%d", total);
}
