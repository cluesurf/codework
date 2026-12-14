;redcode-94
;name DirectHello
; Executed directly by the MARS simulator without linking
        ORG     start
banner  DAT     #72,    #101
start   MOV.I   banner, slot
        DAT     #0,     #0
slot    DAT     #0,     #0
        END
