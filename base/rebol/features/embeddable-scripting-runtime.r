REBOL [Title: "Embeddable Runtime Script"]
; Host C calls RL_Init(), RL_Do_String("6 * 7", 0, &val), and RL_Dispose()
result: do "6 * 7"
print result
