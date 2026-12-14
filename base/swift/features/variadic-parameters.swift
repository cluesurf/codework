func sumAll(_ values: Int...) -> Int {
    values.reduce(0, +)
}

print(sumAll(1, 2, 3, 4))
print(sumAll())
