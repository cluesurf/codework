"First Class Functions"

The Workshop is a room.

To decide which number is add one to (N - a number) (this is the add-one phrase):
	decide on N + 1.

To decide which number is square of (N - a number) (this is the square phrase):
	decide on N * N.

To decide which number is apply all (ops - a list of phrases number -> number) to (initial - a number):
	let current be initial;
	repeat with op running through ops:
		now current is op applied to current;
	decide on current.

When play begins:
	let pipeline be { the add-one phrase, the square phrase };
	say "Result: [apply all pipeline to 3][line break]".
