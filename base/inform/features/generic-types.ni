"Generic Types"

The Studio is a room.

To decide which K is first or default of (items - list of values of kind K) with fallback (fallback - K):
	if the number of entries in items > 0:
		decide on entry 1 of items;
	decide on fallback.

When play begins:
	let scores be { 10, 20 };
	let names be a list of texts;
	let first score be first or default of scores with fallback 0;
	let first name be first or default of names with fallback "none";
	say "First score: [first score][line break]";
	say "First name: [first name][line break]".
