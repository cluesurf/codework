% Stepped colon subscripts start:stride:stop pick every second element
numbers = [0, 1, 2, 3, 4, 5, 6, 7];
picked = everySecond(numbers);
assert(isequal(picked, [1, 3, 5]));

function out = everySecond(values)
    out = values(2:2:7);
end
