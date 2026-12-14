mutable struct ChainNode
    value::String
    next::Union{ChainNode, Nothing}
end

@noinline function build_orphan_cycle()
    orphan_first = ChainNode("orphanA", nothing)
    orphan_second = ChainNode("orphanB", orphan_first)
    orphan_first.next = orphan_second
    return (WeakRef(orphan_first), WeakRef(orphan_second))
end

head = ChainNode("head", ChainNode("middle", ChainNode("tail", nothing)))
weak_first, weak_second = build_orphan_cycle()
GC.gc()

println("reachable tail -> ", head.next.next.value)
println("orphan cycle cleared -> ", isnothing(weak_first.value) && isnothing(weak_second.value))
