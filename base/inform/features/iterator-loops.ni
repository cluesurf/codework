"Iterator Loops"

The Library is a room.

To decide which number is total chars in (words - a list of texts):
	let total be 0;
	repeat with item running through words:
		increase total by the number of characters in item;
	decide on total.

When play begins:
	let words be { "ant", "bear", "cat" };
	let empty words be a list of texts;
	say "total_chars(words) = [total chars in words][line break]";
	say "total_chars(empty) = [total chars in empty words][line break]".
