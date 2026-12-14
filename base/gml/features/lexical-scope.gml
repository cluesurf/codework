var env = { base: 10 };
var addBase = method(env, function(x) {
    return x + base;
});

function caller() {
    var base = 100;
    return addBase(5);
}

var result = caller();
