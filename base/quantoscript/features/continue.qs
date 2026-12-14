items = [3, -1, 4, -2, 5]
total = 0
index = 0

while index < len(items) {
    index = index + 1
    if items[index] < 0 {
        continue
    }
    total = total + items[index]
}

print(total)
