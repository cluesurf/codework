# with(Package, Name1, Name2) imports only the explicitly listed exports into scope.
Stats := module()
    option package;
    export Min, Max, Abs;
    Min := (a, b) -> `if`(a < b, a, b);
    Max := (a, b) -> `if`(a > b, a, b);
    Abs := x -> `if`(x < 0, -x, x);
end module:

with(Stats, Min, Max):
print(Min(3, 7));       # 3
print(Max(3, 7));       # 7
print(assigned('Abs')); # false (Abs was not imported)
