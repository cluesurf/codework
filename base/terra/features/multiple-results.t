terra divmod(dividend : int, divisor : int) : {int, int}
    return dividend / divisor, dividend % divisor
end

terra checkDivmod() : int
    var q, r = divmod(17, 5)
    return q * 10 + r
end

print(checkDivmod())
