terra writeThroughPointer() : int
    var count : int = 10
    var ptr : &int = &count
    @ptr = 25
    return count
end

print(writeThroughPointer())
