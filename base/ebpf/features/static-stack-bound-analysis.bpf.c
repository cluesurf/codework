#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// eBPF verifier computes worst-case stack across the call graph (max 512 bytes)
// and rejects recursion statically before loading.
static __noinline __u32 filter_sample(__u32 sample) {
    __u8 scratch[32] = {};
    scratch[0] = (__u8)sample;
    return scratch[0];
}

static __noinline __u32 sensor_step(__u32 raw) {
    __u8 window[64] = {};
    window[0] = (__u8)filter_sample(raw);
    return window[0];
}

SEC("xdp")
int run_sensor(struct xdp_md *ctx) {
    return sensor_step(42) == 42 ? XDP_PASS : XDP_DROP;
}
