# $ reads variables, @ captures or explodes lists, & prefixes map keys
var count = 2
var @scores = 10 20
var meta = [&active=1]

put (+ $count (count $scores)) $meta[active]
