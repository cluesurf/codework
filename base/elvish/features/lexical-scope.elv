var base = 10

fn add-base {|x|
    put (+ $x $base)
}

fn caller {
    var base = 100
    add-base 5
}

put (caller)
