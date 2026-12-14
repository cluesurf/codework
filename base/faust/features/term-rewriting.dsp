// FAUST `case` performs compile-time term rewriting over block-diagram terms.
// Encode Peano numerals as `zero = 0` and successor `s(x) = (1, x)`.
zero = 0;
s(x) = (1, x);

add = case {
    (0, y) => y;
    ((1, x), y) => s(add(x, y));
};

toInt = case {
    (0) => 0;
    ((1, x)) => 1 + toInt(x);
};

// add(s(s(zero)), s(zero)) -> s(s(s(zero))) (3), add(zero, s(zero)) -> s(zero) (1)
three = add(s(s(zero)), s(zero));
one = add(zero, s(zero));

process = toInt(three), toInt(one);
