clear
set obs 1
gen byte tiny = 100
gen int small = 127
gen long port = 65535
gen double counter = 1000000000000
// Stata fixed widths: byte=1, int=2, long=4, double=8 bytes
describe tiny small port counter
list tiny small port counter, noobs
