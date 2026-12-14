; Double an 8-bit integer argument passed in r24
.text
.global doubleValue
doubleValue:
    lsl r24             ; multiply r24 by 2 via left shift
    ret                 ; return 2 * n in r24
