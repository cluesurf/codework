#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int bounded_header_scan(struct xdp_md *ctx) {
    const __u8 *data = (const __u8 *)(long)ctx->data;
    const __u8 *data_end = (const __u8 *)(long)ctx->data_end;
    __u32 sum = 0;

    // Bounded to at most 8 iterations with explicit packet end check (accepted).
    // An unbounded `while (x != 0)` loop is rejected by the kernel verifier.
    for (__u32 i = 0; i < 8; i++) {
        if (data + i + 1 > data_end)
            break;
        sum += data[i];
    }
    return sum > 0 ? XDP_PASS : XDP_DROP;
}
