"Static Typing"

The Shop is a room.

To decide which number is line total for (unit price - a number) times (quantity - a number):
	decide on unit price * quantity.

When play begins:
	let total be line total for 15 times 3;
	say "lineTotal(15, 3) = [total][line break]".
[Passing a text such as "15" fails compile-time kind checking.]
