#include <core.p4>

// P4_16 targets bare-metal switch ASICs, SmartNICs, and kernel eBPF
// with zero OS runtime, libc, or heap allocator dependencies.
bit<32> add_mmio(in bit<32> a, in bit<32> b) {
    return a + b;
}

header mmio_reg_h {
    bit<32> reg_a;
    bit<32> reg_b;
    bit<32> result;
}

control FreestandingAlu(inout mmio_reg_h reg) {
    apply {
        reg.result = add_mmio(reg.reg_a, reg.reg_b); // add_mmio(19, 23) -> 42
    }
}
