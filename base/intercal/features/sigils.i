DO NOTE Four sigils distinguish spot two-spot tail and hybrid bindings
DO :9 <- #0$#65535
DO :8 <- #32767$#1
PLEASE .1 <- #2
DO ,1 <- #2
DO ,1 SUB #1 <- #10
DO ,1 SUB #2 <- #20
PLEASE ;1 <- #1
DO ;1 SUB #1 <- #1
DO .2 <- #2
DO .3 <- '&.1$.2'~:9
PLEASE .4 <- '?.1$.2'~:9
DO .3 <- '.3$#0'~:8
DO :1 <- '?.4$.3'~:9
DO READ OUT :1
PLEASE GIVE UP
