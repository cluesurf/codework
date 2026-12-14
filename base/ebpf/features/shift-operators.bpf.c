#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_shifts(struct xdp_md *ctx) {
    __s32 left = 3 << 2;                   // 12
    __s32 arith_right = ((__s32)-16) >> 2; // -4 (preserves sign bit)
    __u32 logic_right = ((__u32)-16) >> 2; // 1073741820 (zero-filled)

    if (left == 12 && arith_right == -4 && logic_right == 1073741820U)
        return XDP_PASS;
    return XDP_DROP;
}
