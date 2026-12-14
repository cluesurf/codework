Counter := Object clone do(
    count := 0
    increment := method(count = count + 1)
    getCount := method(count)
)

counter := Counter clone
counter @@increment
counter @@increment
result := counter @getCount
result println // 2
