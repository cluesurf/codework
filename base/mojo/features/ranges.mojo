fn sum_even_range(start: Int, stop: Int, step: Int) -> Int:
    var total = 0
    for value in range(start, stop + 1, step):
        total += value
    return total


fn main():
    print(sum_even_range(2, 10, 2))
