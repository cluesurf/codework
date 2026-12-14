var total = 0
range &step=2 2 11 | each {|n|
    set total = (+ $total $n)
}
put $total
