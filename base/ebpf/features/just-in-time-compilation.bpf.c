#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __noinline __u64 sum_step(__u32 n) {
    __u64 acc = 0;
    // Kernel eBPF JIT compiles verified bytecode into native machine code
    for (__u32 i = 1; i <= n && i <= 100000; i++) {
        acc += i;
    }
    return acc;
}

SEC("xdp")
int jit_hot_loop(struct xdp_md *ctx) {
    return sum_step(1000) == 500500 ? XDP_PASS : XDP_DROP;
}
