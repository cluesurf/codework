struct FloatBits {
    union {
        f : float
        bits : uint32
    }
}

terra readBits() : uint32
    var u : FloatBits
    u.f = 1.0f
    return u.bits
end

print(string.format("0x%08X", readBits()))
