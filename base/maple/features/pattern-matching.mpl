# typematch matches structured Maple patterns and guarded predicates in sequence.
ClassifyScore := proc(score::integer)
    if typematch(score, identical(100)) then
        return "perfect";
    elif typematch(score, And(integer, satisfies(v -> v >= 80 and v <= 99))) then
        return "strong";
    elif typematch(score, And(integer, satisfies(v -> v >= 60 and v <= 79))) then
        return "passing";
    else
        return "retry";
    end if;
end proc:

print([ClassifyScore(100), ClassifyScore(88), ClassifyScore(65), ClassifyScore(42)]);
