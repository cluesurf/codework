DO NOTE Unconditional jump to cleanup label via NEXT and FORGET
DO :9 <- #0$#65535
DO .1 <- #1
DO .2 <- #1
PLEASE (100) NEXT
DO READ OUT .3 + .4
DO .1 <- #0
DO .2 <- #1
PLEASE (100) NEXT
DO READ OUT .3 + .4
DO GIVE UP
(100) DO .4 <- #0
DO .3 <- #1
PLEASE .7 <- .1
DO (200) NEXT
DO .3 <- #2
DO .7 <- .2
PLEASE (200) NEXT
DO .3 <- #0
DO (900) NEXT
(200) DO .6 <- .7$"'?.7$#1'~:9"
PLEASE (202) NEXT
DO FORGET #1
DO (900) NEXT
(202) DO RESUME .6
(900) PLEASE FORGET #1
DO .4 <- #1
DO RESUME #1
