function applyTwice(fn, value) {
    return fn(fn(value));
}

var result = applyTwice(function(x) { return x + 3; }, 4);
