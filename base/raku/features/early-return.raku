sub first-even(@numbers --> Int) {
    for @numbers -> $value {
        return $value if $value %% 2;
    }
    -1
}

say first-even([1, 3, 8, 10]);
say first-even([1, 3, 5]);
