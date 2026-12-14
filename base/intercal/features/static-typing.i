DO NOTE Static sigils type .1 and .2 as 16-bit and :1 as 32-bit
DO :9 <- #0$#65535
DO :8 <- #32767$#1
PLEASE ,1 <- #2
DO ,1 SUB #1 <- #0
DO ,1 SUB #2 <- #65535
DO .1 <- #15
PLEASE .2 <- #3
DO (100) NEXT
DO READ OUT :1
DO GIVE UP
(100) PLEASE .3 <- #0
(101) DO .4 <- .2~#1
DO .6 <- .4$"'?.4$#1'~:9"
DO .7 <- ,1 SUB .6
PLEASE .5 <- '&.1$.7'~:9
DO (200) NEXT
DO :1 <- .3
DO .1 <- '.1$#0'~:8
PLEASE .2 <- .2~#65534
DO .4 <- '.2~.2'~#1
DO .6 <- .4$"'?.4$#1'~:9"
DO (110) NEXT
PLEASE (101) NEXT
DO RESUME #1
(200) DO .7 <- '&.3$.5'~:9
DO .3 <- '?.3$.5'~:9
PLEASE .5 <- '.7$#0'~:8
DO .4 <- '.5~.5'~#1
DO .6 <- .4$"'?.4$#1'~:9"
DO (110) NEXT
PLEASE (200) NEXT
DO RESUME #1
(110) DO (112) NEXT
DO FORGET #1
PLEASE RESUME #1
(112) DO RESUME .6
