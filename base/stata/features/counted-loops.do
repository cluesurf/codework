local total = 0
forvalues i = 1(1)5 {
    local total = `total' + `i' * `i'
}
display `total'
