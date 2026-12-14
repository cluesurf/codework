(
var total = 10;
var innerTotal;
{
    var total = 25;
    innerTotal = total;
}.value;
[innerTotal, total].postln;
)
