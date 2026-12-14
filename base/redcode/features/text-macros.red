;redcode-94
A1      EQU     10
B1      EQU     25
MAX1    EQU     (A1 > B1) * A1 + (A1 <= B1) * B1
A2      EQU     (3 + 4)
B2      EQU     6
MAX2    EQU     (A2 > B2) * A2 + (A2 <= B2) * B2
        ORG     start
start   MOV.B   #MAX1,  out1    ; expands to 25
        MOV.B   #MAX2,  out2    ; expands to 7
out1    DAT     #0,     #0
out2    DAT     #0,     #0
        END
