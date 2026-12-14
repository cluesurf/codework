expression = :(2 + 3)

println("operator -> ", expression.args[1])
expression.args[1] = :*
println("transformed -> ", expression)
println("evaluated -> ", eval(expression))
