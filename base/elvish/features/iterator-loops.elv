var words = [ant bear cat]
var total = 0

for word $words {
    set total = (+ $total (count $word))
}

put $total
