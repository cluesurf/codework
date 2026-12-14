DO NOTE Bitwise AND OR XOR and 4-bit NOT via mingle select and unary ops
DO :9 <- #0$#65535
DO .1 <- #12
PLEASE .2 <- #10
DO .3 <- '&.1$.2'~:9
DO .4 <- 'V.1$.2'~:9
PLEASE .5 <- '?.1$.2'~:9
DO .6 <- '?.1$#15'~:9
DO READ OUT .3
DO READ OUT .4
DO READ OUT .5
PLEASE READ OUT .6
DO GIVE UP
