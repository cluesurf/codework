fn sum_all(*values: Int) -> Int:
    var total = 0
    for value in values:
        total += value
    return total


fn main():
    print(sum_all(1, 2, 3, 4))
    print(sum_all())
