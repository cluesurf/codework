#!/usr/bin/env ksh
typeset -i counter=5
(( before = counter++ ))
(( after = ++counter ))
print "before=$before after=$after counter=$counter"
