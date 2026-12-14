function addTenLocally (amount : int) : int
    var copy : int := amount + 10
    result copy
end addTenLocally

var price : int := 50
var updated : int := addTenLocally (price)
put "returned=", updated, " price=", price
