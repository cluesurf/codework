(
var fib = Routine({
    var a = 0, b = 1, nextVal;
    loop {
        a.yield;
        nextVal = a + b;
        a = b;
        b = nextVal;
    }
});
6.collect({ fib.next }).postln;
)
