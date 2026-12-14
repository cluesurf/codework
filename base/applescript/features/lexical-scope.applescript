property baseValue : 10

on addBase(x)
    return x + baseValue
end addBase

on caller()
    local baseValue
    set baseValue to 100
    return my addBase(5)
end caller

return caller()
