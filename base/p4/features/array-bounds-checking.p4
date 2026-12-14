#include <core.p4>

header elem_h {
    bit<32> value;
}

bool readAt(in elem_h[3] nums, in bit<8> index, out bit<32> outVal) {
    // Indexing past stack bounds yields an invalid header instead of raw memory
    if (index < 8w3 && nums[index].isValid()) {
        outVal = nums[index].value;
        return true;
    }
    outVal = 32w0;
    return false;
}

control BoundsCheckDemo(in elem_h[3] nums, out bit<32> okVal, out bool oobOk) {
    apply {
        bit<32> unused;
        bool valid = readAt(nums, 8w2, okVal); // 30 when [10, 20, 30]
        oobOk      = readAt(nums, 8w5, unused); // false (out of bounds)
        if (!valid) { okVal = 32w0; }
    }
}
