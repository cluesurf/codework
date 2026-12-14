(
var parsePositive = { |text|
    var n = text.asInteger;
    if (n <= 0) { Error("Expected positive integer").throw };
    n
};
var safeParse = { |text|
    try { parsePositive.value(text) } { 0 }
};
[safeParse.value("-4"), safeParse.value("12")].postln;
)
