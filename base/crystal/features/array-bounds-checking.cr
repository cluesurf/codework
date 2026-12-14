def read_at(nums : Array(Int32), index : Int32) : Int32
  nums[index]
end

nums = [10, 20, 30]
puts read_at(nums, 2)

begin
  read_at(nums, 5)
rescue ex : IndexError
  puts "bounds error: #{ex.message}"
end
