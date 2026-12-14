function c_abs(value::Int32)::Int32
    return @ccall abs(value::Cint)::Cint
end

println("c_abs(-42) -> ", c_abs(Int32(-42)))
println("c_abs(17) -> ", c_abs(Int32(17)))
