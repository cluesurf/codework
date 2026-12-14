function addOne(x) { return x + 1; }
function square(x) { return x * x; }

local ops = [addOne, square];
local value = 3;
foreach (fn in ops) {
    value = fn(value);
}
print(value + "\n");
