fn sum-pair {|a b|
    var left = (+ $a 1)
    var right = (+ $b 1)
    put (+ $left $right)
}

put (sum-pair 4 5)
