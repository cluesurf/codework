first_half = Float16(1.5)
second_half = Float16(2.25)
sum_half = first_half + second_half
exact_thousand_half = Float16(1000.5)
rounded_quarter = Float16(1000.25)

println("sizeof(Float16) -> ", sizeof(Float16), " bytes")
println("Float16(1.5) + Float16(2.25) -> ", sum_half)
println("Float16(1000.5) -> ", exact_thousand_half, ", Float16(1000.25) -> ", rounded_quarter)
