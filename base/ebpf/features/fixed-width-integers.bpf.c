#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_widths(struct xdp_md *ctx) {
    __s8 small = 127;
    __u16 port = 65535;
    __s64 counter = 1000000000000LL;

    __u32 sizes_ok = (sizeof(small) == 1) &&
                     (sizeof(port) == 2) &&
                     (sizeof(counter) == 8);
    return (sizes_ok && counter > 0) ? XDP_PASS : XDP_DROP;
}
