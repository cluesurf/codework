(
var letter = $A;
var omegaBytes = "Ω".ascii;
var omegaCode = ((omegaBytes[0] & 31) << 6) | (omegaBytes[1] & 63);
[letter.isKindOf(Char), letter.ascii, omegaCode].postln;
)
