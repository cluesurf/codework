#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_radix_literals(struct xdp_md *ctx) {
    __u32 from_bin = 0b101010;
    __u32 from_oct = 052;
    __u32 from_hex = 0x2A;

    if (from_bin == 42 && from_oct == 42 && from_hex == 42)
        return XDP_PASS;
    return XDP_DROP;
}
