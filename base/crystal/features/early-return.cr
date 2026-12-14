def first_even(nums : Array(Int32)) : Int32
  nums.each do |n|
    return n if n.even?
  end
  -1
end

puts first_even([1, 3, 8, 10])
puts first_even([1, 3, 5])
