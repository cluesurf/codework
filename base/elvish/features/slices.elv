var elements = [10 20 30 40 50]
var mid = $elements[1..4]
var total = 0

for n $mid {
    set total = (+ $total $n)
}

put $total
