#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

// External kernel/FFI symbol declared via eBPF ksym binding
extern __s32 bpf_kfunc_abs(__s32 value) __ksym;

SEC("tc")
int check_foreign_abs(struct __sk_buff *skb) {
    __s32 a = bpf_kfunc_abs(-42); // 42
    __s32 b = bpf_kfunc_abs(17);  // 17
    return (a == 42 && b == 17) ? 0 : 1;
}
