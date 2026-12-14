#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __always_inline __s32 process(int ok1, int ok2) {
    __s32 status = -1;
    if (!ok1)
        goto cleanup;
    if (!ok2)
        goto cleanup;
    status = 0;
cleanup:
    bpf_printk("cleanup status=%d\n", status);
    return status;
}

SEC("xdp")
int xdp_process(struct xdp_md *ctx) {
    return process(1, 0) == -1 ? XDP_PASS : XDP_DROP;
}
