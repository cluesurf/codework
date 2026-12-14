function c_hypot(first::Float64, second::Float64)::Float64
    return @ccall hypot(first::Cdouble, second::Cdouble)::Cdouble
end

println("c_hypot(3.0, 4.0) -> ", c_hypot(3.0, 4.0))
println("c_hypot(5.0, 12.0) -> ", c_hypot(5.0, 12.0))
