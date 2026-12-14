// FAUST infers signal types (int vs float), intervals, and rates without annotations.
values = (1, 2, 3);
doubled = values : par(i, 3, *(2));
total = doubled :> _;

// (1, 2, 3) -> (2, 4, 6) -> 12 (all inferred as int)
process = total;
