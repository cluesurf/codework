; Allocate 4 bytes via malloc, sum [5,10,15,20] = 50, free, null ptr
.extern malloc, free
.global sum_and_free
sum_and_free:
    ldi r24, 4
    clr r25
    call malloc
    movw r28, r24       ; Y = heap ptr
    clr r16
    ldi r18, 5
.Lfill: st Y+, r18      ; write 5, 10, 15, 20
    add r16, r18        ; accumulate sum -> 50
    subi r18, -5
    cpi r18, 25
    brne .Lfill
    sbiw r28, 4
    movw r24, r28
    call free
    clr r28             ; ptr = null
    clr r29
    mov r24, r16
    ret
