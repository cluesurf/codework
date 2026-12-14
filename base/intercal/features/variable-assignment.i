DO NOTE Reassign mutable spot .1 from ten to twenty-five to forty
DO :9 <- #0$#65535
DO :8 <- #32767$#1
PLEASE .1 <- #10
DO .2 <- #15
DO (100) NEXT
DO .1 <- #40
PLEASE READ OUT .1
DO GIVE UP
(100) DO .3 <- '&.1$.2'~:9
DO .1 <- '?.1$.2'~:9
PLEASE .2 <- '.3$#0'~:8
DO .4 <- '.2~.2'~#1
DO .6 <- .4$"'?.4$#1'~:9"
DO (110) NEXT
PLEASE (100) NEXT
DO RESUME #1
(110) DO (112) NEXT
DO FORGET #1
PLEASE RESUME #1
(112) DO RESUME .6
