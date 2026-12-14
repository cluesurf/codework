#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline __s32 read_at(const __s32 nums[3], __u32 index) {
    if (index >= 3)
        return -1; // Verifier rejects unguarded out-of-bounds access at load
    return nums[index];
}

SEC("xdp")
int check_bounds(struct xdp_md *ctx) {
    const __s32 nums[3] = {10, 20, 30};
    __s32 valid = read_at(nums, 2);   // 30
    __s32 guarded = read_at(nums, 5); // -1
    return (valid == 30 && guarded == -1) ? XDP_PASS : XDP_DROP;
}
