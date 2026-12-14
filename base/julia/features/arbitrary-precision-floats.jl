one_seventh, root_two = setprecision(BigFloat, 50; base = 10) do
    (BigFloat(1) / BigFloat(7), sqrt(BigFloat(2)))
end

println("1 / 7 -> ", one_seventh)
println("sqrt(2) -> ", root_two)
