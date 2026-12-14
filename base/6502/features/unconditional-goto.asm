; Jump directly to shared cleanup label on failure
ok1     = $10
ok2     = $11
cleaned = $12
process:
        lda ok1
        beq do_cleanup
        lda ok2
        beq do_cleanup
        jmp do_cleanup
do_cleanup:
        inc cleaned     ; always executes cleanup once
        rts
