tick := 0

nextTick := method(
    tick = tick + 1
    tick
)

repeatTwice := method(
    call evalArgAt(0) + call evalArgAt(0)
)

repeatTwice(nextTick()) println // 3
repeatTwice(nextTick()) println // 7
