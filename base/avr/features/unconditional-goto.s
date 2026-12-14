; Jump directly to shared cleanup label if ok1 (r24) or ok2 (r22) is 0
.text
.global process
process:
    tst r24
    breq .Lfail
    tst r22
    breq .Lfail
    ldi r24, 1
    rjmp cleanup
.Lfail:
    clr r24
    rjmp cleanup
cleanup:
    nop                 ; shared cleanup executed once
    ret
