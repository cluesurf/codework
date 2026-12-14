module CallByValue

addTenLocally : Int -> Int
addTenLocally amount =
  let amount = amount + 10
  in amount

priceCheck : (Int, Int)
priceCheck =
  let price = 50
      updated = addTenLocally price
  in (updated, price)
