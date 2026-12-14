#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline __u32 update_score(void) {
    __u32 score = 10;
    score = score + 15;
    score = 40;
    return score;
}

SEC("xdp")
int check_score(struct xdp_md *ctx) {
    return update_score() == 40 ? XDP_PASS : XDP_DROP;
}
