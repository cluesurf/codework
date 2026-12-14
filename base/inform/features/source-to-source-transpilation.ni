"Source to Source Transpilation"

[Inform 7 transpiles source into readable Inform 6 (-format=Inform6)
 or ANSI C (-format=C) target source code before final compilation.]

The Stage is a room.

To decide which text is greet (name - a text):
	decide on "Hello, [name]!".

When play begins:
	let message be greet "Ada";
	say "[message][line break]";
	end the story.
