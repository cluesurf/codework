# Array accepts explicit lower..upper index bounds such as -2..2.
SumExtremes := proc()
    local temps;
    temps := Array(-2..2, [-10, -5, 0, 5, 10]);
    return temps[-2] + temps[2];
end proc:

print(SumExtremes()); # 0
