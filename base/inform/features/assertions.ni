"Assertions"

The Lab is a room.

To assert (condition - a truth state) saying (reason - a text):
	if condition is false:
		end the story saying "Assertion failed: [reason]".

To decide which number is positive ratio of (numerator - a number) over (denominator - a number):
	let valid be whether or not denominator > 0;
	assert valid saying "denominator must be positive";
	if denominator <= 0:
		decide on 0;
	decide on numerator / denominator.

When play begins:
	say "positiveRatio(10, 2) = [positive ratio of 10 over 2][line break]";
	let invalid be positive ratio of 10 over 0;
	say "[invalid][line break]".
