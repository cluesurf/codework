using Profile

function fibonacci(number::Int)::Int
    return number <= 1 ? number : fibonacci(number - 1) + fibonacci(number - 2)
end

Profile.clear()
value = @profile fibonacci(30)
sample_count = length(Profile.fetch())

println("fibonacci(30) -> ", value)
println("profile samples captured -> ", sample_count)
