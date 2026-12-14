(
var circleArea = { |radius| 3.141592653589793 * radius * radius };
var posInf = 1.0 / 0.0;
var notANum = 0.0 / 0.0;
[circleArea.value(2.5), posInf, notANum != notANum].postln;
)
