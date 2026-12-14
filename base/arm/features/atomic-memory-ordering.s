@ Release-store ready=1 after payload=42; Acquire-load ready before reading payload
.syntax unified
.global publish_payload
publish_payload:
    mov r2, #42
    str r2, [r0]        @ *payload = 42
    dmb ish             @ Release barrier
    mov r2, #1
    str r2, [r1]        @ *ready = 1
    bx lr

.global consume_payload
consume_payload:
.spin:
    ldr r2, [r1]
    cmp r2, #0
    beq .spin
    dmb ish             @ Acquire barrier
    ldr r0, [r0]        @ guaranteed 42
    bx lr
