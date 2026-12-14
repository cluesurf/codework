@ ARM IRQ handler: preserve all caller-saved registers, increment tick_count, return via subs pc, lr, #4
.syntax unified
.data
tick_count:
    .word 0
.text
.global timer_interrupt_handler
timer_interrupt_handler:
    push {r0-r3, r12, lr}
    ldr r0, =tick_count
    ldr r1, [r0]
    add r1, r1, #1
    str r1, [r0]
    pop {r0-r3, r12, lr}
    subs pc, lr, #4     @ exception return restoring CPSR from SPSR
