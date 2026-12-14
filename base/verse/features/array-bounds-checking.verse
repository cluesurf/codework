ReadAt(Nums : []int, Index : int)<decides><transacts> : int =
    Nums[Index]

RunBoundsCheck() : tuple(int, logic) =
    Nums := array{10, 20, 30}
    Valid := ReadAt[Nums, 2] or -1
    OutOfBoundsFailed := if (ReadAt[Nums, 5]) then false else true
    (Valid, OutOfBoundsFailed)
