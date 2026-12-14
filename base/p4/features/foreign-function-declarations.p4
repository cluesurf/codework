#include <core.p4>

// Foreign extern function implemented by the host C/hardware target
extern int<32> c_abs(in int<32> value);

control ForeignFunctionDemo(out int<32> fromNeg, out int<32> fromPos) {
    apply {
        fromNeg = c_abs(-32s42); // 42
        fromPos = c_abs(32s17);  // 17
    }
}
