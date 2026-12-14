"Recursive Bindings"

The Lab is a room.

To decide which number is factorial of (N - a number) (this is the factorial phrase):
	if N <= 1:
		decide on 1;
	decide on N * factorial of (N - 1).

When play begins:
	let compute be the factorial phrase;
	say "factorial(5) = [compute applied to 5][line break]";
	say "factorial(0) = [compute applied to 0][line break]".
