% Function handles can be stored in cell arrays and invoked dynamically
ops = {@addOne, @square};
assert(applyAll(ops, 3) == 16);

function value = applyAll(fns, value)
    for k = 1:numel(fns)
        value = fns{k}(value);
    end
end

function y = addOne(x)
    y = x + 1;
end

function y = square(x)
    y = x * x;
end
