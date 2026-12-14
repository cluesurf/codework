capture program drop inner_block
program define inner_block, rclass
    local total = 25
    return scalar inner_total = `total'
end

local total = 10
inner_block
local inner_total = r(inner_total)
display `inner_total' " " `total'
