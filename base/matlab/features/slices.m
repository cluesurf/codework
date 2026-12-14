% Contiguous 1-based range indexing extracts a subarray slice cleanly
items = [10, 20, 30, 40, 50];
middle = items(2:4);
total = sum(middle);

assert(isequal(middle, [20, 30, 40]));
assert(total == 90);
