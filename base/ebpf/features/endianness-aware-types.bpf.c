#include <linux/bpf.h>
#include <bpf/bpf_endian.h>
#include <bpf/bpf_helpers.h>

struct network_header {
    __be16 port;
};

SEC("xdp")
int check_endianness(struct xdp_md *ctx) {
    struct network_header hdr = { .port = bpf_htons(0x1F90) };
    const __u8 *bytes = (const __u8 *)&hdr.port;
    // Big-endian bytes are [0x1F, 0x90] regardless of host CPU byte order
    return (bytes[0] == 0x1F && bytes[1] == 0x90) ? XDP_PASS : XDP_DROP;
}
