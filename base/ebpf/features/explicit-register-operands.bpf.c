#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __noinline __u64 add_registers(__u64 first, __u64 second) {
    register __u64 r1 asm("r1") = first;
    register __u64 r2 asm("r2") = second;
    register __u64 r0 asm("r0");
    asm volatile(
        "r0 = r1\n\t"
        "r0 += r2\n\t"
        : "=r"(r0)
        : "r"(r1), "r"(r2)
    );
    return r0;
}

SEC("xdp")
int check_registers(struct xdp_md *ctx) {
    return add_registers(19, 23) == 42 ? XDP_PASS : XDP_DROP;
}
