#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

SEC("xdp")
int check_pointer_math(struct xdp_md *ctx) {
    const __s32 values[4] = {10, 20, 30, 40};
    const __s32 *ptr = &values[0];

    __s32 third = *(ptr + 2);   // Scales by sizeof(__s32) -> 30
    long diff = (ptr + 3) - ptr; // Element distance -> 3

    return (third == 30 && diff == 3) ? XDP_PASS : XDP_DROP;
}
