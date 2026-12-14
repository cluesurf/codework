"Units of Measure"

The Track is a room.

Length is a kind of value. 1.0m specifies a length.
Duration is a kind of value. 1.0s specifies a duration.
Speed is a kind of value. 1.0m/s specifies a speed.

Speed times duration specifies a length.

When play begins:
	let distance be 100.0m;
	let elapsed be 10.0s;
	let pace be distance / elapsed;
	say "Speed: [pace][line break]".
[Adding 5.0m + 2.0s is rejected at compile time as a kind mismatch.]
