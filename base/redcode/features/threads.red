;redcode-94
        ORG     start
partA   DAT     #0,     #0
partB   DAT     #0,     #0
total   DAT     #0,     #0
start   SPL     workerB         ; spawn parallel worker thread
workerA ADD.B   #1,     partA
        ADD.B   #2,     partA
        ADD.B   #3,     partA   ; partA = 6
        JMP     join
workerB ADD.B   #4,     partB
        ADD.B   #5,     partB
        ADD.B   #6,     partB   ; partB = 15
        DAT     #0,     #0
join    JMZ.B   join,   partB   ; wait for workerB
        MOV.B   partA,  total
        ADD.B   partB,  total   ; total = 21
        DAT     #0,     #0
        END
