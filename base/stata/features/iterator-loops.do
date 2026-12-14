local total = 0
foreach word in ant bear cat {
    local total = `total' + strlen("`word'")
}
display `total'
