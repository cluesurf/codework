fn halvings {|n|
    var steps = 0
    while (> $n 1) {
        set n = (/ (- $n (% $n 2)) 2)
        set steps = (+ $steps 1)
    }
    put $steps
}

put (halvings 1) (halvings 16)
