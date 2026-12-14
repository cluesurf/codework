#include <core.p4>

struct quad_t {
    int<32> e0;
    int<32> e1;
    int<32> e2;
    int<32> e3;
}

int<32> first_even(in quad_t nums) {
    if (((bit<32>)nums.e0 & 32w1) == 32w0) { return nums.e0; }
    if (((bit<32>)nums.e1 & 32w1) == 32w0) { return nums.e1; }
    if (((bit<32>)nums.e2 & 32w1) == 32w0) { return nums.e2; }
    if (((bit<32>)nums.e3 & 32w1) == 32w0) { return nums.e3; }
    return -32s1;
}

control EarlyReturnDemo(out int<32> found, out int<32> none) {
    apply {
        found = first_even({ 32s1, 32s3, 32s8, 32s10 }); // 8
        none  = first_even({ 32s1, 32s3, 32s5, 32s7 });  // -1
    }
}
