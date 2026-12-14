var addTenLocally = Fn.new { |amount|
  amount = amount + 10
  return amount
}

var price = 50
var result = addTenLocally.call(price)
System.print([result, price])
