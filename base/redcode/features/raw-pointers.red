;redcode-94
        ORG     start
count   DAT     #0,     #10
ptr     DAT     #0,     count-ptr
start   MOV.B   #25,    @ptr    ; *ptr = 25
        MOV.B   count,  out     ; read back 25
out     DAT     #0,     #0
        END
