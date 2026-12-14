fn add-ten-locally {|amount|
    set amount = (+ $amount 10)
    put $amount
}

var price = 50
var updated = (add-ten-locally $price)
put $updated $price
