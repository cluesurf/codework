# Elvish guarantees memory safety via immutable persistent lists with zero raw pointers
var values = [10 20 30 40]
var slice = $values[1..3]

var total = 0
for n $slice { set total = (+ $total $n) }

set values = (conj $values 50)
put $total $slice $values
