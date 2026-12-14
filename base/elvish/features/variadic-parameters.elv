fn sum-all {|@values|
    var total = 0
    for v $values {
        set total = (+ $total $v)
    }
    put $total
}

put (sum-all 1 2 3 4)
