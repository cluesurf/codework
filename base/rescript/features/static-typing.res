let lineTotal = (unitPrice: int, quantity: int): int => unitPrice * quantity

// Passing a string like `lineTotal("15", 3)` is rejected before JavaScript is emitted.
let total = lineTotal(15, 3)
assert(total == 45)
Console.log(total)
