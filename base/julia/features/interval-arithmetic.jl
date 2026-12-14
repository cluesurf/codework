using IntervalArithmetic

first_interval = interval(1.0, 2.0)
second_interval = interval(3.0, 4.0)

sum_bounds = first_interval + second_interval
product_bounds = first_interval * second_interval
combined = product_bounds - first_interval

println("a + b -> ", sum_bounds)
println("a * b -> ", product_bounds)
println("a * b - a -> ", combined)
println("5.0 enclosed in a + b -> ", in_interval(5.0, sum_bounds))
