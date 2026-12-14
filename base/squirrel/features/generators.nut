function fibonacci() {
    local a = 0;
    local b = 1;
    while (true) {
        yield a;
        local next = a + b;
        a = b;
        b = next;
    }
}

local gen = fibonacci();
local out = [];
for (local i = 0; i < 6; i++) {
    out.append(resume gen);
}
print(out[0] + "," + out[1] + "," + out[2] + "," + out[3] + "," + out[4] + "," + out[5] + "\n");
