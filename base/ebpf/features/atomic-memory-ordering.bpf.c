#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

static __u32 payload = 0;
static __u32 ready = 0;

SEC("tp/sched/sched_switch")
int producer_publish(void *ctx) {
    payload = 42;
    __atomic_store_n(&ready, 1, __ATOMIC_RELEASE);
    return 0;
}

SEC("tp/sched/sched_wakeup")
int consumer_read(void *ctx) {
    if (__atomic_load_n(&ready, __ATOMIC_ACQUIRE) == 1)
        bpf_printk("payload=%u\n", payload);
    return 0;
}
