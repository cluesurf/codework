var power = (num 1)
range 100 | each {|_| set power = (* $power 2) }

var fact = (num 1)
range 1 31 | each {|n| set fact = (* $fact $n) }

put $power $fact
