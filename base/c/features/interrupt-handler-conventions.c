#include <stdint.h>

static volatile uint32_t tick_count = 0;

struct InterruptFrame {
    uintptr_t ip;
    uintptr_t cs;
    uintptr_t flags;
};

#if defined(__x86_64__) || defined(__i386__)
__attribute__((interrupt))
void timer_interrupt_handler(struct InterruptFrame *frame) {
    (void)frame;
    tick_count++;
}
#else
__attribute__((interrupt("IRQ")))
void timer_interrupt_handler(void) {
    tick_count++;
}
#endif
