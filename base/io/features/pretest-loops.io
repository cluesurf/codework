halvings := method(number,
    count := 0
    while(number > 1,
        number = (number / 2) floor
        count = count + 1
    )
    count
)

halvings(16) println // 4
halvings(1) println  // 0
