"Default Arguments"

The Hall is a room.

To decide which text is greet (name - a text) with (punctuation - a text):
	decide on "Hello, [name][punctuation]".

To decide which text is greet (name - a text):
	decide on greet name with "!".

When play begins:
	let default greeting be greet "Ada";
	let custom greeting be greet "Ada" with "?";
	say "[default greeting][line break][custom greeting][line break]".
