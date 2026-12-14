function parseBinary(bits) {
    local value = 0;
    for (local i = 0; i < bits.len(); i++) {
        value = (value << 1) | (bits[i] == '1' ? 1 : 0);
    }
    return value;
}

local fromBin = parseBinary("101010");
local fromOct = 052;
local fromHex = 0x2A;
print((fromBin == 42 && fromOct == 42 && fromHex == 42) + "\n");
