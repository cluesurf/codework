abstract type Account end
struct Savings <: Account end
struct Checking <: Account end

fee(::Account)::Int = 5
fee(::Savings)::Int = 0

println("fee(Savings()) -> ", fee(Savings()))
println("fee(Checking()) -> ", fee(Checking()))
