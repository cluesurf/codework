sub makeAdder(Int $offset) {
    return sub (Int $value --> Int) {
        $value + $offset
    };
}

my &add-seven = makeAdder(7);
my &add-ten   = makeAdder(10);
say add-seven(5);
say add-ten(5);
