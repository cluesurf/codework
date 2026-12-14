middle = [2, 3, 4]
populated = :([1, $(middle...), 5])

empty_middle = Int[]
minimal = :([1, $(empty_middle...), 5])

println("spliced -> ", eval(populated))
println("empty splice -> ", eval(minimal))
