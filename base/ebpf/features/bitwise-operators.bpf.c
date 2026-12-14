#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_bitwise(struct xdp_md *ctx) {
    __u32 mask_a = 0b1100;
    __u32 mask_b = 0b1010;

    __u32 res_and = mask_a & mask_b;       // 0b1000 (8)
    __u32 res_or  = mask_a | mask_b;       // 0b1110 (14)
    __u32 res_xor = mask_a ^ mask_b;       // 0b0110 (6)
    __u32 res_not = (~mask_a) & 0b1111;    // 0b0011 (3)

    return (res_and == 8 && res_or == 14 && res_xor == 6 && res_not == 3)
        ? XDP_PASS : XDP_DROP;
}
