local function PairOf(T)
    local struct Pair {
        first : T
        second : T
    }
    return Pair
end

local IntPair = PairOf(int32)

terra makePair() : IntPair
    return IntPair { 4, 9 }
end

local p = makePair()
print(p.first, p.second)
