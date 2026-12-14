terra shiftDemo() : {int32, int32, uint32}
    var left : int32 = 3 << 2
    var arithRight : int32 = -16 >> 2
    var logicalRight : uint32 = [uint32](-16) >> 2
    return left, arithRight, logicalRight
end

print(shiftDemo())
