"Lexical Scope"

The Lab is a room.
The base value is a number that varies.
The base value is 10.

To decide which number is add base to (X - a number):
	decide on X + the base value.

To run lexical check:
	let base value be 100;
	let answer be add base to 5;
	say "Caller local: [base value], addBase(5): [answer][line break]".

When play begins:
	run lexical check.
