#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline __u32 sum_slice(const __u32 *nums, __u32 len) {
    __u32 total = 0;
    #pragma unroll
    for (__u32 i = 0; i < 4; i++) {
        if (i < len)
            total += nums[i];
    }
    return total;
}

SEC("xdp")
int safe_sum_and_update(struct xdp_md *ctx) {
    __u32 values[4] = {10, 20, 30, 0};
    __u32 total = sum_slice(values, 3); // Verifier proves bounded read, no GC
    values[3] = total;                  // Mutate owned stack buffer after read
    return XDP_PASS;
}
