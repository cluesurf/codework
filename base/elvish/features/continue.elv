var items = [3 -1 4 -2 5]
var total = 0

for n $items {
    if (< $n 0) {
        continue
    }
    set total = (+ $total $n)
}

put $total
