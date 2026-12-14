capture program drop sum_all
program define sum_all, rclass
    syntax anything
    local total = 0
    foreach value of local anything {
        local total = `total' + `value'
    }
    return scalar total = `total'
end

sum_all 1 2 3 4
display r(total)
