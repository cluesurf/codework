#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int structured_filter(struct xdp_md *ctx) {
    __u32 total = 0;
    // Well-nested loop and conditional regions pass eBPF CFG verification.
    // Irreducible cross-jumps into a loop body are rejected before loading.
    for (__u32 i = 0; i < 4; i++) {
        if ((i & 1) == 0)
            total += i;
        else
            total += 1;
    }
    return total == 4 ? XDP_PASS : XDP_DROP;
}
