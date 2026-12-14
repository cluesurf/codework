#!/usr/bin/env ksh
function add_ten_locally {
    typeset -i amount=$1
    (( amount += 10 ))
    print "$amount"
}

price=50
updated=$(add_ten_locally "$price")
print "returned=$updated price=$price"
