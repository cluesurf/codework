;redcode-94
        ORG     start
values  DAT     #0,     #10
        DAT     #0,     #20
        DAT     #0,     #30
        DAT     #0,     #40
ptr     DAT     #0,     values-ptr
third   DAT     #0,     #0
diff    DAT     #0,     #0
start   ADD.B   #2,     ptr     ; ptr += 2
        MOV.B   @ptr,   third   ; *(ptr + 2) -> 30
        ADD.B   #1,     ptr     ; ptr + 3
        MOV.B   ptr,    diff
        SUB.B   #(values-ptr), diff ; (ptr + 3) - base -> 3
        DAT     #0,     #0
        END
