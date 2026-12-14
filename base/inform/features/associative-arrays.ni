"Associative Arrays"

The Scoreboard is a room.

Table of Scores
member	points
"ada"	95
"lin"	88
"sam"	91

To decide which number is lookup score for (name - a text):
	if name is a member listed in the Table of Scores:
		decide on the points corresponding to a member of name in the Table of Scores;
	decide on 0.

When play begins:
	choose row with a member of "lin" in the Table of Scores;
	now the points entry is 92;
	let lin score be lookup score for "lin";
	let ada score be lookup score for "ada";
	say "lin -> [lin score], ada -> [ada score][line break]".
