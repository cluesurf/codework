set words [list "ant" "bear" "cat"]
set total 0
foreach word $words {
    incr total [string length $word]
}
puts $total
