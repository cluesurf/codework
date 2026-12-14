# ArrayTools:-Alias creates a zero-copy sub-array view over contiguous indices 1..3.
items := Array(0..4, [10, 20, 30, 40, 50]):
middle_slice := ArrayTools:-Alias(items, 1, [3]):

total := add(v, v in middle_slice):
print(convert(middle_slice, list)); # [20, 30, 40]
print(total);                       # 90
