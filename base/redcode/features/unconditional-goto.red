;redcode-94
        ORG     process
ok1     DAT     #0,     #1
ok2     DAT     #0,     #0
cleaned DAT     #0,     #0
process JMZ.B   cleanup, ok1
        JMZ.B   cleanup, ok2
        MOV.B   #1,     result
cleanup MOV.B   #1,     cleaned
result  DAT     #0,     #0
        END
