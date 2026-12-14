function add_pair(left::T, right::T)::T where {T <: Number}
    return left + right
end

int_sum = add_pair(Int32(4), Int32(7))
float_sum = add_pair(1.5, 3.0)

println("Int32 -> ", int_sum, " (", sizeof(int_sum), " bytes)")
println("Float64 -> ", float_sum, " (", sizeof(float_sum), " bytes)")
