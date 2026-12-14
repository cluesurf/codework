#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Compiled to portable 64-bit eBPF ELF bytecode (.o), verified and run by the
// in-kernel eBPF virtual machine across CPU architectures.
SEC("tp/syscalls/sys_enter_openat")
int hello_vm(void *ctx) {
    bpf_printk("Hello, Ada!\n");
    return 0;
}

char LICENSE[] SEC("license") = "Dual BSD/GPL";
