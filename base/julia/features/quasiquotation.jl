scale = 3
form = :($scale * x)

evaluated = eval(:(let x = 5; $form end))
println("form -> ", form)
println("evaluated at x=5 -> ", evaluated)
