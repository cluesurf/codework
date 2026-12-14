terra sumDoubled() : int
    var nums = array(1, 2, 3)
    var sum = 0
    for i = 0, 3 do
        sum = sum + nums[i] * 2
    end
    return sum
end

print(sumDoubled())
