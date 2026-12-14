MakeAdder := function(step)
    return x -> x + step;
end;

addFive := MakeAdder(5);
Print(addFive(7), "\n");
