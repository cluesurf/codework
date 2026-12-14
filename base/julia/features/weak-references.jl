mutable struct CacheNode
    name::String
end

@noinline function allocate_weak_node()
    node = CacheNode("cache")
    weak_node = WeakRef(node)
    alive_name = weak_node.value.name
    return (alive_name, weak_node)
end

alive_name, weak_node = allocate_weak_node()
GC.gc()

println("while alive -> ", alive_name)
println("after GC -> ", weak_node.value)
