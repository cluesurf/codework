terra firstEven(nums : &int, len : int) : int
    for i = 0, len do
        if nums[i] % 2 == 0 then
            return nums[i]
        end
    end
    return -1
end

terra demo() : int
    var arr = array(3, 7, 8, 10)
    return firstEven(&arr[0], 4)
end
print(demo())
