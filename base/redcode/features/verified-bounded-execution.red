;redcode-94
        ORG     filter
limit   DAT     #0,     #8      ; strictly bounded 8 iterations
acc     DAT     #0,     #0
ptr     DAT     #0,     hdr-ptr
hdr     DAT     #0,     #1
filter  ADD.B   @ptr,   acc
        ADD.B   #1,     ptr
        DJN.B   filter, limit   ; terminates after exactly 8 steps
        DAT     #0,     #0
        END
