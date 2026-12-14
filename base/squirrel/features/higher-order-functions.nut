function applyTwice(fn, value) {
    return fn(fn(value));
}

local result = applyTwice(@(x) x + 3, 4);
print(result + "\n");
