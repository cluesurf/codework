"Pattern Matching"

The Hall is a room.

Score classifying is a number based rulebook producing a text.

Score classifying 100:
	rule succeeds with result "perfect".

Score classifying a number (called N) when N >= 80 and N <= 99:
	rule succeeds with result "strong".

Score classifying a number (called N) when N >= 60 and N <= 79:
	rule succeeds with result "passing".

Score classifying a number:
	rule succeeds with result "retry".

When play begins:
	repeat with s running through { 100, 88, 65, 42 }:
		let grade be the text produced by the score classifying rules for s;
		say "[s] -> [grade][line break]".
