# Release-acquire handoff using PowerPC lwsync barriers
.globl publish_payload
publish_payload:
    li 5, 42
    stw 5, 0(3)
    lwsync
    li 6, 1
    stw 6, 0(4)
    blr

.globl consume_payload
consume_payload:
1:
    lwz 5, 0(4)
    cmpwi 5, 0
    beq 1b
    lwsync
    lwz 3, 0(3)
    blr
