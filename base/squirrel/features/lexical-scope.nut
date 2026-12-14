local base = 10;

function addBase(x) {
    return x + base;
}

function caller() {
    local base = 100;
    return addBase(5);
}

print(caller() + "\n");
