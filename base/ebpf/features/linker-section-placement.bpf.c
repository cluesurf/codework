#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Places BOOT_MAGIC into an explicit ELF section named .boot_header
static const __u32 BOOT_MAGIC __attribute__((section(".boot_header"), used)) = 0xCAFEBABE;

SEC("xdp")
int verify_boot_magic(struct xdp_md *ctx) {
    return BOOT_MAGIC == 0xCAFEBABE ? XDP_PASS : XDP_DROP;
}
