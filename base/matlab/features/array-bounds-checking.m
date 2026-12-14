% Indexing checks array bounds at runtime and throws MATLAB:badsubscript
nums = [10, 20, 30];
assert(readAt(nums, 3) == 30);

outOfBounds = false;
try
    readAt(nums, 5);
catch err
    outOfBounds = strcmp(err.identifier, "MATLAB:badsubscript");
end
assert(outOfBounds);

function value = readAt(values, index)
    value = values(index);
end
