var total = 10
var inner-total = 0

if $true {
    var total = 25
    set inner-total = $total
}

put [$inner-total $total]
