capture program drop add_ten_locally
program define add_ten_locally, rclass
    args amount
    local amount = `amount' + 10
    return scalar updated = `amount'
end

local price = 50
add_ten_locally `price'
display r(updated) " " `price'
