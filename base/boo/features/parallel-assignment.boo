def swap(first as int, second as int) as (int):
    first, second = second, first
    return (first, second)

left = 1
right = 2
left, right = right, left
print("($(left), $(right))")  # (2, 1)

swapped = swap(1, 2)
print("($(swapped[0]), $(swapped[1]))")  # (2, 1)
