nums := [10, 20, 30];
view := Immutable(nums{[1..3]});
total := Sum(view);

# Mutating the owned list leaves the immutable view intact with full bounds safety
Add(nums, 40);
Print(total, " ", Length(nums), "\n");
