program powerDemo
integer rightAssoc, negPower
# Right-associative: 2 ** (3 ** 2) = 512; -(2 ** 2) = -4
rightAssoc = 2 ** 3 ** 2
negPower = -2 ** 2
write(*, *) rightAssoc, negPower
end
