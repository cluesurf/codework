struct PointStruct
    x::Int
end

mutable struct PointClass
    x::Int
end

original_struct = PointStruct(1)
copy_struct = PointStruct(99)

original_class = PointClass(1)
copy_class = original_class
copy_class.x = 99

println("struct (isbits=$(isbitstype(PointStruct))): original=$(original_struct.x), copy=$(copy_struct.x)")
println("class  (isbits=$(isbitstype(PointClass))): original=$(original_class.x), copy=$(copy_class.x)")
