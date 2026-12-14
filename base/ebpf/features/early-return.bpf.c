#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline __s32 first_even(const __s32 nums[5]) {
    #pragma unroll
    for (__u32 i = 0; i < 5; i++) {
        if ((nums[i] & 1) == 0)
            return nums[i];
    }
    return -1;
}

SEC("xdp")
int check_first_even(struct xdp_md *ctx) {
    const __s32 sample[5] = {3, 7, 12, 18, 21};
    return first_even(sample) == 12 ? XDP_PASS : XDP_DROP;
}
