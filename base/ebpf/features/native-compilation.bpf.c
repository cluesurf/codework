#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// Compile to eBPF ELF object with: clang -target bpf -O2 -c native.bpf.c
// Linux kernel JIT lowers the verified bytecode directly to native machine code.
SEC("tp/syscalls/sys_enter_execve")
int hello_ada(void *ctx) {
    bpf_printk("Hello, Ada!\n");
    return 0;
}

char LICENSE[] SEC("license") = "Dual BSD/GPL";
