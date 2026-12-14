def read_at(numbers: list[int], index: int) -> int:
    return numbers[index]


numbers = [10, 20, 30]
print(read_at(numbers, 2))

try:
    read_at(numbers, 5)
except IndexError as error:
    print(f"bounds error: {error}")
