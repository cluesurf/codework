% Logical values use true/false with ~ (NOT), && (AND), and || (OR)
isReady = true;
hasError = false;

canRun = isReady && ~hasError;
failed = ~isReady || hasError;
comparison = false || (3 > 5);

assert(canRun);
assert(~failed);
assert(~comparison);
assert(isa(true, "logical"));
assert(~isa(1, "logical"));
