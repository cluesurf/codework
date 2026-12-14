// Single-character literals coerce to Gosu's primitive char type.
var letter : char = 'A'
var omega : char = 'Ω'

var letterCode : int = letter as int
var omegaCode : int = omega as int
print("${letter} -> ${letterCode}")
print("${omega} -> ${omegaCode}")
