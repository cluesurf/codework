function makeAdder(step) {
    return method({ step: step }, function(value) {
        return value + step;
    });
}

var addFive = makeAdder(5);
var result = addFive(7);
