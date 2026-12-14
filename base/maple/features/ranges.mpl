# Stepped numeric ranges generate bounded progressions directly via seq and add.
SumEvenRange := proc(start::integer, stop::integer, step::posint)
    local evens;
    evens := [seq(n, n = start..stop, step)];
    return add(n, n in evens);
end proc:

print(SumEvenRange(2, 10, 2)); # 30
