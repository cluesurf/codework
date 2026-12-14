def tail_pair(items : Array(Int32)) : {Int32, Int32}
  {items[-1], items[-2]}
end

puts tail_pair([10, 20, 30, 40, 50]).inspect
