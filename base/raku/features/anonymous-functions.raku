sub makeAdder(Int $step) {
    -> Int $value { $value + $step }
}

my &add-five = makeAdder(5);
say add-five(7);
say makeAdder(10)(3);
