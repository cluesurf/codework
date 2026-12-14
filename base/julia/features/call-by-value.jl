function add_ten_locally(amount::Int)::Int
    amount = amount + 10
    return amount
end

price = 50
updated = add_ten_locally(price)
println("returned -> ", updated, ", caller price -> ", price)
