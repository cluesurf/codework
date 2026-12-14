def first-even-naturals [count: int]: nothing -> list<int> {
  1..
  | where {|n| ($n mod 2) == 0 }
  | first $count
}

print (first-even-naturals 4)
