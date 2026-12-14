% Explicit line continuation joins physical lines with '...'
total = computeContinuedTotal();
assert(total == 60);

function total = computeContinuedTotal()
    total = 10 + ...
        20 + ...
        30;
end
