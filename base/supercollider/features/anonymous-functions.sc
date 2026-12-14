(
var makeAdder = { |step|
    { |x| x + step }
};
var addFive = makeAdder.value(5);
addFive.value(7).postln;
)
