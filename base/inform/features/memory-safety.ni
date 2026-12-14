"Memory Safety"

The Vault is a room.

[Inform passes lists by value with bounds-checked VM storage and no raw pointers.]
To decide which number is sum of (values - a list of numbers):
	let total be 0;
	repeat with item running through values:
		increase total by item;
	decide on total.

When play begins:
	let readings be { 2, 4, 6 };
	let subtotal be sum of readings;
	add 8 to readings;
	say "Sum: [subtotal], Length: [number of entries in readings][line break]".
