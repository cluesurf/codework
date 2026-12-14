capture program drop positive_ratio
program define positive_ratio, rclass
    args numerator denominator
    assert `denominator' > 0
    return scalar ratio = `numerator' / `denominator'
end

positive_ratio 15 3
display r(ratio)
