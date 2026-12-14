% Higher-order functions accept function handles and invoke them on inputs
assert(applyTwice(@(x) x + 3, 4) == 10);
assert(applyTwice(@(x) x * 2, 3) == 12);

function result = applyTwice(fn, value)
    result = fn(fn(value));
end
