(
var base = 10;
var addBase = { |x| x + base };
var caller = {
    var base = 100;
    addBase.value(5)
};
caller.value.postln;
)
