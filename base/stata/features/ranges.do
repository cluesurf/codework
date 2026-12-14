local total = 0
forvalues v = 2(2)10 {
    local total = `total' + `v'
}
display `total'
