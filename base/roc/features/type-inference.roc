module [doubled_sum]

# Roc infers list, element, and accumulator types with zero local annotations.
doubled_sum =
    numbers = [1, 2, 3]
    doubled = List.map(numbers, |n| n * 2)
    List.walk(doubled, 0, |total, n| total + n)

expect doubled_sum == 12
