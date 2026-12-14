# while tests the continuation condition before every iteration, allowing zero runs.
Halvings := proc(value::posint)
    local current, steps;
    current := value;
    steps := 0;
    while current > 1 do
        current := iquo(current, 2);
        steps := steps + 1;
    end do;
    return steps;
end proc:

print(Halvings(16)); # 4
print(Halvings(1));  # 0
