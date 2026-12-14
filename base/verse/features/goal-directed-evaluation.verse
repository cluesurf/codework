FindFirstEven(Items : []int)<decides><transacts> : int =
    # Odd elements fail the filter and drive the generator forward to 8.
    Evens := for (X : Items, Mod[X, 2] = 0):
        X
    Evens[0]

RunGoalDirected() : int =
    FindFirstEven[array{3, 5, 8, 9}] or -1
