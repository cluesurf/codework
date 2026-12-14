function parsePositive(text) {
    local value = text.tointeger();
    if (value <= 0) {
        throw "expected positive integer";
    }
    return value;
}

function safeParse(text) {
    try {
        return parsePositive(text);
    } catch (err) {
        return 0;
    }
}

print(safeParse("-4") + ", " + safeParse("12") + "\n");
