"Block Scope"

The Lab is a room.
The total amount is a number that varies.
The total amount is 10.

To decide which number is inner total demo:
	let inner total be 0;
	if 1 is 1:
		let total amount be 25;
		now inner total is total amount;
	decide on inner total.

When play begins:
	let inner value be inner total demo;
	say "([inner value], [total amount])[line break]".
