#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Standard eBPF C-ABI calling convention passes args in r1..r5 and returns in r0
static __noinline __s32 add_integers(__s32 left, __s32 right) {
    return left + right;
}

SEC("xdp")
int call_via_abi(struct xdp_md *ctx) {
    __s32 (*fn)(__s32, __s32) = add_integers;
    return fn(19, 23) == 42 ? XDP_PASS : XDP_DROP;
}
