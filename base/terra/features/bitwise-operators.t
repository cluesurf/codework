terra bitwiseDemo() : {uint32, uint32, uint32, uint32}
    var maskA : uint32 = 0b1100
    var maskB : uint32 = 0b1010
    return maskA and maskB, maskA or maskB, maskA ^ maskB, (not maskA) and 0b1111
end

print(bitwiseDemo())
