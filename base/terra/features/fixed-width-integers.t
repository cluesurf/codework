terra inspectWidths() : {uint64, uint64, uint64}
    var small : int8 = 127
    var port : uint16 = 65535
    var counter : int64 = 1000000000000LL
    return sizeof(small), sizeof(port), sizeof(counter)
end

print(inspectWidths())
