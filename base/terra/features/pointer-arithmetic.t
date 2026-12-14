terra pointerMath() : {int, int64}
    var values = array(10, 20, 30, 40)
    var ptr : &int = &values[0]
    var third = @(ptr + 2)
    var diff = (ptr + 3) - ptr
    return third, diff
end

local res = pointerMath()
print(res._0, res._1)
