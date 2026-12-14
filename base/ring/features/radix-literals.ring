func parseBase(digits, radix)
    total = 0
    for i = 1 to len(digits)
        total = total * radix + (0 + digits[i])
    next
    return total

binVal = parseBase("101010", 2)
octVal = parseBase("52", 8)
hexVal = 0x2A
see (binVal = octVal and octVal = hexVal and hexVal = 42) + nl
