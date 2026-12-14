% Line comments start with '%' and run through the end of the line
assert(doubleValue(6) == 12);
assert(doubleValue(-3) == -6);

% Compute twice the supplied numeric input
function result = doubleValue(n)
    result = 2 * n; % Multiply the input by 2
end
