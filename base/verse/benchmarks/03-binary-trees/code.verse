tree_node := class:
    Left : ?tree_node = false
    Right : ?tree_node = false

MakeTree(Depth : int) : tree_node =
    if (Depth <= 0):
        tree_node{}
    else:
        tree_node{
            Left := option{MakeTree(Depth - 1)}
            Right := option{MakeTree(Depth - 1)}
        }

CheckTree(Node : tree_node) : int =
    if (LeftChild := Node.Left?, RightChild := Node.Right?):
        1 + CheckTree(LeftChild) + CheckTree(RightChild)
    else:
        1

PowerOfTwo(Exponent : int) : int =
    var Result : int = 1
    for (Step := 1..Exponent):
        set Result *= 2
    Result

RunBinaryTrees(RequestedMaxDepth : int) : []string =
    MinimumDepth : int = 4
    EffectiveMax : int = if (RequestedMaxDepth < MinimumDepth + 2) then MinimumDepth + 2 else RequestedMaxDepth
    StretchDepth : int = EffectiveMax + 1
    var Lines : []string = array{}

    StretchCheck := CheckTree(MakeTree(StretchDepth))
    set Lines += array{"stretch tree of depth {StretchDepth}\t check: {StretchCheck}"}

    LongLived := MakeTree(EffectiveMax)
    var Depth : int = MinimumDepth
    loop:
        if (Depth > EffectiveMax):
            break
        Iterations := PowerOfTwo(EffectiveMax - Depth + MinimumDepth)
        var Total : int = 0
        for (Step := 1..Iterations):
            set Total += CheckTree(MakeTree(Depth))
        set Lines += array{"{Iterations}\t trees of depth {Depth}\t check: {Total}"}
        set Depth += 2

    LongCheck := CheckTree(LongLived)
    set Lines += array{"long lived tree of depth {EffectiveMax}\t check: {LongCheck}"}
    Lines
