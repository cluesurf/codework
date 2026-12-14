mp def addTenLocally (amount : UInt64) : UInt64 := do
  let mut copy := amount
  copy := copy +% 10
  return copy

mp def checkCaller : UInt64 × UInt64 := do
  let price : UInt64 := 50
  let updated := addTenLocally price
  return (updated, price)

#eval checkCaller -- (60, 50)
