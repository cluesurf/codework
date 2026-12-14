mutable struct ResourceHandle
    id::Int
end

@noinline function allocate_and_drop!(cleanup_log::Vector{String})
    handle = ResourceHandle(1)
    finalizer(_ -> push!(cleanup_log, "released"), handle)
    return nothing
end

cleanup_log = String[]
allocate_and_drop!(cleanup_log)
GC.gc()

println("cleanup_log -> ", cleanup_log)
