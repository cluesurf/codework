function testBlockScope() {
    local total = 10;
    local innerTotal = 0;
    {
        local total = 25;
        innerTotal = total;
    }
    return [innerTotal, total];
}

local pair = testBlockScope();
print(pair[0] + ", " + pair[1] + "\n");
