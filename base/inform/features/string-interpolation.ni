"String Interpolation"

The Desk is a room.

To decide which text is format status for (name - a text) with (unread count - a number):
	decide on "Hello, [name] ([unread count] unread)".

When play begins:
	let status be format status for "Ada" with 3;
	say "[status][line break]".
