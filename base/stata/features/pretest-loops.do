capture program drop halvings
program define halvings, rclass
    args n
    local steps = 0
    while `n' > 1 {
        local n = floor(`n' / 2)
        local steps = `steps' + 1
    }
    return scalar steps = `steps'
end

halvings 1
display r(steps)
halvings 8
display r(steps)
