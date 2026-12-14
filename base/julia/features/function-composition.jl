increment(value::Int)::Int = value + 1
square(value::Int)::Int = value * value

composed = square ∘ increment
println("(square ∘ increment)(4) -> ", composed(4))
