#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Pure eBPF subprogram: no filesystem, clock, or ambient host I/O exists here.
static __always_inline __u32 normalize_name(const char src[5], char dst[4]) {
    __u32 out = 0;
    #pragma unroll
    for (__u32 i = 0; i < 5; i++) {
        if (src[i] != ' ' && out < 3)
            dst[out++] = src[i];
    }
    dst[out] = '\0';
    return out;
}

SEC("xdp")
int check_pure_normalize(struct xdp_md *ctx) {
    char out[4] = {};
    return normalize_name(" Ada ", out) == 3 ? XDP_PASS : XDP_DROP;
}
