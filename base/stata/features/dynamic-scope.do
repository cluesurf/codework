global scale = 2

capture program drop scaled
program define scaled, rclass
    args value
    return scalar out = `value' * $scale
end

capture program drop with_scale_ten
program define with_scale_ten, rclass
    args value
    local prev = $scale
    global scale = 10
    scaled `value'
    local ans = r(out)
    global scale = `prev'
    return scalar out = `ans'
end

with_scale_ten 4
display r(out)
scaled 4
display r(out)
