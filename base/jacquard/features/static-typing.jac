lineTotal : (Int, Int) ->{} Int
lineTotal(unitPrice, quantity) = unitPrice * quantity

-- lineTotal("15", 3) is rejected by static type checking
result = lineTotal(15, 3)
