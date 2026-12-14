% while tests its condition before entering the loop body
assert(halvings(16) == 4);
assert(halvings(1) == 0);

function steps = halvings(n)
    steps = 0;
    while n > 1
        n = floor(n / 2);
        steps = steps + 1;
    end
end
