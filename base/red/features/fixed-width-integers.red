Red []

small: make vector! [integer! 8 [127]]
port: make vector! [char! 16 [65535]]
counter: make vector! [integer! 32 [1000000000]]

byte-width: routine [return: [integer!]] [size? byte!]
int32-width: routine [return: [integer!]] [size? integer!]
float64-width: routine [return: [integer!]] [size? float!]

print [small/1 port/1 counter/1]
print [byte-width 2 int32-width float64-width]  ; 1 2 4 8
