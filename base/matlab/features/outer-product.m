% Implicit expansion between a column vector and row vector computes outer products
left = [1, 2, 3];
right = [10, 20, 30];
products = left.' .* right;

sums = bsxfun(@plus, [1; 2], [10, 20]);

assert(isequal(products, [10, 20, 30; 20, 40, 60; 30, 60, 90]));
assert(isequal(sums, [11, 21; 12, 22]));
