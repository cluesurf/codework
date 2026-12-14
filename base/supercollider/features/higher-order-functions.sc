(
var applyTwice = { |fn, value|
    fn.value(fn.value(value))
};
applyTwice.value({ |x| x + 3 }, 4).postln;
)
