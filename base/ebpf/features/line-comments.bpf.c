#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Multiply an integer input by two inside an eBPF subprogram.
static __always_inline __s32 double_value(__s32 n) {
    return n * 2; // Trailing comment ignored through newline
}

SEC("xdp")
int xdp_double(struct xdp_md *ctx) {
    __s32 doubled = double_value(21);
    return doubled == 42 ? XDP_PASS : XDP_DROP;
}
