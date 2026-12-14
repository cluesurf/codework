"Short Circuit Logic"

The Lab is a room.
The probe count is a number that varies.

To decide whether (divisor - a number) safely divides (dividend - a number):
	if divisor is not 0 and the remainder after dividing dividend by divisor is 0:
		yes;
	no.

To decide whether probe side effect triggers:
	increase the probe count by 1;
	yes.

When play begins:
	let divisible be whether or not 0 safely divides 10;
	let bypassed be whether or not (1 is 1 or probe side effect triggers);
	say "safeDivides(0, 10) = [divisible][line break]";
	say "bypassed = [bypassed], probeCount = [probe count][line break]".
