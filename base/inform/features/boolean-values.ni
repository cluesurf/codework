"Boolean Values"

The Control Room is a room.

When play begins:
	let is ready be true;
	let has error be false;
	let ready and clean be whether or not is ready is true and has error is false;
	let failed check be whether or not has error is true or 3 > 5;
	say "isReady && !hasError = [ready and clean][line break]";
	say "hasError || (3 > 5) = [failed check][line break]".
[Truth states are distinct from numbers; writing "if 1:" fails compilation.]
