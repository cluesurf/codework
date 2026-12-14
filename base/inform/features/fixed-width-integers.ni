"Fixed Width Integers"

The Register Room is a room.

[Glulx stores numbers as fixed 32-bit signed integers; Z-machine uses 16-bit signed.]
A byte integer is a kind of value. 127b specifies a byte integer.
A port integer is a kind of value. 65535p specifies a port integer.

When play begins:
	let small be 127b;
	let port be 65535p;
	let wide be 2147483647;
	say "Small (1-byte range): [small][line break]";
	say "Port (2-byte range): [port][line break]";
	say "Glulx number (4 bytes): [wide][line break]".
