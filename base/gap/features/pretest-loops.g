Halvings := function(n)
    local steps;
    steps := 0;
    while n > 1 do
        n := QuoInt(n, 2);
        steps := steps + 1;
    od;
    return steps;
end;

Print(Halvings(1), " ", Halvings(16), "\n");
