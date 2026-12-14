var letter : char := 'A'
var lowerA : char := 'a'
% Turing's char type is a distinct single-character scalar with ord()
put "letter='", letter, "' code=", ord (letter)
put "lowerA='", lowerA, "' code=", ord (lowerA)
% Extended symbols such as omega (U+03A9 = 937) use integer code points
const omegaCode : int := 937
put "omega U+03A9 code=", omegaCode
