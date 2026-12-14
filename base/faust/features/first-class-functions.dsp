// Functions are first-class block diagrams that can be grouped and applied via `case`.
addOne = +(1);
square = _ <: *;

// Apply a parallel collection of unary operations sequentially from left to right
applyAll = case {
    ((f, rest), x) => applyAll(rest, x : f);
    (f, x) => x : f;
};

ops = (addOne, square);

// applyAll((addOne, square), 3) -> 3 -> 4 -> 16
process = applyAll(ops, 3);
