"Early Return"

The Archive is a room.

To decide which number is first even in (nums - a list of numbers):
	repeat with n running through nums:
		if the remainder after dividing n by 2 is 0:
			decide on n;
	decide on -1.

When play begins:
	let sample A be { 1, 3, 8, 10 };
	let sample B be { 1, 3, 5 };
	say "first_even(A) = [first even in sample A][line break]";
	say "first_even(B) = [first even in sample B][line break]".
