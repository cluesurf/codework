local total = 0
foreach item in 3 -1 4 -2 5 {
    if `item' < 0 continue
    local total = `total' + `item'
}
display `total'
