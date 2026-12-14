gc_node := class:
    Value : string
    var Next : ?gc_node = false

CreateOrphanCycle() : void =
    OrphanA := gc_node{Value := "a"}
    OrphanB := gc_node{Value := "b"}
    set OrphanA.Next = option{OrphanB}
    set OrphanB.Next = option{OrphanA}

RunTracingCollection() : string =
    Tail := gc_node{Value := "tail"}
    Middle := gc_node{Value := "middle", Next := option{Tail}}
    Head := gc_node{Value := "head", Next := option{Middle}}
    # OrphanA <-> OrphanB becomes unreachable on return and is traced/reclaimed by GC.
    CreateOrphanCycle()
    if (Mid := Head.Next?, End := Mid.Next?):
        End.Value
    else:
        ""
