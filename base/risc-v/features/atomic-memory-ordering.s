.section .text
.globl publish_payload
publish_payload:
    li t0, 42
    sw t0, 0(a0)                  # payload = 42
    li t1, 1
    amoswap.w.rl zero, t1, (a1)   # release store ready = 1
    ret

.globl consume_payload
consume_payload:
.Lspin:
    lr.w.aq t0, (a1)              # acquire load ready
    beqz t0, .Lspin
    lw a0, 0(a0)                  # guaranteed to read 42
    ret
