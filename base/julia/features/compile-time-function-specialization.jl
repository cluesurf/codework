@generated function power_fixed(base::T, ::Val{N}) where {T <: Number, N}
    N == 0 && return :(one(base))
    return Expr(:call, :*, fill(:base, N)...)
end

println("power_fixed(4, Val(3)) -> ", power_fixed(4, Val(3)))
println("power_fixed(2, Val(5)) -> ", power_fixed(2, Val(5)))
