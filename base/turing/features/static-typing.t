function lineTotal (unitPrice : int, quantity : int) : int
    result unitPrice * quantity
end lineTotal

var total : int := lineTotal (15, 3)
put total
