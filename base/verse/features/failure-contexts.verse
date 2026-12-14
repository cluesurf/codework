FirstEvenOrZero(Items : []int) : int =
    Evens := for (Item : Items, Mod[Item, 2] = 0):
        Item
    # Bracket indexing is permitted here because `if (FirstEven := Evens[0])` is a failure context.
    if (FirstEven := Evens[0]):
        FirstEven
    else:
        0

RunFailureContexts() : tuple(int, int) =
    (FirstEvenOrZero(array{3, 8, 5}), FirstEvenOrZero(array{3, 5}))
