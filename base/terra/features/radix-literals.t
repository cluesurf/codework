local oct = tonumber("52", 8)

terra checkRadix() : bool
    var b : int = 0b101010
    var o : int = [oct]
    var h : int = 0x2A
    return b == 42 and o == 42 and h == 42
end

print(checkRadix())
