array items[5] = [3, -1, 4, -2, 5]
sum = 0
do for [i = 1:|items|] {
    if (items[i] < 0) {
        continue
    }
    sum = sum + items[i]
}
print sum
