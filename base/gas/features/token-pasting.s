.macro declare_counter name
.data
counter_\()\name:
    .quad 0
.endm

declare_counter hits

.text
.globl bump_hits
bump_hits:
    incq counter_hits(%rip)
    movq counter_hits(%rip), %rax
    ret
