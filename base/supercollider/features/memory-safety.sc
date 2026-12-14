(
// Fixed-width typed RawArray buffer manipulated in place without reallocating.
var values = FloatArray[10.0, 20.0, 30.0, 40.0];
var sliceSum = values[1..2].sum;
values[0] = values[0] + sliceSum;
[sliceSum, values[0]].postln;
)
