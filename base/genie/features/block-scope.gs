[indent=4]

total : int = 10

init
    inner_total : int = 0
    if true
        var total = 25
        inner_total = total
    print ("(%d, %d)", inner_total, total)
