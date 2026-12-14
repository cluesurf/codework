#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static const __u32 MAX_RETRIES = 3;

static __always_inline __u32 total_attempts(__u32 extra) {
    return MAX_RETRIES + extra;
}

SEC("xdp")
int check_attempts(struct xdp_md *ctx) {
    __u32 attempts = total_attempts(2); // Evaluates to 5
    return attempts == 5 ? XDP_PASS : XDP_DROP;
}
