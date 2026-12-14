mask_a = 0b1100
mask_b = 0b1010

println("AND -> ", Int(mask_a & mask_b))
println("OR -> ", Int(mask_a | mask_b))
println("XOR -> ", Int(mask_a ⊻ mask_b))
println("4-bit NOT -> ", Int(~mask_a & 0x0f))
