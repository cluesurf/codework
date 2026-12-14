#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline void record_sign(__s32 n, char log[5]) {
    if (n > 0) {
        __builtin_memcpy(log, "pos", 4);
    } else if (n == 0) {
        __builtin_memcpy(log, "zero", 5);
    } else {
        __builtin_memcpy(log, "neg", 4);
    }
}

SEC("xdp")
int xdp_sign(struct xdp_md *ctx) {
    char log[5] = {};
    record_sign(-7, log);
    return log[0] == 'n' ? XDP_PASS : XDP_DROP;
}
