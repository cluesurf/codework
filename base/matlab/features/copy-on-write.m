% Arrays share backing storage on assignment and clone lazily on first write
original = [10, 20, 30];
copy = original;

% Writing into copy triggers copy-on-write so original stays unchanged
copy(1) = 99;

assert(isequal(original, [10, 20, 30]));
assert(isequal(copy, [99, 20, 30]));
