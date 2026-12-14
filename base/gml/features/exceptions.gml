function parsePositive(text) {
    var value = real(text);
    if (value <= 0) {
        throw "Expected positive number";
    }
    return value;
}

function parseOrZero(text) {
    try {
        return parsePositive(text);
    } catch (_err) {
        return 0;
    }
}

var fallback = parseOrZero("-4");
var parsed = parseOrZero("12");
