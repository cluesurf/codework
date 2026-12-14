proc addTenLocally {amount} {
    set amount [expr {$amount + 10}]
    return $amount
}

set price 50
set updated [addTenLocally $price]
puts "returned=$updated price=$price"
