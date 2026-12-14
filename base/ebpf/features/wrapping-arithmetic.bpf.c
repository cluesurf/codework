#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_wrapping(struct xdp_md *ctx) {
    __u8 wrapped_add = (__u8)((__u8)250 + (__u8)10); // 4 (mod 256)
    __u8 wrapped_sub = (__u8)((__u8)2 - (__u8)5);    // 253 (mod 256)

    if (wrapped_add == 4 && wrapped_sub == 253)
        return XDP_PASS;
    return XDP_DROP;
}
