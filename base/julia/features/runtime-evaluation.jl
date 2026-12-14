evaluate_source(source::String) = eval(Meta.parse(source))

println("6 * 7 -> ", evaluate_source("6 * 7"))
println("10 + 5 * 2 -> ", evaluate_source("10 + 5 * 2"))
