count_box = Ref(10)

GC.@preserve count_box begin
    pointer = Base.unsafe_convert(Ptr{Int}, count_box)
    unsafe_store!(pointer, 25)
end

println("count after raw store -> ", count_box[])
