% Logical mask indexing compresses a vector in one vectorized pass
values = [10, 20, 30, 40, 50];
mask = logical([1, 0, 1, 0, 1]);
kept = values(mask);

shortValues = [1, 2, 3];
emptyResult = shortValues(logical([0, 0, 0]));

assert(isequal(kept, [10, 30, 50]));
assert(isempty(emptyResult));
