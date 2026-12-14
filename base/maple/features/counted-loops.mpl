# Bounded counted loops iterate inclusively using from / to / by clauses.
SumSquares := proc(low::integer, high::integer)
    local total, i;
    total := 0;
    for i from low to high by 1 do
        total := total + i^2;
    end do;
    return total;
end proc:

print(SumSquares(1, 5)); # 55
print(SumSquares(1, 3)); # 14
