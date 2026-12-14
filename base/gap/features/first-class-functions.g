AddOne := x -> x + 1;
Square := x -> x * x;
ops := [AddOne, Square];

value := 3;
for fn in ops do
    value := fn(value);
od;
Print(value, "\n");
