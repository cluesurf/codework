; Compile-time constant MAX_RETRIES = 3
MAX_RETRIES = 3
total_attempts:
        clc
        adc #MAX_RETRIES ; A = extra + 3
        rts
run_check:
        lda #$02
        jsr total_attempts ; returns 5 in A
        rts
